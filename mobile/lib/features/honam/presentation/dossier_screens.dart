import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart';
import '../../kory/presentation/kory_wallet.dart';
import '../../modules/shared/module_ui.dart';
import '../data/dossier_models.dart';
import '../data/honam_models.dart' show CourierStatus;
import 'honam_controller.dart';
import 'honam_ui.dart';

/// Le dossier à reprendre, du côté du candidat : coursier (COU-28 à COU-33,
/// HON-59) et pharmacie (OFF-17 à OFF-22, HON-60). Le support a refusé une
/// pièce ou demandé un document de plus : le candidat voit chaque point, ne
/// reprend que ceux-là, relit, certifie puis renvoie ; seul ce qui a changé
/// est revérifié, sous 48 h (AC-HON-19). « Renvoyer » reste inactif tant
/// qu'un point n'a pas son nouveau document ou que la case n'est pas cochée
/// (AC-HON-20). Le coursier se tutoie, la pharmacie se vouvoie.

// ── Le fichier choisi ────────────────────────────────────────────────────

/// Un fichier pris en photo ou choisi sur le téléphone, prêt à être envoyé.
class PickedDossierFile {
  const PickedDossierFile({
    required this.bytes,
    required this.name,
    required this.mimeType,
  });

  final Uint8List bytes;
  final String name;
  final String mimeType;

  bool get isPdf => mimeType == 'application/pdf';
}

/// La prise de vue et le choix de fichier, derrière une interface : les
/// tests la remplacent, le téléphone ouvre l'appareil photo.
abstract class DossierFilePicker {
  /// Une prise de vue (l'appareil de devant pour un selfie).
  Future<PickedDossierFile?> capture({bool selfie = false});

  Future<PickedDossierFile?> pickPdf();
}

class DeviceDossierFilePicker implements DossierFilePicker {
  const DeviceDossierFilePicker();

  @override
  Future<PickedDossierFile?> capture({bool selfie = false}) async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: selfie ? CameraDevice.front : CameraDevice.rear,
      imageQuality: 80,
      maxWidth: 1600,
    );
    if (photo == null) return null;
    return PickedDossierFile(
      bytes: await photo.readAsBytes(),
      name: 'piece.jpg',
      mimeType: 'image/jpeg',
    );
  }

  @override
  Future<PickedDossierFile?> pickPdf() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf'],
      withData: true,
    );
    final file = result?.files.single;
    final bytes = file?.bytes;
    if (file == null || bytes == null) return null;
    return PickedDossierFile(
      bytes: bytes,
      name: file.name,
      mimeType: 'application/pdf',
    );
  }
}

final dossierFilePickerProvider = Provider<DossierFilePicker>(
  (ref) => const DeviceDossierFilePicker(),
);

final dossierProvider = FutureProvider.autoDispose
    .family<HonamDossier, DossierAudience>((ref, audience) {
      return ref.watch(honamRepositoryProvider).dossier(audience);
    });

/// Ce que les écrans du dossier savent du candidat : de quoi écrire « déjà
/// validé » et le titre de la carte.
class DossierSubject {
  const DossierSubject({
    required this.audience,
    this.name,
    this.address,
    this.walletLabel,
    this.planLabel,
    this.appliedAt,
    this.onChanged,
  });

  final DossierAudience audience;

  /// La pharmacie : son nom, son adresse, son compte Mobile Money et sa
  /// formule.
  final String? name;
  final String? address;
  final String? walletLabel;
  final String? planLabel;

  /// La date d'envoi du dossier (première ligne de la frise).
  final DateTime? appliedAt;

  /// Appelé quand le dossier a changé (renvoi, moyen de transport) : la
  /// page d'accueil rafraîchit son état.
  final void Function(WidgetRef ref)? onChanged;

  bool get isCourier => audience.isCourier;
}

// ── Outils ───────────────────────────────────────────────────────────────

String _pieceTitle(L l, String code) => switch (code) {
  'SELFIE' => l.dossierPieceSelfie,
  'ID' => l.dossierPieceId,
  'LICENSE' => l.dossierPieceLicense,
  'AUTHORIZATION' => l.dossierPieceAuthorization,
  'ORDER_REGISTRATION' => l.dossierPieceOrder,
  _ => code,
};

String _reasonShort(L l, String? code, {required bool courier}) =>
    switch (code) {
      'ILLEGIBLE' => l.dossierReasonIllegible,
      'EXPIRED' => courier ? l.dossierReasonExpiredF : l.dossierReasonExpiredM,
      'NAME_MISMATCH' => l.dossierReasonNameMismatch,
      'INCOMPLETE' =>
        courier ? l.dossierReasonIncompleteF : l.dossierReasonIncompleteM,
      _ => l.dossierReasonOther,
    };

