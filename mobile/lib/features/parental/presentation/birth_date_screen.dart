import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../modules/shared/module_ui.dart';
import '../application/age_gate.dart';
import 'child_pairing_screen.dart';

/// L'âge en années révolues à [today] (la date elle-même ne sort pas de
/// l'écran).
int ageFromBirth(DateTime birth, [DateTime? today]) {
  final now = today ?? DateTime.now();
  var age = now.year - birth.year;
  if (now.month < birth.month ||
      (now.month == birth.month && now.day < birth.day)) {
    age--;
  }
  return age;
}

/// Le champ « Ta date de naissance » de l'inscription (maquette p.96) :
/// un champ en lecture seule qui ouvre le calendrier. La date n'est affichée
/// que pendant la saisie ; l'application ne la relit jamais.
class BirthDateField extends StatelessWidget {
  const BirthDateField({
    super.key,
    required this.value,
    required this.onChanged,
    this.error = false,
  });

  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool error;

  static String format(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} / '
      '${d.month.toString().padLeft(2, '0')} / ${d.year}';

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? DateTime(now.year - 16, 1, 1),
      firstDate: DateTime(now.year - 110),
      lastDate: now,
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.ageBirthLabel,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Semantics(
          button: true,
          label: l.ageBirthLabel,
          child: InkWell(
            key: const Key('birth-date-field'),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            onTap: () => _pick(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: error ? AppColors.feedbackDanger : AppColors.border,
                  width: error ? 1.6 : 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      value == null ? l.ageBirthHint : format(value!),
                      style: TextStyle(
                        fontSize: 15,
                        color: value == null
                            ? AppColors.textMuted
                            : AppColors.textPrimary,
                      ),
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
        ),
      ],
    );
  }
}

/// « Tu as 14 ans » : l'encart qui prévient un mineur qu'un parent
/// l'accompagnera (maquette p.96, écran 1).
class MinorNotice extends StatelessWidget {
  const MinorNotice({super.key, required this.age});

  final int age;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Container(
      key: const Key('minor-notice'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF0D9),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: const Color(0xFFEBD9A8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.family_restroom_outlined,
                size: 18,
                color: Color(0xFF7A5A12),
              ),
              const SizedBox(width: 8),
              Text(
                l.parTeenNoticeTitle(age),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6B4D0E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l.parTeenNoticeBody,
            style: const TextStyle(fontSize: 13, color: Color(0xFF6B4D0E)),
          ),
        ],
      ),
    );
  }
}

/// La date de naissance d'un compte qui n'en a pas (compte ouvert avant
/// l'âge). Demandée avant d'ouvrir un module réservé aux 18 ans ; le même
/// champ que celui de l'inscription.
class BirthDateScreen extends ConsumerStatefulWidget {
  const BirthDateScreen({super.key, this.embedded = false});

  /// Posé à la place d'un module (onglet) : pas de bouton retour.
  final bool embedded;

  @override
  ConsumerState<BirthDateScreen> createState() => _BirthDateScreenState();
}

class _BirthDateScreenState extends ConsumerState<BirthDateScreen> {
  DateTime? _date;
  bool _busy = false;
  String? _error;

  Future<void> _save() async {
    final l = L.of(context);
    final date = _date;
    if (date == null) {
      setState(() => _error = l.ageBirthInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(parentalRepositoryProvider).saveBirthDate(date);
      await ref.read(authControllerProvider.notifier).reloadProfile();
      if (!mounted) return;
      final gate = ref.read(ageGateProvider);
      setState(() => _busy = false);
      if (gate.isMinor) {
        // Un mineur sans parent lié : le code à montrer, tout de suite.
        await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ChildPairingScreen()),
        );
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = e.code == 'birth_date_locked'
            ? l.ageBirthLocked
            : (e.statusCode == 422 ? l.ageBirthInvalid : l.onbFailed);
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = l.onbFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final age = _date == null ? null : ageFromBirth(_date!);
    final body = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Text(
          l.ageBirthWhy,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 18),
        BirthDateField(
          value: _date,
          error: _error != null,
          onChanged: (d) => setState(() {
            _date = d;
            _error = null;
          }),
        ),
        if (age != null && age < 18) ...[
          const SizedBox(height: 14),
          MinorNotice(age: age),
        ],
        const SizedBox(height: 10),
        Text(
          l.ageBirthPrivacy,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              _error!,
              style: const TextStyle(color: AppColors.feedbackDanger),
            ),
          ),
        const SizedBox(height: 24),
        ModuleActionButton(
          label: l.actionContinue,
          busy: _busy,
          onPressed: _busy ? null : _save,
        ),
      ],
    );
    if (widget.embedded) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    l.ageBirthTitle,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Expanded(child: body),
            ],
          ),
        ),
      );
    }
    return ModuleScaffold(title: l.ageBirthTitle, child: body);
  }
}
