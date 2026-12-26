import 'dart:async';

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../../core/settings/app_settings.dart';
import '../../../core/calls/native_call_bridge.dart';
import '../../../core/layout/wide_page_frame.dart';
import '../../../core/layout/window_class.dart';
import '../../../core/providers.dart';
import '../../../core/media/media_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/contact_avatar.dart';
import '../../../core/widgets/pokou_back_button.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../contacts/presentation/contacts_controller.dart';
import '../../messaging/presentation/conversation_screen.dart';
import '../data/call_repository.dart';
import 'call_controller.dart';
import 'call_reaction_picker.dart';
import 'call_session.dart';
import 'ringtone_player.dart';
import '../../../core/widgets/verified_badge.dart';
import '../../contacts/presentation/discussions_controller.dart';
import '../../../core/widgets/pokou_sheet.dart';

/// Écran d'appel — audio/vidéo 1:1 ou de groupe selon le nombre de
/// participants réellement connectés au salon LiveKit. `startWithVideo`
/// distingue un appel vocal (caméra désactivée à l'entrée, activable) d'un
/// appel vidéo. `otherParticipantIds` sert uniquement à notifier
/// explicitement chaque autre participant au raccroché (voir _hangUp) —
/// LiveKit ne fait que la voix/vidéo, la fin d'appel est signalée par
/// /calls/signal comme accept/decline, pour que le journal d'appels
/// (CallLog côté API) sache que l'appel est terminé.
///
/// `groupId` est renseigné pour un appel lancé depuis une conversation de
/// groupe : les membres du groupe deviennent alors invitables sans passer par
/// le carnet d'adresses (même règle que côté API, voir calls.py::invite).

class CallScreen extends ConsumerStatefulWidget {
  /// Les écrans d'appel ouverts — pour les retirer proprement quand un
  /// nouvel appel remplace l'appel en cours (double appel).
  static final Set<Route<dynamic>> openRoutes = {};

  const CallScreen({
    super.key,
    required this.livekitUrl,
    required this.token,
    required this.room,
    required this.otherParticipantIds,
    this.startWithVideo = true,
    this.groupId,
    this.groupMembers = const [],
    this.joiningExistingCall = false,
    this.pendingJoin,
    this.title,
    @visibleForTesting this.ringtonePlayer,
  });

  /// Le nom affiché en tête — celui du groupe pour un appel de groupe. Pour
  /// un appel à deux, le nom du correspondant connecté l'emporte.
  final String? title;

  /// Voir CallSession.pendingJoin : l'écran s'ouvre dès qu'on décroche.
  final Future<CallToken>? pendingJoin;

  final String livekitUrl;
  final String token;
  final String room;
  final List<int> otherParticipantIds;
  final bool startWithVideo;
  final int? groupId;

  /// Membres du groupe (id → nom), pour proposer d'ajouter quelqu'un du
  /// groupe qui n'est pas (ou plus) dans l'appel.
  final List<({int userId, String displayName})> groupMembers;

  /// Vrai quand cet écran sert à REJOINDRE un appel déjà engagé — une
  /// invitation qu'on vient d'accepter (voir IncomingCallScreen._accept, le
  /// correspondant est déjà connecté au salon), ou un appel de groupe déjà en
  /// cours renvoyé par le serveur au lieu d'un nouveau (voir
  /// CallToken.joinedExisting côté call_repository.dart) — plutôt qu'à en
  /// lancer un nouveau. Dans ce cas, jouer un ringback n'aurait aucun sens
  /// (l'appel est déjà décroché/en cours), donc on ne le joue jamais. Cet
  /// écran étant aussi utilisé pour rejoindre un appel de groupe déjà actif
  /// depuis un point d'entrée qu'on ne maîtrise pas ici (GroupConversationScreen,
  /// PushService en notification), l'état initial des participants distants
  /// du salon LiveKit (voir _connect) sert de filet de sécurité quand ce
  /// paramètre n'a pas pu être renseigné à `true`.
  final bool joiningExistingCall;

  /// Injectable pour les tests (faux lecteur, sans son réel) — `null` en
  /// production, où l'écran crée son propre RingtonePlayer.
  final RingtonePlayer? ringtonePlayer;

