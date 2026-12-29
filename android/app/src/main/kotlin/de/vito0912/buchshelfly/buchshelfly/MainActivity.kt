package de.vito0912.yaabsa

import android.Manifest
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothClass
import android.bluetooth.BluetoothDevice
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import androidx.core.app.NotificationManagerCompat
import androidx.documentfile.provider.DocumentFile
import com.google.android.gms.wearable.MessageClient
import com.google.android.gms.wearable.Wearable
import org.json.JSONObject
import com.ryanheise.audioservice.AudioServiceFragmentActivity
import com.ryanheise.audioservice.AudioServicePlugin
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.util.concurrent.Executors

class MainActivity : AudioServiceFragmentActivity() {
	companion object {
		private const val WIDGET_CHANNEL = "de.vito0912.yaabsa/widget"
		private const val SAF_CHANNEL = "de.vito0912.yaabsa/saf"
		private const val AAOS_CHANNEL = "de.vito0912.yaabsa/aaos"
		private const val WEAR_DATA_CHANNEL = "de.vito0912.yaabsa/wear_data"
		private const val AAOS_SETTINGS_ACTION = "android.intent.action.APPLICATION_PREFERENCES"
		private const val AAOS_MEDIA_TEMPLATE_ACTION = "android.car.intent.action.MEDIA_TEMPLATE"
		private const val AAOS_MEDIA_TEMPLATE_V2_ACTION = "androidx.car.app.mediaextensions.action.MEDIA_TEMPLATE_V2"
		private const val AAOS_MEDIA_COMPONENT_EXTRA = "android.car.intent.extra.MEDIA_COMPONENT"
		private const val WIDGET_COMMAND_DELAY_MS = 100L
		private const val AUTO_RESUME_CHANNEL = "de.vito0912.yaabsa/autoresume"
		private const val BLUETOOTH_CONNECT_PERMISSION_REQUEST_CODE = 101
		private const val AUTO_RESUME_BLUETOOTH_PREFERENCE = "auto_resume_bluetooth"
		private const val AUTO_RESUME_RESTRICTED_DEVICES_PREFERENCE = "auto_resume_bluetooth_selected_devices_only"
		private const val AUTO_RESUME_DEVICE_ADDRESSES_PREFERENCE = "auto_resume_bluetooth_device_addresses"
	}

	private val widgetCommandHandler = Handler(Looper.getMainLooper())
	private val safMainHandler = Handler(Looper.getMainLooper())
	private val safExecutor = Executors.newSingleThreadExecutor()

	private fun isWidgetSupportEnabled(): Boolean {
		return WidgetRuntimeSupport.isWidgetSupportEnabled(applicationContext)
	}

	private fun isAutomotiveDevice(): Boolean {
		return packageManager.hasSystemFeature(PackageManager.FEATURE_AUTOMOTIVE)
	}


	private var aaosChannel: MethodChannel? = null
	private var aaosDartReady = false
	private var pendingAaosOpenSettings = false
	private var pendingAaosOpenSignIn = false
	private var pendingBluetoothAudioDevicesResult: MethodChannel.Result? = null
	private var bluetoothPermissionRequestInProgress = false
	private var wearChannel: MethodChannel? = null
	private var messageClient: MessageClient? = null
	private var pendingWearSignInNotification = false
	private var wearMessageListener: MessageClient.OnMessageReceivedListener? = null

	override fun onCreate(savedInstanceState: Bundle?) {
		super.onCreate(savedInstanceState)
		handleWidgetLaunchIntent(intent)
		handleAaosIntent(intent)
		handleSignInIntent(intent)
		if (!isAutomotiveDevice()) {
			handleWearSignInIntent(intent)
			messageClient = Wearable.getMessageClient(this)
			wearMessageListener = MessageClient.OnMessageReceivedListener { event ->
				if (event.path == "/yaabsa/credential_request") {
					WearPairingStore.savePendingRequest(this, event.sourceNodeId, String(event.data))
					pendingWearSignInNotification = true
					runOnUiThread { notifyWearSignInIfPending() }
				}
			}
			messageClient?.addListener(wearMessageListener!!)
		}
		if (maybeLaunchMediaCenterFromMainIntent(intent)) {
			return
		}
	}

