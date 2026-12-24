import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// La netteté d'une photo d'ordonnance, mesurée sur l'appareil : rien ne
/// quitte le téléphone pour ce contrôle.
///
/// On réduit l'image à 480 points de large, on la passe en niveaux de gris
/// et on calcule la variance du laplacien : un texte net a des contours
/// francs (variance élevée), une photo bougée ou hors focus les lisse.
bool isSharpPrescription(Uint8List bytes) {
  try {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return true; // illisible ici : on ne bloque pas.
    final small = decoded.width > 480
        ? img.copyResize(decoded, width: 480)
        : decoded;
    final gray = img.grayscale(small);
    return laplacianVariance(gray) >= sharpnessThreshold;
  } catch (_) {
    return true;
  }
}

/// Même mesure, hors du fil de l'interface.
Future<bool> checkPrescriptionSharpness(Uint8List bytes) =>
    compute(isSharpPrescription, bytes);

/// En dessous, la photo est jugée floue. Valeur d'usage pour un document
/// photographié à 480 points de large.
const double sharpnessThreshold = 60;

double laplacianVariance(img.Image gray) {
  final w = gray.width, h = gray.height;
  if (w < 3 || h < 3) return double.infinity;
  double lum(int x, int y) => gray.getPixel(x, y).r.toDouble();
  var sum = 0.0, sumSq = 0.0;
  var n = 0;
  for (var y = 1; y < h - 1; y++) {
    for (var x = 1; x < w - 1; x++) {
      final v =
          lum(x - 1, y) +
          lum(x + 1, y) +
          lum(x, y - 1) +
          lum(x, y + 1) -
          4 * lum(x, y);
      sum += v;
      sumSq += v * v;
      n++;
    }
  }
  final mean = sum / n;
  return math.max(0, sumSq / n - mean * mean);
}