  @override
  ConsumerState<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends ConsumerState<CallScreen> {
  /// La session de cet appel — qui survit à cet écran (voir CallSession).
  late final CallSession _s;

  /// La route de CET écran. Fermer à la fin de l'appel retire celle-ci, et
  /// non « celle du dessus » : pendant un basculement d'appel, le dessus
  /// est l'écran du NOUVEL appel, et le fermer figeait l'application.
  Route<dynamic>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null && _route == null) {
      _route = route;
      CallScreen.openRoutes.add(route);
    }
  }

  StreamSubscription<CallNotice>? _noticeSubscription;
  StreamSubscription<CallReaction>? _reactionSubscription;
  Timer? _reactionTimer;

  /// Fait avancer la durée affichée en tête, une fois par seconde.
  Timer? _clock;
  CallReaction? _visibleReaction;
  bool _closing = false;

  @override
  void initState() {
    super.initState();
    final existing = activeCall.value;
    if (existing != null &&
        !existing.ended &&
        existing.roomName == widget.room) {
      // On REVIENT à l'appel (bandeau, ou même salon rouvert) : on s'y
      // rattache au lieu d'en ouvrir un second.
      _s = existing;
    } else {
      // Un nouvel appel remplace l'ancien : on ne parle pas dans deux salons
      // à la fois.
      if (existing != null && !existing.ended) unawaited(existing.hangUp());
      _s = CallSession(
        livekitUrl: widget.livekitUrl,
        token: widget.token,
        roomName: widget.room,
        otherParticipantIds: widget.otherParticipantIds,
        startWithVideo: widget.startWithVideo,
        groupId: widget.groupId,
        groupMembers: widget.groupMembers,
        joiningExistingCall: widget.joiningExistingCall,
        pendingJoin: widget.pendingJoin,
        repository: ref.read(callRepositoryProvider),
        ws: ref.read(wsClientProvider),
        ringtonePlayer: widget.ringtonePlayer,
        nativeBridge: ref.read(nativeCallBridgeProvider),
      );
      _s.callDataSaver = ref.read(appSettingsProvider).callDataSaver;
      activeCall.value = _s;
      _s.start();
    }
    _s.attachScreen();
    _s.addListener(_onSessionChanged);
    _noticeSubscription = _s.notices.listen(_onNotice);
    _reactionSubscription = _s.reactions.listen(_showReaction);
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _s.connectedAt != null) setState(() {});
    });
  }

  void _onSessionChanged() {
    if (!mounted) return;
    if (_s.ended) {
      if (!_closing) {
        _closing = true;
        final route = _route;
        if (route != null && route.isActive) {
          Navigator.of(context).removeRoute(route);
        }
      }
      return;
    }
    setState(() {});
  }

  void _onNotice(CallNotice notice) {
    if (!mounted) return;
    final l = L.of(context);
    final text = switch (notice) {
      CallNotice.noAnswer => l.callNoAnswer,
      CallNotice.flipFailed => l.callFlipCameraFailed,
      CallNotice.inviteFailed => l.callAddFailed,
      CallNotice.reactionFailed => l.callReactionFailed,
    };
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _toggleMic() => _s.toggleMic();
  Future<void> _toggleCamera() => _s.toggleCamera();
  Future<void> _toggleSpeaker() => _s.toggleSpeaker();
  Future<void> _flipCamera() => _s.flipCamera();

  /// Ouvre le sélecteur ; le choix part aux autres participants et
  /// s'affiche ici aussi (la session le renvoie sur son propre flux).
  Future<void> _pickReaction() async {
    final picked = await showCallReactionPicker(context);
    if (picked == null || !mounted) return;
    await _s.sendReaction(picked.emoji, pokoumojiId: picked.pokoumojiId);
  }

  void _showReaction(CallReaction reaction) {
    if (!mounted) return;
    setState(() => _visibleReaction = reaction);
    _reactionTimer?.cancel();
    _reactionTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _visibleReaction = null);
    });
  }

  Future<void> _openParticipantConversation(
    Participant participant,
    String displayName,
  ) async {
    final participantId = int.tryParse(participant.identity);
    final myUserId = ref.read(authControllerProvider).user?.id;
    if (participantId == null ||
        myUserId == null ||
        participantId == myUserId) {
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConversationScreen(
          myUserId: myUserId,
          contactUserId: participantId,
          contactName: displayName,
        ),
      ),
    );
  }

  Future<void> _confirmHangUp() async {
    final shouldHangUp = await confirmCallHangUp(context);
    if (shouldHangUp == true && mounted) await _s.hangUp();
  }

  /// Ajoute quelqu'un à l'appel EN COURS : le salon ne change pas, personne
  /// ne se reconnecte, l'invité reçoit un `call:invite` sur le salon existant.
  /// Un appel à deux devient un appel de groupe (comportement WhatsApp).
  Future<void> _addParticipants() async {
    final candidates = await _inviteCandidates();
    if (!mounted) return;
    if (candidates.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(L.of(context).callNobodyToAdd)));
      return;
    }

    final picked = <int>{};
    final confirmed = await showPokouSheet<bool>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: StatefulBuilder(
          builder: (context, setSheetState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    L.of(context).callAddToCall,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final candidate in candidates)
                      CheckboxListTile(
                        value: picked.contains(candidate.userId),
                        title: Text(candidate.displayName),
                        onChanged: (checked) => setSheetState(() {
                          checked == true
                              ? picked.add(candidate.userId)
                              : picked.remove(candidate.userId);
                        }),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: picked.isEmpty
                        ? null
                        : () => Navigator.pop(sheetContext, true),
                    child: Text(L.of(context).callAdd),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true || picked.isEmpty || !mounted) return;

    await _s.invite(picked.toList());
  }

  /// Membres du groupe d'abord (joignables sans être dans le carnet), sinon
  /// les contacts Pokou — dans les deux cas, moins ceux déjà dans l'appel.
  Future<List<({int userId, String displayName})>> _inviteCandidates() async {
    if (widget.groupId != null) {
      return widget.groupMembers
          .where((member) => _s.canInvite(member.userId))
          .toList();
    }
    try {
      final contacts = await ref.read(contactsProvider.future);
      return contacts
          .where(
            (contact) =>
                contact.isRegistered &&
                contact.contactUserId != null &&
                _s.canInvite(contact.contactUserId!),
          )
          .map(
            (contact) => (
              userId: contact.contactUserId!,
              displayName: contact.displayName,
            ),
          )
          .toList();
    } catch (_) {
      return const [];
    }
  }

  @override
  void dispose() {
    if (_route != null) CallScreen.openRoutes.remove(_route);
    // Fermer l'écran ne coupe PLUS l'appel : on le quitte pour lire un
    // message, le bandeau « Appel en cours » ramène ici. Seul le raccroché
    // (ou celui de l'autre) termine la session.
    _noticeSubscription?.cancel();
    _reactionSubscription?.cancel();
    _reactionTimer?.cancel();
    _clock?.cancel();
    _s.removeListener(_onSessionChanged);
    _s.detachScreen();
    super.dispose();
  }

  /// Plein cadre, même sur un grand écran (voir `FullBleedPage`).
  @override
  Widget build(BuildContext context) =>
      FullBleedPage(child: Builder(builder: _buildCall));

  Widget _buildCall(BuildContext context) {
    if (_s.connecting) {
      final currentUser = ref.watch(authControllerProvider).user;
      final contacts = ref
          .watch(contactsProvider)
          .maybeWhen(data: (items) => items, orElse: () => const []);
      final remoteId = widget.otherParticipantIds.firstOrNull;
      final remote = remoteId == null
          ? null
          : contacts.cast<dynamic>().firstWhere(
              (contact) => contact.contactUserId == remoteId,
              orElse: () => null,
            );
      return Scaffold(
        backgroundColor: AppColors.neutralBeige,
        body: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ContactAvatar(
                    avatar: currentUser?.avatar,
                    displayName:
                        currentUser?.displayName ?? L.of(context).callYou,
                    size: 88,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    child: Icon(Icons.call, color: Colors.white54, size: 22),
                  ),
                  ContactAvatar(
                    avatar: remote?.avatar,
                    displayName:
                        remote?.displayName ?? L.of(context).callContact,
                    size: 88,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                L.of(context).callConnecting,
                style: const TextStyle(
                  color: AppColors.brandEbene,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                L.of(context).callPreparing,
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: _CallActionButton(
                  icon: Icons.call_end,
                  background: AppColors.accentPrimary,
                  onTap: _confirmHangUp,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_s.joinFailed) {
      return Scaffold(
        backgroundColor: AppColors.neutralBeige,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                L.of(context).callJoinFailed,
                style: TextStyle(color: AppColors.textPrimary),
              ),
              const SizedBox(height: 16),
              const PokouBackButton(),
            ],
          ),
        ),
      );
    }

    final local = _s.lkRoom.localParticipant;
    final remotes = _s.lkRoom.remoteParticipants.values.toList();
    final contacts = ref
        .watch(contactsProvider)
        .maybeWhen(data: (items) => items, orElse: () => const []);
    final currentUser = ref.watch(authControllerProvider).user;
    final localName = currentUser?.displayName ?? L.of(context).callYou;
    final localAvatar = currentUser?.avatar;
    MediaMeta? avatarForParticipant(Participant participant) {
      final userId = int.tryParse(participant.identity);
      if (userId == null) return null;
      for (final contact in contacts) {
        if (contact.contactUserId == userId) return contact.avatar;
      }
      return null;
    }

    // Le ✓ d'identité, lu dans le carnet puis dans les discussions — même
    // source que la liste des discussions, où il s'affichait déjà.
    final discussions = ref
        .watch(discussionsProvider)
        .maybeWhen(data: (items) => items, orElse: () => const []);
    bool verifiedParticipant(Participant participant) {
      final userId = int.tryParse(participant.identity);
      if (userId == null) return false;
      for (final contact in contacts) {
        if (contact.contactUserId == userId) return contact.isVerified;
      }
      for (final discussion in discussions) {
        if (discussion.kind == 'contact' &&
            discussion.contactUserId == userId) {
          return discussion.isVerified;
        }
      }
      return false;
    }

    String nameForParticipant(Participant participant) {
      final userId = int.tryParse(participant.identity);
      if (userId != null) {
        for (final contact in contacts) {
          if (contact.contactUserId == userId) return contact.displayName;
        }
      }
      return participant.name.isNotEmpty
          ? participant.name
          : participant.identity;
    }

    final isGroup = widget.groupId != null || remotes.length > 1;
    final videoOn = _s.cameraEnabled;
    final l = L.of(context);
    final remote = remotes.length == 1 ? remotes.first : null;
    final title = isGroup
        ? (widget.title ?? l.callGroupTitle)
        : (remote != null ? nameForParticipant(remote) : (widget.title ?? ''));
    final kind = videoOn ? l.callVideoTitle : l.callAudioTitle;
    final participants = remotes.length + 1;
    final subtitle = [
      kind,
      if (isGroup) l.callParticipants(participants),
      if (_s.connectedAt != null) _elapsed(),
    ].join(' · ');

    // « {X} parle » : le premier qui parle, hors moi.
    String? speaker;
    for (final p in remotes) {
      if (p.isSpeaking) {
        speaker = nameForParticipant(p);
        break;
      }
    }

    // Discussions · 10 — réseau faible : on le dit, et si la vidéo de
    // l'autre est coupée, on dit que l'appel continue en audio.
    String? networkNotice;
    if (remote != null && remote.connectionQuality == ConnectionQuality.poor) {
      final pub = remote.videoTrackPublications.firstOrNull;
      final videoPaused = pub != null && (pub.muted || pub.track == null);
      networkNotice = videoPaused
          ? l.callPoorNetworkVideoPaused(nameForParticipant(remote))
          : l.callPoorNetwork;
    }

    return Scaffold(
      backgroundColor: _callBackgroundBottom,
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_callBackgroundTop, _callBackgroundBottom],
                ),
              ),
            ),
          ),
          // En mode « table » (téléphone posé à moitié plié) : la vidéo en
          // haut, les commandes en bas, de part et d'autre de la charnière.
          _CallLayout(
            top: [
              // ── En-tête : ⌄ réduire, titre, durée, ajouter ───────────
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
                child: Row(
                  children: [
                    IconButton(
                      // Réduire ne raccroche pas : le bandeau « Appel en
                      // cours » ramène ici (voir dispose).
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                      tooltip: l.callMinimize,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Outfit',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _s.inviting ? null : _addParticipants,
                      icon: const Icon(
                        Icons.person_add_alt,
                        color: Colors.white,
                      ),
                      tooltip: l.callInviteLabel,
                    ),
                  ],
                ),
              ),
              if (networkNotice != null)
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.neutralCreme,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.network_check,
                        size: 16,
                        color: AppColors.brandEbene,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          networkNotice,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.brandEbene,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: remotes.isEmpty
                    ? Stack(
                        children: [
                          Center(
                            child: Text(
                              l.callWaiting,
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ),
                          if (local != null)
                            Positioned(
                              top: 16,
                              right: 16,
                              width: 110,
                              height: 150,
                              child: _ParticipantTile(
                                participant: local,
                                displayName: localName,
                                avatar: localAvatar,
                                isMe: true,
                              ),
                            ),
                        ],
                      )
                    : remote != null && widget.groupId == null
                    ? Stack(
                        children: [
                          Positioned.fill(
                            child: _ParticipantTile(
                              participant: remote,
                              displayName: nameForParticipant(remote),
                              isVerified: verifiedParticipant(remote),
                              avatar: avatarForParticipant(remote),
                              large: true,
                              onTap: () => _openParticipantConversation(
                                remote,
                                nameForParticipant(remote),
                              ),
                            ),
                          ),
                          if (_s.encrypted || _s.encryptionDowngraded)
                            Positioned(
                              top: 8,
                              left: 16,
                              child: _EncryptedCallLabel(
                                encrypted: _s.encrypted,
                              ),
                            ),
                          // Ma vignette, seulement quand je filme.
                          if (local != null && videoOn)
                            Positioned(
                              top: 8,
                              right: 16,
                              width: 110,
                              height: 150,
                              child: _ParticipantTile(
                                participant: local,
                                displayName: localName,
                                avatar: localAvatar,
                                isMe: true,
                              ),
                            ),
                        ],
                      )
                    : _WithSecurityNote(
                        encrypted: _s.encrypted,
                        child: GridView.count(
                          crossAxisCount: 2,
                          padding: const EdgeInsets.all(12),
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.9,
                          children: [
                            for (final p in remotes)
                              _ParticipantTile(
                                participant: p,
                                displayName: nameForParticipant(p),
                                isVerified: verifiedParticipant(p),
                                avatar: avatarForParticipant(p),
                                showMuteButton: true,
                                onTap: () => _openParticipantConversation(
                                  p,
                                  nameForParticipant(p),
                                ),
                              ),
                            if (local != null)
                              _ParticipantTile(
                                participant: local,
                                displayName: localName,
                                avatar: localAvatar,
                                isMe: true,
                                onFlipCamera: _s.cameraEnabled
                                    ? _flipCamera
                                    : null,
                              ),
                          ],
                        ),
                      ),
              ),
            ],
            bottom: [
              if (isGroup && speaker != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    l.callSpeaking(speaker),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              // ── Les commandes, comme la maquette ─────────────────────
              //
              // Appel audio à deux : Haut-parleur, Micro, Vidéo,
              // Raccrocher. Caméra allumée : Retourner, Caméra, Micro,
              // Raccrocher. Groupe : Haut-parleur, Micro, Vidéo, Quitter.
              // Raccrocher reste rouge et à droite : la seule action
              // irréversible ne prend pas la couleur de ses voisines.
              Container(
                margin: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Cinq commandes avec « Réagir » : chacune cède de la
                  // largeur plutôt que de déborder sur un petit écran.
                  children: [
                    for (final control in <Widget>[
                      if (videoOn && !isGroup) ...[
                        _CallRoundControl(
                          icon: Icons.flip_camera_ios_outlined,
                          label: l.callFlipShort,
                          onTap: _flipCamera,
                        ),
                        _CallRoundControl(
                          icon: Icons.videocam_outlined,
                          label: l.callCameraLabel,
                          onTap: _toggleCamera,
                        ),
                      ] else if (_s.canSwitchSpeaker)
                        _CallRoundControl(
                          icon: _s.speakerOn
                              ? Icons.volume_up
                              : Icons.volume_down_outlined,
                          label: l.callSpeakerLabel,
                          active: _s.speakerOn,
                          onTap: _toggleSpeaker,
                        ),
                      _CallRoundControl(
                        icon: _s.micEnabled ? Icons.mic_none : Icons.mic_off,
                        label: l.callMuteLabel,
                        active: !_s.micEnabled,
                        onTap: _toggleMic,
                      ),
                      if (!videoOn || isGroup)
                        _CallRoundControl(
                          icon: videoOn
                              ? Icons.videocam_outlined
                              : Icons.videocam_off_outlined,
                          label: l.callVideoShort,
                          active: videoOn,
                          onTap: _toggleCamera,
                        ),
                      // Réagir : une rangée d'émojis, et les Pokoumoji
                      // quand le pack est là. L'émoji s'affiche en grand
                      // chez tous les participants (canal de données).
                      _CallRoundControl(
                        icon: Icons.add_reaction_outlined,
                        label: l.viewerReact,
                        onTap: _pickReaction,
                      ),
                      _CallRoundControl(
                        icon: Icons.call_end,
                        label: isGroup ? l.callQuit : l.callHangUpShort,
                        danger: true,
                        onTap: _confirmHangUp,
                      ),
                    ])
                      Flexible(child: control),
                  ],
                ),
              ),
            ],
          ),
          if (_visibleReaction != null)
            Positioned(
              top: 96,
              left: 0,
              right: 0,
              child: IgnorePointer(
                child: Center(
                  child: CallReactionGlyph(
                    reaction: _visibleReaction!,
                    size: 72,
                  ),
                ),
              ),
            ),
          // Reconnexion en cours (la nôtre ou celle de l'autre) : l'appel
          // n'est pas coupé, il revient.
          if (_s.waitingForReturn)
            Positioned(
              top: MediaQuery.paddingOf(context).top + 60,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l.callReconnecting,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// « 02:14 » depuis la connexion, ou « 1:02:14 » au-delà d'une heure.
  String _elapsed() {
    final since = _s.connectedAt;
    if (since == null) return '';
    final d = DateTime.now().difference(since);
    String two(int n) => n.toString().padLeft(2, '0');
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
  }
}