	override fun onNewIntent(intent: Intent) {
		super.onNewIntent(intent)
		setIntent(intent)
		handleWidgetLaunchIntent(intent)
		handleAaosIntent(intent)
		handleSignInIntent(intent)
		if (!isAutomotiveDevice()) {
			handleWearSignInIntent(intent)
		}
		if (maybeLaunchMediaCenterFromMainIntent(intent)) {
			return
		}
	}

	override fun onRequestPermissionsResult(
		requestCode: Int,
		permissions: Array<out String>,
		grantResults: IntArray,
	) {
		super.onRequestPermissionsResult(requestCode, permissions, grantResults)

		if (requestCode != BLUETOOTH_CONNECT_PERMISSION_REQUEST_CODE) {
			return
		}

		bluetoothPermissionRequestInProgress = false
		val result = pendingBluetoothAudioDevicesResult ?: return
		pendingBluetoothAudioDevicesResult = null

		if (grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED) {
			result.success(getBondedAudioDevices())
		} else {
			result.error(
				"BLUETOOTH_CONNECT_PERMISSION_DENIED",
				"Bluetooth permission is required to list paired audio devices.",
				null,
			)
		}
	}

	/** Launched by [WearSignInListenerService], directly or via its notification. */
	private fun handleWearSignInIntent(intent: Intent) {
		if (!intent.getBooleanExtra(WearSignInListenerService.EXTRA_WEAR_SIGN_IN, false)) {
			return
		}
		intent.removeExtra(WearSignInListenerService.EXTRA_WEAR_SIGN_IN)
		// The sign-in screen is opening, so the fallback notification posted
		// alongside the direct launch attempt is no longer needed.
		NotificationManagerCompat.from(this).cancel(WearSignInListenerService.NOTIFICATION_ID)
		pendingWearSignInNotification = true
		notifyWearSignInIfPending()
	}

	private fun handleSignInIntent(intent: Intent) {
		if (!isSignInAliasLaunch(intent)) {
			return
		}

		pendingAaosOpenSignIn = true
		notifyAaosOpenSignInIfPending()
	}

	private fun maybeLaunchMediaCenterFromMainIntent(intent: Intent): Boolean {
		if (!packageManager.hasSystemFeature(PackageManager.FEATURE_AUTOMOTIVE)) {
			return false
		}

		if (isSignInAliasLaunch(intent)) {
			return false
		}

		if (intent.action == AAOS_SETTINGS_ACTION || intent.getBooleanExtra("openSettings", false)) {
			return false
		}

		if (intent.action != Intent.ACTION_MAIN) {
			return false
		}

		if (!intent.hasCategory(Intent.CATEGORY_LAUNCHER)) {
			return false
		}

		return launchMediaCenterInternal(finishActivity = true)
	}

	private fun isSignInAliasLaunch(intent: Intent): Boolean {
		val className = intent.component?.className ?: return false
		return className == "de.vito0912.yaabsa.SignInActivity" || className == "$packageName.SignInActivity"
	}

	private fun handleAaosIntent(intent: Intent) {
		val shouldOpenSettings = intent.action == AAOS_SETTINGS_ACTION || intent.getBooleanExtra("openSettings", false)
		if (!shouldOpenSettings) {
			return
		}

		intent.removeExtra("openSettings")
		pendingAaosOpenSettings = true
		notifyAaosOpenSettingsIfPending()
	}

	private fun notifyAaosOpenSettingsIfPending() {
		if (!pendingAaosOpenSettings || !aaosDartReady) {
			return
		}

		val channel = aaosChannel ?: return
		pendingAaosOpenSettings = false

		Handler(Looper.getMainLooper()).post {
			channel.invokeMethod("openSettings", null)
		}
	}

	private fun notifyAaosOpenSignInIfPending() {
		if (!pendingAaosOpenSignIn || !aaosDartReady) {
			return
		}

		val channel = aaosChannel ?: return
		pendingAaosOpenSignIn = false

		Handler(Looper.getMainLooper()).post {
			channel.invokeMethod("openSignIn", null)
		}
	}

