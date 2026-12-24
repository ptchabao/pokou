import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

// Les éléments du mode preuve, communs aux groupes et aux discussions à
// deux : bandeau permanent, message système, message gardé.

/// Le mode preuve est actif : toute la discussion le sait, en permanence.
///
/// [onLearnMore] affiche le lien « En savoir plus » (maquette 5/5b), qui
/// ouvre une explication complète — voir `showProofLearnMoreSheet` dans
/// proof_sheets.dart.
class ProofModeBanner extends StatelessWidget {
  const ProofModeBanner({
    super.key,
    this.onLearnMore,
    this.activatedBy,
    this.forced = false,
  });

  final VoidCallback? onLearnMore;

  /// Discussion avec un Pokou certifié Pro : le bandeau le dit en clair,
  /// à la place de « activé par », puisque personne ne peut le couper.
  final bool forced;

  /// « Mode preuve activé par Afi. » (maquette 5) — qui l'a activé est aussi
  /// qui peut le couper.
  final String? activatedBy;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.feedbackInfo.withValues(alpha: 0.10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(
            Icons.gavel_outlined,
            size: 18,
            color: AppColors.feedbackInfo,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.feedbackInfo,
                ),
                children: [
                  if (forced)
                    TextSpan(
                      text: L.of(context).proofProForcedBody,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    )
                  else if (activatedBy != null) ...[
                    TextSpan(
                      text: L.of(context).proofBannerBy(activatedBy!),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    TextSpan(text: ' ${L.of(context).proofBannerRule}'),
                  ] else
                    TextSpan(text: L.of(context).proofModeOnBanner),
                  if (onLearnMore != null) ...[
                    const TextSpan(text: '  '),
                    TextSpan(
                      text: L.of(context).proofLearnMore,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: onLearnMore == null
                          ? null
                          : (TapGestureRecognizer()..onTap = onLearnMore),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Un message supprimé en mode preuve : lisible, BARRÉ, et dit pourquoi il
/// est encore là. L'état ne repose pas sur le barré seul (DS-06) : une icône
/// et un libellé l'accompagnent.
class ProofKeptMessage extends StatelessWidget {
  const ProofKeptMessage({
    super.key,
    required this.author,
    required this.content,
    required this.isMine,
    this.original,
    this.editedAt,
    this.deletedAt,
    this.sentAt,
  });

  final String author;
  final String? content;
  final bool isMine;

  /// Renseigné pour un message MODIFIÉ (et non supprimé) en mode preuve.
  final String? original;
  final DateTime? editedAt;

  /// L'heure de la suppression : « Supprimé par son auteur à 14 h 32 »
  /// (maquette 5 et 5b). Absente, on retombe sur le libellé sans heure.
  final DateTime? deletedAt;

  /// L'heure d'envoi du message, en bas de la bulle (« 14:31 »).
  final DateTime? sentAt;

  bool get _edited => original != null;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isMine)
              Text(
                author,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            if (!_edited)
              Text(
                L.of(context).proofKeptLead,
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            if (content != null)
              Text(
                content!,
                style: _edited
                    ? null
                    : TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: AppColors.textSecondary,
                      ),
              ),
            if (_edited) ...[
              const SizedBox(height: 4),
              Text(
                L.of(context).proofOriginal(original!),
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.gavel_outlined,
                  size: 14,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    _edited
                        ? '${L.of(context).convEdited} · ${TimeOfDay.fromDateTime(editedAt!.toLocal()).format(context)}'
                        : deletedAt == null
                        ? L.of(context).deletedKept
                        : L
                              .of(context)
                              .proofDeletedByAuthorAt(
                                proofClockTime(context, deletedAt!),
                              ),
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            if (sentAt != null)
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  TimeOfDay.fromDateTime(sentAt!.toLocal()).format(context),
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// « Ce message a été supprimé » : la trace laissée par une suppression pour
/// tous hors mode preuve. Aucun contenu, seulement la mention.
class DeletedMessageBubble extends StatelessWidget {
  const DeletedMessageBubble({super.key, required this.isMine});

  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.block, size: 15, color: AppColors.textMuted),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                isMine ? l.messageDeletedByYou : l.messageDeletedGeneric,
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// « 14 h 32 » en français (maquette), l'heure locale de la langue sinon.
String proofClockTime(BuildContext context, DateTime at) {
  final local = at.toLocal();
  final locale = Localizations.localeOf(context);
  if (locale.languageCode == 'fr') {
    return '${local.hour} h ${local.minute.toString().padLeft(2, '0')}';
  }
  return DateFormat.Hm(locale.toLanguageTag()).format(local);
}

/// Le message système du mode preuve : au centre, comme un appel terminé —
/// c'est un évènement de la discussion, pas la parole de quelqu'un.
class ProofModeNotice extends StatelessWidget {
  const ProofModeNotice({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.feedbackInfo.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.gavel_outlined,
              size: 14,
              color: AppColors.feedbackInfo,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.feedbackInfo,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