/// L'écran d'appel en cours, en une colonne — ou, téléphone posé à moitié
/// plié (mode « table »), en deux moitiés : l'en-tête et la vidéo au-dessus
/// de la charnière, la ligne « X parle » et les commandes en dessous, à
/// portée de doigt.
class _CallLayout extends StatelessWidget {
  const _CallLayout({required this.top, required this.bottom});

  /// L'en-tête, l'avis de réseau et la vidéo (qui s'étend).
  final List<Widget> top;

  /// « X parle » et la barre de commandes.
  final List<Widget> bottom;

  @override
  Widget build(BuildContext context) {
    return TabletopLayout(
      top: SafeArea(child: Column(children: top)),
      bottom: SafeArea(
        child: Column(
          key: const Key('call-tabletop-controls'),
          mainAxisAlignment: MainAxisAlignment.center,
          children: bottom,
        ),
      ),
      child: SafeArea(child: Column(children: [...top, ...bottom])),
    );
  }
}

/// Le dégradé brun de la maquette (Discussions · 9, 10, 18).
const _callBackgroundTop = Color(0xFF7A3B1E);
const _callBackgroundBottom = Color(0xFF2A1610);

/// Un contrôle d'appel rond, libellé dessous (Discussions · 9).
class _CallRoundControl extends StatelessWidget {
  const _CallRoundControl({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  /// État EN COURS (micro coupé, haut-parleur) : rond blanc.
  final bool active;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final background = danger
        ? AppColors.semanticError
        : active
        ? Colors.white
        : Colors.white.withValues(alpha: 0.16);
    final ink = active && !danger ? AppColors.brandEbene : Colors.white;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 76,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: background,
                ),
                child: Icon(icon, color: ink),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<bool?> confirmCallHangUp(BuildContext context) {
  final l = L.of(context);
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l.callLeaveConfirmTitle),
      content: Text(l.callLeaveConfirmBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l.actionCancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(l.callHangUp),
        ),
      ],
    ),
  );
}

