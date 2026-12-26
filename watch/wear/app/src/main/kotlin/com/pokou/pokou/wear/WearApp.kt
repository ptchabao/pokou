package com.pokou.pokou.wear

import android.app.RemoteInput
import android.content.Context
import android.text.format.DateUtils
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.wrapContentWidth
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.wear.compose.foundation.lazy.ScalingLazyColumn
import androidx.wear.compose.foundation.lazy.ScalingLazyListState
import androidx.wear.compose.foundation.lazy.items
import androidx.wear.compose.foundation.lazy.rememberScalingLazyListState
import androidx.wear.compose.material.Button
import androidx.wear.compose.material.ButtonDefaults
import androidx.wear.compose.material.Chip
import androidx.wear.compose.material.ChipDefaults
import androidx.wear.compose.material.Colors
import androidx.wear.compose.material.ListHeader
import androidx.wear.compose.material.MaterialTheme
import androidx.wear.compose.material.PositionIndicator
import androidx.wear.compose.material.Scaffold
import androidx.wear.compose.material.Text
import androidx.wear.compose.material.TimeText
import androidx.wear.compose.navigation.SwipeDismissableNavHost
import androidx.wear.compose.navigation.composable
import androidx.wear.compose.navigation.rememberSwipeDismissableNavController
import androidx.wear.input.RemoteInputIntentHelper
import kotlinx.coroutines.launch
import org.json.JSONObject
import java.net.URLDecoder
import java.net.URLEncoder

/** Les couleurs de Pokou, en thème sombre (écran OLED de la montre). */
object PokouColors {
    val accent = Color(0xFFA4512A)
    val accentLight = Color(0xFFD98A5F)
    val surface = Color(0xFF221C18)
    val bubbleMine = Color(0xFF5A2E19)
    val bubbleTheirs = Color(0xFF2B2420)
    val textMuted = Color(0xFFB8ABA3)
    val danger = Color(0xFFC0392B)
    val success = Color(0xFF2E7D4F)

    val wear = Colors(
        primary = accent,
        primaryVariant = accentLight,
        secondary = accentLight,
        surface = surface,
        background = Color.Black,
        onPrimary = Color.White,
        onSurface = Color.White,
        onSurfaceVariant = textMuted,
        error = danger,
    )
}

private val reactions = listOf("👍", "❤️", "😂", "😮", "😢", "🙏")
private val replyEmojis = listOf("👍", "❤️", "😂", "🙏", "👌", "🔥", "🎉", "😊", "👏", "😮", "😢", "💯")
private const val REMOTE_INPUT_KEY = "pokou_reply"

@Composable
fun PokouWearApp(demoScreen: String? = null) {
    val context = LocalContext.current
    val snapshot by PhoneLink.snapshot.collectAsStateWithLifecycle()
    val reachable by PhoneLink.reachable.collectAsStateWithLifecycle()
    val scope = rememberCoroutineScope()
    val navController = rememberSwipeDismissableNavController()
    // Captures (build DEBUG) : ouvrir directement l'écran demandé.
    LaunchedEffect(demoScreen) {
        val key = "contact:2".encoded()
        when (demoScreen) {
            "chat" -> navController.navigate("chat/$key")
            "reply" -> {
                navController.navigate("chat/$key")
                navController.navigate("reply/$key")
            }
        }
    }

    fun send(action: JSONObject, confirm: Boolean = false, then: () -> Unit = {}) {
        if (demoScreen != null) return
        scope.launch {
            val ok = PhoneLink.send(context.applicationContext, action)
            if (confirm || !ok) toast(context, if (ok) R.string.sent else R.string.not_sent)
            if (ok) then()
        }
    }

    MaterialTheme(colors = PokouColors.wear) {
        val call = snapshot?.call
        if (call != null) {
            CallScreen(
                call = call,
                onAnswer = { send(Actions.answerCall(call.id)) },
                onDecline = { send(Actions.declineCall(call.id)) },
            )
            return@MaterialTheme
        }
        SwipeDismissableNavHost(navController = navController, startDestination = "list") {
            composable("list") {
                ChatListScreen(
                    snapshot = snapshot,
                    reachable = reachable,
                    onOpen = { key -> navController.navigate("chat/${key.encoded()}") },
                )
            }
            composable("chat/{key}") { entry ->
                val key = entry.arguments?.getString("key")?.decoded() ?: return@composable
                DisposableEffect(key) {
                    send(Actions.open(key))
                    onDispose { send(Actions.close(key)) }
                }
                val chat = snapshot?.chats?.firstOrNull { it.key == key }
                val messages = snapshot?.threads?.get(key)
                // Ouvrir la discussion sur la montre, c'est la lire.
                LaunchedEffect(key, chat?.unread) {
                    if ((chat?.unread ?: 0) > 0) {
                        send(Actions.read(key, messages?.lastOrNull { !it.fromMe }?.id))
                    }
                }
                ConversationScreen(
                    title = chat?.name.orEmpty(),
                    preview = snapshot?.preview ?: true,
                    messages = messages,
                    reachable = reachable,
                    onReply = { navController.navigate("reply/${key.encoded()}") },
                    onReact = { message ->
                        navController.navigate("react/${key.encoded()}/${message.id.encoded()}")
                    },
                    onMarkRead = {
                        send(Actions.read(key, messages?.lastOrNull { !it.fromMe }?.id), confirm = true)
                    },
                )
            }
            composable("reply/{key}") { entry ->
                val key = entry.arguments?.getString("key")?.decoded() ?: return@composable
                ReplyScreen(
                    replies = snapshot?.replies.orEmpty(),
                    onSend = { text -> send(Actions.reply(key, text), confirm = true) { navController.popBackStack() } },
                    onEmoji = { navController.navigate("emoji/${key.encoded()}") },
                )
            }
            composable("emoji/{key}") { entry ->
                val key = entry.arguments?.getString("key")?.decoded() ?: return@composable
                EmojiScreen(emojis = replyEmojis) { emoji ->
                    send(Actions.reply(key, emoji), confirm = true) {
                        navController.popBackStack("chat/${key.encoded()}", inclusive = false)
                    }
                }
            }
            composable("react/{key}/{message}") { entry ->
                val key = entry.arguments?.getString("key")?.decoded() ?: return@composable
                val messageId = entry.arguments?.getString("message")?.decoded() ?: return@composable
                EmojiScreen(emojis = reactions) { emoji ->
                    send(Actions.react(key, messageId, emoji), confirm = true) { navController.popBackStack() }
                }
            }
        }
    }
}

