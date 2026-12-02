import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/providers.dart';

/// Lit l'extrait musical d'un statut photo, le temps que le statut reste à
/// l'écran. Rien à afficher : le bouton « couper le son » appartient à la
/// visionneuse, qui garde le choix d'un statut à l'autre.
///
/// Le fichier est déchiffré par `resolveLocalFile` comme tout média de
/// statut (sa clé est dans le MediaKeyRing). La fenêtre ≤ 30 s est imposée
/// à la LECTURE (`setClip`) : le fichier n'est pas recoupé sur le téléphone.
class StatusAudioPlayer extends ConsumerStatefulWidget {
  const StatusAudioPlayer({
    super.key,
    required this.media,
    required this.start,
    required this.duration,
    required this.muted,
  });

  final MediaMeta media;
  final Duration start;
  final Duration duration;
  final bool muted;

  @override
  ConsumerState<StatusAudioPlayer> createState() => _StatusAudioPlayerState();
}

class _StatusAudioPlayerState extends ConsumerState<StatusAudioPlayer> {
  final _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      final file = await ref
          .read(mediaRepositoryProvider)
          .resolveLocalFile(
            widget.media.id,
            extension: mediaExtension(widget.media),
          );
      if (!mounted) return;
      await _player.setFilePath(file.path);
      await _player.setClip(
        start: widget.start,
        end: widget.start + widget.duration,
      );
      await _player.setVolume(widget.muted ? 0 : 1);
      if (mounted) unawaited(_player.play());
    } catch (error) {
      // Sans musique, le statut s'affiche quand même.
      debugPrint('Musique du statut illisible : $error');
    }
  }

  @override
  void didUpdateWidget(StatusAudioPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.muted != widget.muted) {
      unawaited(_player.setVolume(widget.muted ? 0 : 1));
    }
  }

  @override
  void dispose() {
    unawaited(_player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
