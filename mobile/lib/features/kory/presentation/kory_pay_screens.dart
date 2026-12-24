import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../data/kory_model.dart';
import '../../auth/presentation/auth_controller.dart';
import 'kory_controller.dart';
import 'kory_currency.dart';
import 'kory_draft.dart';
import 'kory_screen.dart' show KoryStatusPill;
import 'kory_ui.dart';
import 'kory_wero.dart';
import 'kory_wallet.dart';

/// Ouvre « Contribuer » (KOR-2), puis « J'ai envoyé » (KOR-3). Au retour,
/// relit la collecte et dit que la contribution est déclarée.
Future<void> openKoryContribute(
  BuildContext context,
  WidgetRef ref,
  KoryPot pot, {
  int? amount,
}) async {
  final declared = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (_) => KoryContributeScreen(pot: pot, amount: amount),
    ),
  );
  if (declared == true && context.mounted) {
    refreshKory(ref, potId: pot.id);
    koryToast(context, L.of(context).koryDeclared);
  }
}

/// Ouvre directement « J'ai envoyé » (KOR-3) : le versement est déjà parti
/// (KOR-16 « J'ai déjà envoyé »). Au retour, relit la collecte.
Future<void> openKoryDeclare(
  BuildContext context,
  WidgetRef ref,
  KoryPot pot, {
  required int amount,
}) async {
  final declared = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      builder: (_) => KoryDeclareScreen(pot: pot, amount: amount),
    ),
  );
  if (declared == true && context.mounted) {
    refreshKory(ref, potId: pot.id);
    koryToast(context, L.of(context).koryDeclared);
  }
}

/// Le montant proposé : ce que l'échéance, le tour ou l'engagement attend.
int _suggested(KoryPot pot) {
  final next = pot.cotisation?.myNext;
  if (next != null) return next.amount;
  if (pot.amountPerMember != null) return pot.amountPerMember!;
  final remaining = pot.myPledge?.remaining ?? 0;
  return remaining > 0 ? remaining : 10000;
}

/// À qui l'on envoie : le collecteur, ou le bénéficiaire du tour.
String _recipient(KoryPot pot) => pot.collectorName ?? '—';

// ── KOR-2 · Contribuer ───────────────────────────────────────────────────

class KoryContributeScreen extends ConsumerStatefulWidget {
  const KoryContributeScreen({super.key, required this.pot, this.amount});

  final KoryPot pot;
  final int? amount;

  @override
  ConsumerState<KoryContributeScreen> createState() =>
      _KoryContributeScreenState();
}

class _KoryContributeScreenState extends ConsumerState<KoryContributeScreen> {
  static const _presets = [5000, 10000, 20000];
  late final _amount = TextEditingController(
    text: '${widget.amount ?? _suggested(widget.pot)}',
  );