private fun String.encoded(): String = URLEncoder.encode(this, "UTF-8")
private fun String.decoded(): String = URLDecoder.decode(this, "UTF-8")

private fun toast(context: Context, text: Int) =
    Toast.makeText(context, context.getString(text), Toast.LENGTH_SHORT).show()

@Composable
private fun ListScaffold(state: ScalingLazyListState, content: @Composable () -> Unit) {
    Scaffold(
        timeText = { TimeText() },
        positionIndicator = { PositionIndicator(scalingLazyListState = state) },
    ) { content() }
}

@Composable
fun ChatListScreen(snapshot: Snapshot?, reachable: Boolean, onOpen: (String) -> Unit) {
    val state = rememberScalingLazyListState()
    ListScaffold(state) {
        // La couronne fait défiler la liste (comportement par défaut de
        // ScalingLazyColumn) ; elle s'adapte aux écrans ronds et carrés.
        ScalingLazyColumn(state = state, modifier = Modifier.fillMaxSize()) {
            item { ListHeader { Text(stringResource(R.string.chats_title)) } }
            if (!reachable) item { UnreachableCard() }
            when {
                snapshot == null -> item { Hint(stringResource(R.string.syncing)) }
                snapshot.chats.isEmpty() -> item { Hint(stringResource(R.string.empty)) }
                else -> items(snapshot.chats, key = { it.key }) { chat ->
                    ChatRow(chat, snapshot.preview) { onOpen(chat.key) }
                }
            }
        }
    }
}

@Composable
private fun UnreachableCard() {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .background(PokouColors.danger.copy(alpha = 0.25f), RoundedCornerShape(16.dp))
            .padding(horizontal = 12.dp, vertical = 8.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        Text(
            stringResource(R.string.phone_unreachable),
            fontWeight = FontWeight.SemiBold,
            textAlign = TextAlign.Center,
        )
        Text(
            stringResource(R.string.phone_unreachable_hint),
            fontSize = 11.sp,
            color = PokouColors.textMuted,
            textAlign = TextAlign.Center,
        )
    }
}

@Composable
private fun Hint(text: String) {
    Text(
        text,
        modifier = Modifier.fillMaxWidth().padding(8.dp),
        textAlign = TextAlign.Center,
        color = PokouColors.textMuted,
        fontSize = 13.sp,
    )
}

