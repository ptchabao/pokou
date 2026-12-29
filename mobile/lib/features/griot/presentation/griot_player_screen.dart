import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../../../core/layout/wide_page_frame.dart';
import '../../../core/layout/window_class.dart';
import '../../../core/media/media_repository.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_back_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../messaging/presentation/forward_screen.dart';
import '../../modules/shared/module_ui.dart';
import '../data/griot_models.dart';
import '../data/griot_providers.dart';
import 'griot_series_screen.dart';
import 'griot_widgets.dart';

/// Le texte qui accompagne un épisode envoyé ou partagé : le titre, la série
/// et, pour un épisode YouTube, son lien.
String griotEpisodeShareText(L l, GriotEpisode episode) {
  final line = l.griotShareText(episode.title, episode.seriesTitle ?? l.griotTitle);
  final url = episode.youtubeUrl;
  return url == null ? line : '$line\n$url';
}

/// « Envoyer » (Griot 6) : l'épisode part dans une discussion Pokou par le
/// transfert de la messagerie (chiffré comme tout message, 5 discussions au
/// plus).
Future<void> griotSendEpisode(
  BuildContext context,
  WidgetRef ref,
  GriotEpisode episode,
) async {
  final me = ref.read(authControllerProvider).user?.id;
  if (me == null) return;
  await openForwardScreen(
    context,
    payload: ForwardPayload(
      messageType: 'TEXT',
      text: griotEpisodeShareText(L.of(context), episode),
    ),
    myUserId: me,
  );
}

/// « Partager » : la feuille de partage du téléphone.
Future<void> griotShareEpisode(
  BuildContext context,
  WidgetRef ref,
  GriotEpisode episode,
) => Share.share(griotEpisodeShareText(L.of(context), episode));

/// Le lecteur d'un épisode : la vidéo téléversée depuis la console se lit dans
/// l'application ; un épisode YouTube s'ouvre dans YouTube (aucune lecture
/// intégrée de YouTube : l'application n'embarque pas de navigateur).
class GriotPlayerScreen extends ConsumerStatefulWidget {
  const GriotPlayerScreen({super.key, required this.episode});

  final GriotEpisode episode;

  @override
  ConsumerState<GriotPlayerScreen> createState() => _GriotPlayerScreenState();
}

class _GriotPlayerScreenState extends ConsumerState<GriotPlayerScreen> {
  VideoPlayerController? _controller;
  bool _failed = false;

  // ── Griot 2 à 6 (interrupteur `griot_v2`) ──────────────────────────────
  /// La dernière position envoyée au serveur, en secondes.
  int _savedSeconds = -1;
  bool _completed = false;
  bool? _inList;
  bool _listBusy = false;

  /// « Épisode suivant · Dans 5 s » à la fin d'une vidéo lue dans l'appli.
  int? _countdown;
  Timer? _countdownTimer;

  /// Griot 2 à 6 ouvert ? (catalogue déjà chargé : sinon, Griot 1.)
  bool get _v2 => ref.read(griotCatalogProvider).valueOrNull?.v2 ?? false;

  @override
  void initState() {
    super.initState();
    if (widget.episode.video != null) _load(widget.episode.video!);
  }