  int get _value => int.tryParse(_amount.text.replaceAll(' ', '')) ?? 0;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) koryToast(context, L.of(context).koryCopied);
  }

  Future<void> _next() async {
    final l = L.of(context);
    if (_value < 1) {
      koryToast(context, l.koryNeedAmount);
      return;
    }
    final done = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => KoryDeclareScreen(pot: widget.pot, amount: _value),
      ),
    );
    if (done == true && mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pot = widget.pot;
    final wallet = KoryWallet.of(pot.collectorPhone);
    final reference = koryReference(pot);
    final currency = ref.watch(koryCurrencyProvider);
    final phone = ref.watch(authControllerProvider).user?.phone;
    final presets = {..._presets, _suggested(pot)}.toList()..sort();
    return KoryPage(
      title: l.koryHomeContribute,
      subtitle: pot.title,
      footer: KoryFooter(
        children: [KoryButton(label: l.koryXISent, onPressed: _next)],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // Kory 2 / 2b : la devise d'après l'indicatif, modifiable.
          KoryCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor: AppColors.accentPrimary.withValues(
                    alpha: 0.12,
                  ),
                  child: Text(
                    currency.symbol,
                    style: TextStyle(
                      fontSize: currency.symbol.length > 1 ? 10 : 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accentPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.koryCurYourCurrency(koryDialPrefix(phone).trim()),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        currency.label(l),
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => KoryCurrencyScreen(subtitle: pot.title),
                    ),
                  ),
                  child: Text(l.koryCurChange),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          KoryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currency.isCfa
                      ? l.koryXAmount
                      : l.koryCurAmountToReceive(_recipient(pot)),
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                TextField(
                  contextMenuBuilder: pokouContextMenuBuilder,
                  controller: _amount,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (_) => setState(() {}),
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    suffixText: 'FCFA',
                  ),
                ),
                if (currency == KoryCurrency.eur && _value > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      l.koryCurEquivalent(koryEuros(context, _value)),
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                else if (!currency.isCfa)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      l.koryCurEquivalentOther,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final value in presets)
                      ChoiceChip(
                        label: Text(formatFcfa(value)),
                        selected: value == _value,
                        showCheckmark: false,
                        onSelected: (_) =>
                            setState(() => _amount.text = '$value'),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (currency.isCfa)
            ..._localRecipient(context, pot, wallet, reference)
          else
            ..._internationalRecipient(context, pot, currency, reference),
        ],
      ),
    );
  }

  /// Franc CFA : le compte Mobile Money du collecteur, comme aujourd'hui.
  List<Widget> _localRecipient(
    BuildContext context,
    KoryPot pot,
    KoryWallet? wallet,
    String reference,
  ) {
    final l = L.of(context);
    return [
      KorySection(l.korySendTo),
      KoryCard(
        child: Column(
          children: [
            KoryPersonRow(
              name: _recipient(pot),
              trailing: const KoryVerifiedPill(),
              subtitle: pot.isCollector && !pot.isTontine
                  ? l.koryCollectorIsYou
                  : wallet?.label,
            ),
            if (pot.collectorZone == 'UEMOA' && !pot.isCollector)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    l.koryAccAcceptsAllZone,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            Divider(height: 20, color: AppColors.border),
            _ReferenceRow(reference: reference, onCopy: _copy),
          ],
        ),
      ),
      if (pot.collectorWeroId != null && !pot.isCollector) ...[
        const SizedBox(height: 12),
        KoryWeroInstruction(weroId: pot.collectorWeroId!),
      ],
      const SizedBox(height: 12),
      KoryNotice(tone: KoryTone.warning, text: l.koryXNoTransferNotice),
      const SizedBox(height: 16),
      // Les trois chemins vers son compte, en lignes à chevron : l'appli
      // de l'opérateur, son menu USSD, ou le numéro à coller ailleurs.
      if (wallet != null)
        KoryRowsCard(
          children: [
            if (wallet.operator != null)
              KoryChevronRow(
                label: l.koryMqOpenOperatorApp(wallet.operator!),
                onTap: () async {
                  final ok = await wallet.openApp();
                  if (!ok && context.mounted) koryFailed(context);
                },
              ),
            if (wallet.ussd != null)
              KoryChevronRow(
                label: l.koryMqDialUssd,
                trailing: l.koryMqPrefilled,
                onTap: () async {
                  final ok = await wallet.dialUssd();
                  if (!ok && context.mounted) koryFailed(context);
                },
              ),
            KoryChevronRow(
              label: l.koryCopyPhone,
              onTap: () => _copy(wallet.phone),
            ),
          ],
        ),
    ];
  }

  /// Kory 2b : depuis l'Europe (ou une autre devise). Le relais d'abord,
  /// s'il y en a un qui a accepté ; sinon, le compte du collecteur ; puis,
  /// toujours, le compte Mobile Money du collecteur via un service de
  /// transfert international. Seul le montant reçu, en FCFA, est compté.
  List<Widget> _internationalRecipient(
    BuildContext context,
    KoryPot pot,
    KoryCurrency currency,
    String reference,
  ) {
    final l = L.of(context);
    final collector = _recipient(pot);
    final wallet = KoryWallet.of(pot.collectorPhone);
    final europe = currency == KoryCurrency.eur;
    final accounts = [
      if (europe)
        for (final a in pot.receptionAccounts)
          if (a.status != 'PENDING') a,
    ];
    final relay = accounts.where((a) => a.isRelay).firstOrNull;
    final own = accounts.where((a) => !a.isRelay).firstOrNull;
    final first = relay ?? own;
    final amount = formatFcfa(_value);
    return [
      if (first != null) ...[
        KoryCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      relay != null
                          ? l.koryAccSimplest
                          : l.koryAccDirectOnlyTo(collector),
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  if (relay != null)
                    KoryStatusPill(
                      icon: Icons.swap_horiz,
                      label: l.koryAccOneTransfer,
                      color: AppColors.feedbackSuccess,
                    ),
                ],
              ),
              const SizedBox(height: 6),
              KoryPersonRow(
                name: first.holderName,
                trailing: const KoryVerifiedPill(),
                subtitle: relay != null
                    ? l.koryAccRelayEurope(_accountDetails(l, first))
                    : _accountDetails(l, first),
              ),
              if (relay != null) ...[
                const SizedBox(height: 6),
                Text(
                  l.koryAccRelayExplain(first.holderName, collector),
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.35,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              _ReferenceRow(reference: reference, onCopy: _copy),
              if (first.identifier.isNotEmpty)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: () => _copy(first.identifier),
                    icon: const Icon(Icons.copy_outlined, size: 18),
                    label: Text(
                      first.isIban ? l.koryAccCopyIban : l.koryWeroCopy,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
      KoryCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (first != null)
              Text(
                l.koryAccDirectlyTo(collector),
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            KoryPersonRow(
              name: collector,
              trailing: const KoryVerifiedPill(),
              subtitle: wallet?.label,
            ),
            const SizedBox(height: 6),
            Text(
              l.koryAccDirectIntl(wallet?.operator ?? 'Mobile Money', amount),
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.35,
              ),
            ),
            if (first == null) ...[
              const SizedBox(height: 10),
              _ReferenceRow(reference: reference, onCopy: _copy),
            ],
          ],
        ),
      ),
      const SizedBox(height: 12),
      KoryNotice(
        tone: KoryTone.warning,
        text: l.koryAccNoticeIntl(first?.holderName ?? collector),
      ),
    ];
  }
}