String _reasonSentence(
  L l,
  String? code, {
  required bool courier,
}) => switch (code) {
  'ILLEGIBLE' =>
    courier
        ? l.dossierSentenceCourierIllegible
        : l.dossierSentencePharmacyIllegible,
  'EXPIRED' =>
    courier
        ? l.dossierSentenceCourierExpired
        : l.dossierSentencePharmacyExpired,
  'NAME_MISMATCH' =>
    courier
        ? l.dossierSentenceCourierNameMismatch
        : l.dossierSentencePharmacyNameMismatch,
  'INCOMPLETE' =>
    courier
        ? l.dossierSentenceCourierIncomplete
        : l.dossierSentencePharmacyIncomplete,
  _ => courier ? l.dossierSentenceCourierOther : l.dossierSentencePharmacyOther,
};

/// « 1 novembre » dans la langue de la personne.
String _day(BuildContext context, DateTime? at) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.MMMMd(locale).format((at ?? DateTime.now()).toLocal());
}

String _time(BuildContext context, DateTime at) => DateFormat.Hm(
  Localizations.localeOf(context).toLanguageTag(),
).format(at.toLocal());

/// « 5 nov. à 11:20 » pour l'échéance de la nouvelle vérification.
String _dayAndTime(BuildContext context, DateTime at) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final local = at.toLocal();
  return '${DateFormat.MMMd(locale).format(local)}, ${_time(context, local)}';
}

Future<void> _contactSupport() =>
    launchUrl(Uri.parse('mailto:support@pokou.app'));

/// Un petit libellé teinté, avec son icône : « Refusée », « Demandé »,
/// « Nouveau ».
class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.icon, required this.color});

  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: AppColors.isDark ? 0.26 : 0.13),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    ),
  );
}

/// Une ligne « coche verte + texte » (« déjà validé »).
class _CheckLine extends StatelessWidget {
  const _CheckLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check, size: 19, color: AppColors.feedbackSuccess),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    ),
  );
}

/// Ce qui est déjà validé et inchangé, selon le candidat.
List<String> _validatedLines(L l, DossierSubject subject, HonamDossier d) {
  bool ok(String code) => d.validated.contains(code);
  if (subject.isCourier) {
    return [
      if (ok('SELFIE')) l.dossierPieceSelfie,
      if (ok('ID')) l.dossierPieceId,
      if (ok('LICENSE')) l.dossierPieceLicense,
      l.courierZonesAndSlots,
      if (subject.walletLabel != null) l.dossierOkWallet(subject.walletLabel!),
      l.courierRulesAccepted,
    ];
  }
  return [
    if (ok('AUTHORIZATION')) l.dossierPieceAuthorization,
    if (ok('ORDER_REGISTRATION')) l.dossierPieceOrder,
    if (subject.name != null)
      l.dossierOkNameAddress(subject.name!, subject.address ?? ''),
    l.dossierOkLicense,
    if (subject.walletLabel != null) l.dossierOkWallet(subject.walletLabel!),
    if (subject.planLabel != null) l.dossierOkPlan(subject.planLabel!),
  ];
}

/// Le dossier du coursier : son compte Mobile Money, la date de sa
/// candidature ; l'état de « Plus » se rafraîchit au renvoi.
DossierSubject courierDossierSubject(CourierStatus status) => DossierSubject(
  audience: DossierAudience.courier,
  walletLabel: KoryWallet.of(status.walletPhone)?.shortLabel,
  appliedAt: status.appliedAt,
  onChanged: (ref) => ref.invalidate(courierStatusProvider),
);

String _title(L l, DossierSubject subject) =>
    subject.isCourier ? l.dossierTitleCourier : l.dossierTitlePharmacy;

String _subtitle(L l, DossierSubject subject) => subject.isCourier
    ? l.dossierSubCourier
    : l.dossierSubPharmacy(subject.name ?? '');

// ── La carte de « Plus » (COU-28, OFF-17) ────────────────────────────────

/// La carte orange « Dossier à reprendre · 2 points » : elle ouvre le
/// dossier à reprendre.
class DossierResumeCard extends StatelessWidget {
  const DossierResumeCard({
    super.key,
    required this.title,
    required this.points,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final int points;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final ink = AppColors.feedbackWarning;
    return ModuleCard(
      onTap: onTap,
      backgroundColor: ink.withValues(alpha: AppColors.isDark ? 0.2 : 0.1),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accentPrimary, size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: ink,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        l.dossierCardPoints(points),
                        style: TextStyle(
                          color: ink,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.accentPrimary),
        ],
      ),
    );
  }
}

