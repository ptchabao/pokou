package com.pokou.pokou.wear

import android.content.Context
import android.net.Uri
import android.util.Log
import androidx.core.app.NotificationManagerCompat
import com.google.android.gms.wearable.CapabilityClient
import com.google.android.gms.wearable.Wearable
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.tasks.await
import org.json.JSONObject
import java.io.File

/**
 * La liaison avec le téléphone, par la Data Layer (chiffrée et authentifiée
 * par Google Play services entre appareils appairés).
 *
 * - L'instantané arrive dans l'élément `/pokou/snapshot` ; on en garde une
 *   copie dans le stockage PRIVÉ de l'application (chiffré par Wear OS et
 *   protégé par le verrouillage de la montre), pour l'afficher tout de suite
 *   à l'ouverture.
 * - Les actions partent en messages `/pokou/action` vers le téléphone qui
 *   annonce la capacité `pokou_phone`.
 * - Sans téléphone joignable, rien ne part : l'écran le dit.
 */
object PhoneLink {
    private const val TAG = "PokouWear"
    const val PATH_SNAPSHOT = "/pokou/snapshot"
    const val PATH_ACTION = "/pokou/action"
    const val PATH_PURGE = "/pokou/purge"
    private const val CAPABILITY_PHONE = "pokou_phone"
    private const val FILE_NAME = "snapshot.json"

    /** Sans nouvelles du téléphone depuis 7 jours, la copie est effacée. */
    private const val MAX_AGE_MS = 7L * 24 * 60 * 60 * 1000

    private val _snapshot = MutableStateFlow<Snapshot?>(null)
    val snapshot: StateFlow<Snapshot?> = _snapshot.asStateFlow()

    private val _reachable = MutableStateFlow(true)
    val reachable: StateFlow<Boolean> = _reachable.asStateFlow()

    private fun file(context: Context) = File(context.noBackupFilesDir, FILE_NAME)

    /** La copie locale, puis la dernière version connue de la Data Layer. */
    suspend fun load(context: Context) {
        if (_snapshot.value == null) {
            runCatching { file(context).takeIf { it.exists() }?.readText() }
                .getOrNull()
                ?.let { accept(context, it, persist = false) }
        }
        runCatching {
            val items = Wearable.getDataClient(context)
                .getDataItems(Uri.parse("wear://*$PATH_SNAPSHOT"))
                .await()
            try {
                items.maxByOrNull { Snapshot.parse(String(it.data ?: ByteArray(0)))?.at ?: 0L }
                    ?.data
                    ?.let { accept(context, String(it, Charsets.UTF_8)) }
            } finally {
                items.release()
            }
        }.onFailure { Log.w(TAG, "Data Layer illisible: ${it.message}") }
    }

    /** Un instantané reçu du téléphone (écran ouvert ou service). */
    fun accept(context: Context, raw: String, persist: Boolean = true) {
        val parsed = Snapshot.parse(raw) ?: return
        if (System.currentTimeMillis() - parsed.at > MAX_AGE_MS) {
            purge(context)
            return
        }
        val current = _snapshot.value
        if (current != null && current.at > parsed.at) return
        _snapshot.value = parsed
        if (persist) {
            runCatching {
                val target = file(context)
                val tmp = File(target.path + ".tmp")
                tmp.writeText(raw)
                tmp.renameTo(target)
            }
        }
        CallNotifier.update(context, parsed.call)
    }

    /** Les données fictives des captures (build DEBUG, voir DemoData). */
    fun demo(context: Context, request: DemoData.Request) {
        accept(context, request.snapshot, persist = false)
        _reachable.value = request.reachable
    }

    /** Efface tout ce que la montre garde de Pokou. */
    fun purge(context: Context) {
        _snapshot.value = null
        runCatching { file(context).delete() }
        NotificationManagerCompat.from(context).cancelAll()
    }

    /** Le téléphone est-il joignable maintenant ? */
    suspend fun refreshReachability(context: Context): Boolean {
        val nodes = runCatching {
            Wearable.getCapabilityClient(context)
                .getCapability(CAPABILITY_PHONE, CapabilityClient.FILTER_REACHABLE)
                .await()
                .nodes
        }.getOrDefault(emptySet())
        _reachable.value = nodes.isNotEmpty()
        return nodes.isNotEmpty()
    }

    /**
     * Envoie une action au téléphone. `false` s'il n'est pas joignable :
     * l'action n'est pas gardée en file, l'écran le dit.
     */
    suspend fun send(context: Context, action: JSONObject): Boolean {
        val nodes = runCatching {
            Wearable.getCapabilityClient(context)
                .getCapability(CAPABILITY_PHONE, CapabilityClient.FILTER_REACHABLE)
                .await()
                .nodes
        }.getOrDefault(emptySet())
        val target = nodes.firstOrNull { it.isNearby } ?: nodes.firstOrNull()
        if (target == null) {
            _reachable.value = false
            return false
        }
        val sent = runCatching {
            Wearable.getMessageClient(context)
                .sendMessage(target.id, PATH_ACTION, action.toString().toByteArray(Charsets.UTF_8))
                .await()
        }.isSuccess
        _reachable.value = sent
        return sent
    }

    /** L'instantané contenu dans un élément de la Data Layer. */
    fun rawOf(item: com.google.android.gms.wearable.DataItem): String? =
        if (item.uri.path == PATH_SNAPSHOT) item.data?.let { String(it, Charsets.UTF_8) } else null
}