class _ParticipantTile extends StatefulWidget {
  const _ParticipantTile({
    required this.participant,
    required this.displayName,
    this.avatar,
    this.showMuteButton = false,
    this.isMe = false,
    this.isVerified = false,
    this.onFlipCamera,
    this.onTap,
    this.large = false,
  });

  /// La tuile unique d'un appel à deux : grand avatar, nom en grand, sans
  /// cadre — Discussions · 9.
  final bool large;

  final Participant participant;
  final String displayName;
  final MediaMeta? avatar;
  final bool showMuteButton;

  /// Ma propre tuile. Elle prend un fond teinté : dans une grille de quatre
  /// visages, savoir où l'on est soi-même est la première chose qu'on
  /// cherche, et le nom ne suffit pas quand on lit vite.
  final bool isMe;

  /// Le ✓ d'identité, à côté du nom.
  final bool isVerified;

  /// Bascule avant/arrière, posée sur MA tuile quand ma caméra filme : c'est
  /// là qu'on regarde ce qu'on montre, et la barre du bas n'a plus la place
  /// d'un cinquième libellé lisible.
  final VoidCallback? onFlipCamera;
  final VoidCallback? onTap;

  @override
  State<_ParticipantTile> createState() => _ParticipantTileState();
}

class _ParticipantTileState extends State<_ParticipantTile>
    with SingleTickerProviderStateMixin {
  bool _locallyMuted = false;

  /// L'animation de l'anneau de parole.
  ///
  /// Une PULSATION lente, et non un clignotement : ce qu'on veut dire,
  /// c'est « cette personne parle en ce moment », pas « attention ». Un
  /// clignotement rapide dans une grille de quatre tuiles rendrait l'écran
  /// illisible dès que deux personnes se répondent.
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void initState() {
    super.initState();
    widget.participant.addListener(_onChanged);
    _syncPulse();
  }

  @override
  void didUpdateWidget(covariant _ParticipantTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.participant != widget.participant) {
      oldWidget.participant.removeListener(_onChanged);
      widget.participant.addListener(_onChanged);
      _locallyMuted = false;
    }
  }

  @override
  void dispose() {
    widget.participant.removeListener(_onChanged);
    _pulse.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    _syncPulse();
  }

  /// L'animation ne tourne QUE pendant que la personne parle.
  ///
  /// Un contrôleur laissé en boucle repeint sa tuile soixante fois par
  /// seconde même quand personne ne dit rien — sur un appareil d'entrée de
  /// gamme, en appel, c'est de la batterie prise au média.
  void _syncPulse() {
    final parle = widget.participant.isSpeaking;
    if (parle && !_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    } else if (!parle && _pulse.isAnimating) {
      _pulse.stop();
      _pulse.value = 0;
    }
  }

  /// Coupe le son de CE participant pour moi seulement (appel de groupe) —
  /// désactive localement sa piste audio reçue, sans le notifier ni
  /// affecter ce que les autres l'entendent.
  Future<void> _toggleLocalMute() async {
    final pub = widget.participant.audioTrackPublications.firstOrNull;
    final track = pub?.track;
    if (track == null) return;
    final next = !_locallyMuted;
    if (next) {
      await track.disable();
    } else {
      await track.enable();
    }
    if (mounted) setState(() => _locallyMuted = next);
  }

  /// Le micro de cette personne est-il coupé À LA SOURCE ?
  ///
  /// Distinct de `_locallyMuted`, qui est MON choix de ne pas l'entendre.
  /// Les confondre afficherait « coupé » à tout le monde parce qu'une seule
  /// personne a baissé le volume de son côté.
  bool get _sourceMuted {
    final pub = widget.participant.audioTrackPublications.firstOrNull;
    return pub == null || pub.muted;
  }

  (String, Color) _quality(L l) =>
      switch (widget.participant.connectionQuality) {
        ConnectionQuality.excellent => (
          l.callQualityExcellent,
          AppColors.accentPrimaryDark,
        ),
        ConnectionQuality.good => (l.callQualityGood, AppColors.textSecondary),
        ConnectionQuality.poor => (
          l.callQualityPoor,
          AppColors.chatAiLinkColor,
        ),
        _ => ('', AppColors.textMuted),
      };

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final videoPubs = widget.participant.videoTrackPublications;
    final track = videoPubs.isEmpty
        ? null
        : videoPubs.first.track as VideoTrack?;
    final video = track != null && !track.muted;
    final parle = widget.participant.isSpeaking;
    final (qualite, couleurQualite) = _quality(l);

    return InkWell(
      onTap: widget.onTap,
      borderRadius: AppRadius.chip,
      child: Container(
        decoration: BoxDecoration(
          // Ma tuile est teintée ; celles des autres sont blanches.
          // Sur le fond brun de l'appel : des tuiles translucides, ma tuile
          // un peu plus claire ; la tuile unique d'un appel à deux, sans
          // cadre du tout.
          color: widget.large
              ? Colors.transparent
              : Colors.white.withValues(alpha: widget.isMe ? 0.14 : 0.08),
          borderRadius: AppRadius.chip,
          border: widget.large
              ? null
              : Border.all(
                  // L'anneau de parole passe aussi par la BORDURE de la
                  // tuile : dans une grille, on repère une tuile entière
                  // avant un détail à l'intérieur.
                  color: parle ? AppColors.accentPrimary : Colors.white24,
                  width: parle ? 2 : 1,
                ),
        ),
        child: ClipRRect(
          borderRadius: AppRadius.chip,
          child: Stack(
            children: [
              if (video)
                Positioned.fill(child: VideoTrackRenderer(track))
              else
                Positioned.fill(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SpeakingRing(
                        pulse: _pulse,
                        speaking: parle,
                        child: ContactAvatar(
                          avatar: widget.avatar,
                          displayName: widget.displayName,
                          size: widget.large ? 112 : 66,
                          fallbackBackgroundColor: AppColors.accentPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                widget.isMe
                                    ? l.callYouShort
                                    : widget.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: widget.large ? 26 : 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            if (widget.isVerified && !widget.isMe) ...[
                              const SizedBox(width: 4),
                              const VerifiedBadge(size: 15),
                            ],
                          ],
                        ),
                      ),
                      if (qualite.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            qualite,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: couleurQualite,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

              // ── Le micro à la source, en haut à droite ────────────────
              //
              // La maquette pose ici une pastille de réseau (4G, LTE, Fibre).
              // Le TYPE de réseau n'est pas connu de l'application — seule la
              // QUALITÉ l'est, et elle est déjà écrite sous le nom. Inventer
              // « 4G » aurait donné une tuile qui affirme ce qu'elle ignore.
              if (!widget.large)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: _sourceMuted
                          ? AppColors.semanticError.withValues(alpha: 0.12)
                          : AppColors.accentPrimary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _sourceMuted ? Icons.mic_off : Icons.mic,
                      size: 15,
                      color: _sourceMuted
                          ? AppColors.semanticError
                          : Colors.white,
                    ),
                  ),
                ),

              if (widget.showMuteButton)
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Semantics(
                    button: true,
                    label: l.callMutedShort,
                    child: InkWell(
                      onTap: _toggleLocalMute,
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.surfaceElevated,
                        ),
                        child: Icon(
                          _locallyMuted ? Icons.volume_off : Icons.volume_up,
                          size: 16,
                          color: _locallyMuted
                              ? AppColors.semanticError
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),

              // En bas à droite, la place que le bouton « couper le son »
              // occupe sur les tuiles des autres : ma tuile ne l'a pas.
              if (video && widget.onFlipCamera != null)
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Semantics(
                    button: true,
                    label: l.callFlipCamera,
                    child: Tooltip(
                      message: l.callFlipCamera,
                      child: InkWell(
                        onTap: widget.onFlipCamera,
                        customBorder: const CircleBorder(),
                        // 44 points de cible pour un rond de 34 : la tuile
                        // incrustée ne fait que 110 points de large.
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Center(
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black.withValues(alpha: 0.55),
                              ),
                              child: const Icon(
                                Icons.flip_camera_ios_outlined,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// L'anneau qui pulse autour de qui parle.
///
/// Il grandit et s'estompe, il ne clignote pas. Et il n'existe QUE pendant
/// la parole : hors de ce moment, `RepaintBoundary` n'a rien à redessiner.
///
/// `prefers-reduced-motion` est respecté : quand l'utilisateur a demandé
/// moins d'animations, l'anneau reste posé, à taille fixe. L'information —
/// qui parle — passe alors par la seule couleur, sans mouvement.
class _SpeakingRing extends StatelessWidget {
  const _SpeakingRing({
    required this.pulse,
    required this.speaking,
    required this.child,
  });

  final AnimationController pulse;
  final bool speaking;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduit = MediaQuery.disableAnimationsOf(context);

    if (!speaking) return child;

    final anneau = Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accentPrimary.withValues(alpha: 0.16),
          ),
          child: child,
        ),
        // La pastille d'onde, en bas à droite.
        //
        // Elle double l'anneau, et ce n'est pas redondant : l'anneau se
        // perçoit par le mouvement, la pastille par la forme. Quelqu'un qui
        // a désactivé les animations garde le second, et quelqu'un qui
        // regarde du coin de l'œil garde le premier.
        Positioned(
          right: -1,
          bottom: -1,
          child: Container(
            width: 20,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.accentPrimary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.surface, width: 2),
            ),
            child: const Icon(Icons.graphic_eq, size: 11, color: Colors.white),
          ),
        ),
      ],
    );

    if (reduit) return anneau;

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: pulse,
        builder: (context, enfant) {
          // 1,0 → 1,06 : assez pour se voir du coin de l'œil, assez peu
          // pour ne pas faire bouger la grille autour.
          final t = Curves.easeInOut.transform(pulse.value);
          return Transform.scale(scale: 1 + t * 0.06, child: enfant);
        },
        child: anneau,
      ),
    );
  }
}

