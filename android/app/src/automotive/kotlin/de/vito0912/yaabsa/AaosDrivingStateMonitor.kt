package de.vito0912.yaabsa

import android.content.Context
import android.content.pm.PackageManager
import android.os.Handler
import android.os.Looper
import android.util.Log
import com.ryanheise.audioservice.AudioServicePlugin
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.MethodChannel
import java.lang.reflect.Proxy
import java.util.concurrent.Executors

class AaosDrivingStateMonitor(context: Context) {
    companion object {
        private const val TAG = "AaosDrivingState"
        private const val AAOS_CHANNEL = "de.vito0912.yaabsa/aaos"
        private const val CAR_POWERTRAIN_PERMISSION = "android.car.permission.CAR_POWERTRAIN"
        private const val TRANSITION_PARK_TO_DRIVE = "park_to_drive"
        private const val TRANSITION_TO_PARK = "to_park"
        private const val SOURCE_GEAR_SELECTION = "gear_selection"
        private const val SOURCE_UX_RESTRICTIONS = "ux_restrictions"
        private const val VEHICLE_AREA_GLOBAL = 0
        private const val DEBOUNCE_MS = 1000L
    }

    private val appContext = context.applicationContext
    private val mainHandler = Handler(Looper.getMainLooper())
    private val fallbackExecutor = Executors.newSingleThreadExecutor()
    private val lock = Any()

    private var enabled = false
    private var carInstance: Any? = null
    private var carPropertyManager: Any? = null
    private var gearPropertyCallback: Any? = null
    private var carUxRestrictionsManager: Any? = null
    private var uxRestrictionsRegistered = false

    private var gearSelectionPropId = 0
    private var gearUnknown = 0
    private var gearPark = 0
    private var gearDrive = 0

    private var lastGear: Int? = null
    private var wasInPark = false
    private var lastUxRestricted: Boolean? = null
    private var lastTransition: String? = null
    private var lastTransitionTimeMs = 0L

    fun setEnabled(shouldEnable: Boolean) {
        synchronized(lock) {
            if (enabled == shouldEnable) return
            enabled = shouldEnable
        }
        if (shouldEnable) start() else stop()
    }

    private fun start() {
        if (!appContext.packageManager.hasSystemFeature(PackageManager.FEATURE_AUTOMOTIVE)) return
        val carClass = runCatching { Class.forName("android.car.Car") }.getOrNull() ?: return

        try {
            val listenerClass = Class.forName("android.car.Car\$CarServiceLifecycleListener")
            val waitTimeout = carClass.getField("CAR_WAIT_TIMEOUT_DO_NOT_WAIT").getLong(null)
            val listener = newProxy(listenerClass, "AaosCarLifecycleListener") { method, args ->
                if (method == "onLifecycleChanged") {
                    handleLifecycleChanged(carClass, args?.getOrNull(0), args?.getOrNull(1) as? Boolean ?: false)
                }
                null
            }

            val car = carClass
                .getMethod("createCar", Context::class.java, Handler::class.java, Long::class.javaPrimitiveType, listenerClass)
                .invoke(null, appContext, mainHandler, waitTimeout, listener)

            synchronized(lock) {
                if (!enabled) {
                    disconnectCarQuietly(carClass, car)
                    return
                }
                carInstance = car
            }
        } catch (_: NoSuchMethodException) {
            fallbackExecutor.execute {
                val car = runCatching {
                    carClass.getMethod("createCar", Context::class.java).invoke(null, appContext)
                }.getOrNull() ?: return@execute
                mainHandler.post { handleLifecycleChanged(carClass, car, true) }
            }
        } catch (error: Throwable) {
            Log.w(TAG, "Failed to connect to Car service: ${error.message}")
        }
    }

    private fun handleLifecycleChanged(carClass: Class<*>, car: Any?, ready: Boolean) {
        synchronized(lock) {
            if (!enabled) {
                unregisterListenersLocked()
                disconnectCarQuietly(carClass, car)
                carInstance = null
                return
            }

            unregisterListenersLocked()
            resetStateLocked()

            if (!ready || car == null) return
            carInstance = car

            if (!registerGearListenerLocked(carClass, car)) {
                registerUxRestrictionsListenerLocked(carClass, car)
            }
        }
    }

