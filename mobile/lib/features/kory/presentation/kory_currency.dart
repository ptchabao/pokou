import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import 'kory_draft.dart';
import 'kory_ui.dart';

/// Les devises que Kory propose à celui qui contribue (maquette Kory 2c).
///
/// La cagnotte compte TOUJOURS en franc CFA : la devise choisie ne sert qu'à
/// adapter les moyens de paiement proposés et à afficher un équivalent. Entre
/// l'euro et le franc CFA le taux est fixe (1 € = 655,957 FCFA) ; pour les
/// autres devises, aucun taux n'est inventé — l'équivalent dépend du service
/// de transfert ou de la banque, et l'appli le dit.
enum KoryCurrency { xof, xaf, eur, usd, gbp }

/// Le taux fixe euro ↔ franc CFA (parité officielle).
const koryEurFcfaRate = 655.957;

extension KoryCurrencyInfo on KoryCurrency {
  String get code => name.toUpperCase();

  String get symbol => switch (this) {
    KoryCurrency.xof || KoryCurrency.xaf => 'CFA',
    KoryCurrency.eur => '€',
    KoryCurrency.usd => r'$',
    KoryCurrency.gbp => '£',
  };

  /// Franc CFA : le mobile money local, comme aujourd'hui.
  bool get isCfa => this == KoryCurrency.xof || this == KoryCurrency.xaf;

  String label(L l) => switch (this) {
    KoryCurrency.xof => l.koryCurXof,
    KoryCurrency.xaf => l.koryCurXaf,
    KoryCurrency.eur => l.koryCurEur,
    KoryCurrency.usd => l.koryCurUsd,
    KoryCurrency.gbp => l.koryCurGbp,
  };

  String sub(L l) => switch (this) {
    KoryCurrency.xof => l.koryCurXofSub,
    KoryCurrency.xaf => l.koryCurXafSub,
    KoryCurrency.eur => l.koryCurEurSub,
    KoryCurrency.usd || KoryCurrency.gbp => l.koryCurCardOrTransfer,
  };
}

/// L'indicatif du numéro vers la devise proposée : +228 → franc CFA (XOF),
/// +33 → euro, etc. Sans numéro reconnu : le franc CFA (XOF).
KoryCurrency koryCurrencyForPhone(String? phone) {
  final prefix = koryDialPrefix(phone).trim();
  const xof = {'+228', '+225', '+229', '+221', '+223', '+226', '+227', '+245'};
  const xaf = {'+237', '+241', '+242', '+236', '+235', '+240'};
  const euro = {
    '+33', '+32', '+49', '+34', '+39', '+351', '+31', '+352', '+43', '+358',
    '+30', '+353', '+356', '+357', '+371', '+370', '+372', '+386', '+421', //
  };
  if (xof.contains(prefix)) return KoryCurrency.xof;
  if (xaf.contains(prefix)) return KoryCurrency.xaf;
  if (euro.contains(prefix)) return KoryCurrency.eur;
  if (prefix == '+44') return KoryCurrency.gbp;
  if (prefix == '+1') return KoryCurrency.usd;
  return KoryCurrency.xof;
}

/// « 15,24 € » : l'équivalent en euros d'un montant en FCFA, au taux fixe.
String koryEuros(BuildContext context, int fcfa) {
  final locale = Localizations.localeOf(context).toString();
  return NumberFormat.currency(
    locale: locale,
    symbol: '€',
    decimalDigits: 2,
  ).format(fcfa / koryEurFcfaRate);
}

const _storage = FlutterSecureStorage();
const _storageKey = 'kory_currency_choice';

/// Le choix de l'utilisateur, gardé sur cet appareil ; `null` tant qu'il n'a
/// rien changé (on suit alors l'indicatif de son numéro).
class KoryCurrencyChoice extends StateNotifier<KoryCurrency?> {
  KoryCurrencyChoice() : super(null) {
    _load();
  }

  Future<void> _load() async {
    try {
      final saved = await _storage.read(key: _storageKey);
      state = KoryCurrency.values.where((c) => c.name == saved).firstOrNull;
    } catch (_) {
      // Coffre indisponible : on suit l'indicatif.
    }
  }

  Future<void> choose(KoryCurrency? currency) async {
    state = currency;
    try {
      if (currency == null) {
        await _storage.delete(key: _storageKey);
      } else {
        await _storage.write(key: _storageKey, value: currency.name);
      }
    } catch (_) {}
  }
}

final koryCurrencyChoiceProvider =
    StateNotifierProvider<KoryCurrencyChoice, KoryCurrency?>(
      (ref) => KoryCurrencyChoice(),
    );

/// La devise en vigueur : celle qu'il a choisie, sinon celle de son numéro.
final koryCurrencyProvider = Provider<KoryCurrency>((ref) {
  final chosen = ref.watch(koryCurrencyChoiceProvider);
  if (chosen != null) return chosen;
  return koryCurrencyForPhone(ref.watch(authControllerProvider).user?.phone);
});

// ── Kory 2c · Choisir sa devise ──────────────────────────────────────────

class KoryCurrencyScreen extends ConsumerStatefulWidget {
  const KoryCurrencyScreen({super.key, required this.subtitle});

  final String subtitle;

  @override
  ConsumerState<KoryCurrencyScreen> createState() => _KoryCurrencyScreenState();
}

class _KoryCurrencyScreenState extends ConsumerState<KoryCurrencyScreen> {
  late KoryCurrency _picked = ref.read(koryCurrencyProvider);

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final phone = ref.watch(authControllerProvider).user?.phone;
    final fromNumber = koryCurrencyForPhone(phone);
    final prefix = koryDialPrefix(phone).trim();
    final others = [
      for (final c in KoryCurrency.values)
        if (c != fromNumber) c,
    ];
    return KoryPage(
      title: l.koryCurTitle,
      subtitle: widget.subtitle,
      footer: KoryFooter(
        children: [
          KoryButton(
            label: l.koryCurValidate,
            onPressed: () async {
              await ref
                  .read(koryCurrencyChoiceProvider.notifier)
                  .choose(_picked == fromNumber ? null : _picked);
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            l.koryCurIntro,
            style: TextStyle(color: AppColors.textSecondary, height: 1.4),
          ),
          KorySection(l.koryCurFromNumber(prefix)),
          _Option(
            currency: fromNumber,
            selected: _picked == fromNumber,
            onTap: () => setState(() => _picked = fromNumber),
          ),
          KorySection(l.koryCurOthers),
          for (final c in others)
            _Option(
              currency: c,
              selected: _picked == c,
              onTap: () => setState(() => _picked = c),
            ),
          const SizedBox(height: 12),
          KoryNotice(text: l.koryCurNote),
        ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.currency,
    required this.selected,
    required this.onTap,
  });

  final KoryCurrency currency;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: KoryCard(
        onTap: onTap,
        borderColor: selected ? AppColors.accentPrimary : null,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected
                  ? AppColors.accentPrimary
                  : AppColors.textSecondary,
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 15,
              backgroundColor: AppColors.accentPrimary.withValues(alpha: 0.12),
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
                    currency.label(l),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    currency.sub(l),
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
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
