import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

/// Le champ du code PIN parental : six chiffres, masqués.
class ParentPinField extends StatelessWidget {
  const ParentPinField({
    super.key,
    required this.controller,
    this.label,
    this.autofocus = false,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String? label;
  final bool autofocus;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    autofocus: autofocus,
    obscureText: true,
    obscuringCharacter: '•',
    keyboardType: TextInputType.number,
    textAlign: TextAlign.center,
    maxLength: 6,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    style: const TextStyle(fontSize: 22, letterSpacing: 10),
    decoration: InputDecoration(labelText: label, counterText: ''),
    onSubmitted: (_) => onSubmitted?.call(),
  );
}

/// Demande le PIN parental (décider d'une demande, ouvrir les réglages,
/// arrêter l'accompagnement). Renvoie le PIN saisi, ou `null` si annulé ;
/// la vérification, elle, se fait côté serveur.
Future<String?> askParentPin(
  BuildContext context, {
  required String title,
  String? message,
}) {
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (ctx) {
      final l = L.of(ctx);
      return AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message != null) ...[
              Text(
                message,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 12),
            ],
            ParentPinField(
              controller: controller,
              label: l.parPinLabel,
              autofocus: true,
              onSubmitted: () {
                if (controller.text.length == 6) {
                  Navigator.of(ctx).pop(controller.text);
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.length == 6) {
                Navigator.of(ctx).pop(controller.text);
              }
            },
            child: Text(l.actionContinue),
          ),
        ],
      );
    },
  );
}

/// Le texte d'un refus du serveur : PIN faux, trop d'essais, ou panne.
String parentalErrorText(L l, Object error) {
  if (error is ApiException) {
    switch (error.code) {
      case 'pin_wrong':
        return l.parPinWrong;
      case 'pin_locked':
        return l.parPinLocked;
      case 'age_restricted':
        return l.parParentMustBeAdult;
    }
    if (error.statusCode == 404) return error.message;
  }
  return l.onbFailed;
}
