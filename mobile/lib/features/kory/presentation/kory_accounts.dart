import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/kory_model.dart';
import 'kory_draft.dart';
import 'kory_people_picker.dart';
import 'kory_screen.dart' show KoryStatusPill;
import 'kory_ui.dart';
import 'kory_wallet.dart';

/// Comptes de réception par zone (maquette Kory 6, 2b).
///
/// Un par zone : le compte Mobile Money du collecteur sert toute la zone
/// UEMOA ; pour l'Europe on ajoute Wero ou un IBAN, tenu par le collecteur ou
/// par un RELAIS facultatif qui regroupe les versements et envoie un seul
/// transfert. Rien ne transite par Pokou : ce sont des instructions.

/// Ouvre la feuille « Compte de réception en Europe » ; renvoie le compte
/// saisi, ou `null`.
Future<KoryAccountDraft?> showKoryAccountSheet(
  BuildContext context, {
  Set<int> excludedUserIds = const {},
}) => showModalBottomSheet<KoryAccountDraft>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _AccountSheet(excludedUserIds: excludedUserIds),
);

class _AccountSheet extends StatefulWidget {
  const _AccountSheet({required this.excludedUserIds});

  final Set<int> excludedUserIds;

  @override
  State<_AccountSheet> createState() => _AccountSheetState();
}

class _AccountSheetState extends State<_AccountSheet> {
  String _method = 'WERO';
  bool _viaRelay = false;
  KoryPickable? _relay;
  final _identifier = TextEditingController();

  @override
  void dispose() {
    _identifier.dispose();
    super.dispose();
  }

  Future<void> _pickRelay() async {
    final picked = await Navigator.of(context).push<List<KoryPickable>>(
      MaterialPageRoute(
        builder: (_) =>
            KoryContactsPicker(alreadyUserIds: widget.excludedUserIds),
      ),
    );
    final first = picked?.where((p) => p.userId != null).firstOrNull;
    if (first != null && mounted) setState(() => _relay = first);
  }

  void _save() {
    final l = L.of(context);
    final value = _identifier.text.trim();
    if (value.length < 5 || (_viaRelay && _relay == null)) {
      koryToast(context, l.koryAccInvalid);
      return;
    }
    Navigator.of(context).pop(
      KoryAccountDraft(
        method: _method,
        identifier: value,
        relayUserId: _viaRelay ? _relay?.userId : null,
        relayName: _viaRelay ? _relay?.name : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l.koryAccAddTitle,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'WERO', label: Text('Wero')),
                ButtonSegment(value: 'IBAN', label: Text(l.koryAccIdIban)),
              ],
              selected: {_method},
              onSelectionChanged: (v) => setState(() => _method = v.first),
            ),
            const SizedBox(height: 12),
            TextField(
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _identifier,
              autofocus: true,
              maxLength: 254,
              textCapitalization: _method == 'IBAN'
                  ? TextCapitalization.characters
                  : TextCapitalization.none,
              keyboardType: _method == 'IBAN'
                  ? TextInputType.text
                  : TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: _method == 'IBAN'
                    ? l.koryAccIdIban
                    : l.koryAccIdWero,
                counterText: '',
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.koryAccViaRelay),
              subtitle: Text(l.koryAccRelayHint),
              value: _viaRelay,
              onChanged: (v) => setState(() => _viaRelay = v),
            ),
            if (_viaRelay)
              KoryChevronRow(
                label: _relay?.name ?? l.koryAccChooseRelay,
                onTap: _pickRelay,
              ),
            const SizedBox(height: 12),
            KoryButton(label: l.koryAccSave, onPressed: _save),
          ],
        ),
      ),
    );
  }
}

/// Le titre « Comptes de réception · un par zone » et ses lignes. [draft]
/// vide : la collecte existe (lignes du serveur, [accounts]).
class KoryReceptionRows extends ConsumerWidget {
  const KoryReceptionRows({
    super.key,
    this.draft,
    this.accounts = const [],
    this.onAdd,
    this.onRemoveDraft,
    this.onRemove,
    this.onAnswer,
  });

