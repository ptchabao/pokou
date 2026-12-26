package com.pokou.pokou.wear

import org.json.JSONArray
import org.json.JSONObject

/**
 * L'instantané que le téléphone envoie (mobile/lib/core/watch/watch_protocol.dart).
 * Déjà déchiffré et borné par le téléphone : la montre n'a aucune clé.
 */
data class Snapshot(
    val at: Long,
    val preview: Boolean,
    val replies: List<String>,
    val chats: List<Chat>,
    val threads: Map<String, List<Message>>,
    val call: Call?,
) {
    companion object {
        const val VERSION = 1

        /** `null` pour un document illisible ou d'une autre version. */
        fun parse(raw: String): Snapshot? = runCatching {
            val json = JSONObject(raw)
            if (json.optInt("v") != VERSION) return null
            val threadsJson = json.optJSONObject("threads") ?: JSONObject()
            Snapshot(
                at = json.optLong("at"),
                preview = json.optBoolean("preview", true),
                replies = json.optJSONArray("replies").strings(),
                chats = json.optJSONArray("chats").objects().map(Chat::from),
                threads = threadsJson.keys().asSequence().associateWith { key ->
                    threadsJson.optJSONArray(key).objects().map(Message::from)
                },
                call = json.optJSONObject("call")?.let(Call::from),
            )
        }.getOrNull()
    }
}

data class Chat(
    val key: String,
    val name: String,
    val initials: String,
    val isGroup: Boolean,
    val preview: String?,
    val lastSender: String?,
    val lastFromMe: Boolean,
    val at: Long?,
    val unread: Int,
    val muted: Boolean,
) {
    companion object {
        fun from(json: JSONObject) = Chat(
            key = json.optString("k"),
            name = json.optString("n"),
            initials = json.optString("i", "?"),
            isGroup = json.optBoolean("g"),
            preview = json.optStringOrNull("t"),
            lastSender = json.optStringOrNull("s"),
            lastFromMe = json.optBoolean("me"),
            at = if (json.has("ts")) json.optLong("ts") else null,
            unread = json.optInt("u"),
            muted = json.optBoolean("m"),
        )
    }
}

data class Message(
    val id: String,
    val fromMe: Boolean,
    val sender: String,
    val text: String,
    val at: Long,
) {
    companion object {
        fun from(json: JSONObject) = Message(
            id = json.optString("id"),
            fromMe = json.optBoolean("me"),
            sender = json.optString("s"),
            text = json.optString("t"),
            at = json.optLong("ts"),
        )
    }
}

data class Call(val id: String, val callerName: String, val isVideo: Boolean, val groupName: String?) {
    companion object {
        fun from(json: JSONObject) = Call(
            id = json.optString("id"),
            callerName = json.optString("n"),
            isVideo = json.optBoolean("video"),
            groupName = json.optStringOrNull("gn"),
        )
    }
}

/** Les actions envoyées au téléphone — voir WatchAction côté Dart. */
object Actions {
    fun hello() = JSONObject().put("a", "hello")
    fun open(key: String) = JSONObject().put("a", "open").put("k", key)
    fun close(key: String) = JSONObject().put("a", "close").put("k", key)
    fun reply(key: String, text: String) = JSONObject().put("a", "reply").put("k", key).put("t", text)
    fun react(key: String, messageId: String, emoji: String) =
        JSONObject().put("a", "react").put("k", key).put("m", messageId).put("e", emoji)
    fun read(key: String, lastMessageId: String?) =
        JSONObject().put("a", "read").put("k", key).apply { lastMessageId?.let { put("m", it) } }
    fun answerCall(id: String) = JSONObject().put("a", "call_answer").put("c", id)
    fun declineCall(id: String) = JSONObject().put("a", "call_decline").put("c", id)
}

private fun JSONArray?.objects(): List<JSONObject> =
    if (this == null) emptyList() else (0 until length()).mapNotNull { optJSONObject(it) }

private fun JSONArray?.strings(): List<String> =
    if (this == null) emptyList() else (0 until length()).mapNotNull { optString(it).ifEmpty { null } }

private fun JSONObject.optStringOrNull(key: String): String? =
    if (has(key) && !isNull(key)) optString(key) else null
