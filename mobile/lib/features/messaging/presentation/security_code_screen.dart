import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/crypto/e2ee_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';

/// « Vérifier le code de sécurité » : 60 chiffres que les DEUX téléphones
/// calculent à partir des clés d'identité publiques. Les comparer, en
/// personne ou par un autre moyen, prouve que personne ne s'est glissé entre
/// les deux (voir E2EEService.safetyCode).
class SecurityCodeScreen extends ConsumerStatefulWidget {
  const SecurityCodeScreen({
    super.key,
    required this.contactUserId,
    required this.contactName,
  });

  final int contactUserId;
  final String contactName;

  @override
  ConsumerState<SecurityCodeScreen> createState() => _SecurityCodeScreenState();
}

class _SecurityCodeScreenState extends ConsumerState<SecurityCodeScreen> {
  late Future<List<String>?> _code = _load();

  Future<List<String>?> _load() => ref
      .read(e2eeServiceProvider)
      .safetyCode(peerUserId: widget.contactUserId);

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l.securityCodeTitle),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: FutureBuilder<List<String>?>(
          future: _code,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final blocks = snapshot.data;
            if (snapshot.hasError || blocks == null) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_open_outlined,
                      size: 40,
                      color: AppColors.textMuted,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      snapshot.hasError
                          ? l.securityCodeUnavailable
                          : l.securityCodeNoKeys(widget.contactName),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () => setState(() => _code = _load()),
                      child: Text(l.actionRetry),
                    ),
                  ],
                ),
              );
            }
            final text = blocks.join(' ');
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 44,
                  color: AppColors.accentPrimaryDark,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppRadius.card,
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 18,
                    runSpacing: 10,
                    children: [
                      for (final b in blocks)
                        SizedBox(
                          width: 74,
                          child: Text(
                            b,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l.securityCodeBody(widget.contactName),
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: text));
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l.securityCodeCopied)),
                    );
                  },
                  icon: const Icon(Icons.copy_outlined),
                  label: Text(l.securityCodeCopy),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
