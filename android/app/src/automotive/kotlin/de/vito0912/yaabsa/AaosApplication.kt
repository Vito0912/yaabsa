package de.vito0912.yaabsa

import android.app.Application

class AaosApplication : Application() {
    private lateinit var drivingStateMonitor: AaosDrivingStateMonitor

    override fun onCreate() {
        super.onCreate()
        drivingStateMonitor = AaosDrivingStateMonitor(this)
        AaosDrivingStateBridge.registerListener { enabled ->
            drivingStateMonitor.setEnabled(enabled)
        }

        if (AaosDrivingStateBridge.isEnabled(this)) {
            drivingStateMonitor.setEnabled(true)
        }
    }
}
