package com.pokou.pokou.share

import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Rect
import androidx.core.app.Person
import androidx.core.content.ContextCompat
import androidx.core.content.pm.ShortcutInfoCompat
import androidx.core.content.pm.ShortcutManagerCompat
import androidx.core.graphics.drawable.IconCompat
import com.pokou.pokou.MainActivity
import com.pokou.pokou.R
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

/**
 * Ce que Flutter demande à Android autour du partage, et que le greffon
 * `receive_sharing_intent` ne fait pas :
 *
 * - la discussion visée par un **raccourci de partage** (l'appui sur une
 *   discussion en tête de la feuille de partage) ;
 * - les avertissements de [ShareTargetActivity] (fichiers trop lourds,
 *   au-delà de trente) et le texte joint à un fichier ;
 * - la **publication des raccourcis** : les discussions récentes, avec leur
 *   nom et leur avatar — JAMAIS le contenu d'un message ;
 * - la discussion qu'un raccourci du **lanceur** (appui long sur l'icône)
 *   demande d'ouvrir.
 */
class ShareTargetBridge(private val context: Context) {

    private var channel: MethodChannel? = null
    private val executor = Executors.newSingleThreadExecutor()

    private var pendingExtras: Map<String, Any?>? = null
    private var pendingLaunchConversation: String? = null

    fun register(engine: FlutterEngine) {
        val methodChannel = MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL)
        methodChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "takeShareExtras" -> {
                    result.success(pendingExtras)
                    pendingExtras = null
                }
                "takeLaunchConversation" -> {
                    result.success(pendingLaunchConversation)
                    pendingLaunchConversation = null
                }
                "publishShortcuts" -> {
                    @Suppress("UNCHECKED_CAST")
                    val list = (call.arguments as? List<Map<String, Any?>>).orEmpty()
                    executor.execute { runCatching { publish(list) } }
                    result.success(null)
                }
                "clearShortcuts" -> {
                    executor.execute { runCatching { clear() } }
                    result.success(null)
                }
                "reportSent" -> {
                    val key = (call.arguments as? Map<*, *>)?.get("key") as? String
                    if (key != null) {
                        executor.execute {
                            runCatching { ShortcutManagerCompat.reportShortcutUsed(context, ID_PREFIX + key) }
                        }
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        channel = methodChannel
    }

    fun detach() {
        channel?.setMethodCallHandler(null)
        channel = null
    }

    /**
     * Relève ce qui accompagne une intention — appelé AVANT que le greffon
     * ne la traite (onCreate / onNewIntent), pour que Flutter trouve ces
     * informations quand il reçoit le partage.
     */
    fun capture(intent: Intent?) {
        if (intent == null) return
        if (intent.action == ACTION_OPEN_CONVERSATION) {
            val key = intent.getStringExtra(EXTRA_CONVERSATION) ?: return
            pendingLaunchConversation = key
            // Application déjà ouverte : Flutter n'interroge plus, on le
            // prévient.
            channel?.invokeMethod("onLaunchConversation", key)
            return
        }
        if (!intent.getBooleanExtra(EXTRA_FROM_SHARE, false)) return
        val shortcutKey = intent.getStringExtra(Intent.EXTRA_SHORTCUT_ID)
            ?.takeIf { it.startsWith(ID_PREFIX) }
            ?.removePrefix(ID_PREFIX)
        pendingExtras = mapOf(
            "target" to shortcutKey,
            "text" to intent.getStringExtra(EXTRA_SIDE_TEXT),
            "tooLarge" to (intent.getStringArrayListExtra(EXTRA_TOO_LARGE) ?: arrayListOf<String>()),
            "dropped" to intent.getIntExtra(EXTRA_DROPPED, 0),
        )
    }

    // ── Raccourcis de partage (Sharing Shortcuts) ─────────────────────────

    private fun publish(entries: List<Map<String, Any?>>) {
        val max = ShortcutManagerCompat.getMaxShortcutCountPerActivity(context)
            .coerceIn(1, MAX_SHORTCUTS)
        val shortcuts = entries.take(max).mapIndexedNotNull { rank, entry ->
            val key = entry["key"] as? String ?: return@mapIndexedNotNull null
            val name = (entry["name"] as? String)?.trim().orEmpty().ifEmpty { "Pokou" }
            val isGroup = entry["isGroup"] == true
            val icon = iconFor(entry["avatarPath"] as? String, name)
            val builder = ShortcutInfoCompat.Builder(context, ID_PREFIX + key)
                .setShortLabel(name)
                .setLongLabel(name)
                .setIcon(icon)
                .setIntent(
                    Intent(context, MainActivity::class.java)
                        .setAction(ACTION_OPEN_CONVERSATION)
                        .putExtra(EXTRA_CONVERSATION, key)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP),
                )
                // Long-lived : le système les garde en cache pour la feuille
                // de partage et les suggestions de conversation.
                .setLongLived(true)
                .setCategories(setOf(SHARE_CATEGORY))
                .setRank(rank)
            if (!isGroup) {
                builder.setPerson(Person.Builder().setKey(key).setName(name).setIcon(icon).build())
            }
            builder.build()
        }
        val keep = shortcuts.map { it.id }.toSet()
        val stale = ShortcutManagerCompat.getDynamicShortcuts(context)
            .map { it.id }
            .filter { it.startsWith(ID_PREFIX) && it !in keep }
        if (stale.isNotEmpty()) ShortcutManagerCompat.removeLongLivedShortcuts(context, stale)
        ShortcutManagerCompat.setDynamicShortcuts(context, shortcuts)
    }

