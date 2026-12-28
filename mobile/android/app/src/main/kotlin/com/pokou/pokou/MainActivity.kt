package com.pokou.pokou

import android.content.Context
import android.content.Intent
import android.media.AudioManager
import android.app.PictureInPictureParams
import android.os.Build
import android.os.Bundle
import android.util.Rational
import android.telephony.TelephonyManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

import com.pokou.pokou.call.CallManager
import com.pokou.pokou.call.CallNotification
import com.pokou.pokou.call.OngoingCallService
import com.pokou.pokou.call.PokouTelecom
import com.pokou.pokou.call.CallState
import com.pokou.pokou.call.IncomingCall
import com.pokou.pokou.call.RingVibration
import com.pokou.pokou.call.PokouApi
import com.pokou.pokou.messaging.ReplyQueue
import com.pokou.pokou.share.ShareTargetBridge
import com.pokou.pokou.watch.WatchBridgePlugin

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // FLAG_SECURE a été RETIRÉ, sur demande.
        //
        // Il interdisait au système toute capture d'écran, noircissait les
        // enregistrements vidéo et les partages d'écran, et masquait l'aperçu
        // de l'application dans le sélecteur des récentes. Ce qui protégeait
        // les conversations protégeait aussi mal tout le reste : on ne
        // pouvait plus envoyer la capture d'une annonce du marché, ni montrer
        // un écran à quelqu'un pour se faire aider.
        //
        // Ce qu'on perd, pour mémoire : un téléphone déverrouillé entre les
        // mains d'un tiers peut désormais photographier une conversation, et
        // l'aperçu des récentes montre le dernier écran ouvert. La vue unique
        // (view_once) devient donc une promesse de convenance, pas une
        // garantie technique — elle l'était déjà à moitié, iOS n'offrant
        // aucun équivalent de ce drapeau.
        //
        // Rouverte depuis les applications récentes après la mort du
        // processus, l'activité reçoit de nouveau l'intention qui l'avait
        // lancée : un partage déjà envoyé (ou abandonné) repartirait. On le
        // remplace par une ouverture ordinaire, AVANT que les greffons ne la
        // lisent (pendant super.onCreate).
        if (intent != null &&
            (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY) != 0 &&
            (intent.action == Intent.ACTION_SEND ||
                intent.action == Intent.ACTION_SEND_MULTIPLE ||
                intent.action == ShareTargetBridge.ACTION_OPEN_CONVERSATION)
        ) {
            intent = Intent(this, MainActivity::class.java).setAction(Intent.ACTION_MAIN)
        }
        shareBridge.capture(intent)
        super.onCreate(savedInstanceState)
        CallManager.addListener(lockScreenObserver)
        if (isCallIntent(intent) && !CallManager.currentState().isTerminal) {
            showOverLockScreen(true)
        }
        // Ouverte par « Répondre » : on répond d'ici, une seule fois — pas
        // lors d'une recréation (rotation), où l'intention est rejouée.
        if (savedInstanceState == null) answerIfAsked(intent)
    }

    // ── Écran de verrouillage : le temps d'un appel entrant, pas plus ──────
    //
    // Les drapeaux `showWhenLocked` et `turnScreenOn` étaient déclarés dans
    // le manifeste, donc PERMANENTS : l'application entière s'affichait
    // par-dessus le verrouillage — n'importe qui pouvait l'ouvrir sans
    // déverrouiller — et rallumait l'écran à chaque reprise. Pendant un
    // appel décroché depuis l'écran verrouillé, le téléphone restait
    // inaccessible : l'appel couvrait tout, et rien ne demandait jamais de
    // déverrouiller.
    //
    // Désormais : posés quand l'activité est ouverte POUR un appel entrant
    // (intention plein écran, « Répondre »). L'écran ne se rallume plus une
    // fois l'appel établi ; et dès qu'il est établi, Android propose de
    // déverrouiller — le téléphone redevient un téléphone, l'appel continue
    // (service au premier plan, notification « Appel en cours » pour
    // revenir, PiP pour la vidéo). Tout est retiré à la fin de l'appel.
    private val lockScreenObserver: (CallState, IncomingCall?) -> Unit = { state, _ ->
        runOnUiThread { lockScreenFor(state) }
    }

    private var overLockScreen = false

    private fun isCallIntent(intent: Intent?): Boolean =
        intent?.action == CallNotification.ACTION_ANSWER ||
            intent?.hasExtra(IncomingCall.KEY_ROOM) == true

    private fun lockScreenFor(state: CallState) {
        if (!overLockScreen) return
        when {
            state.isTerminal -> showOverLockScreen(false)
            state == CallState.CONNECTED -> {
                turnScreenOnWhenShown(false)
                askToUnlock()
            }
            else -> Unit
        }
    }

    private fun showOverLockScreen(show: Boolean) {
        overLockScreen = show
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(show)
        } else {
            @Suppress("DEPRECATION")
            val flag = android.view.WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
            if (show) window.addFlags(flag) else window.clearFlags(flag)
        }
        turnScreenOnWhenShown(show)
    }

    private fun turnScreenOnWhenShown(on: Boolean) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setTurnScreenOn(on)
        } else {
            @Suppress("DEPRECATION")
            val flag = android.view.WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
            if (on) window.addFlags(flag) else window.clearFlags(flag)
        }
    }

    /** L'appel est établi : proposer de déverrouiller (sans l'imposer). */
    private fun askToUnlock() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val keyguard = getSystemService(Context.KEYGUARD_SERVICE) as? android.app.KeyguardManager
        if (keyguard?.isKeyguardLocked == true) {
            runCatching { keyguard.requestDismissKeyguard(this, null) }
        }
    }

    private var watchBridge: WatchBridgePlugin? = null

    /** Le partage reçu et les raccourcis de partage — voir share/ShareTargetBridge.kt. */
    private val shareBridge by lazy { ShareTargetBridge(applicationContext) }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // La montre Wear OS compagnon — voir watch/WatchBridgePlugin.kt.
        watchBridge = WatchBridgePlugin.register(applicationContext, flutterEngine)

        // Pokou comme cible de partage : ce que le greffon
        // receive_sharing_intent ne transmet pas (raccourci visé, fichiers
        // écartés), et la publication des raccourcis de partage.
        shareBridge.register(flutterEngine)

        // Le pays de la carte SIM, pour préremplir l'indicatif téléphonique.
        //
        // Un canal de quelques lignes plutôt qu'un paquet : la seule donnée
        // dont Flutter a besoin ici est un code pays à deux lettres, et
        // ajouter une dépendance pour cela coûterait plus en maintenance
        // qu'elle n'apporte.
        //
        // AUCUNE permission n'est requise : getSimCountryIso() et
        // getNetworkCountryIso() sont lisibles sans READ_PHONE_STATE, parce
        // qu'ils ne révèlent ni le numéro ni l'identité de l'abonné — juste
        // le pays de l'opérateur. C'est ce qui rend cette source acceptable
        // là où demander la localisation ne le serait pas.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.pokou.pokou/sim")
            .setMethodCallHandler { call, result ->
                if (call.method != "countryIso") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                result.success(simCountryIso())
            }

        // Réglages › Stockage et données : la place totale et libre du
        // téléphone, pour la jauge. StatFs sur le dossier de l'application —
        // c'est le volume où Pokou range ses fichiers. Aucune permission.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.pokou.pokou/storage")
            .setMethodCallHandler { call, result ->
                if (call.method != "diskSpace") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                try {
                    val stat = android.os.StatFs(filesDir.path)
                    result.success(mapOf("total" to stat.totalBytes, "free" to stat.availableBytes))
                } catch (exception: Exception) {
                    result.success(null)
                }
            }

        // Vue unique : FLAG_SECURE posé le temps de la visionneuse, et
        // seulement là. Le drapeau permanent a été retiré (voir onCreate) ;
        // une photo à vue unique est précisément le cas où une capture
        // d'écran trahirait la promesse faite à l'expéditeur.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.pokou.pokou/secure")
            .setMethodCallHandler { call, result ->
                if (call.method != "setSecure") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                runOnUiThread {
                    if (call.arguments == true) {
                        window.addFlags(android.view.WindowManager.LayoutParams.FLAG_SECURE)
                    } else {
                        window.clearFlags(android.view.WindowManager.LayoutParams.FLAG_SECURE)
                    }
                    result.success(null)
                }
            }

        configureCallBridge(flutterEngine)
    }

    /**
     * Le pont entre la couche d'appel native et Flutter.
     *
     * Deux canaux, et la distinction compte :
     *
     * - un `EventChannel` pour ce que le NATIF annonce — il est la source de
     *   vérité, Flutter écoute ;
     * - un `MethodChannel` pour ce que Flutter DEMANDE : l'état au
     *   démarrage, la file des réponses à chiffrer, l'URL de l'API.
     *
     * Flutter ne doit jamais supposer qu'ouvrir l'écran d'appel signifie que
     * l'appel est connecté. Il observe `CallManager`.
     */
    private fun configureCallBridge(flutterEngine: FlutterEngine) {
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_CALL_EVENTS)
            .setStreamHandler(object : EventChannel.StreamHandler {
                private var listener: ((CallState, IncomingCall?) -> Unit)? = null

                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    val sink = events ?: return
                    val observer: (CallState, IncomingCall?) -> Unit = { state, call ->
                        sink.success(eventFor(state, call))
                    }
                    listener = observer
                    // `addListener` rejoue l'état COURANT : Flutter peut
                    // démarrer après le début de l'appel, et un observateur
                    // qui n'apprend rien tant que rien ne change ouvrirait
                    // l'écran sur un état vide.
                    CallManager.addListener(observer)
                }

                override fun onCancel(arguments: Any?) {
                    listener?.let { CallManager.removeListener(it) }
                    listener = null
                }
            })

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_CALL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getCurrentCall" -> result.success(
                        eventFor(CallManager.currentState(), CallManager.currentCall())
                    )
                    // Flutter annonce que le média est établi, ou terminé.
                    // C'est LUI qui parle à LiveKit ; le natif n'en sait
                    // rien et n'a pas à le savoir.
                    "onConnected" -> {
                        CallManager.onConnected(applicationContext)
                        result.success(null)
                    }
                    "onEnded" -> {
                        CallManager.onEnded(applicationContext)
                        result.success(null)
                    }
                    "startOngoingCall" -> {
                        OngoingCallService.start(applicationContext, call.arguments == true)
                        // L'intégration Telecom (PokouTelecom) est COUPÉE :
                        // sur Android 15/16, la connexion « self-managed »
                        // devenue active prend le focus audio et le mode
                        // d'appel au moment même où WebRTC configure les
                        // siens — l'appel se connectait, mais personne
                        // n'entendait personne. Le seul bénéfice (mettre en
                        // attente un autre appel) ne vaut pas ce risque.
                        if (PokouTelecom.ENABLED) PokouTelecom.activate(applicationContext)
                        result.success(null)
                    }
                    "stopOngoingCall" -> {
                        PokouTelecom.end()
                        OngoingCallService.stop(applicationContext)
                        result.success(null)
                    }
                    // Les réponses rapides écrites depuis une notification,
                    // que Flutter va chiffrer puis envoyer — le natif ne
                    // peut pas chiffrer, voir ReplyQueue.
                    "drainPendingReplies" -> result.success(
                        ReplyQueue.drain(applicationContext)
                    )
                    // L'URL de l'API, pour que le natif la connaisse sans
                    // qu'elle soit codée en dur à deux endroits.
                    "setApiBaseUrl" -> {
                        (call.arguments as? String)?.let {
                            PokouApi.rememberBaseUrl(applicationContext, it)
                        }
                        result.success(null)
                    }
                    // La vibration de l'écran d'appel Flutter, application
                    // OUVERTE — même motif que RingtoneService. Rien en mode
                    // silencieux : le son, lui, est coupé par Android dès
                    // lors qu'il passe sur le flux sonnerie.
                    "startRingVibration" -> {
                        val audio = getSystemService(Context.AUDIO_SERVICE) as? AudioManager
                        if (audio?.ringerMode != AudioManager.RINGER_MODE_SILENT) {
                            RingVibration.start(applicationContext)
                        }
                        result.success(null)
                    }
                    "stopRingVibration" -> {
                        RingVibration.stop()
                        result.success(null)
                    }
                    "setCallVibrate" -> {
                        RingVibration.setEnabled(applicationContext, call.arguments != false)
                        result.success(null)
                    }
                    // Picture-in-Picture : Flutter dit quand un appel VIDÉO
                    // est affiché. Quitter l'application le réduit alors en
                    // fenêtre flottante au lieu de le cacher.
                    "setPipEligible" -> {
                        pipEligible = call.arguments == true
                        updateAutoPip()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private var pipEligible = false

    private fun pipParams(): PictureInPictureParams? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return null
        val builder = PictureInPictureParams.Builder().setAspectRatio(Rational(9, 16))
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setAutoEnterEnabled(pipEligible)
        }
        return builder.build()
    }

    /** Android 12+ : l'entrée en PiP est confiée au système (geste Accueil). */
    private fun updateAutoPip() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            pipParams()?.let { setPictureInPictureParams(it) }
        }
    }

    /** Android 8 à 11 : on entre en PiP quand l'utilisateur quitte l'appli. */
    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        if (pipEligible &&
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            Build.VERSION.SDK_INT < Build.VERSION_CODES.S
        ) {
            pipParams()?.let { runCatching { enterPictureInPictureMode(it) } }
        }
    }

    override fun onNewIntent(intent: Intent) {
        // Avant super : le greffon de partage transmet le contenu à Flutter
        // depuis super.onNewIntent, et Flutter vient alors chercher ici le
        // raccourci visé et les fichiers écartés.
        shareBridge.capture(intent)
        super.onNewIntent(intent)
        if (isCallIntent(intent) && !CallManager.currentState().isTerminal) {
            showOverLockScreen(true)
        }
        answerIfAsked(intent)
    }

    /** Le bouton « Répondre » de la notification ouvre cette activité. */
    private fun answerIfAsked(intent: Intent?) {
        if (intent?.action != CallNotification.ACTION_ANSWER) return
        // Consommée : une intention relue ne doit pas répondre deux fois.
        intent.action = null
        CallManager.answer(applicationContext)
    }

    override fun onDestroy() {
        // Filet : une activité détruite pendant un appel entrant ne doit pas
        // laisser le téléphone vibrer sans écran pour l'arrêter.
        RingVibration.stop()
        CallManager.removeListener(lockScreenObserver)
        watchBridge?.detach()
        watchBridge = null
        shareBridge.detach()
        super.onDestroy()
    }

    private fun eventFor(state: CallState, call: IncomingCall?): Map<String, Any?> = mapOf(
        "state" to state.name,
        "room" to call?.room,
        "from_user_id" to call?.fromUserId,
        "caller_name" to call?.callerName,
        "is_video" to call?.isVideo,
        "group_id" to call?.groupId,
        "group_name" to call?.groupName,
    )

    /// Le pays de la SIM, puis celui du réseau visité, ou `null`.
    ///
    /// La SIM d'abord : c'est le pays de l'abonnement, donc celui du numéro
    /// qu'on s'apprête à saisir. Le réseau ensuite, utile quand la SIM ne
    /// répond pas — il désigne le pays où l'on se trouve, ce qui reste un
    /// meilleur indice que la langue du téléphone.
    private companion object {
        const val CHANNEL_CALL_EVENTS = "com.pokou.pokou/call_events"
        const val CHANNEL_CALL = "com.pokou.pokou/call"
    }

    private fun simCountryIso(): String? {
        return try {
            val telephony = getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager
                ?: return null
            telephony.simCountryIso?.takeIf { it.length == 2 }
                ?: telephony.networkCountryIso?.takeIf { it.length == 2 }
        } catch (exception: Exception) {
            // Téléphone sans module radio, émulateur, constructeur qui
            // restreint l'accès : pas de pays, et l'appelant retombe sur la
            // locale. Jamais une exception remontée à Flutter pour un
            // préremplissage.
            null
        }
    }
}
