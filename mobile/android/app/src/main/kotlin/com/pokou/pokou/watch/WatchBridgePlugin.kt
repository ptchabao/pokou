package com.pokou.pokou.watch

import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.util.Log
import com.google.android.gms.tasks.Tasks
import com.google.android.gms.wearable.CapabilityClient
import com.google.android.gms.wearable.CapabilityInfo
import com.google.android.gms.wearable.PutDataRequest
import com.google.android.gms.wearable.Wearable
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/**
 * Le pont téléphone ↔ montre Wear OS, par la Data Layer de Google Play
 * services (liaison chiffrée et authentifiée entre appareils appairés).
 *
 * - Téléphone → montre : l'instantané JSON préparé par Dart (déjà
 *   déchiffré, borné à 60 000 octets) dans l'élément `/pokou/snapshot`.
 *   La Data Layer le garde et le resynchronise quand la montre revient.
 * - Montre → téléphone : des messages `/pokou/action`, reçus par
 *   [PokouWearListenerService] même application fermée, et confiés à Dart
 *   par [WatchHub] — directement si l'application tourne, sinon par un
 *   moteur Flutter sans écran.
 *
 * La montre n'a aucune clé : c'est Dart, ici, qui chiffre ses réponses.
 */
class WatchBridgePlugin private constructor(
    private val context: Context,
    messenger: BinaryMessenger,
    private val headless: Boolean,
) : MethodChannel.MethodCallHandler {

    val channel = MethodChannel(messenger, CHANNEL)
    private val main = Handler(Looper.getMainLooper())
    private val capabilityListener =
        CapabilityClient.OnCapabilityChangedListener { _: CapabilityInfo -> pushStatus() }

    init {
        channel.setMethodCallHandler(this)
        if (!headless) {
            runCatching {
                Wearable.getCapabilityClient(context)
                    .addListener(capabilityListener, CAPABILITY_WATCH)
            }
        }
    }

    fun detach() {
        channel.setMethodCallHandler(null)
        runCatching { Wearable.getCapabilityClient(context).removeListener(capabilityListener) }
        WatchHub.detach(this)
    }

    override fun onMethodCall(call: io.flutter.plugin.common.MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "status" -> background(result) { statusMap() }
            "send" -> {
                val json = call.arguments as? String
                if (json == null) {
                    result.error("args", "instantané manquant", null)
                    return
                }
                background(result) { send(json); null }
            }
            "purge" -> background(result) { purge(); null }
            "attach" -> {
                WatchHub.attach(this, headless)
                result.success(WatchHub.drain(context))
            }
            "finished" -> {
                result.success(null)
                if (headless) WatchHub.finishHeadless()
            }
            else -> result.notImplemented()
        }
    }

    /** Une action de la montre, pour l'isolat Dart de ce moteur. */
    fun deliver(json: String) {
        main.post { channel.invokeMethod("action", json) }
    }

    private fun pushStatus() {
        IO.execute {
            val status = runCatching { statusMap() }.getOrNull() ?: return@execute
            main.post { channel.invokeMethod("status", status) }
        }
    }

    /**
     * Appairée : une montre est connectée, ou connue avec Pokou installé.
     * Sans services Wear OS sur le téléphone, l'API lève : pas de montre.
     */
    private fun statusMap(): Map<String, Boolean> {
        val connected = runCatching {
            Tasks.await(Wearable.getNodeClient(context).connectedNodes, TIMEOUT_S, TimeUnit.SECONDS)
        }.getOrDefault(emptyList())
        val withPokou = runCatching {
            Tasks.await(
                Wearable.getCapabilityClient(context)
                    .getCapability(CAPABILITY_WATCH, CapabilityClient.FILTER_ALL),
                TIMEOUT_S, TimeUnit.SECONDS,
            ).nodes
        }.getOrDefault(emptySet())
        return mapOf(
            "paired" to (connected.isNotEmpty() || withPokou.isNotEmpty()),
            "installed" to withPokou.isNotEmpty(),
        )
    }

    private fun send(json: String) {
        val request = PutDataRequest.create(PATH_SNAPSHOT).apply {
            data = json.toByteArray(Charsets.UTF_8)
            // Pas de regroupement différé : la montre doit voir le message
            // qui vient d'arriver, pas celui d'il y a une minute.
            setUrgent()
        }
        Tasks.await(Wearable.getDataClient(context).putDataItem(request), TIMEOUT_S, TimeUnit.SECONDS)
    }

    /**
     * Efface l'instantané de la Data Layer (et donc de la montre, à la
     * prochaine synchronisation), puis demande aux montres joignables
     * d'effacer leur copie locale tout de suite.
     */
    private fun purge() {
        val everywhere = Uri.Builder().scheme(PutDataRequest.WEAR_URI_SCHEME).path(PATH_PREFIX).build()
        runCatching {
            Tasks.await(
                Wearable.getDataClient(context)
                    .deleteDataItems(everywhere, com.google.android.gms.wearable.DataClient.FILTER_PREFIX),
                TIMEOUT_S, TimeUnit.SECONDS,
            )
        }.onFailure { Log.w(TAG, "Purge de la Data Layer: ${it.message}") }
        val nodes = runCatching {
            Tasks.await(Wearable.getNodeClient(context).connectedNodes, TIMEOUT_S, TimeUnit.SECONDS)
        }.getOrDefault(emptyList())
        for (node in nodes) {
            runCatching {
                Tasks.await(
                    Wearable.getMessageClient(context).sendMessage(node.id, PATH_PURGE, ByteArray(0)),
                    TIMEOUT_S, TimeUnit.SECONDS,
                )
            }
        }
    }

    private fun background(result: MethodChannel.Result, work: () -> Any?) {
        IO.execute {
            try {
                val value = work()
                main.post { result.success(value) }
            } catch (exc: Exception) {
                Log.w(TAG, "Montre: ${exc.message}")
                main.post { result.error("watch", exc.message, null) }
            }
        }
    }

    companion object {
        const val TAG = "PokouWatch"
        const val CHANNEL = "pokou/watch"
        const val PATH_PREFIX = "/pokou"
        const val PATH_SNAPSHOT = "/pokou/snapshot"
        const val PATH_ACTION = "/pokou/action"
        const val PATH_PURGE = "/pokou/purge"

        /** Déclarée par l'appli montre (res/values/wear.xml de watch/wear). */
        const val CAPABILITY_WATCH = "pokou_watch"
        private const val TIMEOUT_S = 10L
        private val IO = Executors.newSingleThreadExecutor()

        /** Le pont du moteur de l'application (MainActivity). */
        fun register(context: Context, engine: FlutterEngine): WatchBridgePlugin =
            WatchBridgePlugin(context.applicationContext, engine.dartExecutor.binaryMessenger, headless = false)

        internal fun registerHeadless(context: Context, engine: FlutterEngine): WatchBridgePlugin =
            WatchBridgePlugin(context.applicationContext, engine.dartExecutor.binaryMessenger, headless = true)
    }
}

