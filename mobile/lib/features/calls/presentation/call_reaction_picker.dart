import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../pokoumoji/data/pokoumoji_runtime.dart';
import '../../pokoumoji/domain/pokoumoji.dart';
import '../../pokoumoji/presentation/pokoumoji_widgets.dart';
import 'call_session.dart';

/// Une réaction pendant l'appel : l'émoji, ou un Pokoumoji si le pack local
/// le connaît — sinon son repli, comme partout ailleurs.
class CallReactionGlyph extends StatelessWidget {
  const CallReactionGlyph({
    super.key,
    required this.reaction,
    required this.size,
  });

  final CallReaction reaction;
  final double size;

  @override
  Widget build(BuildContext context) {
    final entry = PokoumojiRuntime.instance.catalogue.value?.resolve(
      reaction.pokoumojiId,
    );
    if (entry != null) {
      return PokoumojiGlyph(
        entry: entry,
        size: size,
        context: PokoumojiSizeContext.single,
        fallback: reaction.emoji,
      );
    }
    return Text(reaction.emoji, style: TextStyle(fontSize: size));
  }
}

/// Les Pokoumoji qu'on peut envoyer en réaction d'appel : les émojis en
/// ligne visibles, sans variantes ni stickers (un sticker n'est pas une
/// réaction qu'on lance en un geste).
List<PokoumojiEntry> callReactionPokoumoji(PokoumojiCatalogue? catalogue) => [
  if (catalogue != null)
    for (final entry in catalogue.entries)
      if (!entry.isSticker && !entry.isVariant && catalogue.isVisible(entry))
        entry,
];

/// Le sélecteur de réaction de l'écran d'appel : la rangée d'émojis de
/// [callReactionEmojis], et un onglet Pokoumoji quand le catalogue est
/// chargé. Renvoie la réaction choisie, `null` si on ferme.
Future<CallReaction?> showCallReactionPicker(BuildContext context) {
  final pokoumoji = callReactionPokoumoji(
    PokoumojiRuntime.instance.catalogue.value,
  );
  return showPokouSheet<CallReaction>(
    context: context,
    backgroundColor: AppColors.brandEbene,
    builder: (sheetContext) =>
        _CallReactionPicker(pokoumoji: pokoumoji),
  );
}

class _CallReactionPicker extends StatelessWidget {
  const _CallReactionPicker({required this.pokoumoji});

  final List<PokoumojiEntry> pokoumoji;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final emojis = Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final emoji in callReactionEmojis)
            IconButton(
              tooltip: emoji,
              onPressed: () => Navigator.pop(
                context,
                CallReaction(emoji: emoji, senderId: null),
              ),
              icon: Text(emoji, style: const TextStyle(fontSize: 30)),
            ),
        ],
      ),
    );
    if (pokoumoji.isEmpty) return emojis;
    return DefaultTabController(
      length: 2,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: l.stickerTabEmoji),
              Tab(text: l.pokoumojiTab),
            ],
          ),
          SizedBox(
            height: 240,
            child: TabBarView(
              children: [
                Align(alignment: Alignment.topCenter, child: emojis),
                // Construite à la demande : seules les vignettes à l'écran
                // chargent leur image.
                GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 56,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: pokoumoji.length,
                  itemBuilder: (context, index) {
                    final entry = pokoumoji[index];
                    return Semantics(
                      button: true,
                      label: entry.labelFr,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.pop(
                          context,
                          CallReaction(
                            emoji: entry.fallback,
                            senderId: null,
                            pokoumojiId: entry.id,
                          ),
                        ),
                        child: Center(
                          child: PokoumojiGlyph(
                            entry: entry,
                            size: 40,
                            context: PokoumojiSizeContext.grid,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
