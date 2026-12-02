import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:image/image.dart' as img;

import '../data/status_content.dart';
import 'status_effects_view.dart';

/// Les premiers octets d'un GIF (« GIF87a » / « GIF89a »). Un GIF ne passe
/// JAMAIS par le rendu ci-dessous ni par `imageQuality` : réencodé, il
/// perdrait son animation et ne garderait que la première image.
bool isGifBytes(List<int> bytes) =>
    bytes.length >= 6 &&
    bytes[0] == 0x47 &&
    bytes[1] == 0x49 &&
    bytes[2] == 0x46 &&
    bytes[3] == 0x38;

/// Rend la photo d'un statut telle que l'auteur l'a composée : filtre de
/// couleur et texte INCRUSTÉS dans l'image, côté le plus long ramené à
/// [maxSide], réencodée en JPEG.
///
/// Incrustés plutôt que transmis à part : tous les contacts voient la même
/// image, y compris ceux dont l'application ne connaît pas encore les
/// effets d'affichage. Le décodage passe par le moteur de Flutter (qui
/// applique l'orientation EXIF, comme à l'aperçu) et l'encodage JPEG par
/// `package:image`, dans un isolat pour ne pas figer l'écran.
Future<Uint8List> renderStatusPhoto(
  Uint8List source, {
  StatusFilter filter = StatusFilter.none,
  StatusOverlay? overlay,
  int maxSide = 2048,
  int quality = 85,
  TextDirection textDirection = TextDirection.ltr,
}) async {
  final codec = await ui.instantiateImageCodec(source);
  final decoded = (await codec.getNextFrame()).image;
  codec.dispose();
  final longest = decoded.width > decoded.height
      ? decoded.width
      : decoded.height;
  final scale = longest > maxSide ? maxSide / longest : 1.0;
  final width = (decoded.width * scale).round();
  final height = (decoded.height * scale).round();

  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  final paint = ui.Paint()..filterQuality = ui.FilterQuality.high;
  final matrix = filter.matrix;
  if (matrix != null) paint.colorFilter = ui.ColorFilter.matrix(matrix);
  canvas.drawImageRect(
    decoded,
    ui.Rect.fromLTWH(0, 0, decoded.width.toDouble(), decoded.height.toDouble()),
    ui.Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    paint,
  );
  decoded.dispose();

  if (overlay != null) {
    // Même calcul que l'affichage (StatusEffectsFrame) : taille relative à
    // la largeur, position relative au cadre, marge de ~1 %.
    final padding = width * 0.01;
    final painter = TextPainter(
      text: TextSpan(
        text: overlay.text,
        style: statusOverlayTextStyle(overlay, width.toDouble()),
      ),
      textAlign: TextAlign.center,
      textDirection: textDirection,
    )..layout(maxWidth: width - padding * 2);
    final box = Size(
      painter.width + padding * 2,
      painter.height + padding * 2,
    );
    final origin = statusOverlayOffset(
      overlay,
      Size(width.toDouble(), height.toDouble()),
      box,
    );
    painter.paint(canvas, origin + Offset(padding, padding));
    painter.dispose();
  }

  final picture = recorder.endRecording();
  final rendered = await picture.toImage(width, height);
  picture.dispose();
  final rgba = await rendered.toByteData(format: ui.ImageByteFormat.rawRgba);
  rendered.dispose();
  if (rgba == null) throw StateError('rendu de la photo impossible');
  final pixels = rgba.buffer.asUint8List();

  return Isolate.run(() {
    final image = img.Image.fromBytes(
      width: width,
      height: height,
      bytes: pixels.buffer,
      numChannels: 4,
    );
    return img.encodeJpg(image, quality: quality);
  });
}
