import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';

import '../../../core/platform/secure_screen.dart';

import '../../../l10n/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/status_content.dart';
import '../data/status_model.dart';
import 'status_audio_player.dart';
import 'status_effects_view.dart';
import 'status_controller.dart';
import 'status_time.dart';
import 'status_viewers_sheet.dart';
import '../../messaging/presentation/messaging_controller.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../messaging/presentation/status_reply.dart';
import '../../messaging/presentation/report_sheet.dart';
import '../../contacts/data/conversations_repository.dart' show ReportedMessage;
import '../../../core/widgets/media_image.dart';
import '../../../core/widgets/status_halo.dart';
import '../data/status_text_style.dart';
import '../../../core/widgets/pokou_context_menu.dart';

/// Durée d'un statut texte ou photo.
const _kStoryDuration = Duration(seconds: 6);

/// Une vidéo défile pendant SA durée, plafonnée à ce que la publication
/// accepte. Elle était coupée à 6 s : une vidéo de 30 s ne montrait que son
/// début, et la barre de progression annonçait la fin d'un contenu qui
/// n'était pas fini.
const _kMaxVideoDuration = Duration(seconds: 60);

/// Visionneuse plein écran d'un auteur — défilement automatique entre ses
/// statuts, façon WhatsApp/Instagram stories. Marque chaque statut comme vu
/// dès qu'il s'affiche (sauf les siens, voir POST /status/{id}/view côté API).
class StoryViewerScreen extends ConsumerStatefulWidget {
  const StoryViewerScreen({
    super.key,
    required this.item,
    this.initialIndex = 0,
  });

  final StatusFeedItem item;
  final int initialIndex;

  @override
  ConsumerState<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends ConsumerState<StoryViewerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  int _index = 0;
  bool _deleting = false;
  final _reply = TextEditingController();
  final _replyFocus = FocusNode();
  bool _sendingReply = false;

  /// Le cœur posé sur le statut d'un autre — optimiste, puis confirmé par
  /// le serveur (`/status/{id}/like`).
  final Set<String> _liked = {};

  /// Son coupé pour la musique des statuts — gardé d'un statut à l'autre
  /// pendant la visionneuse, comme sur les autres applications.
  bool _muted = false;

