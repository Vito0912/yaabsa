package de.vito0912.yaabsa

import android.content.Context

object AaosDrivingStateBridge {
    private const val PREFERENCES_NAME = "yaabsa_settings"
    private const val PREF_DRIVING_STATE_MONITOR_ENABLED = "aaos_driving_state_monitor_enabled"

    @Volatile
    private var enabledChangedListener: ((Boolean) -> Unit)? = null

    fun isEnabled(context: Context): Boolean {
        val prefs = context.applicationContext.getSharedPreferences(PREFERENCES_NAME, Context.MODE_PRIVATE)
        return prefs.getBoolean(PREF_DRIVING_STATE_MONITOR_ENABLED, false)
    }

    fun setEnabled(context: Context, enabled: Boolean) {
        val prefs = context.applicationContext.getSharedPreferences(PREFERENCES_NAME, Context.MODE_PRIVATE)
        prefs.edit().putBoolean(PREF_DRIVING_STATE_MONITOR_ENABLED, enabled).apply()
        enabledChangedListener?.invoke(enabled)
    }

    fun registerListener(listener: ((Boolean) -> Unit)?) {
        enabledChangedListener = listener
    }
}
