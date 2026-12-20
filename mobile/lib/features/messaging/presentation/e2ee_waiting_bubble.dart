import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/crypto/e2ee_retry_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../l10n/app_localizations.dart';

/// La bulle d'un message chiffré que ce téléphone n'a pas pu ouvrir.
///
/// Deux états :
/// - **en attente** : une re-livraison a été demandée à l'expéditeur (voir
///   e2ee_retry_service.dart) ; la bulle se remplira d'elle-même ;
/// - **indisponible** : l'expéditeur ne peut plus le re-livrer. On le dit,
///   plutôt que de laisser « En attente » pour toujours.
///
/// Un toucher explique pourquoi, et permet de redemander tout de suite.
class E2EEWaitingBubble extends ConsumerWidget {
  const E2EEWaitingBubble({
    super.key,
    required this.kind,
    required this.messageId,
    required this.textStyle,
  });

  /// « direct » ou « group ».
  final String kind;
  final String messageId;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final unavailable =
        ref
            .watch(unavailableMessagesProvider)
            .valueOrNull
            ?.contains('$kind:$messageId') ??
        false;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _explain(context, ref, unavailable: unavailable),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            unavailable ? Icons.lock_outline : Icons.hourglass_empty,
            size: 16,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              unavailable ? l.messageUnavailable : l.messageWaiting,
              style: textStyle.copyWith(fontStyle: FontStyle.italic),
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  Future<void> _explain(
    BuildContext context,
    WidgetRef ref, {
    required bool unavailable,
  }) {
    final l = L.of(context);
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                unavailable ? l.messageUnavailable : l.messageWaitingTitle,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                unavailable ? l.messageUnavailableHelp : l.messageWaitingHelp,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              if (!unavailable)
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: Text(l.messageWaitingRetry),
                    onPressed: () {
                      unawaited(
                        ref
                            .read(e2eeRetryServiceProvider)
                            .retryNow(kind, messageId),
                      );
                      Navigator.pop(sheetContext);
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