class _CallActionButton extends StatelessWidget {
  const _CallActionButton({
    required this.icon,
    required this.background,
    required this.onTap,
  });

  final IconData icon;
  final Color background;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(shape: BoxShape.circle, color: background),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}

/// La grille des participants, précédée de la note de sécurité.
///
/// ── Pourquoi cette ligne existe ────────────────────────────────────
///
/// Un appel de groupe Pokou n'est PAS chiffré de bout en bout : le média
/// passe par LiveKit, qui peut donc l'entendre. Un appel à deux l'est dès
/// que les deux applications le savent (voir CallRepository.startCall).
///
/// La maquette dit exactement cela, et c'est ce qui la rend juste :
/// « Appel de groupe standard (non chiffré 1:1) ». Une messagerie qui écrit
/// « chiffré » sur ses conversations doit dire où ça s'arrête, sinon la
/// mention ne vaut plus rien là où elle est vraie.
///
/// Cadenas OUVERT et gris, pas rouge : ce n'est pas une alerte, c'est un
/// fait. L'utilisateur choisit en connaissance de cause.
///
/// Un appel à deux CHIFFRÉ qui s'ouvre à un tiers reste chiffré (chaque
/// invité reçoit la clé, voir CallRepository.inviteToCall) : la note dit
/// alors l'inverse, cadenas fermé.
class _WithSecurityNote extends StatelessWidget {
  const _WithSecurityNote({required this.child, this.encrypted = false});

  final Widget child;
  final bool encrypted;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                encrypted ? Icons.lock_outline : Icons.lock_open_outlined,
                size: 13,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  encrypted
                      ? L.of(context).e2eeEncrypted
                      : L.of(context).callGroupNotEncrypted,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                ),
              ),
            ],
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}

/// « Chiffré de bout en bout », discret, en haut d'un appel à deux — la
/// même mention que sous le nom d'une conversation chiffrée. Absente d'un
/// appel standard : on n'affirme que ce qui est vrai. « Non chiffré »
/// quand un appel censé l'être reçoit des pistes en clair.
class _EncryptedCallLabel extends StatelessWidget {
  const _EncryptedCallLabel({required this.encrypted});

  final bool encrypted;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              encrypted ? Icons.lock_outline : Icons.lock_open_outlined,
              size: 12,
              color: Colors.white70,
            ),
            const SizedBox(width: 5),
            Text(
              encrypted
                  ? L.of(context).e2eeEncrypted
                  : L.of(context).e2eeNotEncrypted,
              style: const TextStyle(fontSize: 11.5, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
