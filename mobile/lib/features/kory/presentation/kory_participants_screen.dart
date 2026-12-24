import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/kory_model.dart';
import 'kory_draft.dart';
import 'kory_screen.dart';
import 'kory_ui.dart';
import 'kory_controller.dart';
import 'kory_people_picker.dart';
import '../../../core/widgets/pokou_context_menu.dart';

/// KOR-11 · Participants — étape 2 sur 3 de la création d'une cagnotte.
///
/// Deux emplois : après la création d'une cagnotte ([potId], les ajouts
/// partent au serveur), ou pendant celle d'une cotisation (KOR-18 « Ajouter
/// hors du groupe » : [potId] vide, [initial] reprend ceux déjà ajoutés et
/// l'écran les RENVOIE à la fermeture — rien n'existe encore côté serveur).
class KoryParticipantsScreen extends ConsumerStatefulWidget {
  const KoryParticipantsScreen({
    super.key,
    this.potId,
    required this.title,
    this.initial = const [],
    this.alreadyUserIds = const {},
  });

  final int? potId;
  final String title;
  final List<KoryOutsider> initial;

  /// Déjà dans la cotisation (les membres du groupe) : pas à rajouter.
  final Set<int> alreadyUserIds;

  bool get forDraft => potId == null;

  @override
  ConsumerState<KoryParticipantsScreen> createState() =>
      _KoryParticipantsScreenState();
}

