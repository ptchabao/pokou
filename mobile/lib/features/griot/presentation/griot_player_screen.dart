import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/module_ui.dart';
import '../data/griot_models.dart';
import 'griot_widgets.dart';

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
        if (mounted) setState(() {});
      });
      setState(() => _controller = controller);
      await controller.play();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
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
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final ep = widget.episode;
    final controller = _controller;
    final playing = controller?.value.isPlaying ?? false;
    return ModuleScaffold(
      title: ep.title,
      subtitle: l.griotEpisodeOf(ep.seriesTitle ?? 'Griot', ep.number),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: controller?.value.isInitialized == true
                  ? controller!.value.aspectRatio
                  : 16 / 9,
              child: ColoredBox(
                color: Colors.black,
                child: controller != null && controller.value.isInitialized
                    ? GestureDetector(
                        onTap: () => playing
                            ? controller.pause()
                            : controller.play(),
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
          ),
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
        ],
      ),
    );
  }
}