@Composable
fun Avatar(initials: String, key: String, unread: Int) {
    val palette = listOf(
        Color(0xFFA4512A), Color(0xFF8E6C3A), Color(0xFF4F6D5B),
        Color(0xFF5B5F8C), Color(0xFF8C4F6B), Color(0xFF3F6E7A),
    )
    Box(contentAlignment = Alignment.Center) {
        Box(
            modifier = Modifier
                .size(32.dp)
                .background(palette[Math.floorMod(key.hashCode(), palette.size)], CircleShape),
            contentAlignment = Alignment.Center,
        ) {
            Text(initials, fontSize = 12.sp, fontWeight = FontWeight.Bold, color = Color.White)
        }
        if (unread > 0) {
            Box(
                modifier = Modifier
                    .align(Alignment.TopEnd)
                    .size(14.dp)
                    .background(PokouColors.accentLight, CircleShape),
                contentAlignment = Alignment.Center,
            ) {
                Text(if (unread > 9) "9+" else "$unread", fontSize = 8.sp, color = Color.Black)
            }
        }
    }
}

@Composable
private fun ChatRow(chat: Chat, preview: Boolean, onClick: () -> Unit) {
    val context = LocalContext.current
    val me = stringResource(R.string.me)
    val line = when {
        !preview || chat.preview == null -> null
        chat.lastFromMe -> stringResource(R.string.sender_line, me, chat.preview)
        chat.isGroup && chat.lastSender != null ->
            stringResource(R.string.sender_line, chat.lastSender, chat.preview)
        else -> chat.preview
    }
    Chip(
        modifier = Modifier.fillMaxWidth(),
        onClick = onClick,
        colors = ChipDefaults.secondaryChipColors(),
        icon = { Avatar(chat.initials, chat.key, chat.unread) },
        label = {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    chat.name,
                    modifier = Modifier.weight(1f),
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    fontWeight = if (chat.unread > 0) FontWeight.Bold else FontWeight.Normal,
                )
                chat.at?.let {
                    Spacer(Modifier.width(4.dp))
                    Text(shortTime(context, it), fontSize = 10.sp, color = PokouColors.textMuted)
                }
            }
        },
        secondaryLabel = line?.let {
            { Text(it, maxLines = 1, overflow = TextOverflow.Ellipsis, color = PokouColors.textMuted) }
        },
    )
}

/** L'heure pour aujourd'hui, sinon le jour. */
fun shortTime(context: Context, at: Long): String =
    if (DateUtils.isToday(at)) {
        DateUtils.formatDateTime(context, at, DateUtils.FORMAT_SHOW_TIME)
    } else {
        DateUtils.formatDateTime(context, at, DateUtils.FORMAT_SHOW_DATE or DateUtils.FORMAT_ABBREV_ALL)
    }

@Composable
fun ConversationScreen(
    title: String,
    preview: Boolean,
    messages: List<Message>?,
    reachable: Boolean,
    onReply: () -> Unit,
    onReact: (Message) -> Unit,
    onMarkRead: () -> Unit,
) {
    val state = rememberScalingLazyListState()
    LaunchedEffect(messages?.size) {
        // Le message le plus récent en vue, comme dans le téléphone.
        // (l'en-tête occupe l'indice 0, le dernier message l'indice size).
        if (!messages.isNullOrEmpty()) state.scrollToItem(messages.size)
    }
    ListScaffold(state) {
        ScalingLazyColumn(state = state, modifier = Modifier.fillMaxSize()) {
            item {
                ListHeader {
                    Text(title, maxLines = 1, overflow = TextOverflow.Ellipsis, fontWeight = FontWeight.SemiBold)
                }
            }
            if (!reachable) item { UnreachableCard() }
            when {
                !preview -> item { Hint(stringResource(R.string.preview_off)) }
                messages == null -> item { Hint(stringResource(R.string.loading_messages)) }
                else -> items(messages, key = { it.id }) { message ->
                    Bubble(message) { if (!message.fromMe) onReact(message) }
                }
            }
            item {
                Chip(
                    modifier = Modifier.fillMaxWidth().padding(top = 6.dp),
                    onClick = onReply,
                    label = { Text(stringResource(R.string.reply)) },
                    colors = ChipDefaults.primaryChipColors(),
                )
            }
            item {
                Chip(
                    modifier = Modifier.fillMaxWidth(),
                    onClick = onMarkRead,
                    label = { Text(stringResource(R.string.mark_read)) },
                    colors = ChipDefaults.secondaryChipColors(),
                )
            }
        }
    }
}

@Composable
private fun Bubble(message: Message, onClick: () -> Unit) {
    val context = LocalContext.current
    Column(
        modifier = Modifier.fillMaxWidth(),
        horizontalAlignment = if (message.fromMe) Alignment.End else Alignment.Start,
    ) {
        Column(
            modifier = Modifier
                .wrapContentWidth()
                .background(
                    if (message.fromMe) PokouColors.bubbleMine else PokouColors.bubbleTheirs,
                    RoundedCornerShape(14.dp),
                )
                .clickable(onClick = onClick)
                .padding(horizontal = 10.dp, vertical = 6.dp),
        ) {
            if (!message.fromMe) {
                Text(message.sender, fontSize = 10.sp, color = PokouColors.accentLight, maxLines = 1)
            }
            Text(message.text, fontSize = 13.sp)
            Text(
                shortTime(context, message.at),
                fontSize = 9.sp,
                color = PokouColors.textMuted,
                modifier = Modifier.align(Alignment.End),
            )
        }
    }
}

