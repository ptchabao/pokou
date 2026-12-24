import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../status/data/status_content.dart';
import '../../status/presentation/status_effects_view.dart';
import '../../status/presentation/status_photo_renderer.dart';

/// Ce qu'on renvoie à l'écran de conversation, pour CHAQUE photo : le fichier
/// prêt (compressé, ou d'origine en « HD », texte incrusté le cas échéant),
/// son nom et son type, sa légende, et s'il doit disparaître après avoir été
/// ouvert.
typedef PreparedMedia = ({
  File file,
  String name,
  String mime,
  String? caption,
  bool viewOnce,
});

/// Ouvre l'aperçu avant l'envoi (Discussions · 24) pour une ou plusieurs
/// photos ; `null` si on referme sans envoyer. La vignette « + » rouvre la
/// galerie pour ajouter des photos à l'envoi.
Future<List<PreparedMedia>?> openMediaComposer(
  BuildContext context, {
  required List<File> files,
  required String recipientName,
  required int quality,
}) {
  return Navigator.of(context).push<List<PreparedMedia>>(
    MaterialPageRoute(
      builder: (_) => MediaComposerScreen(
        files: files,
        recipientName: recipientName,
        quality: quality,
        onAddMore: () async {
          final more = await ImagePicker().pickMultiImage();
          return [for (final x in more) File(x.path)];
        },
      ),
    ),
  );
}

class _Item {
  _Item(this.file);
  File file;
  String caption = '';
  StatusOverlay? overlay;
  double? ratio;
}

/// Préparer les photos avant de les envoyer (Discussions · 24).
///
/// Une ou plusieurs photos, avec leurs vignettes et la vignette « + » pour en
/// ajouter ; une légende par photo ; « T » pour écrire un texte par-dessus
/// (incrusté dans l'image) ; le recadrage et la rotation par les éditeurs
/// NATIFS (uCrop, TOCropViewController) ; « HD » pour envoyer la qualité
/// d'origine plutôt que la version compressée (désactivé par défaut).
class MediaComposerScreen extends StatefulWidget {
  const MediaComposerScreen({
    super.key,
    required this.files,
    required this.recipientName,
    this.quality = 85,
    this.onAddMore,
  });

  final List<File> files;

  /// Affiché dans l'en-tête — « Envoyer à Awa ».
  final String recipientName;

  /// Qualité JPEG de la version compressée (plus basse en économie de
  /// données).
  final int quality;

  /// Rouvre la galerie pour ajouter des photos ; absent : pas de « + ».
  final Future<List<File>> Function()? onAddMore;

  @override
  State<MediaComposerScreen> createState() => _MediaComposerScreenState();
}

class _MediaComposerScreenState extends State<MediaComposerScreen> {
  late final List<_Item> _items = [for (final f in widget.files) _Item(f)];
  final _captionController = TextEditingController();
  int _index = 0;
  bool _busy = false;
  bool _hd = false;

  /// La photo doit-elle disparaître après avoir été ouverte une fois ?
  bool _viewOnce = false;

  _Item get _current => _items[_index];

