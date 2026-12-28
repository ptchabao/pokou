package com.pokou.pokou.share

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Parcelable
import android.provider.OpenableColumns
import android.view.Gravity
import android.webkit.MimeTypeMap
import android.widget.FrameLayout
import android.widget.ProgressBar
import com.pokou.pokou.MainActivity
import java.io.File
import java.io.FileOutputStream
import java.util.concurrent.Executors

/**
 * La porte d'entrée des partages : c'est CETTE activité, et non
 * MainActivity, qui porte les filtres `SEND` / `SEND_MULTIPLE` (et la cible
 * des raccourcis de partage, voir res/xml/shortcuts.xml).
 *
 * ── Pourquoi une activité de passage ────────────────────────────────────
 *
 * 1. **Un seul moteur Flutter.** Lancée depuis la Galerie, une activité
 *    s'ouvre par défaut dans la tâche de la Galerie. MainActivity y aurait
 *    démarré un SECOND moteur Flutter à côté de celui déjà ouvert : deux
 *    connexions temps réel, deux accès à la base chiffrée. Celle-ci relance
 *    MainActivity dans SA tâche (NEW_TASK + SINGLE_TOP) : l'application déjà
 *    ouverte reçoit le partage (`onNewIntent`), sinon elle démarre.
 *
 * 2. **Les fichiers sont copiés hors du fil principal, et triés d'abord.**
 *    Le greffon `receive_sharing_intent` recopie lui-même chaque `content://`
 *    sur le fil principal, sans regarder la taille : une vidéo de 1 Go
 *    figeait l'application (ANR) avant même qu'on puisse dire « trop
 *    lourd ». Ici, la taille est lue d'abord (`OpenableColumns.SIZE`), les
 *    fichiers de plus de 25 Mo ne sont PAS copiés, trente au plus, et la
 *    copie se fait sur un fil à part, sous une roue de progression. Le
 *    greffon ne reçoit plus que des `file://` de NOTRE dossier — il n'a
 *    plus rien à copier.
 *
 * 3. **Le dossier survit à un redémarrage** (`filesDir/partages`, pas le
 *    cache) : un message parti en file d'attente hors ligne ne garde que le
 *    chemin de son fichier.
 */
class ShareTargetActivity : Activity() {

    private val executor = Executors.newSingleThreadExecutor()