/**
 * Où vont les actions de la montre.
 *
 * Application ouverte (moteur attaché) : directement à son isolat. Sinon :
 * en file sur le disque, et un moteur Flutter sans écran démarre sur
 * `watchBackgroundMain` (lib/core/watch/watch_background.dart) — le même
 * principe que l'isolat que Firebase réveille pour une notification. Le
 * texte d'une réponse ne quitte jamais l'appareil autrement que chiffré
 * par Dart.
 */
object WatchHub {
    private const val PREFS = "pokou_watch"
    private const val KEY_PENDING = "pending_actions"
    private const val MAX_PENDING = 50
    private const val HEADLESS_TIMEOUT_MS = 60_000L

    @Volatile private var appBridge: WatchBridgePlugin? = null
    private var headlessEngine: FlutterEngine? = null
    private var headlessBridge: WatchBridgePlugin? = null
    private val main = Handler(Looper.getMainLooper())

    fun attach(bridge: WatchBridgePlugin, headless: Boolean) {
        if (!headless) appBridge = bridge
    }

    fun detach(bridge: WatchBridgePlugin) {
        if (appBridge === bridge) appBridge = null
    }

    fun dispatch(context: Context, json: String) {
        val bridge = appBridge
        if (bridge != null) {
            bridge.deliver(json)
            return
        }
        enqueue(context, json)
        main.post { startHeadless(context.applicationContext) }
    }

    @Synchronized
    private fun enqueue(context: Context, json: String) {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val items = JSONArray(prefs.getString(KEY_PENDING, "[]"))
        items.put(json)
        while (items.length() > MAX_PENDING) items.remove(0)
        prefs.edit().putString(KEY_PENDING, items.toString()).apply()
    }

    @Synchronized
    fun drain(context: Context): List<String> {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val items = JSONArray(prefs.getString(KEY_PENDING, "[]"))
        prefs.edit().remove(KEY_PENDING).apply()
        return (0 until items.length()).map { items.getString(it) }
    }

    private fun startHeadless(context: Context) {
        if (headlessEngine != null) return
        try {
            val loader = FlutterInjector.instance().flutterLoader()
            loader.startInitialization(context)
            loader.ensureInitializationComplete(context, null)
            val engine = FlutterEngine(context)
            headlessBridge = WatchBridgePlugin.registerHeadless(context, engine)
            headlessEngine = engine
            engine.dartExecutor.executeDartEntrypoint(
                DartExecutor.DartEntrypoint(
                    loader.findAppBundlePath(),
                    "package:pokou/core/watch/watch_background.dart",
                    "watchBackgroundMain",
                ),
            )
            // Filet : un isolat qui ne rend jamais la main ne garde pas le
            // moteur en mémoire indéfiniment.
            main.postDelayed({ finishHeadless() }, HEADLESS_TIMEOUT_MS)
        } catch (exc: Exception) {
            Log.w(WatchBridgePlugin.TAG, "Moteur d'arrière-plan impossible: ${exc.message}")
            finishHeadless()
        }
    }

    fun finishHeadless() {
        main.post {
            headlessBridge?.detach()
            headlessBridge = null
            headlessEngine?.destroy()
            headlessEngine = null
        }
    }
}
