import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Une page dont le contenu défile et dont le pied d'écran (texte, bouton
/// principal, ligne) reste fixe en bas, comme dans les maquettes.
class FixedFooterLayout extends StatelessWidget {
  const FixedFooterLayout({
    super.key,
    required this.body,
    required this.footer,
  });

  /// Le contenu, en général un `ListView`.
  final Widget body;

  /// Les widgets du pied, de haut en bas.
  final List<Widget> footer;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: body),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: footer,
          ),
        ),
      ],
    );
  }
}
