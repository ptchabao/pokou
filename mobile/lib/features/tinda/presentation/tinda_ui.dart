import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mime/mime.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/media/media_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../modules/shared/fixed_footer.dart';
import '../../modules/shared/module_ui.dart';
import '../../parental/presentation/qr_view.dart';
import '../data/tinda_models.dart';

/// Le bleu-vert de Tinda (décision du 16 déc. ; maquette section 39).
const tindaTeal = Color(0xFF13636E);
const tindaTealTint = Color(0xFFDCEFF1);

/// « 147,60 € » ou « 96 819 FCFA » : la devise de l'offre, en unités
/// mineures (centimes d'euro, francs CFA entiers).
String tindaMoney(int? minor, String currency) {
  if (minor == null) return '—';
  if (currency == 'EUR') {
    final value = NumberFormat.currency(
      locale: 'fr',
      symbol: '€',
      decimalDigits: 2,
    ).format(minor / 100);
    return value;
  }
  return '${NumberFormat.decimalPattern('fr').format(minor)} FCFA';
}

/// Prix d'une offre : « 9 € » par kg, « 7,50 € ».
String tindaUnitPrice(int minor, String currency) {
  if (currency == 'EUR') {
    final whole = minor % 100 == 0;
    return '${NumberFormat.decimalPatternDigits(locale: 'fr', decimalDigits: whole ? 0 : 2).format(minor / 100)} €';
  }
  return '${NumberFormat.decimalPattern('fr').format(minor)} F';
}

/// « 16,4 kg ».
String tindaKg(num? kg) => kg == null
    ? '—'
    : '${NumberFormat.decimalPatternDigits(locale: 'fr', decimalDigits: kg % 1 == 0 ? 0 : 1).format(kg)} kg';

String tindaKgFromGrams(int grams) => tindaKg(grams / 1000);

/// « sam. 19 déc. ».
String tindaDate(BuildContext context, DateTime? d) => d == null
    ? '—'
    : DateFormat(
        'EEE d MMM',
        Localizations.localeOf(context).toLanguageTag(),
      ).format(d);

/// Ce qu'un montant saisi (« 8 » ou « 7,50 ») vaut en unités mineures.
int? tindaParseMinor(String text, String currency) {
  final v = double.tryParse(
    text.trim().replaceAll(',', '.').replaceAll(' ', ''),
  );
  if (v == null || v <= 0) return null;
  return currency == 'EUR' ? (v * 100).round() : v.round();
}

double? tindaParseNumber(String text) {
  final v = double.tryParse(text.trim().replaceAll(',', '.'));
  return v == null || v <= 0 ? null : v;
}

/// Le contenu du QR d'un colis : un préfixe que seuls nos lecteurs
/// reconnaissent.
String tindaQrData(String code) => 'pokou-tinda:$code';

/// Le message d'un refus du serveur, ou un texte de repli.
String tindaError(Object error, String fallback) =>
    error is ApiException && error.statusCode < 500 && error.message.isNotEmpty
    ? error.message
    : fallback;

void tindaSnack(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

/// Une page Tinda : en-tête, contenu qui défile, pied fixe.
class TindaPage extends StatelessWidget {
  const TindaPage({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
    this.footer = const [],
    this.actions,
    this.tinted = true,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final List<Widget> footer;
  final List<Widget>? actions;
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final list = ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: children,
    );
    return ModuleScaffold(
      title: title,
      subtitle: subtitle,
      actions: actions,
      child: footer.isEmpty
          ? list
          : FixedFooterLayout(body: list, footer: footer),
    );
  }
}

/// Libellé de champ (« Poids estimé »).
class TindaLabel extends StatelessWidget {
  const TindaLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 14, bottom: 6),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
    ),
  );
}

/// Petite ligne grise sous un champ.
class TindaHint extends StatelessWidget {
  const TindaHint(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Text(
      text,
      style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
    ),
  );
}

InputDecoration tindaInput(String? hint) => InputDecoration(
  hintText: hint,
  filled: true,
  fillColor: AppColors.surface,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
);