/// « Wero · +33 6 •• •• 58 09 », ou « ou virement à son IBAN · FR76 •• 0042 »
/// quand le compte est un IBAN.
String _accountDetails(L l, KoryReceptionAccount a) =>
    a.isIban ? l.koryAccOrIban(a.masked) : 'Wero · ${a.masked}';

class _ReferenceRow extends StatelessWidget {
  const _ReferenceRow({required this.reference, required this.onCopy});

  final String reference;
  final void Function(String) onCopy;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.koryXReferenceLabel,
                style: TextStyle(color: AppColors.textSecondary),
              ),
              Text(
                reference,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: l.koryCopyReference,
          icon: const Icon(Icons.copy_outlined),
          onPressed: () => onCopy(reference),
        ),
      ],
    );
  }
}

// ── KOR-3 · J'ai envoyé ──────────────────────────────────────────────────

class KoryDeclareScreen extends ConsumerStatefulWidget {
  const KoryDeclareScreen({super.key, required this.pot, required this.amount});

  final KoryPot pot;
  final int amount;

  @override
  ConsumerState<KoryDeclareScreen> createState() => _KoryDeclareScreenState();
}

class _KoryDeclareScreenState extends ConsumerState<KoryDeclareScreen> {
  final _reference = TextEditingController();
  final _note = TextEditingController();
  final _sentAt = DateTime.now();
  Uint8List? _capture;
  bool _busy = false;