    /** Déconnexion : plus rien du compte dans la feuille de partage. */
    private fun clear() {
        val ids = ShortcutManagerCompat.getShortcuts(
            context,
            ShortcutManagerCompat.FLAG_MATCH_DYNAMIC or ShortcutManagerCompat.FLAG_MATCH_CACHED,
        ).map { it.id }.filter { it.startsWith(ID_PREFIX) }
        ShortcutManagerCompat.removeAllDynamicShortcuts(context)
        if (ids.isNotEmpty()) ShortcutManagerCompat.removeLongLivedShortcuts(context, ids)
    }

    /** L'avatar s'il est sur l'appareil et lisible, sinon l'initiale sur fond terracotta. */
    private fun iconFor(avatarPath: String?, name: String): IconCompat {
        val photo = avatarPath?.let { decodeSquare(it) }
        return IconCompat.createWithAdaptiveBitmap(photo ?: initialBitmap(name))
    }

    private fun decodeSquare(path: String): Bitmap? = try {
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(path, bounds)
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
            null
        } else {
            var sample = 1
            while (bounds.outWidth / (sample * 2) >= ICON_PX && bounds.outHeight / (sample * 2) >= ICON_PX) sample *= 2
            val decoded = BitmapFactory.decodeFile(path, BitmapFactory.Options().apply { inSampleSize = sample })
            decoded?.let { centerCrop(it) }
        }
    } catch (error: Throwable) {
        null
    }

    private fun centerCrop(source: Bitmap): Bitmap {
        val side = minOf(source.width, source.height)
        val output = Bitmap.createBitmap(ICON_PX, ICON_PX, Bitmap.Config.ARGB_8888)
        val left = (source.width - side) / 2
        val top = (source.height - side) / 2
        Canvas(output).drawBitmap(
            source,
            Rect(left, top, left + side, top + side),
            Rect(0, 0, ICON_PX, ICON_PX),
            Paint(Paint.FILTER_BITMAP_FLAG),
        )
        return output
    }

    private fun initialBitmap(name: String): Bitmap {
        val bitmap = Bitmap.createBitmap(ICON_PX, ICON_PX, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        canvas.drawColor(ContextCompat.getColor(context, R.color.pokou_terracotta))
        val letter = name.trim().firstOrNull()?.uppercaseChar()?.toString() ?: "P"
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = android.graphics.Color.WHITE
            // Dans la zone sûre d'une icône adaptative (72 dp sur 108).
            textSize = ICON_PX * 0.36f
            textAlign = Paint.Align.CENTER
            isFakeBoldText = true
        }
        val y = ICON_PX / 2f - (paint.descent() + paint.ascent()) / 2f
        canvas.drawText(letter, ICON_PX / 2f, y, paint)
        return bitmap
    }

    companion object {
        const val CHANNEL = "com.pokou.pokou/share_target"

        /** Déclarée dans res/xml/shortcuts.xml (`<share-target>`). */
        const val SHARE_CATEGORY = "com.pokou.pokou.category.SHARE_TARGET"
        const val ID_PREFIX = "pokou_"
        const val ACTION_OPEN_CONVERSATION = "com.pokou.pokou.OPEN_CONVERSATION"
        const val EXTRA_CONVERSATION = "pokou_conversation"
        const val EXTRA_SIDE_TEXT = "pokou_share_text"
        const val EXTRA_TOO_LARGE = "pokou_share_too_large"
        const val EXTRA_DROPPED = "pokou_share_dropped"
        const val EXTRA_FROM_SHARE = "pokou_share"
        private const val MAX_SHORTCUTS = 8
        private const val ICON_PX = 216
    }
}
