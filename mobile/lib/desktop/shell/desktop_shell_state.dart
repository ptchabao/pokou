import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/contacts/data/conversation_summary.dart';

/// Les entrées de la barre latérale. Kory, Honam et Assimé ne sont pas au
/// lot ordinateur.
enum DesktopSection {
  chats,
  statuses,
  communities,
  calls,
  media,
  baba,
  starred,
}

/// Les dimensions de la coquille.
abstract final class DesktopLayout {
  /// Fenêtre : taille minimale et par défaut (reprises dans le code natif).
  static const windowMin = Size(960, 640);
  static const windowDefault = Size(1280, 820);

  /// Barre latérale : dépliée (redimensionnable) ou réduite aux icônes.
  static const sidebarDefault = 260.0;
  static const sidebarMin = 220.0;
  static const sidebarMax = 320.0;
  static const sidebarCompact = 68.0;

  /// En dessous de cette largeur de fenêtre, la barre latérale se réduit
  /// d'elle-même aux icônes : la discussion a besoin de la place.
  static const sidebarAutoCompactBelow = 1180.0;

  /// Liste des discussions.
  static const listDefault = 420.0;
  static const listMin = 320.0;
  static const listMax = 560.0;

  /// La discussion ne descend jamais sous cette largeur.
  static const conversationMin = 400.0;
}

/// La clé d'une discussion dans la coquille — stable d'un rechargement de
/// la liste à l'autre (le résumé, lui, est un nouvel objet à chaque fois).
/// Un inconnu qui m'a écrit n'a pas d'`id` de contact : on le reconnaît à
/// son identifiant d'utilisateur.
String desktopChatKey(ConversationSummary chat) =>
    '${chat.kind}:${chat.id ?? 'u${chat.contactUserId ?? chat.name}'}';

/// L'entrée choisie dans la barre latérale.
final desktopSectionProvider = StateProvider<DesktopSection>(
  (ref) => DesktopSection.chats,
);

/// La discussion ouverte dans la troisième colonne.
final desktopSelectedChatProvider = StateProvider<String?>((ref) => null);

/// Ce que la troisième colonne affiche pour une section autre que les
/// discussions (un statut, un appel, une communauté…).
class DesktopDetail {
  const DesktopDetail({required this.id, required this.builder});

  final String id;
  final WidgetBuilder builder;
}

final desktopDetailProvider = StateProvider<DesktopDetail?>((ref) => null);

/// La question posée à Baba depuis la recherche.
final desktopBabaQuestionProvider = StateProvider<String?>((ref) => null);

/// La barre latérale réduite par l'utilisateur.
final desktopSidebarCollapsedProvider = StateProvider<bool>((ref) => false);

/// Ce que « Échap » ferme, du plus proche au plus lointain : chaque panneau
/// peut y inscrire un gestionnaire (fermer la réponse en cours, le panneau
/// d'emoji…), qui renvoie `true` s'il a fermé quelque chose.
class DesktopEscapeStack {
  final _handlers = <bool Function()>[];

  void push(bool Function() handler) => _handlers.add(handler);

  void remove(bool Function() handler) => _handlers.remove(handler);

  bool handle() {
    for (final handler in _handlers.reversed.toList()) {
      if (handler()) return true;
    }
    return false;
  }
}

final desktopEscapeStackProvider = Provider<DesktopEscapeStack>(
  (ref) => DesktopEscapeStack(),
);