/// Ouvre le dossier à reprendre (COU-29, OFF-18).
Future<void> openDossier(BuildContext context, DossierSubject subject) =>
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => DossierOverviewScreen(subject)));

// ── COU-29 · OFF-18 · Ton / Votre dossier à reprendre ────────────────────

class DossierOverviewScreen extends ConsumerWidget {
  const DossierOverviewScreen(this.subject, {super.key});

  final DossierSubject subject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final async = ref.watch(dossierProvider(subject.audience));
    final dossier = async.valueOrNull;
    if (dossier == null) {
      return KoryPage(
        title: _title(l, subject),
        subtitle: _subtitle(l, subject),
        loading: !async.hasError,
        body: Center(
          child: async.hasError
              ? KoryButton(
                  label: l.actionRetry,
                  onPressed: () =>
                      ref.invalidate(dossierProvider(subject.audience)),
                )
              : const SizedBox(),
        ),
      );
    }
    final open = dossier.openItems;
    final courier = subject.isCourier;
    final intro = courier
        ? l.dossierIntroCourier(
            _day(context, dossier.reviewedAt),
            _day(context, dossier.dueAt),
            open.length,
          )
        : l.dossierIntroPharmacy(
            _day(context, dossier.reviewedAt),
            _day(context, dossier.dueAt),
            open.length,
          );
    final message = dossier.message;
    return KoryPage(
      title: _title(l, subject),
      subtitle: _subtitle(l, subject),
      footer: KoryFooter(
        children: [
          KoryButton(
            key: const Key('dossier-start'),
            label: l.dossierStart,
            onPressed: open.isEmpty
                ? null
                : () => openDossierPoint(context, subject, [
                    for (final p in open) p.code,
                  ], 0),
          ),
          TextButton(
            onPressed: _contactSupport,
            child: Text(l.courierContactSupport),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            intro,
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          KoryCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < open.length; i++) ...[
                  if (i > 0) const HonamHairline(),
                  _PointBlock(
                    subject: subject,
                    point: open[i],
                    onTap: () => openDossierPoint(context, subject, [
                      for (final p in open) p.code,
                    ], i),
                  ),
                ],
              ],
            ),
          ),
          if (message != null && message.trim().isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    color: AppColors.accentPrimary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.dossierSupportFrom(
                            _day(context, dossier.reviewedAt),
                          ),
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(message),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          KorySection(l.dossierAlreadyValidated),
          KoryCard(
            child: Column(
              children: [
                for (final line in _validatedLines(l, subject, dossier))
                  _CheckLine(line),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Un bloc de la liste : le document, son état, le motif, l'action.
class _PointBlock extends StatelessWidget {
  const _PointBlock({
    required this.subject,
    required this.point,
    required this.onTap,
  });

  final DossierSubject subject;
  final DossierPoint point;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final courier = subject.isCourier;
    final refused = point.refused;
    final reason = refused
        ? ((point.message ?? '').trim().isNotEmpty
              ? point.message!
              : _reasonSentence(l, point.reasonCode, courier: courier))
        : (point.requestReason ?? '');
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _pieceTitle(l, point.code),
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (refused)
                _Tag(
                  label: courier ? l.dossierRefusedF : l.dossierRefusedM,
                  icon: Icons.close,
                  color: AppColors.feedbackDanger,
                )
              else
                _Tag(
                  label: l.dossierRequested,
                  icon: Icons.add,
                  color: AppColors.feedbackInfo,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            reason,
            style: TextStyle(
              fontSize: 15,
              height: 1.35,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          KoryButton(
            key: Key('dossier-action-${point.code}'),
            outlined: true,
            label: refused ? l.dossierReplace : l.dossierAdd,
            icon: Icons.chevron_right,
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}

// ── COU-30 · COU-31 · OFF-19 · OFF-20 · Un point à reprendre ─────────────

/// Ouvre le point [index] de [codes] : « x sur N », puis le suivant, puis la
/// relecture.
Future<void> openDossierPoint(
  BuildContext context,
  DossierSubject subject,
  List<String> codes,
  int index, {
  bool editing = false,
}) => Navigator.of(context).push(
  MaterialPageRoute(
    builder: (_) => DossierPointScreen(
      subject: subject,
      codes: codes,
      index: index,
      editing: editing,
    ),
  ),
);

class DossierPointScreen extends ConsumerStatefulWidget {
  const DossierPointScreen({
    super.key,
    required this.subject,
    required this.codes,
    required this.index,
    this.editing = false,
  });

  final DossierSubject subject;

  /// Les points à reprendre, dans l'ordre, et celui-ci.
  final List<String> codes;
  final int index;

  /// Ouvert depuis la relecture (« Modifier ») : on y revient au lieu de
  /// passer au point suivant.
  final bool editing;

  @override
  ConsumerState<DossierPointScreen> createState() => _DossierPointScreenState();
}

class _DossierPointScreenState extends ConsumerState<DossierPointScreen> {
  PickedDossierFile? _front;
  PickedDossierFile? _back;
  String? _docType;
  DateTime? _validUntil;
  late final TextEditingController _holder = TextEditingController();
  bool _busy = false;
  bool _seeded = false;

  String get _code => widget.codes[widget.index];

  @override
  void dispose() {
    _holder.dispose();
    super.dispose();
  }

  DossierPoint? _point(HonamDossier d) {
    for (final p in d.items) {
      if (p.code == _code) return p;
    }
    return null;
  }

  /// Le point déjà renseigné au serveur (reprise d'un envoi interrompu).
  void _seed(DossierPoint point) {
    if (_seeded) return;
    _seeded = true;
    _docType = point.docType ?? (_code == 'ID' ? 'CNI' : null);
    _validUntil = point.validUntil;
    if (point.holderName != null) _holder.text = point.holderName!;
  }

  Future<PickedDossierFile?> _capture() async {
    final file = await ref
        .read(dossierFilePickerProvider)
        .capture(selfie: _code == 'SELFIE');
    if (file != null) HapticFeedback.selectionClick();
    return file;
  }

  Future<void> _pickFront({bool pdf = false}) async {
    final file = pdf
        ? await ref.read(dossierFilePickerProvider).pickPdf()
        : await _capture();
    if (file != null && mounted) setState(() => _front = file);
  }

  Future<void> _pickBack() async {
    final file = await _capture();
    if (file != null && mounted) setState(() => _back = file);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _validUntil ?? DateTime(now.year + 5, now.month, now.day),
      firstDate: now,
      lastDate: DateTime(now.year + 30),
    );
    if (date != null && mounted) setState(() => _validUntil = date);
  }

  /// Le point est prêt : un nouveau fichier choisi, ou déjà envoyé.
  bool _ready(DossierPoint point) {
    if (_code == 'LICENSE') {
      final front = _front != null || point.hasFile;
      final back = _back != null || point.hasBack;
      return front && back;
    }
    final hasFile = _front != null || point.hasFile;
    if (_code == 'ORDER_REGISTRATION') {
      return hasFile && _holder.text.trim().isNotEmpty;
    }
    return hasFile;
  }

  Future<int> _upload(PickedDossierFile file) async {
    final upload = await ref
        .read(mediaRepositoryProvider)
        .upload(
          bytes: file.bytes,
          filename: file.name,
          mimeType: file.mimeType,
          messageType: file.isPdf ? 'DOCUMENT' : 'IMAGE',
          memoriser: false,
        );
    return upload.id;
  }

  Future<void> _continue(DossierPoint point) async {
    final subject = widget.subject;
    setState(() => _busy = true);
    try {
      final repository = ref.read(honamRepositoryProvider);
      // Un point déjà renseigné au serveur et non modifié ne repart pas.
      final changed =
          _front != null ||
          _back != null ||
          (_code == 'LICENSE' && _validUntil != point.validUntil) ||
          (_code == 'ORDER_REGISTRATION' &&
              _holder.text.trim() != (point.holderName ?? ''));
      if (changed) {
        final frontId = _front == null ? null : await _upload(_front!);
        final backId = _back == null ? null : await _upload(_back!);
        await repository.dossierAttach(
          subject.audience,
          _code,
          mediaId: frontId,
          backMediaId: backId,
          docType: _code == 'ID' ? _docType : null,
          validUntil: _code == 'LICENSE' ? _validUntil : null,
          holderName: _code == 'ORDER_REGISTRATION' ? _holder.text : null,
        );
      }
      ref.invalidate(dossierProvider(subject.audience));
      subject.onChanged?.call(ref);
      if (!mounted) return;
      final navigator = Navigator.of(context);
      if (widget.editing) {
        navigator.pop();
      } else if (widget.index + 1 < widget.codes.length) {
        await openDossierPoint(
          context,
          subject,
          widget.codes,
          widget.index + 1,
        );
      } else {
        await navigator.push(
          MaterialPageRoute(builder: (_) => DossierReviewScreen(subject)),
        );
      }
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _noLicense() async {
    final l = L.of(context);
    final transport = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.dossierTransportTitle),
        content: Text(l.dossierTransportBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.actionCancel),
          ),
          TextButton(
            key: const Key('dossier-transport-bike'),
            onPressed: () => Navigator.of(context).pop('VELO'),
            child: Text(l.courierTransportBikeTitle),
          ),
          TextButton(
            key: const Key('dossier-transport-walk'),
            onPressed: () => Navigator.of(context).pop('PIED'),
            child: Text(l.courierTransportWalkTitle),
          ),
        ],
      ),
    );
    if (transport == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(honamRepositoryProvider).dossierTransport(transport);
      ref.invalidate(dossierProvider(widget.subject.audience));
      widget.subject.onChanged?.call(ref);
      if (!mounted) return;
      // La demande de permis est retirée : la relecture prend la suite.
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => DossierReviewScreen(widget.subject)),
      );
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final subject = widget.subject;
    final courier = subject.isCourier;
    final dossier = ref.watch(dossierProvider(subject.audience)).valueOrNull;
    final point = dossier == null ? null : _point(dossier);
    if (point == null) {
      return KoryPage(
        title: _pieceTitle(l, _code),
        loading: dossier == null,
        body: const SizedBox(),
      );
    }
    _seed(point);
    final title = switch (_code) {
      'LICENSE' => l.dossierLicenseTitle,
      'SELFIE' => l.dossierSelfieTitle,
      'ID' => l.dossierReplaceTitleCourier,
      _ => _pieceTitle(l, _code),
    };
    return KoryPage(
      title: title,
      subtitle: l.dossierStepOf(widget.index + 1, widget.codes.length),
      footer: KoryFooter(
        children: [
          KoryButton(
            key: const Key('dossier-continue'),
            label: l.actionContinue,
            busy: _busy,
            onPressed: _ready(point) ? () => _continue(point) : null,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          HonamWizardBar(step: widget.index + 1, total: widget.codes.length),
          const SizedBox(height: 12),
          if (point.refused)
            ModuleCallout(
              tone: CalloutTone.red,
              title: courier
                  ? l.dossierBannerRefusedF(
                      _reasonShort(l, point.reasonCode, courier: true),
                    )
                  : l.dossierBannerRefusedM(
                      _reasonShort(l, point.reasonCode, courier: false),
                    ),
              text: (point.message ?? '').trim().isNotEmpty
                  ? point.message!
                  : _reasonSentence(l, point.reasonCode, courier: courier),
            )
          else
            ModuleCallout(
              tone: CalloutTone.blue,
              title: l.dossierWhyTitle,
              text: point.requestReason ?? '',
            ),
          const SizedBox(height: 14),
          ..._form(l, point),
        ],
      ),
    );
  }

  List<Widget> _form(L l, DossierPoint point) {
    switch (_code) {
      case 'ID':
        return [
          Row(
            children: [
              for (final type in const ['CNI', 'PASSPORT', 'VOTER']) ...[
                if (type != 'CNI') const SizedBox(width: 8),
                Expanded(
                  child: _TypeChip(
                    key: Key('dossier-type-$type'),
                    label: switch (type) {
                      'CNI' => l.courierDocCni,
                      'PASSPORT' => l.courierDocPassport,
                      _ => l.courierDocVoter,
                    },
                    selected: _docType == type,
                    onTap: () => setState(() => _docType = type),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          _CaptureTile(
            key: const Key('dossier-capture-front'),
            done: _front != null || point.hasFile,
            label: l.dossierTakePhoto,
            doneLabel: l.dossierCapturedReadable(switch (_docType) {
              'PASSPORT' => l.courierDocPassport,
              'VOTER' => l.courierDocVoter,
              _ => l.courierDocCni,
            }),
            onTap: _pickFront,
          ),
          const SizedBox(height: 12),
          _Tips([l.dossierIdTip1, l.dossierIdTip2, l.dossierIdTip3]),
          const SizedBox(height: 12),
          _Note(l.dossierCourierDeleteNote),
        ];
      case 'SELFIE':
        return [
          _CaptureTile(
            key: const Key('dossier-capture-front'),
            done: _front != null || point.hasFile,
            label: l.dossierTakePhoto,
            doneLabel: l.dossierCapturedReadable(l.dossierPieceSelfie),
            onTap: _pickFront,
          ),
          const SizedBox(height: 12),
          _Tips([l.dossierSelfieTip1, l.dossierSelfieTip2]),
          const SizedBox(height: 12),
          _Note(l.dossierCourierDeleteNote),
        ];
      case 'LICENSE':
        return [
          Row(
            children: [
              Expanded(
                child: _CaptureTile(
                  key: const Key('dossier-capture-front'),
                  done: _front != null || point.hasFile,
                  label: l.dossierPhotoFront,
                  doneLabel: l.dossierFrontReadable,
                  onTap: _pickFront,
                  tall: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CaptureTile(
                  key: const Key('dossier-capture-back'),
                  done: _back != null || point.hasBack,
                  label: l.dossierPhotoBack,
                  doneLabel: l.dossierBackReadable,
                  onTap: _pickBack,
                  tall: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            l.dossierValidUntil,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          InkWell(
            key: const Key('dossier-valid-until'),
            onTap: _pickDate,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _validUntil == null
                          ? '—'
                          : DateFormat.yMd(
                              Localizations.localeOf(context).toLanguageTag(),
                            ).format(_validUntil!),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.dossierValidUntilHint,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          _Tips([l.dossierLicenseTip1, l.dossierLicenseTip2]),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              key: const Key('dossier-no-license'),
              onPressed: _busy ? null : _noLicense,
              child: Text(
                l.dossierNoLicense,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ];
      case 'ORDER_REGISTRATION':
        return [
          Text(
            l.dossierHolder,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          TextField(
            key: const Key('dossier-holder'),
            controller: _holder,
            textCapitalization: TextCapitalization.words,
            inputFormatters: [LengthLimitingTextInputFormatter(120)],
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.dossierHolderHint,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          Text(
            l.dossierOrderAccepted,
            style: TextStyle(color: AppColors.textSecondary, height: 1.35),
          ),
          const SizedBox(height: 12),
          ..._pharmacyPick(l, point),
        ];
      default: // AUTHORIZATION
        return [
          ..._pharmacyPick(l, point),
          const SizedBox(height: 12),
          _Tips([l.dossierAuthTip1, l.dossierAuthTip2, l.dossierAuthTip3]),
          const SizedBox(height: 12),
          _Note(l.dossierPharmacyDeleteNote),
        ];
    }
  }

  /// « Photographier » / « Choisir un PDF », puis la carte du fichier.
  List<Widget> _pharmacyPick(L l, DossierPoint point) => [
    Row(
      children: [
        Expanded(
          child: KoryButton(
            key: const Key('dossier-photograph'),
            outlined: true,
            icon: Icons.photo_camera_outlined,
            label: l.dossierPhotograph,
            onPressed: () => _pickFront(),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: KoryButton(
            key: const Key('dossier-pdf'),
            outlined: true,
            icon: Icons.description_outlined,
            label: l.dossierChoosePdf,
            onPressed: () => _pickFront(pdf: true),
          ),
        ),
      ],
    ),
    if (_front != null || point.hasFile) ...[
      const SizedBox(height: 12),
      KoryCard(
        key: const Key('dossier-file-card'),
        child: Row(
          children: [
            Icon(
              _front?.isPdf ?? false
                  ? Icons.picture_as_pdf_outlined
                  : Icons.description_outlined,
              size: 30,
              color: AppColors.accentPrimary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _front?.name ?? _pieceTitle(l, _code),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    l.dossierFileAdded(
                      _front?.isPdf ?? false ? 'PDF' : _pieceTitle(l, _code),
                    ),
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            _Tag(
              label: l.dossierReadable,
              icon: Icons.check,
              color: AppColors.feedbackSuccess,
            ),
          ],
        ),
      ),
    ],
  ];
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppColors.accentPrimary : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected ? AppColors.accentPrimary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: selected ? Colors.white : AppColors.textPrimary,
        ),
      ),
    ),
  );
}

/// La zone de prise de vue : en pointillés tant qu'elle est vide, verte et
/// « lisible » une fois la photo prise.
class _CaptureTile extends StatelessWidget {
  const _CaptureTile({
    super.key,
    required this.done,
    required this.label,
    required this.doneLabel,
    required this.onTap,
    this.tall = false,
  });

  final bool done;
  final String label;
  final String doneLabel;
  final VoidCallback onTap;
  final bool tall;

  @override
  Widget build(BuildContext context) {
    final ink = done ? AppColors.feedbackSuccess : AppColors.accentPrimaryDark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: tall ? 96 : 110,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: done
              ? AppColors.feedbackSuccess.withValues(alpha: 0.12)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: done ? Colors.transparent : AppColors.accentPrimary,
            width: 1.2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              done ? Icons.description_outlined : Icons.photo_camera_outlined,
              color: ink,
            ),
            const SizedBox(height: 6),
            Text(
              done ? doneLabel : label,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w700, color: ink),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tips extends StatelessWidget {
  const _Tips(this.lines);

  final List<String> lines;

  @override
  Widget build(BuildContext context) => KoryCard(
    child: Column(children: [for (final line in lines) _CheckLine(line)]),
  );
}

class _Note extends StatelessWidget {
  const _Note(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => KoryCard(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 20, color: AppColors.accentPrimary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: AppColors.textSecondary, height: 1.35),
          ),
        ),
      ],
    ),
  );
}

// ── COU-32 · OFF-21 · Vérifier et renvoyer ───────────────────────────────

class DossierReviewScreen extends ConsumerStatefulWidget {
  const DossierReviewScreen(this.subject, {super.key});

  final DossierSubject subject;

  @override
  ConsumerState<DossierReviewScreen> createState() =>
      _DossierReviewScreenState();
}

class _DossierReviewScreenState extends ConsumerState<DossierReviewScreen> {
  bool _certified = false;
  bool _busy = false;

  Future<void> _send(HonamDossier dossier) async {
    final subject = widget.subject;
    setState(() => _busy = true);
    try {
      final sent = await ref
          .read(honamRepositoryProvider)
          .dossierResubmit(subject.audience, certified: _certified);
      ref.invalidate(dossierProvider(subject.audience));
      subject.onChanged?.call(ref);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => DossierSentScreen(
            subject: subject,
            count: dossier.openItems.length,
            reviewedAt: dossier.reviewedAt,
            reviewDueAt: sent.reviewDueAt,
            reviewHours: sent.reviewHours,
          ),
        ),
      );
    } catch (_) {
      if (mounted) koryFailed(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _line(L l, DossierPoint point) {
    switch (point.code) {
      case 'ID':
        return l.dossierFileAdded(switch (point.docType) {
          'PASSPORT' => l.courierDocPassport,
          'VOTER' => l.courierDocVoter,
          _ => l.courierDocCni,
        });
      case 'LICENSE':
        final until = point.validUntil;
        return until == null
            ? l.dossierFileAdded(l.dossierPieceLicense)
            : l.dossierLineLicense('${until.year}');
      case 'ORDER_REGISTRATION':
        return l.dossierFileAdded(
          (point.holderName ?? '').isEmpty
              ? l.dossierPieceOrder
              : point.holderName!,
        );
      default:
        return l.dossierFileAdded(_pieceTitle(l, point.code));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final subject = widget.subject;
    final courier = subject.isCourier;
    final dossier = ref.watch(dossierProvider(subject.audience)).valueOrNull;
    if (dossier == null) {
      return KoryPage(
        title: l.dossierReviewTitle,
        loading: true,
        body: const SizedBox(),
      );
    }
    final points = dossier.openItems;
    final allTreated = points.every((p) => p.treated);
    // AC-HON-20 : chaque point traité ET la case cochée.
    final canSend = allTreated && _certified && !_busy;
    return KoryPage(
      title: l.dossierReviewTitle,
      subtitle: courier ? l.dossierSubCourier : null,
      footer: KoryFooter(
        children: [
          KoryButton(
            key: const Key('dossier-resend'),
            label: courier ? l.dossierResendCourier : l.dossierResendPharmacy,
            busy: _busy,
            onPressed: canSend ? () => _send(dossier) : null,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            courier
                ? l.dossierReviewIntroCourier
                : l.dossierReviewIntroPharmacy,
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          KorySection(l.dossierToReverify(points.length)),
          KoryCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < points.length; i++) ...[
                  if (i > 0) const HonamHairline(),
                  _ReviewRow(
                    point: points[i],
                    title: _pieceTitle(l, points[i].code),
                    line: _line(l, points[i]),
                    onModify: () => openDossierPoint(
                      context,
                      subject,
                      [for (final p in points) p.code],
                      i,
                      editing: true,
                    ),
                  ),
                ],
              ],
            ),
          ),
          KorySection(l.dossierValidatedUnchanged),
          KoryCard(
            child: Column(
              children: [
                for (final line in _validatedLines(l, subject, dossier))
                  _CheckLine(line),
              ],
            ),
          ),
          const SizedBox(height: 14),
          InkWell(
            key: const Key('dossier-certify'),
            onTap: () => setState(() => _certified = !_certified),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: _certified,
                  onChanged: (value) =>
                      setState(() => _certified = value ?? false),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      courier
                          ? l.dossierCertifyCourier
                          : l.dossierCertifyPharmacy,
                      style: const TextStyle(fontSize: 16, height: 1.35),
                    ),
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

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.point,
    required this.title,
    required this.line,
    required this.onModify,
  });

  final DossierPoint point;
  final String title;
  final String line;
  final VoidCallback onModify;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final treated = point.treated;
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor:
                (treated
                        ? AppColors.feedbackSuccess
                        : AppColors.feedbackWarning)
                    .withValues(alpha: 0.14),
            child: Icon(
              Icons.description_outlined,
              color: treated
                  ? AppColors.feedbackSuccess
                  : AppColors.feedbackWarning,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                if (treated)
                  _Tag(
                    label: l.dossierNew,
                    icon: Icons.check,
                    color: AppColors.feedbackSuccess,
                  )
                else
                  _Tag(
                    label: l.dossierToProvide,
                    icon: Icons.add,
                    color: AppColors.feedbackWarning,
                  ),
                const SizedBox(height: 4),
                Text(
                  treated ? line : '',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            key: Key('dossier-modify-${point.code}'),
            onPressed: onModify,
            child: Text(
              l.dossierModify,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

// ── COU-33 · OFF-22 · Dossier renvoyé ────────────────────────────────────

class DossierSentScreen extends ConsumerWidget {
  const DossierSentScreen({
    super.key,
    required this.subject,
    required this.count,
    this.reviewedAt,
    this.reviewDueAt,
    this.reviewHours = 48,
  });

  final DossierSubject subject;

  /// Le nombre de documents changés.
  final int count;
  final DateTime? reviewedAt;
  final DateTime? reviewDueAt;
  final int reviewHours;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final courier = subject.isCourier;
    final now = DateTime.now();
    final due = reviewDueAt ?? now.add(Duration(hours: reviewHours));
    final steps = <({String title, String sub, bool done})>[
      (
        title: courier ? l.dossierTlSentCourier : l.dossierTlSentPharmacy,
        sub: subject.appliedAt == null
            ? ''
            : '${_day(context, subject.appliedAt)}, '
                  '${_time(context, subject.appliedAt!)}',
        done: true,
      ),
      (
        title: l.dossierTlResume,
        sub: l.dossierTlResumeSub(_day(context, reviewedAt), count),
        done: true,
      ),
      (
        title: l.dossierSentTitle,
        sub: l.dossierTodayAt(_time(context, now)),
        done: true,
      ),
      (
        title: l.dossierTlRecheck,
        sub: l.dossierTlRecheckSub(_dayAndTime(context, due)),
        done: false,
      ),
      (
        title: courier ? l.dossierTlCourierEnd : l.dossierTlPharmacyEnd,
        sub: courier ? l.dossierTlCourierEndSub : l.dossierTlPharmacyEndSub,
        done: false,
      ),
    ];
    return KoryPage(
      title: l.dossierSentTitle,
      subtitle: courier ? l.dossierSubCourier : _subtitle(l, subject),
      footer: KoryFooter(
        children: [
          KoryButton(
            key: const Key('dossier-done'),
            label: l.courierDone,
            onPressed: () {
              ref.invalidate(courierStatusProvider);
              subject.onChanged?.call(ref);
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          HonamRoundIcon(icon: Icons.check, color: AppColors.feedbackSuccess),
          const SizedBox(height: 14),
          Text(
            courier
                ? l.dossierSentIntroCourier(count, reviewHours)
                : l.dossierSentIntroPharmacy(count, reviewHours),
            style: TextStyle(
              fontSize: 16.5,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          KoryCard(
            child: Column(
              children: [
                for (var i = 0; i < steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Dot(
                          done: steps[i].done,
                          index: i + 1,
                          current: i == 3,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                steps[i].title,
                                style: const TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                steps[i].sub,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _Note(courier ? l.dossierSentNoteCourier : l.dossierSentNotePharmacy),
        ],
      ),
    );
  }
}

/// Un temps de la frise : coche verte, horloge pour le temps en cours,
/// numéro pour la suite.
class _Dot extends StatelessWidget {
  const _Dot({required this.done, required this.index, required this.current});

  final bool done;
  final int index;
  final bool current;

  @override
  Widget build(BuildContext context) {
    if (done) {
      return CircleAvatar(
        radius: 18,
        backgroundColor: AppColors.feedbackSuccess,
        child: const Icon(Icons.check, size: 20, color: Colors.white),
      );
    }
    if (current) {
      return CircleAvatar(
        radius: 18,
        backgroundColor: AppColors.feedbackWarning.withValues(alpha: 0.14),
        child: Icon(Icons.history, size: 20, color: AppColors.feedbackWarning),
      );
    }
    return CircleAvatar(
      radius: 18,
      backgroundColor: AppColors.surfaceElevated,
      child: Text(
        '$index',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