/// Une case à cocher sur une ligne (« Aucun objet interdit »).
class TindaCheck extends StatelessWidget {
  const TindaCheck({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => onChanged(!value),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 28,
            height: 24,
            child: Checkbox(
              value: value,
              activeColor: AppColors.feedbackSuccess,
              onChanged: (v) => onChanged(v ?? false),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(label),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Bandeau vert « Ton badge Pokou certifié est actif ».
class TindaOkBanner extends StatelessWidget {
  const TindaOkBanner(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      ModuleCallout(tone: CalloutTone.green, text: text);
}

/// Une ligne « icône · titre · sous-titre » dans une carte (raisons,
/// étapes, engagements).
class TindaReason extends StatelessWidget {
  const TindaReason({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.number,
    this.done = false,
  });

  final String title;
  final String subtitle;
  final IconData? icon;
  final int? number;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final Widget lead = done
        ? const Icon(Icons.check_circle, color: tindaTeal, size: 26)
        : number != null
        ? CircleAvatar(
            radius: 13,
            backgroundColor: tindaTealTint,
            child: Text(
              '$number',
              style: const TextStyle(
                color: tindaTeal,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          )
        : Icon(icon ?? Icons.verified_user_outlined, color: tindaTeal);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 30, child: Center(child: lead)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: done ? tindaTeal : AppColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Une carte de raisons, séparées d'un filet.
class TindaReasonCard extends StatelessWidget {
  const TindaReasonCard(this.children, {super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ModuleCard(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
    child: Column(
      children: [
        for (final (i, c) in children.indexed) ...[
          if (i > 0) Divider(height: 1, color: AppColors.border),
          c,
        ],
      ],
    ),
  );
}

/// L'écran d'explication centré (K1, K3) : pastille, titre, texte.
class TindaHero extends StatelessWidget {
  const TindaHero({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.solid = false,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool solid;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const SizedBox(height: 8),
      CircleAvatar(
        radius: 30,
        backgroundColor: solid ? tindaTeal : tindaTealTint,
        child: Icon(icon, color: solid ? Colors.white : tindaTeal, size: 30),
      ),
      const SizedBox(height: 14),
      Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 6),
      Text(
        body,
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.textSecondary),
      ),
      const SizedBox(height: 16),
    ],
  );
}

/// Le QR d'un code de colis, avec le code en clair dessous (TIN-3, K2b).
class TindaCodeCard extends StatelessWidget {
  const TindaCodeCard({super.key, required this.code, required this.caption});

  final String code;
  final String caption;

  @override
  Widget build(BuildContext context) => ModuleCard(
    child: Column(
      children: [
        PairingQr(data: tindaQrData(code), size: 170),
        const SizedBox(height: 8),
        Text(
          code,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          caption,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
        ),
      ],
    ),
  );
}

/// Une ligne « libellé … montant ».
class TindaAmountRow extends StatelessWidget {
  const TindaAmountRow(this.label, this.value, {super.key, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

/// Le libellé d'un statut de colis.
String tindaStatusLabel(L l, String status) => switch (status) {
  'RESERVED' => l.tindaStReserved,
  'WEIGHED' => l.tindaStWeighed,
  'CONTESTED' => l.tindaStContested,
  'PAID' => l.tindaStPaid,
  'DEPARTED' => l.tindaStDeparted,
  'ARRIVED' => l.tindaStArrived,
  'CLEARED' => l.tindaStCleared,
  'READY' => l.tindaStReady,
  'DELIVERED' => l.tindaStDelivered,
  'REFUSED' => l.tindaStRefused,
  'REFUNDED' => l.tindaStRefunded,
  _ => l.tindaStCancelled,
};

/// Une pastille de statut (« À déposer », « Payé », « À payer »).
class TindaStatusChip extends StatelessWidget {
  const TindaStatusChip(this.status, {super.key});

  final String status;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final (String text, Color bg, Color fg) = switch (status) {
      'RESERVED' => (
        l.tindaChipToDeposit,
        const Color(0xFFFFF1D6),
        AppColors.warning,
      ),
      'WEIGHED' || 'CONTESTED' => (
        l.tindaChipToPay,
        const Color(0xFFFDE3E1),
        const Color(0xFFB3261E),
      ),
      'REFUSED' || 'CANCELLED' || 'REFUNDED' => (
        tindaStatusLabel(l, status),
        AppColors.surfaceElevated,
        AppColors.textSecondary,
      ),
      _ => (l.tindaChipPaid, tindaTealTint, tindaTeal),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

/// Une carte d'offre (TIN-1, 1c) : transporteur vérifié ou voyageur.
class TindaOfferCard extends StatelessWidget {
  const TindaOfferCard({super.key, required this.offer, required this.onBook});

  final TindaOffer offer;
  final VoidCallback? onBook;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final initials = offer.ownerName
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();
    final secondary = TextStyle(color: AppColors.textSecondary, fontSize: 12.5);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ModuleCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.terracottaTint,
                  child: Text(
                    initials,
                    style: TextStyle(
                      color: AppColors.accentPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            offer.ownerName,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          _Tag(
                            offer.isTraveler
                                ? l.tindaTagTraveler
                                : l.tindaTagVerified,
                          ),
                        ],
                      ),
                      Text(
                        [
                          if (offer.rating != null) '★ ${offer.rating}',
                          if (offer.isTraveler)
                            l.tindaTrips(offer.trips ?? 0)
                          else
                            l.tindaReviews(offer.reviews),
                        ].join(' · '),
                        style: secondary,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      tindaUnitPrice(offer.unitPrice, offer.currency),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      offer.priceUnit == 'M3' ? l.tindaPerM3 : l.tindaPerKg,
                      style: secondary,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  offer.isTraveler || offer.mode == 'PLANE'
                      ? Icons.flight
                      : Icons.directions_boat_outlined,
                  size: 16,
                  color: tindaTeal,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    offer.isTraveler
                        ? l.tindaFlightLine(
                            tindaDate(context, offer.departureDate),
                            tindaKgFromGrams(offer.available),
                          )
                        : l.tindaDepositLine(
                            tindaDate(context, offer.depositDeadline),
                            tindaDate(context, offer.arrivalDate),
                          ),
                    style: secondary,
                  ),
                ),
              ],
            ),
            if (offer.depositPoint != null) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.place_outlined, size: 16, color: tindaTeal),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      offer.isTraveler
                          ? l.tindaHandoverAt(offer.depositPoint!)
                          : offer.depositPoint!,
                      style: secondary,
                    ),
                  ),
                ],
              ),
            ],
            if (onBook != null)
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: ModuleActionButton(
                    label: l.tindaBook,
                    onPressed: onBook,
                    expanded: false,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: tindaTealTint,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: tindaTeal,
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

/// Prendre une photo (pesée, billet, quittance) et l'envoyer : rend l'id du
/// média, ou `null` si la personne renonce.
Future<int?> tindaPickAndUpload(
  BuildContext context,
  MediaRepository media, {
  ImageSource source = ImageSource.camera,
}) async {
  final picked = await ImagePicker().pickImage(
    source: source,
    maxWidth: 1600,
    imageQuality: 85,
  );
  if (picked == null) return null;
  final bytes = await picked.readAsBytes();
  final mime = lookupMimeType(picked.name, headerBytes: bytes);
  final uploaded = await media.upload(
    bytes: bytes,
    filename: picked.name,
    mimeType: mime != null && mime.startsWith('image/') ? mime : 'image/jpeg',
    messageType: 'IMAGE',
  );
  return uploaded.id;
}

/// Lire le code d'un colis : la caméra, ou le code tapé à la main.
class TindaScanScreen extends StatefulWidget {
  const TindaScanScreen({super.key});

  @override
  State<TindaScanScreen> createState() => _TindaScanScreenState();
}

class _TindaScanScreenState extends State<TindaScanScreen> {
  final _manual = TextEditingController();
  bool _done = false;

  @override
  void dispose() {
    _manual.dispose();
    super.dispose();
  }

  void _finish(String raw) {
    if (_done) return;
    final value = raw.trim();
    final code = value.toLowerCase().startsWith('pokou-tinda:')
        ? value.substring('pokou-tinda:'.length)
        : value;
    if (!RegExp(r'^TN[DK]-\d{5}$', caseSensitive: false).hasMatch(code)) {
      return;
    }
    _done = true;
    Navigator.of(context).pop(code.toUpperCase());
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return TindaPage(
      title: l.tindaScanTitle,
      subtitle: l.tindaScanSubtitle,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(
            height: 300,
            child: MobileScanner(
              onDetect: (capture) {
                for (final b in capture.barcodes) {
                  if (b.rawValue != null) _finish(b.rawValue!);
                }
              },
              errorBuilder: (context, error) => ColoredBox(
                color: AppColors.surfaceElevated,
                child: Center(child: Text(l.tindaScanNoCamera)),
              ),
            ),
          ),
        ),
        TindaLabel(l.tindaScanManual),
        TextField(
          controller: _manual,
          textCapitalization: TextCapitalization.characters,
          decoration: tindaInput('TND-48271'),
          onSubmitted: _finish,
        ),
        const SizedBox(height: 12),
        ModuleActionButton(
          label: l.tindaContinue,
          onPressed: () => _finish(_manual.text),
        ),
      ],
    );
  }
}