class _KoryParticipantsScreenState
    extends ConsumerState<KoryParticipantsScreen> {
  final _last = TextEditingController();
  final _first = TextEditingController();
  late final _phone = TextEditingController(
    text: koryDialPrefix(ref.read(authControllerProvider).user?.phone),
  );
  late final List<KoryOutsider> _pending = [...widget.initial];
  bool _busy = false;

  String get _prefix =>
      koryDialPrefix(ref.read(authControllerProvider).user?.phone);

  @override
  void dispose() {
    _last.dispose();
    _first.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _addByNumber() {
    final l = L.of(context);
    final digits = _phone.text.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.length < 8 || _pending.any((p) => p.phone == digits)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.koryInvalidPhone)));
      return;
    }
    final name = [
      _last.text.trim(),
      _first.text.trim(),
    ].where((p) => p.isNotEmpty).join(' ');
    setState(() {
      _pending.add(
        KoryOutsider.phone(digits, name.isEmpty ? koryMaskPhone(digits) : name),
      );
      _last.clear();
      _first.clear();
      _phone.text = _prefix;
    });
  }

  /// « Depuis mes contacts » : le carnet entier, avec recherche — les
  /// contacts Pokou entrent tout de suite, les autres numéros reçoivent un
  /// SMS d'invitation.
  Future<void> _fromContacts(KoryPot? pot) async {
    final picked = await Navigator.of(context).push<List<KoryPickable>>(
      MaterialPageRoute(
        builder: (_) => KoryContactsPicker(
          alreadyUserIds: {
            ...widget.alreadyUserIds,
            ?pot?.collectorId,
            ...?pot?.participants.map((p) => p.userId).whereType<int>(),
            for (final p in _pending) ?p.userId,
          },
          alreadyPhones: {for (final p in _pending) ?p.phone},
        ),
      ),
    );
    if (picked == null || !mounted) return;
    setState(() {
      for (final p in picked) {
        if (p.userId != null) {
          if (_pending.any((q) => q.userId == p.userId)) continue;
          _pending.add(KoryOutsider.user(p.userId!, p.name));
        } else if (p.phone != null) {
          if (_pending.any((q) => q.phone == p.phone)) continue;
          _pending.add(KoryOutsider.phone(p.phone!, p.name));
        }
      }
    });
  }

  Future<void> _continue() async {
    final l = L.of(context);
    if (widget.forDraft) {
      Navigator.of(context).pop(List<KoryOutsider>.of(_pending));
      return;
    }
    final potId = widget.potId!;
    if (_pending.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(koryRepositoryProvider)
          .addParticipants(
            potId,
            userIds: [
              for (final p in _pending)
                if (p.userId != null) p.userId!,
            ],
            phones: [
              for (final p in _pending)
                if (p.phone != null) (phone: p.phone!, name: p.name),
            ],
          );
      refreshKory(ref, potId: potId);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.koryActionFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pot = widget.forDraft
        ? null
        : ref.watch(koryPotProvider(widget.potId!)).valueOrNull;
    final me = ref.watch(authControllerProvider).user;
    // Les participants déjà là ; le collecteur en tête, même sans ligne
    // de participant côté serveur.
    final existing = [
      // Cotisation en cours de création : le collecteur, c'est moi.
      if (widget.forDraft)
        KoryParticipantInfo(name: me?.fullName ?? l.koryYou, isCollector: true),
      if (pot != null &&
          pot.collectorName != null &&
          !pot.participants.any((p) => p.isCollector))
        KoryParticipantInfo(name: pot.collectorName!, isCollector: true),
      ...?pot?.participants.where((p) => p.isCollector),
      ...?pot?.participants.where((p) => !p.isCollector),
    ];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.koryParticipantsTitle),
            Text(
              widget.forDraft
                  ? widget.title
                  : l.koryStepOf('2', widget.title, '3'),
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          // Contacts d'abord (Kory 11, 21 déc.) : la saisie à la main vient
          // ensuite, pour ceux qui ne sont pas dans le téléphone.
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _fromContacts(pot),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.terracottaTint,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.accentPrimary),
              ),
              child: Row(
                children: [
                  Icon(Icons.groups_outlined, color: AppColors.accentPrimary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.koryXPickContactsTitle,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          l.koryXPickContactsSub,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: AppColors.accentPrimary),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  l.koryAddedCount('${existing.length + _pending.length}'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          // Ceux qui sont déjà là (la collectrice d'abord), puis les ajouts.
          KoryCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                for (final p in existing)
                  KoryPersonRow(
                    name: p.name,
                    subtitle: p.onPokou ? l.koryOnPokou : p.phoneMasked,
                    trailing: p.isCollector
                        ? KoryStatusPill(
                            icon: Icons.account_balance_wallet_outlined,
                            label: l.koryXCollectorLabel,
                            color: AppColors.feedbackSuccess,
                          )
                        : p.onPokou
                        ? null
                        : _invitedPill(l),
                  ),
                for (final p in _pending)
                  KoryPersonRow(
                    name: p.name,
                    subtitle: p.onPokou
                        ? l.koryOnPokou
                        : koryMaskPhone(p.phone!),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!p.onPokou) _invitedPill(l),
                        IconButton(
                          tooltip: l.koryRemoveParticipant(p.name),
                          icon: const Icon(Icons.close),
                          onPressed: () => setState(() => _pending.remove(p)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l.koryXNotInContacts,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          KoryCard(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        contextMenuBuilder: pokouContextMenuBuilder,
                        controller: _last,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(labelText: l.koryLastName),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        contextMenuBuilder: pokouContextMenuBuilder,
                        controller: _first,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(labelText: l.koryFirstName),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  contextMenuBuilder: pokouContextMenuBuilder,
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9+ ]')),
                  ],
                  decoration: InputDecoration(labelText: l.koryPhoneField),
                ),
                const SizedBox(height: 12),
                KoryButton(
                  quiet: true,
                  label: l.koryAddParticipant,
                  icon: Icons.person_add_alt_1_outlined,
                  onPressed: _addByNumber,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.koryInviteNote,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: KoryButton(
            label: l.koryContinueWith(existing.length + _pending.length),
            busy: _busy,
            onPressed: _busy ? null : _continue,
          ),
        ),
      ),
    );
  }

  Widget _invitedPill(L l) => KoryStatusPill(
    icon: Icons.sms_outlined,
    label: l.koryInvitedChip,
    color: AppColors.securityWarning,
  );
}