    @Volatile
    private var cancelled = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val source = intent
        if (source == null ||
            (source.action != Intent.ACTION_SEND && source.action != Intent.ACTION_SEND_MULTIPLE)
        ) {
            finish()
            return
        }
        setContentView(
            FrameLayout(this).apply {
                addView(
                    ProgressBar(this@ShareTargetActivity).apply { isIndeterminate = true },
                    FrameLayout.LayoutParams(
                        FrameLayout.LayoutParams.WRAP_CONTENT,
                        FrameLayout.LayoutParams.WRAP_CONTENT,
                        Gravity.CENTER,
                    ),
                )
            },
        )
        executor.execute {
            val copied = try {
                copyShared(source)
            } catch (error: Exception) {
                Copied(emptyList(), emptyList(), emptyList(), 0)
            }
            runOnUiThread {
                if (!cancelled && !isFinishing) {
                    startActivity(forwardIntent(source, copied))
                    finish()
                    overridePendingTransitionCompat()
                }
            }
        }
    }

    @Deprecated("Activity sans AndroidX : le retour annule la copie.")
    override fun onBackPressed() {
        cancelled = true
        @Suppress("DEPRECATION")
        super.onBackPressed()
    }

    override fun onDestroy() {
        if (isFinishing) cancelled = true
        executor.shutdown()
        super.onDestroy()
    }

    private fun overridePendingTransitionCompat() {
        @Suppress("DEPRECATION")
        overridePendingTransition(0, 0)
    }

    private data class Copied(
        val uris: List<Uri>,
        val mimeTypes: List<String>,
        val tooLarge: List<String>,
        val dropped: Int,
    )

    private fun sharedUris(intent: Intent): List<Uri> {
        val uris = mutableListOf<Uri>()
        when (intent.action) {
            Intent.ACTION_SEND -> intent.parcelableExtra<Uri>(Intent.EXTRA_STREAM)?.let { uris += it }
            Intent.ACTION_SEND_MULTIPLE ->
                intent.parcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM)?.let { uris += it }
        }
        // Certaines applications ne remplissent que ClipData.
        if (uris.isEmpty()) {
            val clip = intent.clipData
            if (clip != null) {
                for (i in 0 until clip.itemCount) clip.getItemAt(i).uri?.let { uris += it }
            }
        }
        return uris.distinct()
    }

    private fun copyShared(intent: Intent): Copied {
        val uris = sharedUris(intent)
        val kept = mutableListOf<Uri>()
        val mimes = mutableListOf<String>()
        val tooLarge = mutableListOf<String>()
        var dropped = 0
        val folder = File(File(filesDir, "partages"), System.currentTimeMillis().toString())
        uris.forEachIndexed { index, uri ->
            if (cancelled) return Copied(kept, mimes, tooLarge, dropped)
            if (kept.size >= MAX_FILES) {
                dropped++
                return@forEachIndexed
            }
            val declaredMime = runCatching { contentResolver.getType(uri) }.getOrNull()
                ?: intent.type?.takeIf { !it.contains('*') }
            val (displayName, size) = describe(uri)
            val name = safeName(displayName, declaredMime, index)
            if (size != null && size > MAX_BYTES) {
                tooLarge += name
                return@forEachIndexed
            }
            folder.mkdirs()
            val target = uniqueFile(folder, name)
            val ok = copyBounded(uri, target)
            when (ok) {
                CopyOutcome.OK -> {
                    kept += Uri.fromFile(target)
                    mimes += declaredMime
                        ?: MimeTypeMap.getSingleton()
                            .getMimeTypeFromExtension(target.extension.lowercase())
                        ?: "application/octet-stream"
                }
                CopyOutcome.TOO_LARGE -> tooLarge += name
                CopyOutcome.FAILED -> Unit
            }
        }
        return Copied(kept, mimes, tooLarge, dropped)
    }

    private fun describe(uri: Uri): Pair<String?, Long?> {
        if (uri.scheme == "file") {
            val file = File(uri.path ?: return null to null)
            return file.name to file.length()
        }
        return try {
            contentResolver.query(
                uri,
                arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE),
                null,
                null,
                null,
            )?.use { cursor ->
                if (!cursor.moveToFirst()) return null to null
                val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                val sizeIndex = cursor.getColumnIndex(OpenableColumns.SIZE)
                val name = if (nameIndex >= 0) cursor.getString(nameIndex) else null
                val size = if (sizeIndex >= 0 && !cursor.isNull(sizeIndex)) cursor.getLong(sizeIndex) else null
                name to size
            } ?: (null to null)
        } catch (error: Exception) {
            null to null
        }
    }

    private enum class CopyOutcome { OK, TOO_LARGE, FAILED }

    /** Copie en s'arrêtant au-delà de 25 Mo : une taille inconnue ne doit pas remplir le disque. */
    private fun copyBounded(uri: Uri, target: File): CopyOutcome {
        return try {
            val input = contentResolver.openInputStream(uri) ?: return CopyOutcome.FAILED
            var total = 0L
            var outcome = CopyOutcome.OK
            input.use { stream ->
                FileOutputStream(target).use { out ->
                    val buffer = ByteArray(64 * 1024)
                    while (true) {
                        if (cancelled) {
                            outcome = CopyOutcome.FAILED
                            break
                        }
                        val read = stream.read(buffer)
                        if (read < 0) break
                        total += read
                        if (total > MAX_BYTES) {
                            outcome = CopyOutcome.TOO_LARGE
                            break
                        }
                        out.write(buffer, 0, read)
                    }
                }
            }
            if (outcome != CopyOutcome.OK) target.delete()
            outcome
        } catch (error: Exception) {
            target.delete()
            CopyOutcome.FAILED
        }
    }

    private fun safeName(displayName: String?, mime: String?, index: Int): String {
        val cleaned = displayName
            ?.substringAfterLast('/')
            ?.replace(Regex("[\\\\:*?\"<>|\\u0000-\\u001f]"), "_")
            ?.trim()
            ?.takeIf { it.isNotEmpty() && it != "." && it != ".." }
        if (cleaned != null) return cleaned.take(120)
        val extension = mime?.let { MimeTypeMap.getSingleton().getExtensionFromMimeType(it) }
        return "partage-${index + 1}" + (extension?.let { ".$it" } ?: "")
    }

    private fun uniqueFile(folder: File, name: String): File {
        var candidate = File(folder, name)
        var n = 1
        while (candidate.exists()) {
            val base = name.substringBeforeLast('.', name)
            val ext = name.substringAfterLast('.', "")
            candidate = File(folder, if (ext.isEmpty()) "$base ($n)" else "$base ($n).$ext")
            n++
        }
        return candidate
    }

    private fun forwardIntent(source: Intent, copied: Copied): Intent {
        val text = source.getCharSequenceExtra(Intent.EXTRA_TEXT)?.toString()
        val forward = Intent(this, MainActivity::class.java)
        when {
            copied.uris.size > 1 -> {
                forward.action = Intent.ACTION_SEND_MULTIPLE
                forward.type = "*/*"
                forward.putParcelableArrayListExtra(Intent.EXTRA_STREAM, ArrayList<Parcelable>(copied.uris))
                forward.putExtra(Intent.EXTRA_MIME_TYPES, copied.mimeTypes.toTypedArray())
            }
            copied.uris.size == 1 -> {
                forward.action = Intent.ACTION_SEND
                forward.type = copied.mimeTypes.first()
                forward.putExtra(Intent.EXTRA_STREAM, copied.uris.first())
            }
            else -> {
                // Texte seul — ou rien d'envoyable : un texte vide, pour que
                // Pokou s'ouvre quand même et dise pourquoi (trop lourd).
                forward.action = Intent.ACTION_SEND
                forward.type = "text/plain"
                forward.putExtra(Intent.EXTRA_TEXT, text ?: "")
            }
        }
        // Le texte qui accompagne un fichier (titre d'une page, légende) :
        // le greffon l'ignore dans ce cas, Pokou le relit par son canal.
        if (copied.uris.isNotEmpty() && !text.isNullOrBlank()) {
            forward.putExtra(ShareTargetBridge.EXTRA_SIDE_TEXT, text)
        }
        source.getStringExtra(Intent.EXTRA_SHORTCUT_ID)?.let {
            forward.putExtra(Intent.EXTRA_SHORTCUT_ID, it)
        }
        forward.putStringArrayListExtra(ShareTargetBridge.EXTRA_TOO_LARGE, ArrayList(copied.tooLarge))
        forward.putExtra(ShareTargetBridge.EXTRA_DROPPED, copied.dropped)
        forward.putExtra(ShareTargetBridge.EXTRA_FROM_SHARE, true)
        forward.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
        return forward
    }

    companion object {
        /** Le plafond du serveur (`media_max_size_mb` = 25), moins une marge pour le chiffrement. */
        const val MAX_BYTES = 25L * 1024 * 1024 - 1024

        /** Trente fichiers d'un coup, comme WhatsApp. */
        const val MAX_FILES = 30
    }
}

@Suppress("DEPRECATION")
private inline fun <reified T : Parcelable> Intent.parcelableExtra(key: String): T? =
    if (Build.VERSION.SDK_INT >= 33) getParcelableExtra(key, T::class.java)
    else getParcelableExtra(key) as? T

@Suppress("DEPRECATION")
private inline fun <reified T : Parcelable> Intent.parcelableArrayListExtra(key: String): ArrayList<T>? =
    if (Build.VERSION.SDK_INT >= 33) getParcelableArrayListExtra(key, T::class.java)
    else getParcelableArrayListExtra(key)
