import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../contacts/presentation/contacts_controller.dart';
import '../../kory/presentation/kory_controller.dart' show formatFcfa;

/// Un montant dans la devise du service : FCFA pour l'Afrique de l'Ouest
/// (Djembé et Grocery ouvrent au Togo et en Côte d'Ivoire), euro sinon.
String formatMoney(int amount, [String currency = 'XOF']) {
  if (currency == 'EUR') {
    return '${NumberFormat.decimalPattern('fr').format(amount)} €';
  }
  return formatFcfa(amount);
}

String djembeDate(BuildContext context, DateTime at) =>
    DateFormat.MMMEd(Localizations.localeOf(context).toString()).format(at);

String djembeTime(BuildContext context, DateTime at) =>
    DateFormat.Hm(Localizations.localeOf(context).toString()).format(at);

/// L'affiche d'un spectacle : les anneaux du tambour, sur ébène et or —
/// la même pour tous, faute d'affiche téléversée (lot ultérieur).
class DjembePoster extends StatelessWidget {
  const DjembePoster({super.key, this.size = 72, this.radius = 14});

  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _RingsPainter()),
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.brandEbene);
    final center = Offset(size.width * 0.62, size.height * 0.5);
    final colors = [
      AppColors.brandOr,
      AppColors.brandCuivre,
      AppColors.accentPrimary,
    ];
    for (var i = 0; i < 6; i++) {
      canvas.drawCircle(
        center,
        size.shortestSide * (0.12 + i * 0.09),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.shortestSide * 0.035
          ..color = colors[i % colors.length].withValues(alpha: 0.9 - i * 0.1),
      );
    }
  }

  @override
  bool shouldRepaint(_RingsPainter oldDelegate) => false;
}

/// Une ligne « libellé · montant » des récapitulatifs.
class DjembeAmountLine extends StatelessWidget {
  const DjembeAmountLine(
    this.label,
    this.amount, {
    super.key,
    this.strong = false,
    this.negative = false,
  });

  final String label;
  final String amount;
  final bool strong;
  final bool negative;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: strong ? 15 : 13.5,
      fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
      color: negative ? AppColors.accentPrimary : AppColors.textPrimary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: style.copyWith(
                color: strong ? AppColors.textPrimary : AppColors.textSecondary,
              ),
            ),
          ),
          Text(negative ? '− $amount' : amount, style: style),
        ],
      ),
    );
  }
}

/// Un contact Pokou choisi dans le carnet (offrir un billet, livrer des
/// courses à un proche).
typedef PokouContactChoice = ({int userId, String name, String phone});

Future<PokouContactChoice?> pickPokouContact(
  BuildContext context, {
  required String title,
}) {
  return showPokouSheet<PokouContactChoice>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (sheetContext) => SizedBox(
      height: MediaQuery.sizeOf(sheetContext).height * 0.75,
      child: _ContactSheet(title: title),
    ),
  );
}

class _ContactSheet extends ConsumerWidget {
  const _ContactSheet({required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final myId = ref.watch(authControllerProvider).user?.id;
    final async = ref.watch(contactsProvider);
    final contacts =
        [
          for (final c in async.valueOrNull ?? const [])
            if (c.isRegistered &&
                c.contactUserId != null &&
                c.contactUserId != myId)
              c,
        ]..sort(
          (a, b) => a.displayName.toLowerCase().compareTo(
            b.displayName.toLowerCase(),
          ),
        );
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),
        Expanded(
          child: async.isLoading && contacts.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : contacts.isEmpty
              ? Center(child: Text(l.djembeNoContacts))
              : ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, i) {
                    final c = contacts[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.terracottaTint,
                        child: Text(
                          c.displayName.isEmpty
                              ? '?'
                              : c.displayName[0].toUpperCase(),
                          style: TextStyle(color: AppColors.accentPrimary),
                        ),
                      ),
                      title: Text(c.displayName),
                      subtitle: Text(c.phone),
                      onTap: () => Navigator.pop(context, (
                        userId: c.contactUserId!,
                        name: c.displayName,
                        phone: c.phone,
                      )),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