  @override
  void initState() {
    super.initState();
    // Pas de capture d'écran d'un statut pendant qu'on le regarde
    // (FLAG_SECURE sur Android, le canal de la vue unique).
    unawaited(SecureScreen.acquire());
    // Android bloque la capture : on le dit, une fois, au lieu de laisser
    // croire à un bogue quand l'image sort noire.
    if (Platform.isAndroid) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final l = L.of(context);
        // Statuts · 9 : une carte sombre, titre et explication.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xE6161210),
            duration: const Duration(seconds: 5),
            content: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lock_outline, color: Colors.white, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l.captureBlockedTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l.captureBlockedNote,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      });
    }
    _index = widget.item.statuses.isEmpty
        ? 0
        : widget.initialIndex.clamp(0, widget.item.statuses.length - 1);
    _controller = AnimationController(vsync: this, duration: _kStoryDuration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _next();
      });
    _startCurrent();
  }

  @override
  void dispose() {
    unawaited(SecureScreen.release());
    _controller.dispose();
    _reply.dispose();
    _replyFocus.dispose();
    super.dispose();
  }

  /// La légende citée : le texte du statut, ou son type.
  String _replyCaption(L l) {
    final status = widget.item.statuses[_index];
    final text = status.textContent?.trim() ?? '';
    if (text.isNotEmpty) return text;
    return switch (status.contentType) {
      'IMAGE' => l.mediaPhoto,
      'VIDEO' => l.mediaVideo,
      _ => l.mediaMessage,
    };
  }

  /// STA-2 / STA-7 (MSG-15) : la réponse part EN PRIVÉ, dans la discussion
  /// à deux avec l'auteur — chiffrée comme tout message direct.
  Future<void> _sendReply() async {
    final text = _reply.text.trim();
    if (text.isEmpty || _sendingReply) return;
    final l = L.of(context);
    setState(() => _sendingReply = true);
    try {
      await _sendToAuthor(text, l);
      if (!mounted) return;
      _reply.clear();
      _replyFocus.unfocus();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.statusReplySent)));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.convAttachmentFailed)));
      }
    } finally {
      if (mounted) {
        setState(() => _sendingReply = false);
        _controller.forward();
      }
    }
  }

  void _startCurrent() {
    final current = widget.item.statuses[_index];
    _controller.duration = _kStoryDuration;
    // Une photo en musique dure le temps de son extrait (30 s au plus).
    if (current.audio != null && !current.contentUnavailable) {
      final clip = current.audioDuration;
      _controller.duration = clip < _kStoryDuration
          ? _kStoryDuration
          : (clip > StatusAudioClip.maxDuration
                ? StatusAudioClip.maxDuration
                : clip);
    }
    // Une vidéo attend d'être chargée pour connaître sa durée : la barre
    // partirait sinon sur 6 s, puis sauterait au statut suivant.
    if (current.contentType == 'VIDEO' && current.media != null) {
      _controller.stop();
      _controller.value = 0;
    } else {
      _controller.forward(from: 0);
    }
    if (!current.viewedByMe) {
      ref.read(statusRepositoryProvider).markViewed(current.id);
    }
  }

  void _onVideoReady(String statusId, Duration? duration) {
    if (!mounted || widget.item.statuses[_index].id != statusId) return;
    var length = duration ?? _kStoryDuration;
    if (length <= Duration.zero) length = _kStoryDuration;
    if (length > _kMaxVideoDuration) length = _kMaxVideoDuration;
    _controller.duration = length;
    _controller.forward(from: 0);
  }

  Future<void> _deleteCurrent() async {
    final l = L.of(context);
    final status = widget.item.statuses[_index];
    _controller.stop();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.statusDeleteTitle),
        content: Text(l.statusDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.semanticError,
            ),
            child: Text(l.actionDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      if (mounted) _controller.forward();
      return;
    }
    setState(() => _deleting = true);
    try {
      await ref.read(statusRepositoryProvider).delete(status.id);
      ref.invalidate(statusFeedProvider);
      if (mounted) Navigator.of(context).maybePop();
    } catch (_) {
      if (mounted) {
        setState(() => _deleting = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.statusDeleteFailed)));
        _controller.forward();
      }
    }
  }

  void _next() {
    if (_index < widget.item.statuses.length - 1) {
      setState(() => _index++);
      _startCurrent();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _previous() {
    if (_index > 0) {
      setState(() => _index--);
      _startCurrent();
    } else {
      _controller.forward(from: 0);
    }
  }

  bool get _liking {
    final status = widget.item.statuses[_index];
    return _liked.contains(status.id) || status.likedByMe;
  }

  /// Envoie à l'auteur du statut un message qui le cite — une réponse, ou
  /// le cœur — et le range dans NOTRE conversation avec lui.
  ///
  /// Le message part chiffré : le serveur ne peut pas en rendre le texte à
  /// son expéditeur. Sans ce rangement local, la réponse arrivait bien chez
  /// l'auteur, mais l'échange paraissait vide de notre côté.
  Future<void> _sendToAuthor(String text, L l) async {
    final currentStatus = widget.item.statuses[_index];
    final saved = await ref
        .read(messagingRepositoryProvider)
        .send(
          recipientId: widget.item.userId,
          // La citation du statut voyage DANS le message chiffré (voir
          // messaging/presentation/status_reply.dart) : la discussion
          // l'affiche en carte « {Nom} · Statut ».
          content: encodeStatusReply(
            caption: _replyCaption(l),
            text: text,
            statusId: currentStatus.id,
          ),
        );
    final store = ref.read(pokouMessageStoreProvider);
    await store.saveDirect([saved]);
    // Une conversation ouverte avec l'auteur l'affiche aussitôt.
    store.announceRecovered(group: false, message: saved.toJson());
    ref.invalidate(discussionsProvider);
  }

  Future<void> _toggleLike() async {
    final status = widget.item.statuses[_index];
    final next = !_liking;
    setState(() {
      if (next) {
        _liked.add(status.id);
      } else {
        _liked.remove(status.id);
      }
    });
    final l = L.of(context);
    try {
      await ref.read(statusRepositoryProvider).like(status.id, liked: next);
      // Le cœur apparaît aussi dans la conversation avec l'auteur, comme
      // une réaction au statut (WhatsApp) — seulement quand on l'ajoute.
      if (next) {
        try {
          await _sendToAuthor('❤️', l);
        } catch (_) {
          // Le cœur est posé ; seul le message n'a pas pu partir.
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          if (next) {
            _liked.remove(status.id);
          } else {
            _liked.add(status.id);
          }
        });
      }
    }
  }

  /// Signaler l'auteur du statut : la MÊME feuille que partout ailleurs
  /// (motifs, « Bloquer aussi », case de consentement décochée pour joindre
  /// les messages de la discussion à deux).
  Future<void> _report() async {
    _controller.stop();
    final myUserId = ref.read(authControllerProvider).user?.id;
    final recent = myUserId == null
        ? const <ReportedMessage>[]
        : await recentDirectForReport(
            ref,
            myUserId: myUserId,
            contactUserId: widget.item.userId,
            contactName: widget.item.displayName,
          );
    if (!mounted) return;
    await showReportSheet(
      context,
      ref,
      title: L.of(context).reportTitle(widget.item.displayName),
      contactUserId: widget.item.userId,
      recentMessages: recent,
    );
    if (mounted) _controller.forward();
  }

  /// La légende d'un statut photo, vidéo ou GIF — `null` sinon. Dessinée
  /// par l'écran, et non par le média : c'est ce qui la place au-dessus des
  /// commandes du bas (et l'affiche enfin sous une vidéo).
  String? _captionOf(PokouStatus status) {
    if (status.contentType == 'TEXT' || status.contentUnavailable) return null;
    final text = status.textContent?.trim() ?? '';
    return text.isEmpty ? null : text;
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.item.statuses[_index];
    final mine =
        widget.item.userId == ref.watch(authControllerProvider).user?.id;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: _StoryContent(
                // Une clé par statut : sans elle, deux vidéos à la suite
                // partageaient le même lecteur, et la seconde montrait la
                // première.
                key: ValueKey(status.id),
                status: status,
                authorName: widget.item.displayName,
                onVideoReady: (duration) => _onVideoReady(status.id, duration),
              ),
            ),
            // La musique d'un statut photo : lue pendant qu'il s'affiche,
            // coupée par le bouton haut-parleur.
            if (status.audio != null && !status.contentUnavailable)
              StatusAudioPlayer(
                key: ValueKey('audio-${status.id}'),
                media: status.audio!,
                start: status.audioStart,
                duration: status.audioDuration,
                muted: _muted,
              ),
            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _previous,
                      behavior: HitTestBehavior.translucent,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: GestureDetector(
                      onTap: _next,
                      behavior: HitTestBehavior.translucent,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              right: 8,
              child: Row(
                children: [
                  for (var i = 0; i < widget.item.statuses.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: AnimatedBuilder(
                          animation: _controller,
                          builder: (context, _) => ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: i < _index
                                  ? 1
                                  : (i == _index ? _controller.value : 0),
                              backgroundColor: Colors.white24,
                              color: Colors.white,
                              minHeight: 3,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Le bas de l'écran, EMPILÉ et non superposé : la légende
            // au-dessus de « Vu par » / Booster (mes statuts) ou de la barre
            // de réponse et de « Ta réponse arrive en privé » (ceux des
            // autres). Positionnés chacun à une hauteur fixe, ils se
            // chevauchaient dès que la légende dépassait une ligne.
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: DecoratedBox(
                // Voile dégradé : la légende reste lisible sur une photo
                // claire.
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00000000), Color(0xB3000000)],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 28, 12, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_captionOf(status) case final caption?)
                        _StoryCaption(text: caption, style: status.textStyle),
                      if (mine)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Center(
                            child: InkWell(
                              onTap: () {
                                // La progression continue pendant la feuille : on la
                                // met en pause, sinon le statut défile derrière elle.
                                _controller.stop();
                                final navigator = Navigator.of(context);
                                StatusViewersSheet.show(
                                  context,
                                  status: status,
                                ).then((deleted) {
                                  if (deleted == true && mounted) {
                                    ref.invalidate(statusFeedProvider);
                                    navigator.maybePop();
                                    return;
                                  }
                                  if (mounted) _controller.forward();
                                });
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.visibility_outlined,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      L
                                          .of(context)
                                          .statusSeenBy(status.viewCount),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    contextMenuBuilder: pokouContextMenuBuilder,
                                    controller: _reply,
                                    focusNode: _replyFocus,
                                    onTap: _controller.stop,
                                    onSubmitted: (_) => _sendReply(),
                                    textInputAction: TextInputAction.send,
                                    style: const TextStyle(color: Colors.white),
                                    decoration: InputDecoration(
                                      hintText: L
                                          .of(context)
                                          .statusReplyHint(
                                            widget.item.displayName,
                                          ),
                                      hintStyle: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                      filled: true,
                                      fillColor: Colors.black54,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(24),
                                        borderSide: BorderSide.none,
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 10,
                                          ),
                                    ),
                                  ),
                                ),
                                // Le cœur fait un commentaire rapide sans écrire ;
                                // dès qu'on tape, c'est l'envoi qui prend sa place.
                                AnimatedBuilder(
                                  animation: _reply,
                                  builder: (context, _) =>
                                      _reply.text.trim().isEmpty
                                      ? IconButton(
                                          tooltip: L
                                              .of(context)
                                              .statusLikeAction,
                                          onPressed: _toggleLike,
                                          icon: Icon(
                                            _liking
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: _liking
                                                ? AppColors.semanticError
                                                : Colors.white,
                                          ),
                                        )
                                      : IconButton(
                                          tooltip: L.of(context).actionSend,
                                          onPressed: _sendingReply
                                              ? null
                                              : _sendReply,
                                          icon: const Icon(
                                            Icons.send,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              L.of(context).statusReplyPrivate,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 20,
              left: 4,
              right: 4,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                  ),
                  StatusHalo(
                    size: 42,
                    thickness: 3,
                    gap: 2,
                    onDark: true,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.accentPrimaryLight,
                      child: Text(
                        widget.item.displayName.isNotEmpty
                            ? widget.item.displayName[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                widget.item.displayName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (widget.item.isVerified) ...[
                              const SizedBox(width: 4),
                              const VerifiedBadge(size: 13),
                            ],
                          ],
                        ),
                        Text(
                          statusAgo(L.of(context), status.createdAt),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (status.audio != null && !status.contentUnavailable)
                    IconButton(
                      icon: Icon(
                        _muted ? Icons.volume_off : Icons.volume_up,
                        color: Colors.white,
                      ),
                      onPressed: () => setState(() => _muted = !_muted),
                      tooltip: _muted
                          ? L.of(context).statusAudioUnmute
                          : L.of(context).statusAudioMute,
                    ),
                  if (widget.item.userId ==
                      ref.watch(authControllerProvider).user?.id)
                    IconButton(
                      icon: _deleting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.delete_outline,
                              color: Colors.white,
                            ),
                      onPressed: _deleting ? null : _deleteCurrent,
                      tooltip: L.of(context).statusDeleteTitle,
                    ),
                  // Menu ⋮ : signaler — pas sur MON statut, se signaler
                  // soi-même n'a pas de sens (même règle que report_conversation).
                  if (widget.item.userId !=
                      ref.watch(authControllerProvider).user?.id)
                    PopupMenuButton<void>(
                      icon: const Icon(Icons.more_vert, color: Colors.white),
                      onSelected: (_) {},
                      itemBuilder: (context) => [
                        PopupMenuItem<void>(
                          onTap: _report,
                          child: Row(
                            children: [
                              const Icon(Icons.flag_outlined, size: 18),
                              const SizedBox(width: 10),
                              Text(L.of(context).helpReport),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Un statut qui ne s'ouvre pas sur ce téléphone, dit en clair sur le fond
/// noir de la visionneuse : en attente que l'auteur le ré-enveloppe (publié
/// avant notre changement de téléphone), ou plus disponible du tout. Le
/// cadenas seul ne disait rien.
class StatusLockedNotice extends StatelessWidget {
  const StatusLockedNotice({
    super.key,
    required this.pending,
    required this.authorName,
  });

  final bool pending;
  final String authorName;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final name = authorName.trim().isEmpty
        ? l.statusViewerFallback
        : authorName.trim();
    return ColoredBox(
      color: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                pending ? Icons.phonelink_lock_outlined : Icons.lock_outline,
                color: Colors.white70,
                size: 42,
              ),
              const SizedBox(height: 16),
              Text(
                pending
                    ? l.statusRewrapPending(name)
                    : l.statusRewrapUnavailable,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoryContent extends ConsumerWidget {
  const _StoryContent({
    super.key,
    required this.status,
    required this.authorName,
    required this.onVideoReady,
  });

  final PokouStatus status;
  final String authorName;

  /// La durée réelle de la vidéo, ou `null` si elle n'a pas pu être lue.
  final ValueChanged<Duration?> onVideoReady;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (status.contentUnavailable) {
      return StatusLockedNotice(
        pending: status.rewrapPending,
        authorName: authorName,
      );
    }
    if (status.contentType == 'TEXT') {
      final text = status.textContent ?? '';
      return StatusTextCanvas(
        style: status.textStyle,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 96, 28, 120),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: status.textStyle.textStyle(text),
            ),
          ),
        ),
      );
    }

    final media = status.media;
    if (media == null) return const ColoredBox(color: Colors.black);

    if (status.contentType == 'VIDEO') {
      return StatusMediaTint(
        backgroundIndex: status.textStyle.background,
        child: _StoryVideo(
          media: media,
          effects: status.effects,
          onReady: onVideoReady,
        ),
      );
    }

    // Photo ou GIF (animé tel quel : le fichier n'a pas été réencodé). Le
    // filtre et le texte d'une photo sont incrustés dans l'image ; ceux d'un
    // GIF arrivent en effets d'affichage.
    return ColoredBox(
      color: Colors.black,
      child: StatusEffectsFrame(
        effects: status.effects,
        // Plein écran : pas de `decodeWidth`, la définition est le sujet.
        child: StatusMediaTint(
          backgroundIndex: status.textStyle.background,
          child: MediaImage.meta(
            media,
            fit: BoxFit.contain,
            placeholder: const ColoredBox(
              color: Colors.black,
              child: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// La légende d'un statut média, au-dessus des commandes du bas.
class _StoryCaption extends StatelessWidget {
  const _StoryCaption({required this.text, required this.style});

  final String text;
  final StatusTextStyle style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: ConstrainedBox(
        // Une longue légende défile plutôt que de couvrir tout le statut.
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.3,
        ),
        child: SingleChildScrollView(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: style
                .textStyle(text)
                .copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.3,
                  shadows: const [Shadow(color: Colors.black87, blurRadius: 6)],
                ),
          ),
        ),
      ),
    );
  }
}

class _StoryVideo extends ConsumerStatefulWidget {
  const _StoryVideo({required this.media, required this.onReady, this.effects});

  final MediaMeta media;

  /// Filtre et texte : une vidéo n'est pas réencodée, ils s'appliquent ici.
  final StatusEffects? effects;
  final ValueChanged<Duration?> onReady;

  @override
  ConsumerState<_StoryVideo> createState() => _StoryVideoState();
}

class _StoryVideoState extends ConsumerState<_StoryVideo> {
  VideoPlayerController? _controller;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final VideoPlayerController controller;
    try {
      final file = await ref
          .read(mediaRepositoryProvider)
          .resolveLocalFile(
            widget.media.id,
            extension: mediaExtension(widget.media),
          );
      controller = VideoPlayerController.file(file);
      await controller.initialize();
    } catch (_) {
      // Illisible ou réseau coupé : on défile quand même, sur la durée
      // d'un statut ordinaire, plutôt que de rester bloqué sur l'attente.
      if (mounted) {
        setState(() => _failed = true);
        widget.onReady(null);
      }
      return;
    }
    if (!mounted) {
      controller.dispose();
      return;
    }
    setState(() => _controller = controller);
    controller.play();
    widget.onReady(controller.value.duration);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (_failed) {
      return ColoredBox(
        color: Colors.black,
        child: Center(
          child: Text(
            L.of(context).mediaVideoUnavailable,
            style: const TextStyle(color: Colors.white70),
          ),
        ),
      );
    }
    if (controller == null || !controller.value.isInitialized) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }
    return ColoredBox(
      color: Colors.black,
      child: StatusEffectsFrame(
        effects: widget.effects,
        aspectRatio: controller.value.aspectRatio,
        child: AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: VideoPlayer(controller),
        ),
      ),
    );
  }
}
