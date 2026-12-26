package com.pokou.pokou.wear

import android.content.Intent

/** Aucune donnée fictive dans une version publiée (voir src/debug). */
object DemoData {
    data class Request(val screen: String, val snapshot: String, val reachable: Boolean)

    @Suppress("UNUSED_PARAMETER")
    fun from(intent: Intent?): Request? = null
}