  /// Création : les comptes pas encore envoyés au serveur.
  final List<KoryAccountDraft>? draft;
  final List<KoryReceptionAccount> accounts;
  final VoidCallback? onAdd;
  final void Function(KoryAccountDraft)? onRemoveDraft;
  final void Function(KoryReceptionAccount)? onRemove;
  final void Function(KoryReceptionAccount, bool)? onAnswer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final me = ref.watch(authControllerProvider).user;
    final wallet = KoryWallet.of(me?.phone);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KorySection(l.koryAccTitle, trailing: l.koryAccOnePerZone),
        KoryCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              if (draft != null)
                _AccountLine(
                  caption: l.koryAccWestAfrica,
                  title: [l.koryYou, ?wallet?.shortLabel].join(' · '),
                  pill: KoryStatusPill(
                    icon: Icons.verified_outlined,
                    label: l.koryAccVerified,
                    color: AppColors.feedbackSuccess,
                  ),
                ),
              for (final a in draft ?? const <KoryAccountDraft>[])
                _AccountLine(
                  caption: a.relayName != null
                      ? l.koryAccRelayOptional
                      : l.koryAccEuropeDirect,
                  title: [
                    a.relayName ?? l.koryYou,
                    a.isIban ? l.koryAccIdIban : 'Wero',
                  ].join(' · '),
                  subtitle: a.relayName != null
                      ? l.koryAccSingleTransfer
                      : null,
                  pill: a.relayName == null
                      ? null
                      : KoryStatusPill(
                          icon: Icons.hourglass_top,
                          label: l.koryAccPending,
                          color: AppColors.securityWarning,
                        ),
                  onRemove: onRemoveDraft == null
                      ? null
                      : () => onRemoveDraft!(a),
                ),
              for (final a in accounts)
                _AccountLine(
                  caption: a.isRelay
                      ? l.koryAccRelayOptional
                      : l.koryAccEuropeDirect,
                  title: [
                    a.isMine ? l.koryYou : a.holderName,
                    a.isIban ? l.koryAccIdIban : 'Wero',
                    a.masked,
                  ].join(' · '),
                  subtitle: a.isRelay ? l.koryAccSingleTransfer : null,
                  pill: a.isRelay
                      ? KoryStatusPill(
                          icon: a.pending
                              ? Icons.hourglass_top
                              : Icons.check_circle_outline,
                          label: a.pending
                              ? l.koryAccPending
                              : l.koryAccAccepted,
                          color: a.pending
                              ? AppColors.securityWarning
                              : AppColors.feedbackSuccess,
                        )
                      : null,
                  onRemove: a.canRemove && onRemove != null
                      ? () => onRemove!(a)
                      : null,
                  answer: a.isRelay && a.pending && a.isMine && onAnswer != null
                      ? (accept) => onAnswer!(a, accept)
                      : null,
                ),
              if (onAdd != null)
                InkWell(
                  onTap: onAdd,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      children: [
                        Icon(Icons.add, color: AppColors.accentPrimary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l.koryAccAdd,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.accentPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AccountLine extends StatelessWidget {
  const _AccountLine({
    required this.caption,
    required this.title,
    this.subtitle,
    this.pill,
    this.onRemove,
    this.answer,
  });

  final String caption;
  final String title;
  final String? subtitle;
  final Widget? pill;
  final VoidCallback? onRemove;
  final void Function(bool accept)? answer;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      caption,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              ?pill,
              if (onRemove != null)
                IconButton(
                  tooltip: l.koryAccRemove,
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: onRemove,
                ),
            ],
          ),
          if (answer != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: KoryButton(
                    label: l.koryAccAccept,
                    onPressed: () => answer!(true),
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () => answer!(false),
                  child: Text(l.koryAccDecline),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