    private fun registerGearListenerLocked(carClass: Class<*>, car: Any): Boolean {
        if (appContext.checkSelfPermission(CAR_POWERTRAIN_PERMISSION) != PackageManager.PERMISSION_GRANTED) {
            return false
        }

        return runCatching {
            val serviceName = carClass.getField("PROPERTY_SERVICE").get(null) as String
            val manager = carClass.getMethod("getCarManager", String::class.java).invoke(car, serviceName)
                ?: return false

            val propIds = Class.forName("android.car.VehiclePropertyIds")
            val gears = Class.forName("android.car.VehicleGear")
            val managerClass = Class.forName("android.car.hardware.property.CarPropertyManager")
            val callbackClass = Class.forName("android.car.hardware.property.CarPropertyManager\$CarPropertyEventCallback")

            gearSelectionPropId = propIds.getField("GEAR_SELECTION").getInt(null)
            gearUnknown = gears.getField("GEAR_UNKNOWN").getInt(null)
            gearPark = gears.getField("GEAR_PARK").getInt(null)
            gearDrive = gears.getField("GEAR_DRIVE").getInt(null)

            val available = managerClass
                .getMethod("isPropertyAvailable", Int::class.javaPrimitiveType, Int::class.javaPrimitiveType)
                .invoke(manager, gearSelectionPropId, VEHICLE_AREA_GLOBAL) as? Boolean ?: false
            if (!available) return false

            runCatching {
                val initial = managerClass
                    .getMethod("getIntProperty", Int::class.javaPrimitiveType, Int::class.javaPrimitiveType)
                    .invoke(manager, gearSelectionPropId, VEHICLE_AREA_GLOBAL) as? Int
                if (initial != null && initial != gearUnknown) {
                    lastGear = initial
                    wasInPark = initial == gearPark
                }
            }

            val rate = managerClass.getField("SENSOR_RATE_ONCHANGE").getFloat(null)
            val callback = newProxy(callbackClass, "AaosGearCallback") { method, args ->
                if (method == "onChangeEvent") {
                    args?.firstOrNull()?.let { handleGearEvent(it) }
                }
                null
            }

            val registered = managerClass
                .getMethod("registerCallback", callbackClass, Int::class.javaPrimitiveType, Float::class.javaPrimitiveType)
                .invoke(manager, callback, gearSelectionPropId, rate) as? Boolean ?: false
            if (!registered) return false

            carPropertyManager = manager
            gearPropertyCallback = callback
            Log.i(TAG, "Monitoring AAOS GEAR_SELECTION transitions")
            true
        }.getOrElse { error ->
            Log.w(TAG, "GEAR_SELECTION unavailable (${error.message}); using CarUxRestrictionsManager fallback")
            false
        }
    }

    private fun handleGearEvent(propertyValue: Any) {
        val nextGear = runCatching {
            val valueClass = propertyValue.javaClass
            val propId = valueClass.getMethod("getPropertyId").invoke(propertyValue) as? Int
            if (propId != gearSelectionPropId) return
            valueClass.getMethod("getValue").invoke(propertyValue) as? Int
        }.getOrNull() ?: return

        if (nextGear == gearUnknown) return

        val transition = synchronized(lock) {
            if (!enabled) return
            val previous = lastGear
            if (previous == null) {
                lastGear = nextGear
                wasInPark = nextGear == gearPark
                return
            }
            if (nextGear == previous) return

            val matched = when {
                nextGear == gearPark -> {
                    wasInPark = true
                    TRANSITION_TO_PARK
                }
                nextGear == gearDrive && wasInPark -> {
                    wasInPark = false
                    TRANSITION_PARK_TO_DRIVE
                }
                else -> null
            }
            lastGear = nextGear
            matched
        } ?: return

        dispatchTransition(transition, SOURCE_GEAR_SELECTION)
    }

