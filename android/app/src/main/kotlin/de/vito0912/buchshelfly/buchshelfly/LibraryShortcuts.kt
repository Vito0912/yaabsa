package de.vito0912.yaabsa

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ShortcutInfo
import android.content.pm.ShortcutManager
import android.graphics.drawable.Icon
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.security.MessageDigest
import java.util.Locale
import java.util.concurrent.Executors

internal data class LibraryShortcutEntry(val id: String, val name: String)

internal data class LibraryShortcutUpdate(
	val account: String?,
	val scope: String?,
	val libraries: List<LibraryShortcutEntry>?,
)

internal object LibraryShortcuts {
	private const val CHANNEL = "de.vito0912.yaabsa/library_shortcuts"
	private const val ACTION = "de.vito0912.yaabsa.action.OPEN_LIBRARY_V1"
	private const val EXTRA_ACCOUNT = "de.vito0912.yaabsa.extra.SHORTCUT_ACCOUNT"
	private const val EXTRA_SCOPE = "de.vito0912.yaabsa.extra.SHORTCUT_SCOPE"
	private const val EXTRA_LIBRARY = "de.vito0912.yaabsa.extra.SHORTCUT_LIBRARY_ID"
	private const val OWNED_PREFIX = "yaabsa.library.v1."
	private const val MAX_LIBRARY_ID = 256
	private const val MAX_LIBRARY_NAME = 512
	private const val MAX_SHORT_LABEL = 40
	private val hashPattern = Regex("^[0-9a-f]{64}$")
	private val handler = Handler(Looper.getMainLooper())
	private val executor = Executors.newSingleThreadExecutor { task ->
		Thread(task, "yaabsa-library-shortcuts").apply { isDaemon = true }
	}
	private var channel: MethodChannel? = null
	private var pendingLaunch: Map<String, String>? = null

