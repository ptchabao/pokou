package com.pokou.pokou.wear

import android.Manifest
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.lifecycle.lifecycleScope
import com.google.android.gms.wearable.DataClient
import com.google.android.gms.wearable.DataEvent
import com.google.android.gms.wearable.DataEventBuffer
import com.google.android.gms.wearable.MessageClient
import com.google.android.gms.wearable.MessageEvent
import com.google.android.gms.wearable.Wearable
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch

/**
 * L'application montre. Elle affiche ce que le téléphone lui confie et lui
 * renvoie les gestes de l'utilisateur ; elle ne parle jamais à l'API.
 */
class MainActivity : ComponentActivity(), DataClient.OnDataChangedListener,
    MessageClient.OnMessageReceivedListener {

    private var reachabilityJob: Job? = null

    private val notificationPermission =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) {}

    private var demo: DemoData.Request? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        demo = DemoData.from(intent)
        val demo = demo
        if (demo != null) {
            PhoneLink.demo(applicationContext, demo)
        } else {
            lifecycleScope.launch { PhoneLink.load(applicationContext) }
            // L'appel entrant passe par une notification de la montre.
            if (Build.VERSION.SDK_INT >= 33) {
                notificationPermission.launch(Manifest.permission.POST_NOTIFICATIONS)
            }
        }
        setContent { PokouWearApp(demoScreen = demo?.screen) }
    }

    override fun onResume() {
        super.onResume()
        if (demo != null) return
        Wearable.getDataClient(this).addListener(this)
        Wearable.getMessageClient(this).addListener(this)
        // Un instantané frais à chaque ouverture, et la liaison surveillée
        // tant que l'écran est allumé.
        lifecycleScope.launch { PhoneLink.send(applicationContext, Actions.hello()) }
        reachabilityJob = lifecycleScope.launch {
            while (isActive) {
                PhoneLink.refreshReachability(applicationContext)
                delay(20_000)
            }
        }
    }

    override fun onPause() {
        if (demo != null) {
            super.onPause()
            return
        }
        reachabilityJob?.cancel()
        Wearable.getDataClient(this).removeListener(this)
        Wearable.getMessageClient(this).removeListener(this)
        super.onPause()
    }

    override fun onDataChanged(events: DataEventBuffer) {
        for (event in events) {
            if (event.type == DataEvent.TYPE_CHANGED) {
                PhoneLink.rawOf(event.dataItem)?.let { PhoneLink.accept(applicationContext, it) }
            } else if (event.type == DataEvent.TYPE_DELETED &&
                event.dataItem.uri.path == PhoneLink.PATH_SNAPSHOT
            ) {
                PhoneLink.purge(applicationContext)
            }
        }
    }

    override fun onMessageReceived(event: MessageEvent) {
        if (event.path == PhoneLink.PATH_PURGE) PhoneLink.purge(applicationContext)
    }
}