  Future<void> _load(MediaMeta media) async {
    try {
      final File file = await ref
          .read(mediaRepositoryProvider)
          .resolveLocalFile(media.id, extension: mediaExtension(media));
      final controller = VideoPlayerController.file(file);
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      controller.addListener(() {
        if (!mounted) return;
        setState(() {});
        _track(controller);
      });
      // Reprise : là où la personne s'était arrêtée (Griot 4).
      final resumeAt = widget.episode.inProgress
          ? widget.episode.positionSeconds
          : 0;
      if (_v2 && resumeAt > 0) {
        await controller.seekTo(Duration(seconds: resumeAt));
      }
      setState(() => _controller = controller);
      if (_v2) _save(resumeAt);
      await controller.play();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  /// Envoie la position toutes les 10 s de lecture, et « Vu » à la fin.
  void _track(VideoPlayerController controller) {
    if (!_v2 || _completed || !controller.value.isInitialized) return;
    final value = controller.value;
    final seconds = value.position.inSeconds;
    final total = value.duration.inSeconds;
    final ended =
        total > 0 &&
        value.position >= value.duration - const Duration(milliseconds: 400) &&
        !value.isPlaying;
    if (ended) {
      _completed = true;
      ref
          .read(griotRepositoryProvider)
          .saveProgress(widget.episode.id, completed: true)
          .then((_) => ref.invalidate(griotCatalogProvider));
      _startNextCountdown();
    } else if ((seconds - _savedSeconds).abs() >= 10) {
      _save(seconds);
    }
  }

  void _save(int seconds) {
    _savedSeconds = seconds;
    ref
        .read(griotRepositoryProvider)
        .saveProgress(widget.episode.id, positionSeconds: seconds);
  }

  GriotEpisode? _next() {
    final catalog = ref.read(griotCatalogProvider).valueOrNull;
    if (catalog == null || !catalog.v2) return null;
    final current = catalog.episode(widget.episode.id) ?? widget.episode;
    return catalog.nextInSeries(current);
  }

  /// À la fin de la vidéo : l'épisode suivant dans 5 s, sauf « Annuler ».
  void _startNextCountdown() {
    if (_next() == null) return;
    setState(() => _countdown = 5);
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      final left = (_countdown ?? 0) - 1;
      if (left <= 0) {
        timer.cancel();
        setState(() => _countdown = null);
        _playNext();
      } else {
        setState(() => _countdown = left);
      }
    });
  }

  void _cancelCountdown() {
    _countdownTimer?.cancel();
    setState(() => _countdown = null);
  }