    private fun registerUxRestrictionsListenerLocked(carClass: Class<*>, car: Any): Boolean {
        return runCatching {
            val serviceName = carClass.getField("CAR_UX_RESTRICTION_SERVICE").get(null) as String
            val manager = carClass.getMethod("getCarManager", String::class.java).invoke(car, serviceName)
                ?: return false

            val managerClass = Class.forName("android.car.drivingstate.CarUxRestrictionsManager")
            val listenerClass = Class.forName("android.car.drivingstate.CarUxRestrictionsManager\$OnUxRestrictionsChangedListener")

            managerClass.getMethod("getCurrentCarUxRestrictions").invoke(manager)?.let { current ->
                lastUxRestricted = readRequiresDistractionOptimization(current)
            }

            val listener = newProxy(listenerClass, "AaosUxRestrictionsListener") { method, args ->
                if (method == "onUxRestrictionsChanged") {
                    args?.firstOrNull()?.let { handleUxRestrictionsEvent(it) }
                }
                null
            }

            managerClass.getMethod("registerListener", listenerClass).invoke(manager, listener)
            carUxRestrictionsManager = manager
            uxRestrictionsRegistered = true
            Log.i(TAG, "Monitoring AAOS CarUxRestrictionsManager fallback transitions")
            true
        }.getOrElse { error ->
            Log.w(TAG, "CarUxRestrictionsManager fallback failed: ${error.message}")
            false
        }
    }

    private fun handleUxRestrictionsEvent(restrictions: Any) {
        val nextRestricted = readRequiresDistractionOptimization(restrictions) ?: return
        val transition = synchronized(lock) {
            if (!enabled) return
            val previous = lastUxRestricted
            lastUxRestricted = nextRestricted
            if (previous == null || previous == nextRestricted) return
            if (nextRestricted) TRANSITION_PARK_TO_DRIVE else TRANSITION_TO_PARK
        }
        dispatchTransition(transition, SOURCE_UX_RESTRICTIONS)
    }

    private fun readRequiresDistractionOptimization(restrictions: Any): Boolean? {
        return runCatching {
            restrictions.javaClass.getMethod("isRequiresDistractionOptimization").invoke(restrictions) as? Boolean
        }.getOrNull()
    }

    private fun dispatchTransition(transition: String, source: String) {
        val now = System.currentTimeMillis()
        synchronized(lock) {
            if (transition == lastTransition && now - lastTransitionTimeMs < DEBOUNCE_MS) return
            lastTransition = transition
            lastTransitionTimeMs = now
        }

        mainHandler.post {
            val engine = FlutterEngineCache.getInstance().get(AudioServicePlugin.getFlutterEngineId()) ?: return@post
            MethodChannel(engine.dartExecutor.binaryMessenger, AAOS_CHANNEL).invokeMethod(
                "onDrivingStateTransition",
                mapOf("transition" to transition, "source" to source),
            )
        }
    }

    private fun stop() {
        synchronized(lock) {
            unregisterListenersLocked()
            val car = carInstance
            carInstance = null
            resetStateLocked()
            if (car != null) disconnectCarQuietly(car.javaClass, car)
        }
    }

    private fun unregisterListenersLocked() {
        val propertyManager = carPropertyManager
        val callback = gearPropertyCallback
        carPropertyManager = null
        gearPropertyCallback = null
        if (propertyManager != null && callback != null) {
            runCatching {
                val callbackClass = Class.forName("android.car.hardware.property.CarPropertyManager\$CarPropertyEventCallback")
                propertyManager.javaClass.getMethod("unregisterCallback", callbackClass).invoke(propertyManager, callback)
            }
        }

        val uxManager = carUxRestrictionsManager
        val wasUxRegistered = uxRestrictionsRegistered
        carUxRestrictionsManager = null
        uxRestrictionsRegistered = false
        if (uxManager != null && wasUxRegistered) {
            runCatching { uxManager.javaClass.getMethod("unregisterListener").invoke(uxManager) }
        }
    }

    private fun resetStateLocked() {
        lastGear = null
        wasInPark = false
        lastUxRestricted = null
        lastTransition = null
        lastTransitionTimeMs = 0L
    }

    private fun disconnectCarQuietly(carClass: Class<*>, car: Any?) {
        if (car == null) return
        runCatching { carClass.getMethod("disconnect").invoke(car) }
    }

    private fun newProxy(
        interfaceClass: Class<*>,
        label: String,
        handler: (methodName: String, args: Array<out Any?>?) -> Any?,
    ): Any {
        return Proxy.newProxyInstance(interfaceClass.classLoader, arrayOf(interfaceClass)) { proxy, method, args ->
            when (method.name) {
                "equals" -> proxy === args?.firstOrNull()
                "hashCode" -> System.identityHashCode(proxy)
                "toString" -> label
                else -> handler(method.name, args)
            }
        }
    }
}
