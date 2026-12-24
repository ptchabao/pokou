import 'package:flutter/material.dart';
import 'package:qr/qr.dart';

/// Ce que le QR contient : le code de liaison, préfixé pour que le lecteur
/// du parent reconnaisse un code Pokou (et ignore tout autre QR).
const pairingQrPrefix = 'pokou-parent:';

String pairingQrData(String code) => '$pairingQrPrefix$code';

/// Le code lu sur un QR, ou `null` si ce n'est pas un code Pokou.
String? parsePairingQr(String raw) {
  final value = raw.trim();
  if (!value.startsWith(pairingQrPrefix)) return null;
  final code = value.substring(pairingQrPrefix.length).trim().toUpperCase();
  return RegExp(r'^[A-Z0-9]{4,16}$').hasMatch(code) ? code : null;
}

/// Un QR code dessiné sans image ni service : noir sur blanc, zone de
/// silence comprise, pour qu'une caméra le lise même en plein soleil.
class PairingQr extends StatelessWidget {
  const PairingQr({super.key, required this.data, this.size = 200});

  final String data;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = QrImage(
      QrCode.fromData(data: data, errorCorrectLevel: QrErrorCorrectLevel.M),
    );
    return Semantics(
      label: data,
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _QrPainter(image)),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  _QrPainter(this.image);

  final QrImage image;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
    final quiet = 2;
    final modules = image.moduleCount + quiet * 2;
    final cell = size.width / modules;
    final paint = Paint()..color = const Color(0xFF1A1615);
    for (var y = 0; y < image.moduleCount; y++) {
      for (var x = 0; x < image.moduleCount; x++) {
        if (image.isDark(y, x)) {
          canvas.drawRect(
            Rect.fromLTWH(
              (x + quiet) * cell,
              (y + quiet) * cell,
              cell + 0.4,
              cell + 0.4,
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.image != image;
}