  @override
  void dispose() {
    _reference.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickCapture() async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 2000,
    );
    if (photo == null) return;
    final bytes = await photo.readAsBytes();
    if (mounted) setState(() => _capture = bytes);
  }

  /// Même règle que le serveur (`_clean_reference`) : 4 à 40 caractères,
  /// format libre — chaque opérateur a le sien.
  static const _refMin = 4;
  static const _refMax = 40;
  bool _showRefError = false;

  String get _cleanReference =>
      _reference.text.trim().split(RegExp(r'\s+')).join(' ');

  /// La référence est obligatoire quand quelqu'un d'autre confirme : c'est
  /// elle qu'il cherche dans ses SMS avant de valider.
  bool get _needsReference =>
      !(widget.pot.isCollector && !widget.pot.isTontine);

  bool get _referenceOk {
    final length = _cleanReference.length;
    return length >= _refMin && length <= _refMax;
  }

  Future<void> _submit() async {
    if (_needsReference && !_referenceOk) {
      setState(() => _showRefError = true);
      return;
    }
    setState(() => _busy = true);
    try {
      int? proof;
      final capture = _capture;
      if (capture != null) {
        final uploaded = await ref
            .read(mediaRepositoryProvider)
            .upload(
              bytes: capture,
              filename: 'kory-preuve.jpg',
              mimeType: 'image/jpeg',
              messageType: 'IMAGE',
            );
        proof = uploaded.id;
      }
      await ref
          .read(koryRepositoryProvider)
          .declare(
            widget.pot.id,
            amount: widget.amount,
            walletReference: _cleanReference,
            periodLabel: widget.pot.cotisation?.myNext?.label,
            note: _note.text.trim(),
            proofMediaId: proof,
          );
      HapticFeedback.lightImpact();
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      koryFailed(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pot = widget.pot;
    final wallet = KoryWallet.of(pot.collectorPhone);
    final recipient = _recipient(pot);
    final selfCollected = pot.isCollector && !pot.isTontine;
    return KoryPage(
      title: l.koryXISent,
      subtitle: [
        l.koryXAmountTo(formatFcfa(widget.amount), recipient),
        if (wallet?.operator != null) wallet!.operator!,
      ].join(' · '),
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.koryDeclareTitle,
            busy: _busy,
            onPressed: _submit,
          ),
        ],
      ),
      body: AbsorbPointer(
        absorbing: _busy,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            TextField(
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _reference,
              maxLength: _refMax,
              textCapitalization: TextCapitalization.characters,
              onChanged: (_) {
                if (_showRefError) setState(() {});
              },
              decoration: InputDecoration(
                labelText: _needsReference
                    ? l.koryXTransactionRefRequired
                    : l.koryXTransactionRef,
                helperText: l.koryXTransactionRefHelp,
                helperMaxLines: 2,
                errorText: _showRefError && _needsReference && !_referenceOk
                    ? l.koryXTransactionRefError(_refMin, _refMax)
                    : null,
                errorMaxLines: 2,
              ),
            ),
            const SizedBox(height: 8),
            KoryCard(
              onTap: _pickCapture,
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  if (_capture != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(
                        _capture!,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      color: AppColors.accentPrimary,
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _capture == null
                          ? l.koryAddSmsCapture
                          : l.koryXCaptureAdded,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (_capture != null)
                    IconButton(
                      tooltip: l.koryXRemoveCapture,
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() => _capture = null),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _note,
              maxLength: 280,
              decoration: InputDecoration(labelText: l.koryNote),
            ),
            KoryCard(
              child: Column(
                children: [
                  KoryLine(l.koryXSentAt, l.koryXTodayAt(koryTime(_sentAt))),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l.koryXStatusAfter,
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                      koryStatusPill(
                        l,
                        selfCollected ? 'CONFIRMED' : 'DECLARED',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            KoryNotice(
              text: selfCollected
                  ? l.koryCollectorIsYou
                  : l.koryXDeclaredUntil(recipient),
            ),
          ],
        ),
      ),
    );
  }
}