  @override
  void initState() {
    super.initState();
    for (final item in _items) {
      _loadRatio(item);
    }
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  /// La proportion de l'image : le texte se place sur son CADRE, pas sur
  /// l'écran.
  Future<void> _loadRatio(_Item item) async {
    try {
      final bytes = await item.file.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = (await codec.getNextFrame()).image;
      final ratio = frame.width / frame.height;
      frame.dispose();
      codec.dispose();
      if (mounted) setState(() => item.ratio = ratio);
    } catch (_) {}
  }

  void _select(int i) {
    _current.caption = _captionController.text;
    setState(() => _index = i);
    _captionController.text = _current.caption;
  }

  /// Ouvre l'éditeur natif : recadrage, rotation, proportions libres.
  ///
  /// Retour sans rien changer : `null`, et on garde l'original — annuler un
  /// recadrage ne doit jamais perdre la photo.
  Future<void> _edit() async {
    setState(() => _busy = true);
    try {
      final cropped = await ImageCropper().cropImage(
        sourcePath: _current.file.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 88,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: L.of(context).composerEditPhoto,
            toolbarColor: AppColors.surface,
            toolbarWidgetColor: AppColors.textPrimary,
            activeControlsWidgetColor: AppColors.accentPrimaryDark,
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            title: L.of(context).composerEditPhoto,
            aspectRatioLockEnabled: false,
          ),
        ],
      );
      if (cropped != null && mounted) {
        _current.file = File(cropped.path);
        // Le cache de Flutter garde l'ancienne image sous le même chemin
        // quand l'éditeur réécrit par-dessus.
        imageCache.clear();
        imageCache.clearLiveImages();
        await _loadRatio(_current);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L.of(context).composerEditorFailed)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// « T » : écrire un texte par-dessus la photo (vide : le retirer).
  Future<void> _editText() async {
    final l = L.of(context);
    final controller = TextEditingController(text: _current.overlay?.text);
    final text = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.composerAddText),
        content: TextField(
          contextMenuBuilder: pokouContextMenuBuilder,
          controller: controller,
          autofocus: true,
          maxLines: 3,
          minLines: 1,
          decoration: InputDecoration(hintText: l.composerTextHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(l.composerTextDone),
          ),
        ],
      ),
    );
    controller.dispose();
    if (text == null || !mounted) return;
    setState(() {
      _current.overlay = text.isEmpty
          ? null
          : (_current.overlay?.copyWith(text: text) ??
                StatusOverlay(text: text));
    });
  }

  Future<void> _addMore() async {
    final more = await widget.onAddMore!();
    if (more.isEmpty || !mounted) return;
    setState(() {
      for (final f in more) {
        final item = _Item(f);
        _items.add(item);
        _loadRatio(item);
      }
    });
  }

  void _remove() {
    if (_items.length < 2) return;
    setState(() {
      _items.removeAt(_index);
      if (_index >= _items.length) _index = _items.length - 1;
      _captionController.text = _current.caption;
    });
  }

  /// Prépare chaque photo : compressée (côté long 1920), ou d'origine en HD ;
  /// le texte « T » est incrusté dans les deux cas. Un GIF part tel quel.
  Future<void> _send() async {
    _current.caption = _captionController.text;
    setState(() => _busy = true);
    final out = <PreparedMedia>[];
    final stamp = DateTime.now().microsecondsSinceEpoch;
    for (var i = 0; i < _items.length; i++) {
      final item = _items[i];
      final caption = item.caption.trim();
      final original = item.file;
      final base = original.uri.pathSegments.last;
      var file = original;
      var name = base;
      var mime = lookupMimeType(base) ?? 'image/jpeg';
      try {
        final bytes = await original.readAsBytes();
        final plain = item.overlay == null && _hd;
        if (!plain && !isGifBytes(bytes)) {
          final rendered = await renderStatusPhoto(
            bytes,
            overlay: item.overlay,
            maxSide: _hd ? 4096 : 1920,
            quality: _hd ? 95 : widget.quality,
            textDirection: Directionality.of(context),
          );
          final dot = base.lastIndexOf('.');
          name = '${dot > 0 ? base.substring(0, dot) : base}.jpg';
          file = await File(
            '${Directory.systemTemp.path}/pokou_${stamp}_$i.jpg',
          ).writeAsBytes(rendered);
          mime = 'image/jpeg';
        }
      } catch (_) {
        // Retombe sur le fichier choisi : mieux vaut l'envoyer tel quel que
        // perdre la photo.
      }
      out.add((
        file: file,
        name: name,
        mime: mime,
        caption: caption.isEmpty ? null : caption,
        viewOnce: _viewOnce,
      ));
    }
    if (mounted) Navigator.of(context).pop<List<PreparedMedia>>(out);
  }

  /// La vue unique se décide ICI, sur l'aperçu : c'est le moment où l'on voit
  /// ce qu'on s'apprête à envoyer.
  void _toggleViewOnce() {
    setState(() => _viewOnce = !_viewOnce);
    final l = L.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _viewOnce ? l.composerViewOnceOn : l.composerViewOnceOff,
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Widget _preview() {
    final item = _current;
    final image = Image.file(
      item.file,
      key: ValueKey('${item.file.path}-${item.file.lengthSync()}'),
      fit: BoxFit.contain,
    );
    final overlay = item.overlay;
    if (overlay == null || item.ratio == null) {
      return InteractiveViewer(maxScale: 4, child: Center(child: image));
    }
    return StatusEffectsFrame(
      aspectRatio: item.ratio,
      effects: StatusEffects(overlay: overlay, aspectRatio: item.ratio),
      overlayBuilder: (frame) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onPanUpdate: (d) => setState(() {
          item.overlay = overlay.copyWith(
            x: (overlay.x + d.delta.dx / frame.maxWidth).clamp(0.0, 1.0),
            y: (overlay.y + d.delta.dy / frame.maxHeight).clamp(0.0, 1.0),
          );
        }),
        onTap: _editText,
        child: Align(
          alignment: Alignment(overlay.x * 2 - 1, overlay.y * 2 - 1),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Text(
              overlay.text,
              textAlign: TextAlign.center,
              style: statusOverlayTextStyle(overlay, frame.maxWidth),
            ),
          ),
        ),
      ),
      child: image,
    );
  }

  Widget _thumbs(L l) {
    final canAdd = widget.onAddMore != null;
    if (_items.length < 2 && !canAdd) return const SizedBox.shrink();
    return SizedBox(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        children: [
          for (var i = 0; i < _items.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => _select(i),
                child: Semantics(
                  label: l.composerPhotoN(i + 1),
                  selected: i == _index,
                  button: true,
                  child: Container(
                    width: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: i == _index
                            ? AppColors.accentPrimary
                            : Colors.white24,
                        width: i == _index ? 2.5 : 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.file(
                        _items[i].file,
                        fit: BoxFit.cover,
                        cacheWidth: 160,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (canAdd)
            GestureDetector(
              onTap: _busy ? null : _addMore,
              child: Semantics(
                label: l.composerAddPhoto,
                button: true,
                child: Container(
                  width: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white54),
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      // Fond sombre, comme tous les visualiseurs de médias.
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Discussions · 24 — « ✕ Envoyer à {nom} », puis « T » et
            // l'outil de retouche à droite.
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.close, color: Colors.white),
                  tooltip: l.actionClose,
                ),
                Expanded(
                  child: Text(
                    l.composerSendTo(widget.recipientName),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (_items.length > 1)
                  IconButton(
                    onPressed: _busy ? null : _remove,
                    icon: const Icon(Icons.delete_outline, color: Colors.white),
                    tooltip: l.composerRemovePhoto,
                  ),
                IconButton(
                  onPressed: _busy ? null : _editText,
                  icon: Icon(
                    Icons.title,
                    color: _current.overlay != null
                        ? AppColors.accentPrimary
                        : Colors.white,
                  ),
                  tooltip: l.composerAddText,
                ),
                IconButton(
                  onPressed: _busy ? null : _edit,
                  icon: const Icon(Icons.edit_outlined, color: Colors.white),
                  tooltip: l.composerCropRotate,
                ),
              ],
            ),
            Expanded(
              child: Center(
                child: _busy
                    ? const CircularProgressIndicator(color: Colors.white)
                    : _preview(),
              ),
            ),
            _thumbs(l),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 8, 12),
              color: Colors.black,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          contextMenuBuilder: pokouContextMenuBuilder,
                          controller: _captionController,
                          style: const TextStyle(color: Colors.white),
                          maxLines: 4,
                          minLines: 1,
                          decoration: InputDecoration(
                            hintText: l.composerCaptionHint,
                            hintStyle: TextStyle(color: AppColors.textMuted),
                            border: InputBorder.none,
                          ),
                        ),
                        // La compression, dite au moment d'envoyer ; « HD »
                        // envoie la qualité d'origine.
                        Text(
                          _hd ? l.composerHdOnNote : l.composerHdNote,
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Semantics(
                      button: true,
                      selected: _hd,
                      label: l.composerHd,
                      child: ChoiceChip(
                        label: Text(l.composerHd),
                        selected: _hd,
                        onSelected: _busy
                            ? null
                            : (v) => setState(() => _hd = v),
                      ),
                    ),
                  ),
                  // Le « 1 » entouré : le même signe que sur la bulle reçue.
                  IconButton(
                    onPressed: _busy ? null : _toggleViewOnce,
                    tooltip: l.composerViewOnce,
                    icon: Container(
                      width: 26,
                      height: 26,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _viewOnce
                            ? AppColors.accentPrimary
                            : Colors.transparent,
                        border: Border.all(
                          color: _viewOnce
                              ? AppColors.accentPrimary
                              : Colors.white70,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        '1',
                        style: TextStyle(
                          color: _viewOnce ? Colors.white : Colors.white70,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  FloatingActionButton(
                    onPressed: _busy ? null : _send,
                    backgroundColor: AppColors.accentPrimary,
                    foregroundColor: Colors.white,
                    tooltip: _items.length > 1
                        ? l.composerSendPhotos(_items.length)
                        : l.composerSend,
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