  void _playNext() {
    final next = _next();
    if (next == null) return;
    _countdownTimer?.cancel();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => GriotPlayerScreen(episode: next)),
    );
  }

  Future<void> _toggleMyList(bool current) async {
    if (_listBusy) return;
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() {
      _listBusy = true;
      _inList = !current;
    });
    try {
      await ref.read(griotRepositoryProvider).setInMyList(widget.episode.id, !current);
      ref.invalidate(griotCatalogProvider);
      messenger.showSnackBar(
        SnackBar(
          content: Text(current ? l.griotRemovedFromList : l.griotAddedToList),
        ),
      );
    } catch (_) {
      if (mounted) setState(() => _inList = current);
      messenger.showSnackBar(SnackBar(content: Text(l.griotActionFailed)));
    } finally {
      if (mounted) setState(() => _listBusy = false);
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    final controller = _controller;
    if (controller != null &&
        controller.value.isInitialized &&
        !_completed &&
        _v2) {
      final seconds = controller.value.position.inSeconds;
      if (seconds != _savedSeconds) {
        ref
            .read(griotRepositoryProvider)
            .saveProgress(widget.episode.id, positionSeconds: seconds);
      }
    }
    controller?.dispose();
    super.dispose();
  }

  Future<void> _openYoutube() async {
    final url = widget.episode.youtubeUrl;
    if (url == null) return;
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(L.of(context).griotPlayError)));
      return;
    }
    if (ok && _v2 && !_completed) {
      // Lu hors de l'application : on ne peut pas suivre la lecture, l'épisode
      // ouvert compte comme « Vu » (et la reprise passe au suivant).
      _completed = true;
      await ref
          .read(griotRepositoryProvider)
          .saveProgress(widget.episode.id, completed: true);
      ref.invalidate(griotCatalogProvider);
    }
  }

  /// Avance ou recule de [seconds] dans la vidéo.
  void _seekBy(int seconds) {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;
    final duration = controller.value.duration;
    var target = controller.value.position + Duration(seconds: seconds);
    if (target < Duration.zero) target = Duration.zero;
    if (target > duration) target = duration;
    controller.seekTo(target);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final ep = widget.episode;
    final catalog = ref.watch(griotCatalogProvider).valueOrNull;
    final v2 = catalog?.v2 ?? false;
    // Téléphone posé à moitié plié (mode « table ») : la vidéo au-dessus de
    // la charnière, les commandes en dessous.
    if (WindowLayout.of(context).isTabletop) {
      return FullBleedPage(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: TabletopLayout(
            top: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Center(child: _videoBox(context)),
              ),
            ),
            bottom: SafeArea(child: _tabletopControls(context)),
            child: const SizedBox.shrink(),
          ),
        ),
      );
    }
    return ModuleScaffold(
      title: ep.title,
      subtitle: l.griotEpisodeOf(ep.seriesTitle ?? 'Griot', ep.number),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _videoBox(context),
          const SizedBox(height: 16),
          Text(
            ep.title,
            style: const TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (ep.description != null && ep.description!.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              ep.description!,
              style: TextStyle(color: AppColors.textSecondary, height: 1.4),
            ),
          ],
          if (ep.video == null && ep.youtubeUrl != null) ...[
            const SizedBox(height: 16),
            ModuleActionButton(
              label: l.griotWatchYoutube,
              icon: Icons.open_in_new,
              onPressed: _openYoutube,
            ),
          ],
          if (v2) ..._v2Section(context, catalog!),
        ],
      ),
    );
  }

  /// Griot · 6 : Ma liste, Envoyer (dans une discussion), Partager ;
  /// l'épisode suivant ; les autres épisodes de la série.
  List<Widget> _v2Section(BuildContext context, GriotCatalog catalog) {
    final l = L.of(context);
    final current = catalog.episode(widget.episode.id) ?? widget.episode;
    final inList = _inList ?? current.inMyList;
    final next = catalog.nextInSeries(current);
    final others = catalog
        .seriesEpisodes(current.seriesId)
        .where((e) => e.id != current.id)
        .toList();
    Widget action(Key key, IconData icon, String label, VoidCallback onTap) =>
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ModuleCard(
              key: key,
              padding: const EdgeInsets.symmetric(vertical: 10),
              onTap: onTap,
              child: Column(
                children: [
                  Icon(icon, size: 20),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        );
    // GRI-6 : le résumé avec sa langue et ses mots-clés.
    final tags = [
      if ((current.language ?? '').trim().isNotEmpty) current.language!.trim(),
      ...current.keywords,
      if (current.minutes != null) l.griotMinutes(current.minutes!),
    ];
    return [
      if (tags.isNotEmpty) ...[
        const SizedBox(height: 8),
        Text(
          tags.join(' · '),
          key: const Key('griot-episode-tags'),
          style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
        ),
      ],
      const SizedBox(height: 16),
      Row(
        children: [
          action(
            const Key('griot-my-list'),
            inList ? Icons.check : Icons.add,
            l.griotMyList,
            () => _toggleMyList(inList),
          ),
          action(
            const Key('griot-send'),
            Icons.chat_bubble_outline,
            l.griotSend,
            () => griotSendEpisode(context, ref, current),
          ),
          action(
            const Key('griot-share'),
            Icons.share_outlined,
            l.griotShare,
            () => griotShareEpisode(context, ref, current),
          ),
        ],
      ),
      if (next != null) ...[
        const SizedBox(height: 12),
        ModuleCard(
          key: const Key('griot-next-episode'),
          backgroundColor: const Color(0xFFE3F1F3),
          padding: const EdgeInsets.all(8),
          onTap: _playNext,
          child: Row(
            children: [
              GriotThumb(episode: next, width: 72, height: 48),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.griotNextEpisode.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.5,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      next.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (_countdown != null)
                      Row(
                        children: [
                          Text(
                            l.griotNextIn(_countdown!),
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          InkWell(
                            key: const Key('griot-next-cancel'),
                            onTap: _cancelCountdown,
                            child: Text(
                              l.griotCancel,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.underline,
                              ),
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
      ],
      if (others.isNotEmpty) ...[
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                l.griotSameSeries,
                style: const TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GriotSeriesScreen(seriesId: current.seriesId),
                ),
              ),
              child: Text(
                l.griotSeeSeries,
                style: const TextStyle(
                  color: griotOcre,
                  decoration: TextDecoration.underline,
                  decorationColor: griotOcre,
                ),
              ),
            ),
          ],
        ),
        for (final e in others.take(5))
          GriotEpisodeTile(
            episode: e,
            onTap: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => GriotPlayerScreen(episode: e)),
            ),
          ),
      ],
    ];
  }

  /// La moitié basse du mode « table » : retour, titre, progression, et
  /// les trois commandes de lecture — ou le bouton YouTube.
  Widget _tabletopControls(BuildContext context) {
    final l = L.of(context);
    final ep = widget.episode;
    final controller = _controller;
    final ready = controller != null && controller.value.isInitialized;
    final playing = controller?.value.isPlaying ?? false;
    return ColoredBox(
      key: const Key('griot-tabletop-controls'),
      color: AppColors.background,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
            child: Row(
              children: [
                const PokouBackButton(),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    ep.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ep.video == null
                    ? ModuleActionButton(
                        label: l.griotWatchYoutube,
                        icon: Icons.open_in_new,
                        onPressed: _openYoutube,
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (ready)
                            VideoProgressIndicator(
                              controller,
                              allowScrubbing: true,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              colors: VideoProgressColors(
                                playedColor: AppColors.accentPrimary,
                              ),
                            ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                tooltip: l.griotRewind,
                                iconSize: 32,
                                onPressed: ready ? () => _seekBy(-10) : null,
                                icon: const Icon(Icons.replay_10_rounded),
                              ),
                              const SizedBox(width: 16),
                              IconButton.filled(
                                key: const Key('griot-play-pause'),
                                tooltip: playing ? l.griotPause : l.griotPlay,
                                iconSize: 40,
                                style: IconButton.styleFrom(
                                  backgroundColor: AppColors.accentPrimary,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: ready
                                    ? () => playing
                                          ? controller.pause()
                                          : controller.play()
                                    : null,
                                icon: Icon(
                                  playing
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                ),
                              ),
                              const SizedBox(width: 16),
                              IconButton(
                                tooltip: l.griotForward,
                                iconSize: 32,
                                onPressed: ready ? () => _seekBy(10) : null,
                                icon: const Icon(Icons.forward_10_rounded),
                              ),
                            ],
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

  /// La vidéo (ou la vignette YouTube), au format de l'épisode.
  Widget _videoBox(BuildContext context) {
    final l = L.of(context);
    final ep = widget.episode;
    final controller = _controller;
    final playing = controller?.value.isPlaying ?? false;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: controller?.value.isInitialized == true
            ? controller!.value.aspectRatio
            : 16 / 9,
        child: ColoredBox(
          color: Colors.black,
          child: controller != null && controller.value.isInitialized
              ? GestureDetector(
                  onTap: () => playing ? controller.pause() : controller.play(),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      VideoPlayer(controller),
                      if (!playing)
                        const Center(
                          child: Icon(
                            Icons.play_circle_fill_rounded,
                            color: Colors.white,
                            size: 64,
                          ),
                        ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: VideoProgressIndicator(
                          controller,
                          allowScrubbing: true,
                          colors: VideoProgressColors(
                            playedColor: AppColors.accentPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : ep.video != null
              ? Center(
                  child: _failed
                      ? Text(
                          l.griotPlayError,
                          style: const TextStyle(color: Colors.white70),
                        )
                      : const CircularProgressIndicator(),
                )
              : InkWell(
                  key: const Key('griot-open-youtube'),
                  onTap: _openYoutube,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      GriotThumb(episode: ep, width: 400, height: 225),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          color: Colors.black54,
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            l.griotWatchYoutube,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