@Composable
fun ReplyScreen(replies: List<String>, onSend: (String) -> Unit, onEmoji: () -> Unit) {
    val state = rememberScalingLazyListState()
    val label = stringResource(R.string.reply)
    // La saisie du système : dictée, clavier, griffonnage selon la montre.
    val input = rememberLauncherForActivityResult(ActivityResultContracts.StartActivityForResult()) { result ->
        val text = result.data
            ?.let { RemoteInput.getResultsFromIntent(it) }
            ?.getCharSequence(REMOTE_INPUT_KEY)
            ?.toString()
            ?.trim()
        if (!text.isNullOrEmpty()) onSend(text)
    }
    ListScaffold(state) {
        ScalingLazyColumn(state = state, modifier = Modifier.fillMaxSize()) {
            item { ListHeader { Text(label) } }
            item {
                Chip(
                    modifier = Modifier.fillMaxWidth(),
                    onClick = {
                        val intent = RemoteInputIntentHelper.createActionRemoteInputIntent()
                        RemoteInputIntentHelper.putRemoteInputsExtra(
                            intent,
                            listOf(RemoteInput.Builder(REMOTE_INPUT_KEY).setLabel(label).build()),
                        )
                        input.launch(intent)
                    },
                    label = { Text("🎤  " + stringResource(R.string.dictate)) },
                    colors = ChipDefaults.primaryChipColors(),
                )
            }
            item {
                Chip(
                    modifier = Modifier.fillMaxWidth(),
                    onClick = onEmoji,
                    label = { Text("😀  " + stringResource(R.string.emoji)) },
                    colors = ChipDefaults.secondaryChipColors(),
                )
            }
            if (replies.isNotEmpty()) {
                item { ListHeader { Text(stringResource(R.string.quick_replies)) } }
                items(replies) { reply ->
                    Chip(
                        modifier = Modifier.fillMaxWidth(),
                        onClick = { onSend(reply) },
                        label = { Text(reply, maxLines = 2, overflow = TextOverflow.Ellipsis) },
                        colors = ChipDefaults.secondaryChipColors(),
                    )
                }
            }
        }
    }
}

@Composable
fun EmojiScreen(emojis: List<String>, onPick: (String) -> Unit) {
    val state = rememberScalingLazyListState()
    ListScaffold(state) {
        ScalingLazyColumn(state = state, modifier = Modifier.fillMaxSize()) {
            items(emojis.chunked(3)) { row ->
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    for (emoji in row) {
                        Button(
                            onClick = { onPick(emoji) },
                            colors = ButtonDefaults.secondaryButtonColors(),
                        ) { Text(emoji, fontSize = 22.sp) }
                    }
                }
            }
        }
    }
}

@Composable
fun CallScreen(call: Call, onAnswer: () -> Unit, onDecline: () -> Unit) {
    Scaffold(timeText = { TimeText() }) {
        Column(
            modifier = Modifier.fillMaxSize().padding(horizontal = 14.dp),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            Text(
                stringResource(if (call.isVideo) R.string.incoming_video_call else R.string.incoming_call),
                fontSize = 12.sp,
                color = PokouColors.textMuted,
            )
            Text(
                call.groupName ?: call.callerName,
                fontSize = 18.sp,
                fontWeight = FontWeight.Bold,
                textAlign = TextAlign.Center,
                maxLines = 2,
                overflow = TextOverflow.Ellipsis,
            )
            if (call.groupName != null) {
                Text(call.callerName, fontSize = 12.sp, color = PokouColors.textMuted, maxLines = 1)
            }
            Spacer(Modifier.height(10.dp))
            Chip(
                modifier = Modifier.fillMaxWidth(),
                onClick = onAnswer,
                label = { Text(stringResource(R.string.answer_on_phone), maxLines = 2) },
                colors = ChipDefaults.chipColors(backgroundColor = PokouColors.success, contentColor = Color.White),
            )
            Spacer(Modifier.height(6.dp))
            Chip(
                modifier = Modifier.fillMaxWidth(),
                onClick = onDecline,
                label = { Text(stringResource(R.string.decline)) },
                colors = ChipDefaults.chipColors(backgroundColor = PokouColors.danger, contentColor = Color.White),
            )
        }
    }
}
