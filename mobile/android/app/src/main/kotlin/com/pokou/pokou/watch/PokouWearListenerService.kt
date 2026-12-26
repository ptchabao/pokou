package com.pokou.pokou.watch

import com.google.android.gms.wearable.MessageEvent
import com.google.android.gms.wearable.WearableListenerService

/**
 * Reçoit les actions de la montre (répondre, réagir, lu, appel), y compris
 * quand Pokou est fermé : Google Play services démarre ce service pour un
 * message de la Data Layer sur `/pokou/…`. Rien n'est exécuté ici — tout
 * passe par Dart, qui détient les clés (voir [WatchHub]).
 */
class PokouWearListenerService : WearableListenerService() {
    override fun onMessageReceived(event: MessageEvent) {
        if (event.path != WatchBridgePlugin.PATH_ACTION) return
        val json = String(event.data, Charsets.UTF_8)
        if (json.length > MAX_ACTION_CHARS) return
        WatchHub.dispatch(applicationContext, json)
    }

    private companion object {
        /** Une action tient en quelques centaines d'octets. */
        const val MAX_ACTION_CHARS = 8_000
    }
}
