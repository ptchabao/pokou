import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../status/data/status_model.dart';
import '../../status/presentation/status_controller.dart';
import '../../status/presentation/story_viewer_screen.dart';

/// Réponse privée à un statut (fiche Statuts · 7).
///
/// ── Le format ─────────────────────────────────────────────────────────
///
/// La réponse part comme un message à deux ORDINAIRE, chiffré de bout en
/// bout : la citation du statut voyage DANS le texte, jamais en clair à côté
/// (le serveur n'en saura rien). Première ligne : un marqueur invisible
/// suivi de « ↩ » et de la légende du statut ; le reste est la réponse.
///
/// Une application qui ne connaît pas ce format affiche simplement
/// « ↩ légende » puis la réponse : lisible partout, sans rien casser.
///
/// ── La référence du statut ────────────────────────────────────────────
///
/// Pour que toucher la carte rouvre le statut commenté, la première ligne
/// porte aussi l'identifiant du statut et celui de son auteur, écrits en
/// caractères « étiquettes » Unicode (U+E0020–U+E007E) : des caractères
/// ignorables, que le texte affiche comme rien. Une version qui ne les
/// connaît pas les laisse donc invisibles au bout de la légende, et un
/// ancien message, qui n'en a pas, reste une simple carte comme avant.
const _marker = '⁣↩ ';

/// Les caractères étiquettes : l'ASCII visible décalé de 0xE0000.
const _tagBase = 0xE0000;
const _tagFirst = _tagBase + 0x20;
const _tagLast = _tagBase + 0x7E;

/// Sépare l'identifiant du statut de celui de son auteur.
const _referenceSeparator = '/';

String _toTags(String ascii) => String.fromCharCodes([
  for (final unit in ascii.codeUnits)
    if (unit >= 0x20 && unit <= 0x7E) _tagBase + unit,
]);

/// Le texte à envoyer pour répondre à un statut dont la légende est
/// [caption] (ou son type, « Photo », pour un statut sans texte).
/// [statusId] et [authorId] permettent, des deux côtés de la discussion, de
/// rouvrir ce statut en touchant la carte.
String encodeStatusReply({
  required String caption,
  required String text,
  String? statusId,
  int? authorId,
}) {
  final firstLine = caption.replaceAll('\n', ' ').trim();
  final reference = statusId == null || statusId.isEmpty
      ? ''
      : _toTags('$statusId$_referenceSeparator${authorId ?? ''}');
  return '$_marker$firstLine$reference\n$text';
}

/// Une réponse à un statut décodée. [statusId] et [authorId] sont nuls pour
/// les messages d'avant la référence : ils s'affichent comme avant, sans
/// rien ouvrir.
typedef StatusReply = ({
  String caption,
  String text,
  String? statusId,
  int? authorId,
});

/// La citation et la réponse d'un message, si c'est une réponse à un
/// statut — `null` sinon. Reconnaît aussi l'ancien format (la ligne
/// « ↩ En réponse à ton statut » des versions précédentes).
StatusReply? decodeStatusReply(String? content, L l) {
  if (content == null) return null;
  final newline = content.indexOf('\n');
  if (newline < 0) return null;
  final first = content.substring(0, newline);
  final rest = content.substring(newline + 1);
  if (first.startsWith(_marker)) {
    final visible = StringBuffer();
    final hidden = StringBuffer();
    for (final rune in first.substring(_marker.length).runes) {
      if (rune >= _tagFirst && rune <= _tagLast) {
        hidden.writeCharCode(rune - _tagBase);
      } else {
        visible.writeCharCode(rune);
      }
    }
    final reference = hidden.toString();
    final cut = reference.lastIndexOf(_referenceSeparator);
    final statusId = cut <= 0 ? null : reference.substring(0, cut);
    return (
      caption: visible.toString(),
      text: rest,
      statusId: statusId,
      authorId: statusId == null
          ? null
          : int.tryParse(reference.substring(cut + 1)),
    );
  }
  if (first == l.statusReplyQuote) {
    return (caption: '', text: rest, statusId: null, authorId: null);
  }
  return null;
}

/// La carte-vignette « {Nom} · Statut » et la légende citée, en tête de la
/// bulle.
class StatusReplyCard extends StatelessWidget {
  const StatusReplyCard({
    super.key,
    required this.title,
    required this.caption,
    required this.isMine,
    this.onTap,
  });

  /// « Edem K. · Statut », ou « Ton statut » quand on m'a répondu.
  final String title;
  final String caption;
  final bool isMine;

  /// Rouvre le statut commenté. Nul pour une réponse d'avant la référence
  /// du statut : la carte reste alors une simple citation.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = _card();
    final onTap = this.onTap;
    if (onTap == null) return card;
    return Semantics(
      button: true,
      child: GestureDetector(
        key: const ValueKey('status-reply-card'),
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: card,
      ),
    );
  }

  Widget _card() {
    final tint = isMine
        ? Colors.white.withValues(alpha: 0.18)
        : AppColors.chatActionGreen.withValues(alpha: 0.10);
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.brandTerracotta100,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.amp_stories_outlined,
              size: 18,
              color: AppColors.brandEbene,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.chatTextReceived,
                  ),
                ),
                if (caption.isNotEmpty)
                  Text(
                    caption,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.chatTextReceived.withValues(alpha: 0.8),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Ouvre la visionneuse sur le statut que cite une réponse, s'il est encore
/// en ligne ; sinon « Ce statut n'est plus disponible ».
///
/// Le fil déjà chargé d'abord (instantané), puis le serveur : un statut
/// publié après la dernière lecture du fil, ou un fil jamais ouvert, ne doit
/// pas passer pour disparu. Un statut expiré (24 h) ou supprimé n'est plus
/// dans le fil — c'est exactement le cas « plus disponible ».
///
/// Prend le conteneur de providers du contexte : la bulle qui l'appelle
/// n'est pas un widget Riverpod.
Future<void> openRepliedStatus(
  BuildContext context, {
  required String statusId,
  int? authorId,
}) async {
  StatusFeedItem? find(List<StatusFeedItem>? feed) {
    for (final item in feed ?? const <StatusFeedItem>[]) {
      if (authorId != null && item.userId != authorId) continue;
      if (item.statuses.any((s) => s.id == statusId)) return item;
    }
    return null;
  }

  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);
  final unavailable = L.of(context).statusReplyUnavailable;
  var item = find(container.read(statusFeedProvider).valueOrNull);
  if (item == null) {
    try {
      item = find(
        await container
            .read(statusRepositoryProvider)
            .getFeed()
            .timeout(const Duration(seconds: 15)),
      );
    } catch (_) {
      // Hors ligne ou panne : rien à ouvrir, on le dit plutôt que rien.
    }
  }
  if (item == null) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(unavailable)));
    return;
  }
  final found = item;
  await navigator.push(
    MaterialPageRoute<void>(
      builder: (_) => StoryViewerScreen(item: found, initialStatusId: statusId),
    ),
  );
}

/// « Ta réponse au statut de {nom} est arrivée ici, en privé. Les autres
/// contacts ne la voient pas. » — au-dessus de la première réponse.
class StatusReplyNotice extends StatelessWidget {
  const StatusReplyNotice({super.key, required this.authorName});

  final String authorName;

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.brandTerracotta100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline, size: 13, color: AppColors.brandEbene),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              L.of(context).statusReplyNotice(authorName),
              style: const TextStyle(
                fontSize: 11.5,
                color: AppColors.brandEbene,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
