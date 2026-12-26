package com.pokou.pokou.wear

import android.content.Intent

/**
 * Des données fictives pour les captures de l'émulateur — dans le build
 * DEBUG seulement (src/release a une version vide) :
 * `adb shell am start -n com.pokou.pokou/com.pokou.pokou.wear.MainActivity
 *  --es pokou_demo list|chat|reply|call|unreachable`.
 */
object DemoData {
    data class Request(val screen: String, val snapshot: String, val reachable: Boolean)

    fun from(intent: Intent?): Request? {
        val screen = intent?.getStringExtra("pokou_demo") ?: return null
        val now = System.currentTimeMillis()
        val minute = 60_000L
        val call = if (screen == "call") ""","call":{"id":"room-1","n":"Awa Koné","video":false}""" else ""
        val json = """
            {"v":1,"at":$now,"preview":true,
            "replies":["J'arrive","Oui","Non","Je te réponds plus tard","Merci !","Appelle-moi"],
            "chats":[
            {"k":"contact:2","n":"Awa Koné","i":"AK","g":false,"t":"On se retrouve au marché ?","me":false,"ts":${now - 2 * minute},"u":2,"m":false},
            {"k":"group:7","n":"Famille Traoré","i":"FT","g":true,"t":"📷 Photo","s":"Mariam","me":false,"ts":${now - 25 * minute},"u":5,"m":false},
            {"k":"contact:5","n":"Kofi Mensah","i":"KM","g":false,"t":"🎤 Message vocal","me":false,"ts":${now - 80 * minute},"u":0,"m":false},
            {"k":"contact:9","n":"Fatou Diallo","i":"FD","g":false,"t":"Merci pour hier !","me":true,"ts":${now - 300 * minute},"u":0,"m":false}
            ],
            "threads":{"contact:2":[
            {"id":"m1","me":false,"s":"Awa Koné","t":"Bonjour ! Tu es libre cet après-midi ?","ts":${now - 30 * minute}},
            {"id":"m2","me":true,"s":"Moi","t":"Oui, après 15 h","ts":${now - 28 * minute}},
            {"id":"m3","me":false,"s":"Awa Koné","t":"📷 Photo","ts":${now - 5 * minute}},
            {"id":"m4","me":false,"s":"Awa Koné","t":"On se retrouve au marché ?","ts":${now - 2 * minute}}
            ]}$call}
        """.trimIndent()
        return Request(screen, json, reachable = screen != "unreachable")
    }
}
