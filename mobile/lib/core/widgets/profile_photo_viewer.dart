import 'dart:io' show Platform;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

import '../media/media_repository.dart' show MediaMeta;
import '../platform/secure_screen.dart';
import 'image_viewer.dart';
import 'media_image.dart';

/// Une photo de profil (ou de groupe) en plein écran, sans capture d'écran
/// possible le temps de l'affichage : `FLAG_SECURE` sur Android, par le
/// même canal que la vue unique (voir SecureScreen). iOS n'a pas
/// d'équivalent.
Future<void> openProfilePhoto(
  BuildContext context, {
  required MediaMeta avatar,
  String? title,
}) async {
  await SecureScreen.acquire();
  try {
    if (!context.mounted) return;
    await ImageViewer.open(
      context,
      images: [
        ViewerImage(
          full: Stack(
            fit: StackFit.expand,
            children: [
              MediaImage.meta(avatar, fit: BoxFit.contain),
              // Statuts · 9 : la capture est bloquée sur Android — on le
              // dit, au lieu de laisser croire à un bogue.
              if (Platform.isAndroid)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 24,
                  child: _CaptureNote(
                    title: L.of(context).captureBlockedTitle,
                    body: L.of(context).captureBlockedProfile,
                  ),
                ),
            ],
          ),
          title: title,
        ),
      ],
    );
  } finally {
    await SecureScreen.release();
  }
}

class _CaptureNote extends StatelessWidget {
  const _CaptureNote({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xCC161210),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.lock_outline, color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    body,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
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
