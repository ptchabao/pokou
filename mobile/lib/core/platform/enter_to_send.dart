import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Entrée envoie, Maj+Entrée va à la ligne — le geste de toutes les
/// messageries sur ordinateur.
///
/// Sur un téléphone, la touche « Envoyer » du clavier virtuel fait déjà le
/// travail : avec [enabled] à `false`, ce widget rend son enfant tel quel,
/// sans rien intercepter.
///
/// Pourquoi Maj+Entrée est traité ICI et pas laissé au champ : sur macOS,
/// un champ multiligne dont l'action est « Envoyer » insère le retour à la
/// ligne PUIS déclenche l'action — le message partirait quand même. On
/// insère donc soi-même le retour à la ligne, à la position du curseur.
class EnterToSend extends StatelessWidget {
  const EnterToSend({
    super.key,
    required this.controller,
    required this.onSend,
    required this.child,
    this.enabled = true,
  });

  final TextEditingController controller;

  /// Appelé à l'Entrée seule. Le champ vide n'est pas filtré ici : c'est à
  /// l'appelant de décider s'il y a quelque chose à envoyer.
  final VoidCallback onSend;
  final Widget child;
  final bool enabled;

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key != LogicalKeyboardKey.enter &&
        key != LogicalKeyboardKey.numpadEnter) {
      return KeyEventResult.ignored;
    }
    // Une composition en cours (accent mort, saisie japonaise ou arabe
    // phonétique) : Entrée valide la composition, elle n'envoie rien.
    final composing = controller.value.composing;
    if (composing.isValid && !composing.isCollapsed) {
      return KeyEventResult.ignored;
    }
    if (HardwareKeyboard.instance.isShiftPressed) {
      insertNewline(controller);
      return KeyEventResult.handled;
    }
    onSend();
    return KeyEventResult.handled;
  }

  /// Insère un retour à la ligne à la place de la sélection.
  static void insertNewline(TextEditingController controller) {
    final value = controller.value;
    final selection = value.selection;
    final text = value.text;
    final start = selection.isValid ? selection.start : text.length;
    final end = selection.isValid ? selection.end : text.length;
    controller.value = TextEditingValue(
      text: text.replaceRange(start, end, '\n'),
      selection: TextSelection.collapsed(offset: start + 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onKey,
      child: child,
    );
  }
}