	// install the engine bridge
	fun configure(context: Context, engine: FlutterEngine) {
		channel?.setMethodCallHandler(null)
		val applicationContext = context.applicationContext
		channel = MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL).also { next ->
			next.setMethodCallHandler { call, result -> handleCall(applicationContext, call, result) }
		}
	}

	// stage one launcher target
	fun stage(context: Context, intent: Intent?) {
		// ignore unsupported builds
		if (!isSupported(context)) return
		val launch = parseAndConsume(intent) ?: return
		pendingLaunch = launch
		notifyChanged()
	}

	// request a dart refresh
	fun notifyChanged() {
		channel?.invokeMethod("changed", null)
	}

	// route platform calls
	private fun handleCall(context: Context, call: MethodCall, result: MethodChannel.Result) {
		when (call.method) {
			"take" -> {
				// signal an unsupported flavor
				if (!isSupported(context)) {
					result.success(null)
					return
				}
				val launch = pendingLaunch.also { pendingLaunch = null }
				result.success(mapOf("launch" to launch))
			}
			"update" -> {
				// keep unsupported variants inert
				if (!isSupported(context)) {
					result.success(true)
					return
				}
				val update = parseUpdate(call.arguments)
				// reject malformed destructive writes
				if (update == null) {
					result.success(false)
					return
				}
				executor.execute {
					val success = reconcile(context, update)
					handler.post { result.success(success) }
				}
			}
			else -> result.notImplemented()
		}
	}

	// parse a bounded desired state
	internal fun parseUpdate(value: Any?): LibraryShortcutUpdate? {
		val input = value as? Map<*, *> ?: return null
		val account = parseHash(input["account"]) ?: if (input["account"] == null) null else return null
		val scope = parseHash(input["scope"]) ?: if (input["scope"] == null) null else return null
		// require an account for a scope
		if (account == null && scope != null) return null
		val rawLibraries = input["libraries"]
		// require the expected list shape
		if (rawLibraries != null && rawLibraries !is List<*>) return null
		// require full provenance for publication
		if (rawLibraries != null && (account == null || scope == null)) return null

		val libraries = mutableListOf<LibraryShortcutEntry>()
		val seen = mutableSetOf<String>()
		// retain valid entries in picker order
		for (raw in rawLibraries.orEmpty()) {
			val item = raw as? Map<*, *> ?: continue
			val id = (item["id"] as? String)?.trim().orEmpty()
			val name = (item["name"] as? String)?.trim().orEmpty()
			// skip invalid and duplicate entries
			if (id.isEmpty() || id.length > MAX_LIBRARY_ID || name.isEmpty() || name.length > MAX_LIBRARY_NAME || !seen.add(id)) continue
			libraries.add(LibraryShortcutEntry(id, name))
		}
		// avoid clearing on wholly malformed input
		if (rawLibraries is List<*> && rawLibraries.isNotEmpty() && libraries.isEmpty()) return null
		return LibraryShortcutUpdate(account, scope, if (rawLibraries == null) null else libraries)
	}

	// parse a canonical hash
	private fun parseHash(value: Any?): String? {
		val normalized = (value as? String)?.trim()?.lowercase(Locale.ROOT) ?: return null
		return normalized.takeIf(hashPattern::matches)
	}

	// consume one valid shortcut intent
	private fun parseAndConsume(intent: Intent?): Map<String, String>? {
		// ignore ordinary launches
		if (intent?.action != ACTION) return null
		val account: String?
		val scope: String?
		val libraryId: String?
		try {
			account = parseHash(intent.getStringExtra(EXTRA_ACCOUNT))
			scope = parseHash(intent.getStringExtra(EXTRA_SCOPE))
			libraryId = intent.getStringExtra(EXTRA_LIBRARY)?.trim()
		} catch (_: RuntimeException) {
			consume(intent)
			return null
		}
		consume(intent)
		// reject incomplete targets
		if (account == null || scope == null || libraryId.isNullOrEmpty() || libraryId.length > MAX_LIBRARY_ID) return null
		return mapOf("account" to account, "scope" to scope, "libraryId" to libraryId)
	}

	// prevent activity recreation replay
	private fun consume(intent: Intent) {
		try {
			intent.removeExtra(EXTRA_ACCOUNT)
			intent.removeExtra(EXTRA_SCOPE)
			intent.removeExtra(EXTRA_LIBRARY)
		} catch (_: RuntimeException) {
			// discard a corrupt extras parcel
			intent.replaceExtras(Bundle())
		}
		intent.action = null
	}

	// apply one serialized launcher state
	private fun reconcile(context: Context, update: LibraryShortcutUpdate): Boolean {
		return try {
			val manager = context.getSystemService(ShortcutManager::class.java) ?: return false
			val activity = ComponentName(context, MainActivity::class.java)
			val dynamic = manager.dynamicShortcuts
			val owned = dynamic.filter { it.id.startsWith(OWNED_PREFIX) }
			val unrelated = dynamic.filterNot { it.id.startsWith(OWNED_PREFIX) }
			val libraries = update.libraries
			// remove only retired account scopes
			if (libraries == null) {
				val obsolete = owned.filterNot { retains(it, update.account, update.scope) }.map { it.id }
				// avoid an unnecessary binder write
				if (obsolete.isNotEmpty()) manager.removeDynamicShortcuts(obsolete)
				return true
			}

			val available = (manager.maxShortcutCountPerActivity -
				manager.manifestShortcuts.count { it.activity == activity } -
				unrelated.count { it.activity == activity }).coerceAtLeast(0)
			val desired = libraries.take(available).mapIndexed { rank, library ->
				buildShortcut(context, update.account!!, update.scope!!, library, rank)
			}
			val desiredIds = desired.map { it.id }.toSet()
			val obsolete = owned.filterNot { it.id in desiredIds }.map { it.id }
			// free capacity before adding replacements
			if (obsolete.isNotEmpty()) manager.removeDynamicShortcuts(obsolete)
			val installed = owned.associateBy { it.id }
			val changed = desired.filter { shortcut -> installed[shortcut.id]?.let { same(it, shortcut) } != true }
			changed.isEmpty() || manager.addDynamicShortcuts(changed)
		} catch (error: RuntimeException) {
			Log.w("LibraryShortcuts", "Unable to update launcher shortcuts.", error)
			false
		}
	}

	// retain one matching scope
	private fun retains(shortcut: ShortcutInfo, account: String?, scope: String?): Boolean {
		val intent = shortcut.intent ?: return false
		if (account == null || intent.getStringExtra(EXTRA_ACCOUNT) != account) return false
		return scope == null || intent.getStringExtra(EXTRA_SCOPE) == scope
	}

	// compare launcher-visible fields
	private fun same(installed: ShortcutInfo, desired: ShortcutInfo): Boolean {
		val before = installed.intent ?: return false
		val after = desired.intent ?: return false
		return installed.shortLabel.toString() == desired.shortLabel.toString() &&
			installed.longLabel.toString() == desired.longLabel.toString() &&
			installed.rank == desired.rank && installed.activity == desired.activity &&
			before.action == after.action && before.component == after.component &&
			before.getStringExtra(EXTRA_ACCOUNT) == after.getStringExtra(EXTRA_ACCOUNT) &&
			before.getStringExtra(EXTRA_SCOPE) == after.getStringExtra(EXTRA_SCOPE) &&
			before.getStringExtra(EXTRA_LIBRARY) == after.getStringExtra(EXTRA_LIBRARY)
	}

	// build one dynamic shortcut
	private fun buildShortcut(context: Context, account: String, scope: String, library: LibraryShortcutEntry, rank: Int): ShortcutInfo {
		val longLabel = library.name.trim()
		val shortLabel = truncate(longLabel, MAX_SHORT_LABEL)
		val activity = ComponentName(context, MainActivity::class.java)
		val intent = Intent(context, MainActivity::class.java)
			.setAction(ACTION)
			.putExtra(EXTRA_ACCOUNT, account)
			.putExtra(EXTRA_SCOPE, scope)
			.putExtra(EXTRA_LIBRARY, library.id)
			.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP)
		val id = "$OWNED_PREFIX${account.take(12)}.${scope.take(12)}.${hash(library.id)}"
		return ShortcutInfo.Builder(context, id)
			.setShortLabel(shortLabel)
			.setLongLabel(longLabel)
			.setIcon(Icon.createWithResource(context, R.mipmap.launcher_icon))
			.setRank(rank)
			.setActivity(activity)
			.setIntent(intent)
			.build()
	}

	// truncate without splitting unicode
	internal fun truncate(value: String, maximum: Int): String {
		val length = value.codePointCount(0, value.length)
		return if (length <= maximum) value else value.substring(0, value.offsetByCodePoints(0, maximum))
	}

	// hash an opaque library id
	private fun hash(value: String): String {
		return MessageDigest.getInstance("SHA-256")
			.digest(value.toByteArray(Charsets.UTF_8))
			.joinToString("") { byte -> "%02x".format(byte) }
	}

	// gate phone launcher support
	private fun isSupported(context: Context): Boolean {
		// require framework shortcuts
		if (Build.VERSION.SDK_INT < Build.VERSION_CODES.N_MR1 || !context.resources.getBoolean(R.bool.library_shortcuts_enabled)) return false
		return !context.packageManager.hasSystemFeature(PackageManager.FEATURE_AUTOMOTIVE) &&
			!context.packageManager.hasSystemFeature(PackageManager.FEATURE_WATCH)
	}
}