	private fun probeAaosDartReadiness() {
		val channel = aaosChannel ?: return
		channel.invokeMethod("readinessProbe", null, object : MethodChannel.Result {
			override fun success(result: Any?) {
				if (result != true) {
					return
				}

				aaosDartReady = true
				notifyAaosOpenSettingsIfPending()
				notifyAaosOpenSignInIfPending()
			}

			override fun error(errorCode: String, errorMessage: String?, errorDetails: Any?) = Unit

			override fun notImplemented() = Unit
		})
	}

	override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
		super.configureFlutterEngine(flutterEngine)
		if (!flutterEngine.plugins.has(LiveUpdatesPlugin::class.java)) {
			flutterEngine.plugins.add(LiveUpdatesPlugin())
		}
		if (!flutterEngine.plugins.has(UploadSafPlugin::class.java)) {
			flutterEngine.plugins.add(UploadSafPlugin())
		}

		MethodChannel(flutterEngine.dartExecutor.binaryMessenger, WIDGET_CHANNEL)
			.setMethodCallHandler { call, result ->
				when (call.method) {
					"publishShelfSnapshot" -> handlePublishShelfSnapshot(call, result)
					"publishWidgetConfig" -> handlePublishWidgetConfig(call, result)
					"publishWidgetTheme" -> handlePublishWidgetTheme(call, result)
					"consumePopulateAllRequest" -> handleConsumePopulateAllRequest(result)
					"triggerWidgetUpdate" -> handleTriggerWidgetUpdate(call, result)
					else -> result.notImplemented()
				}
			}

		MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SAF_CHANNEL)
			.setMethodCallHandler { call, result ->
				when (call.method) {
					"prepareDownloadFile" -> handlePrepareDownloadFile(call, result)
					"listTreeEntries" -> handleListSafTreeEntries(call, result)
					"readTextFile" -> handleReadSafTextFile(call, result)
					"deleteDocumentUri" -> handleDeleteSafDocumentUri(call, result)
					else -> result.notImplemented()
				}
			}

		aaosChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, AAOS_CHANNEL)
		aaosChannel?.setMethodCallHandler { call, result ->
			when (call.method) {
				"ready" -> {
					aaosDartReady = true
					result.success(null)
					notifyAaosOpenSettingsIfPending()
					notifyAaosOpenSignInIfPending()
				}
				"launchMediaCenter" -> handleLaunchMediaCenter(call, result)
				"setDrivingStateSyncEnabled" -> {
					val enabled = call.argument<Boolean>("enabled") ?: false
					AaosDrivingStateBridge.setEnabled(applicationContext, enabled)
					result.success(null)
				}
				else -> result.notImplemented()
			}
		}
		probeAaosDartReadiness()

		if (!isAutomotiveDevice()) {
			wearChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, WEAR_DATA_CHANNEL)
			wearChannel?.setMethodCallHandler { call, result ->
				when (call.method) {
					"sendWearCredentials" -> handleSendWearCredentials(call, result)
					"hasPendingCredentialRequest" -> handleHasPendingCredentialRequest(result)
					else -> result.notImplemented()
				}
			}
		}

		MethodChannel(flutterEngine.dartExecutor.binaryMessenger, AUTO_RESUME_CHANNEL)
			.setMethodCallHandler { call, result ->
				when (call.method) {
					"updateAutoResumeSettings" -> updateAutoResumeSettings(call, result)
					"getBondedAudioDevices" -> getBondedAudioDevices(result)
					else -> result.notImplemented()
				}
			}

		notifyAaosOpenSettingsIfPending()
		notifyAaosOpenSignInIfPending()
		if (!isAutomotiveDevice()) {
			notifyWearSignInIfPending()
		}
	}

	private fun updateAutoResumeSettings(call: MethodCall, result: MethodChannel.Result) {
		val bluetooth = call.argument<Boolean>("bluetooth") ?: false
		val restrictToSelectedDevices = call.argument<Boolean>("restrictToSelectedDevices") ?: false
		val selectedDeviceAddresses = call.argument<List<String>>("selectedDeviceAddresses")
			.orEmpty()
			.map { it.trim().uppercase() }
			.filter { it.isNotEmpty() }
			.toSet()
		val prefs = applicationContext.getSharedPreferences("yaabsa_settings", Context.MODE_PRIVATE)

		prefs.edit()
			.putBoolean(AUTO_RESUME_BLUETOOTH_PREFERENCE, bluetooth)
			.putBoolean(AUTO_RESUME_RESTRICTED_DEVICES_PREFERENCE, restrictToSelectedDevices)
			.putStringSet(AUTO_RESUME_DEVICE_ADDRESSES_PREFERENCE, selectedDeviceAddresses)
			.apply()

		if (bluetooth) {
			requestBluetoothConnectPermissionIfNeeded()
		}

		result.success(null)
	}

	private fun getBondedAudioDevices(result: MethodChannel.Result) {
		if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
			checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) != PackageManager.PERMISSION_GRANTED
		) {
			pendingBluetoothAudioDevicesResult?.error(
				"BLUETOOTH_CONNECT_PERMISSION_SUPERSEDED",
				"A newer request to list Bluetooth audio devices replaced this request.",
				null,
			)
			pendingBluetoothAudioDevicesResult = result
			requestBluetoothConnectPermissionIfNeeded()
			return
		}

		result.success(getBondedAudioDevices())
	}

	private fun requestBluetoothConnectPermissionIfNeeded() {
		if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
			checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) == PackageManager.PERMISSION_GRANTED ||
			bluetoothPermissionRequestInProgress
		) {
			return
		}

		bluetoothPermissionRequestInProgress = true
		requestPermissions(
			arrayOf(Manifest.permission.BLUETOOTH_CONNECT),
			BLUETOOTH_CONNECT_PERMISSION_REQUEST_CODE,
		)
	}

	private fun getBondedAudioDevices(): List<Map<String, String>> {
		if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
			checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) != PackageManager.PERMISSION_GRANTED
		) {
			return emptyList()
		}

		@Suppress("DEPRECATION")
		val adapter = BluetoothAdapter.getDefaultAdapter() ?: return emptyList()

		return try {
			adapter.bondedDevices.mapNotNull { device ->
				val deviceClass = try {
					device.bluetoothClass
				} catch (_: SecurityException) {
					null
				}
				if (deviceClass?.majorDeviceClass != BluetoothClass.Device.Major.AUDIO_VIDEO) {
					return@mapNotNull null
				}

				val address = try {
					device.address.trim().uppercase()
				} catch (_: SecurityException) {
					return@mapNotNull null
				}
				if (address.isEmpty()) {
					return@mapNotNull null
				}

				val name = try {
					device.name?.trim().orEmpty()
				} catch (_: SecurityException) {
					""
				}.ifEmpty { "Unnamed audio device" }

				mapOf("address" to address, "name" to name)
			}
		} catch (error: SecurityException) {
			android.util.Log.w("MainActivity", "Unable to read paired Bluetooth audio devices.", error)
			emptyList()
		}
	}

	private fun handleLaunchMediaCenter(call: MethodCall, result: MethodChannel.Result) {
		try {
			val finishActivity = call.argument<Boolean>("finishActivity") ?: false
			result.success(launchMediaCenterInternal(finishActivity = finishActivity))
		} catch (e: Exception) {
			result.error("LAUNCH_FAILED", "Failed to launch Media Center: ${e.message}", null)
		}
	}

	private fun launchMediaCenterInternal(finishActivity: Boolean): Boolean {
		val componentName = android.content.ComponentName(packageName, "com.ryanheise.audioservice.AudioService")
		val mediaHostIntent = buildMediaHostIntent(componentName)

		return try {
			startActivity(mediaHostIntent)
			if (finishActivity && !isFinishing) {
				finish()
			}
			true
		} catch (_: Exception) {
			false
		}
	}

	private fun buildMediaHostIntent(componentName: android.content.ComponentName): Intent {
		val supportsMediaTemplateV2 = packageManager.queryIntentActivities(
			Intent(AAOS_MEDIA_TEMPLATE_V2_ACTION),
			PackageManager.MATCH_DEFAULT_ONLY or PackageManager.MATCH_SYSTEM_ONLY,
		).isNotEmpty()

		val action = if (supportsMediaTemplateV2) AAOS_MEDIA_TEMPLATE_V2_ACTION else AAOS_MEDIA_TEMPLATE_ACTION
		return Intent(action)
			.putExtra(AAOS_MEDIA_COMPONENT_EXTRA, componentName.flattenToString())
			.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
	}

	private fun handlePrepareDownloadFile(call: MethodCall, result: MethodChannel.Result) {
		val rootTreeUriRaw = call.argument<String>("rootTreeUri")?.trim().orEmpty()
		val relativeDirectory = call.argument<String>("relativeDirectory")?.trim().orEmpty()
		val filename = call.argument<String>("filename")?.trim().orEmpty()
		val mimeType = call.argument<String>("mimeType")?.trim().orEmpty().ifEmpty { "application/octet-stream" }

		if (rootTreeUriRaw.isEmpty() || filename.isEmpty()) {
			result.error(
				"invalid_args",
				"prepareDownloadFile expects non-empty rootTreeUri and filename.",
				null
			)
			return
		}

		val rootTreeUri = try {
			Uri.parse(rootTreeUriRaw)
		} catch (e: Exception) {
			result.error("invalid_uri", "Invalid rootTreeUri: ${e.message}", null)
			return
		}

		if (rootTreeUri.scheme != "content") {
			result.error("invalid_uri", "rootTreeUri must be a content:// URI.", null)
			return
		}

		val rootDirectory = DocumentFile.fromTreeUri(applicationContext, rootTreeUri)
		if (rootDirectory == null || !rootDirectory.exists() || !rootDirectory.isDirectory) {
			result.error("invalid_root", "Selected SAF root directory is not accessible.", null)
			return
		}

		val targetDirectory = resolveOrCreateSafDirectory(rootDirectory, relativeDirectory)
		if (targetDirectory == null || !targetDirectory.exists() || !targetDirectory.isDirectory) {
			result.error("directory_failed", "Could not resolve target SAF directory.", null)
			return
		}

		val existingEntry = targetDirectory.findFile(filename)
		if (existingEntry != null && existingEntry.exists()) {
			if (!existingEntry.isFile) {
				result.error("invalid_target", "Target exists but is not a file.", null)
				return
			}
			result.success(existingEntry.uri.toString())
			return
		}

		val createdFile = targetDirectory.createFile(mimeType, filename)
		if (createdFile == null || !createdFile.exists()) {
			result.error("create_failed", "Could not create target file in SAF directory.", null)
			return
		}

		result.success(createdFile.uri.toString())
	}

	private fun resolveOrCreateSafDirectory(rootDirectory: DocumentFile, relativeDirectory: String): DocumentFile? {
		if (relativeDirectory.isBlank()) {
			return rootDirectory
		}

		val segments = relativeDirectory
			.split('/', '\\')
			.map { it.trim() }
			.filter { it.isNotEmpty() }

		var current: DocumentFile = rootDirectory
		for (segment in segments) {
			var next = current.findFile(segment)
			if (next == null || !next.exists()) {
				next = current.createDirectory(segment)
			} else if (!next.isDirectory) {
				return null
			}
			if (next == null) {
				return null
			}
			current = next
		}

		return current
	}

	private fun runSafUriTask(
		call: MethodCall,
		result: MethodChannel.Result,
		argName: String,
		errorCode: String,
		action: (Uri) -> Any?,
	) {
		val rawUri = call.argument<String>(argName)?.trim().orEmpty()
		if (rawUri.isEmpty()) {
			result.error("invalid_args", "${call.method} expects non-empty $argName.", null)
			return
		}

		val uri = try {
			Uri.parse(rawUri)
		} catch (e: Exception) {
			result.error("invalid_uri", "Invalid $argName: ${e.message}", null)
			return
		}

		if (uri.scheme != "content") {
			result.error("invalid_uri", "$argName must be a content:// URI.", null)
			return
		}

		safExecutor.execute {
			try {
				val value = action(uri)
				safMainHandler.post { result.success(value) }
			} catch (e: SecurityException) {
				safMainHandler.post { result.error("permission_revoked", "SAF permission denied: ${e.message}", null) }
			} catch (e: IllegalArgumentException) {
				safMainHandler.post { result.error("file_too_large", e.message, null) }
			} catch (e: Exception) {
				safMainHandler.post { result.error(errorCode, "${call.method} failed: ${e.message}", null) }
			}
		}
	}

	private fun handleListSafTreeEntries(call: MethodCall, result: MethodChannel.Result) {
		val maxDepth = (call.argument<Int>("maxDepth") ?: 4).coerceIn(1, 8)
		runSafUriTask(call, result, "rootTreeUri", "saf_list_failed") { rootTreeUri ->
			val rootDirectory = DocumentFile.fromTreeUri(applicationContext, rootTreeUri)
			if (rootDirectory == null || !rootDirectory.exists() || !rootDirectory.isDirectory || !rootDirectory.canRead()) {
				throw SecurityException("Selected SAF root directory is not accessible.")
			}

			val entries = ArrayList<Map<String, Any?>>()
			val visitedUris = HashSet<String>()

			fun walk(directory: DocumentFile, prefix: String, depth: Int) {
				if (depth > maxDepth) {
					return
				}

				val children = try {
					directory.listFiles()
				} catch (_: SecurityException) {
					emptyArray()
				}

				for (child in children) {
					val childUri = child.uri.toString()
					if (!visitedUris.add(childUri)) {
						continue
					}

					val name = child.name ?: continue
					val relativePath = if (prefix.isEmpty()) name else "$prefix/$name"
					val isDirectory = child.isDirectory

					entries.add(
						mapOf(
							"uri" to childUri,
							"name" to name,
							"relativePath" to relativePath,
							"isDirectory" to isDirectory,
							"size" to (if (isDirectory) 0L else child.length()),
						)
					)

					if (isDirectory && depth < maxDepth) {
						walk(child, relativePath, depth + 1)
					}
				}
			}

			walk(rootDirectory, "", 0)
			entries
		}
	}

	private fun handleReadSafTextFile(call: MethodCall, result: MethodChannel.Result) {
		val maxBytes = (call.argument<Int>("maxBytes") ?: 2097152).coerceIn(1024, 16777216)
		runSafUriTask(call, result, "documentUri", "read_failed") { documentUri ->
			val input = contentResolver.openInputStream(documentUri)
				?: throw IllegalStateException("Could not open SAF document stream.")

			input.use { stream ->
				val buffer = ByteArray(8192)
				val output = ByteArrayOutputStream()
				var total = 0

				while (true) {
					val read = stream.read(buffer)
					if (read < 0) {
						break
					}
					total += read
					if (total > maxBytes) {
						throw IllegalArgumentException("SAF document exceeds maxBytes ($maxBytes).")
					}
					output.write(buffer, 0, read)
				}

				output.toString(Charsets.UTF_8.name())
			}
		}
	}

	private fun handleDeleteSafDocumentUri(call: MethodCall, result: MethodChannel.Result) {
		runSafUriTask(call, result, "documentUri", "delete_failed") { documentUri ->
			val doc = DocumentFile.fromSingleUri(applicationContext, documentUri)
			if (doc == null || !doc.exists()) {
				true
			} else {
				doc.delete() || DocumentsContract.deleteDocument(contentResolver, documentUri)
			}
		}
	}

	private fun handleWidgetLaunchIntent(intent: Intent?) {
		if (!isWidgetSupportEnabled()) {
			return
		}

		if (intent == null) {
			return
		}

		val mediaIdToPlay = intent.getStringExtra(WidgetMediaBridge.EXTRA_WIDGET_MEDIA_ID_TO_PLAY)
		val quickPlay = intent.getBooleanExtra(WidgetMediaBridge.EXTRA_WIDGET_QUICK_PLAY, false)

		if (mediaIdToPlay.isNullOrBlank() && !quickPlay) {
			return
		}

		intent.removeExtra(WidgetMediaBridge.EXTRA_WIDGET_MEDIA_ID_TO_PLAY)
		intent.removeExtra(WidgetMediaBridge.EXTRA_WIDGET_QUICK_PLAY)

		if (!mediaIdToPlay.isNullOrBlank()) {
			postWidgetCommand {
				WidgetMediaBridge.playFromMediaId(
					context = applicationContext,
					mediaId = mediaIdToPlay,
					allowLaunchFallback = false
				)
			}
		}

		if (quickPlay) {
			postWidgetCommand {
				WidgetMediaBridge.performTransportAction(
					context = applicationContext,
					action = WidgetMediaBridge.ACTION_QUICK_PLAY,
					allowLaunchFallback = false
				)
			}
		}
	}

	private fun postWidgetCommand(command: () -> Unit) {
		widgetCommandHandler.postDelayed({ command() }, WIDGET_COMMAND_DELAY_MS)
	}

	private fun handlePublishShelfSnapshot(call: MethodCall, result: MethodChannel.Result) {
		if (!isWidgetSupportEnabled()) {
			result.success(false)
			return
		}

		val userId = call.argument<String>("userId")?.trim()?.ifEmpty { null }
		val userName = call.argument<String>("userName")?.trim()?.ifEmpty { null }
		val libraryId = call.argument<String>("libraryId")?.trim().orEmpty()
		val libraryName = call.argument<String>("libraryName")?.trim()?.ifEmpty { null }
		val shelfId = call.argument<String>("shelfId")?.trim().orEmpty()
		val shelfLabel = call.argument<String>("shelfLabel")?.trim()?.ifEmpty { null }
		val itemsJson = call.argument<String>("itemsJson")

		if (libraryId.isEmpty() || shelfId.isEmpty() || itemsJson.isNullOrBlank()) {
			result.error(
				"invalid_args",
				"publishShelfSnapshot expects non-empty libraryId, shelfId and itemsJson.",
				null
			)
			return
		}

		WidgetStorage.saveShelfSnapshot(
			context = applicationContext,
			userId = userId,
			userName = userName,
			libraryId = libraryId,
			libraryName = libraryName,
			shelfId = shelfId,
			itemsJson = itemsJson,
			shelfLabel = shelfLabel
		)
		WidgetUpdateDispatcher.updateShelfWidgets(applicationContext)
		WidgetUpdateDispatcher.updateQuickPlayWidgets(applicationContext)
		result.success(true)
	}

	private fun handlePublishWidgetConfig(call: MethodCall, result: MethodChannel.Result) {
		if (!isWidgetSupportEnabled()) {
			result.success(false)
			return
		}

		val appWidgetId = parseAppWidgetId(call.argument<Any>("appWidgetId"))
		if (appWidgetId == null || appWidgetId < 0) {
			result.error("invalid_widget_id", "publishWidgetConfig requires a valid appWidgetId.", null)
			return
		}

		val configAsMap = call.argument<Map<*, *>>("config")
		val configAsJson = call.argument<String>("config")

		val saved = when {
			configAsMap != null -> WidgetStorage.saveWidgetConfig(applicationContext, appWidgetId, configAsMap)
			!configAsJson.isNullOrBlank() -> WidgetStorage.saveWidgetConfig(applicationContext, appWidgetId, configAsJson)
			else -> false
		}

		if (saved) {
			WidgetUpdateDispatcher.updateSingleWidget(applicationContext, appWidgetId)
			result.success(true)
		} else {
			result.error(
				"invalid_config",
				"publishWidgetConfig requires config with non-empty libraryId and shelfId.",
				null
			)
		}
	}

	private fun handlePublishWidgetTheme(call: MethodCall, result: MethodChannel.Result) {
		if (!isWidgetSupportEnabled()) {
			result.success(false)
			return
		}

		val isDarkMode = call.argument<Boolean>("isDarkMode")
		if (isDarkMode == null) {
			result.error("invalid_theme", "publishWidgetTheme requires a boolean isDarkMode argument.", null)
			return
		}

		WidgetStorage.setDarkModeEnabled(applicationContext, isDarkMode)
		WidgetUpdateDispatcher.updateAll(applicationContext)
		result.success(true)
	}

	private fun handleConsumePopulateAllRequest(result: MethodChannel.Result) {
		if (!isWidgetSupportEnabled()) {
			result.success(false)
			return
		}

		result.success(WidgetStorage.consumePopulateAllRequest(applicationContext))
	}

	private fun handleTriggerWidgetUpdate(call: MethodCall, result: MethodChannel.Result) {
		if (!isWidgetSupportEnabled()) {
			result.success(false)
			return
		}

		val appWidgetId = parseAppWidgetId(call.argument<Any>("appWidgetId"))
		if (appWidgetId != null && appWidgetId >= 0) {
			WidgetUpdateDispatcher.updateSingleWidget(applicationContext, appWidgetId)
		} else {
			WidgetUpdateDispatcher.updateAll(applicationContext)
		}

		result.success(true)
	}

	private fun parseAppWidgetId(raw: Any?): Int? {
		return when (raw) {
			is Int -> raw
			is Long -> raw.toInt()
			is Double -> raw.toInt()
			is String -> raw.toIntOrNull()
			else -> null
		}
	}

	private fun notifyWearSignInIfPending() {
		if (!pendingWearSignInNotification) {
			return
		}

		val channel = wearChannel ?: return
		pendingWearSignInNotification = false

		Handler(Looper.getMainLooper()).postDelayed({
			channel.invokeMethod("wearSignInRequested", null)
		}, 300)
	}

	private fun handleSendWearCredentials(call: MethodCall, result: MethodChannel.Result) {
		val pending = WearPairingStore.pendingRequest(this)
		if (pending == null) {
			result.success(false)
			return
		}
		val (nodeId, requestId) = pending

		val serverUrl = call.argument<String>("serverUrl")
		val accessToken = call.argument<String>("accessToken")
		if (serverUrl.isNullOrEmpty() || accessToken.isNullOrEmpty()) {
			result.error("invalid_args", "sendWearCredentials expects non-empty serverUrl and accessToken.", null)
			return
		}

		val payload = JSONObject().apply {
			put("requestId", requestId)
			put("serverUrl", serverUrl)
			put("accessToken", accessToken)
			call.argument<String>("backendType")?.takeIf { it.isNotBlank() }?.let { put("backendType", it) }
			put("isApiKey", call.argument<Boolean>("isApiKey") ?: false)
			call.argument<String>("refreshToken")?.takeIf { it.isNotEmpty() }?.let { put("refreshToken", it) }
			call.argument<Map<String, String>>("headers")?.takeIf { it.isNotEmpty() }?.let { put("headers", JSONObject(it)) }
		}

		val client = messageClient
		if (client == null) {
			result.success(false)
			return
		}

		client.sendMessage(nodeId, "/yaabsa/credential_response", payload.toString().toByteArray())
			.addOnSuccessListener {
				WearPairingStore.clear(this)
				NotificationManagerCompat.from(this).cancel(WearSignInListenerService.NOTIFICATION_ID)
				result.success(true)
			}
			.addOnFailureListener { e ->
				result.error("send_failed", "Failed to send credentials to watch: ${e.message}", null)
			}
	}

	private fun handleHasPendingCredentialRequest(result: MethodChannel.Result) {
		result.success(WearPairingStore.pendingRequest(this) != null)
	}

	override fun onDestroy() {
		safExecutor.shutdown()
		wearMessageListener?.let { messageClient?.removeListener(it) }

		val isServiceRunning = try {
			val serviceClass = Class.forName("com.ryanheise.audioservice.AudioService")
			val instanceField = serviceClass.getDeclaredField("instance")
			instanceField.isAccessible = true
			instanceField.get(null) != null
		} catch (e: Exception) {
			false
		}

		if (!isServiceRunning) {
			AudioServicePlugin.disposeFlutterEngine()
		}

		super.onDestroy()
	}
}
