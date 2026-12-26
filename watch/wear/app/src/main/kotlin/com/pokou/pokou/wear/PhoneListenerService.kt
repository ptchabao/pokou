package com.pokou.pokou.wear

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import com.google.android.gms.wearable.DataEvent
import com.google.android.gms.wearable.DataEventBuffer
import com.google.android.gms.wearable.MessageEvent
import com.google.android.gms.wearable.WearableListenerService

/**
 * Ce que le téléphone envoie pendant que l'application montre est fermée :
 * l'instantané (copié dans le stockage privé), l'ordre de purge, et l'appel
 * entrant (une notification plein écran).
 */
class PhoneListenerService : WearableListenerService() {
    override fun onDataChanged(events: DataEventBuffer) {
        for (event in events) {
            when (event.type) {
                DataEvent.TYPE_CHANGED ->
                    PhoneLink.rawOf(event.dataItem)?.let { PhoneLink.accept(applicationContext, it) }
                // Le téléphone a effacé l'élément (purge, déconnexion).
                DataEvent.TYPE_DELETED ->
                    if (event.dataItem.uri.path == PhoneLink.PATH_SNAPSHOT) PhoneLink.purge(applicationContext)
            }
        }
    }

    override fun onMessageReceived(event: MessageEvent) {
        if (event.path == PhoneLink.PATH_PURGE) PhoneLink.purge(applicationContext)
    }
}

/**
 * L'appel qui sonne sur le téléphone : une notification plein écran de la
 * montre, qui ouvre l'écran « Décrocher sur le téléphone / Refuser ».
 * Retirée dès que le téléphone ne sonne plus.
 */
object CallNotifier {
    private const val CHANNEL_ID = "pokou_watch_calls"
    private const val NOTIFICATION_ID = 4242
    private var shownCallId: String? = null

    fun update(context: Context, call: Call?) {
        val manager = NotificationManagerCompat.from(context)
        if (call == null) {
            if (shownCallId != null) manager.cancel(NOTIFICATION_ID)
            shownCallId = null
            return
        }
        if (call.id == shownCallId) return
        if (android.os.Build.VERSION.SDK_INT >= 33 &&
            androidx.core.content.ContextCompat.checkSelfPermission(
                context, android.Manifest.permission.POST_NOTIFICATIONS,
            ) != android.content.pm.PackageManager.PERMISSION_GRANTED
        ) {
            return
        }
        val system = context.getSystemService(NotificationManager::class.java)
        system.createNotificationChannel(
            NotificationChannel(
                CHANNEL_ID,
                context.getString(R.string.calls_channel),
                NotificationManager.IMPORTANCE_HIGH,
            ),
        )
        val open = PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val title = call.groupName ?: call.callerName
        val text = context.getString(if (call.isVideo) R.string.incoming_video_call else R.string.incoming_call)
        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle(title)
            .setContentText(text)
            .setCategory(NotificationCompat.CATEGORY_CALL)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setContentIntent(open)
            .setFullScreenIntent(open, true)
            .setAutoCancel(true)
            // La notification du téléphone arrive aussi sur la montre ;
            // celle-ci reste locale.
            .setLocalOnly(true)
            .setTimeoutAfter(60_000)
            .build()
        runCatching { manager.notify(NOTIFICATION_ID, notification) }
        shownCallId = call.id
    }
}
