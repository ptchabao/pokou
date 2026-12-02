import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:video_player/video_player.dart';

import '../../../core/theme/app_colors.dart';
import '../data/status_model.dart';
import '../data/status_text_style.dart';
import 'status_controller.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../core/widgets/pokou_sheet.dart';

enum _Mode { text, mediaPreview }

/// Par quoi le compositeur s'ouvre — le crayon de l'en-tête de Statuts
/// ouvre directement sur le texte, l'appareil photo sur le choix de source.
enum StatusComposerStart { text, photo, video }

/// Durée maximale d'un statut vidéo. Une demi-seconde de marge : la durée
/// lue dans le fichier d'un enregistrement « de 60 s » dépasse souvent de
/// quelques images.
const kStatusMaxVideoDuration = Duration(seconds: 60, milliseconds: 500);

/// Écran de publication d'un statut — texte, ou photo/vidéo (galerie ou
/// caméra) avec légende optionnelle. Retourne `true` via `Navigator.pop`
/// quand la publication a réussi, pour que l'appelant rafraîchisse le feed.
class PostStatusScreen extends ConsumerStatefulWidget {
  const PostStatusScreen({super.key, this.start = StatusComposerStart.text});

  final StatusComposerStart start;

  @override
  ConsumerState<PostStatusScreen> createState() => _PostStatusScreenState();
}

class _PostStatusScreenState extends ConsumerState<PostStatusScreen> {
  _Mode _mode = _Mode.text;
  StatusTextStyle _style = StatusTextStyle.plain;
  StatusTextStyle _mediaStyle = StatusTextStyle.plain;
  bool _showMediaTextEditor = false;
  bool _showMediaColorBar = false;
  final _textController = TextEditingController();
  final _captionController = TextEditingController();
  final _mediaOverlayFocus = FocusNode();

  XFile? _pickedFile;
  String? _pickedContentType; // IMAGE | VIDEO
  VideoPlayerController? _previewController;

  /// « Qui voit mes statuts » — chargée pour l'afficher dans le sélecteur
  /// « Mes contacts ⌄ », au même endroit qu'à l'écran Statuts et dans
  /// Confidentialité. Changer ici change le réglage du COMPTE (voir
  /// status_privacy_service.py), pour ce statut comme pour les suivants.
  StatusAudience? _audience;

  @override
  void initState() {
    super.initState();
    ref.read(statusRepositoryProvider).getPrivacy().then((privacy) {
      if (mounted) setState(() => _audience = privacy.audience);
    });
    if (widget.start != StatusComposerStart.text) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _chooseSource(video: widget.start == StatusComposerStart.video),
      );
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _captionController.dispose();
    _mediaOverlayFocus.dispose();
    _previewController?.dispose();
    super.dispose();
  }

  Future<void> _chooseAudience() async {
    final l = L.of(context);
    final current = _audience ?? StatusAudience.contacts;
    final choice = await showPokouSheet<StatusAudience>(
      context: context,
      backgroundColor: AppColors.surface,
      builder: (sheet) => SafeArea(
        child: RadioGroup<StatusAudience>(
          groupValue: current,
          onChanged: (v) => Navigator.pop(sheet, v),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final option in StatusAudience.values)
                if (option != StatusAudience.nobody)
                  RadioListTile<StatusAudience>(
                    value: option,
                    title: Text(option.labelOf(l)),
                  ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
    if (choice == null || choice == _audience) return;
    setState(() => _audience = choice);
    try {
      await ref
          .read(statusRepositoryProvider)
          .setPrivacy(audience: choice, userIds: const []);
    } catch (_) {
      // Le statut part quand même avec l'audience choisie côté serveur au
      // prochain chargement : rien à bloquer ici, l'échec se corrige en
      // rouvrant Confidentialité.
    }
  }

  Future<void> _chooseSource({required bool video}) async {
    final source = await showPokouSheet<ImageSource>(
      scrollable: true,
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.photo_library,
                color: AppColors.accentPrimaryDark,
              ),
              title: Text(L.of(context).statusGallery),
              onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
            ),
            ListTile(
              leading: Icon(
                Icons.camera_alt,
                color: AppColors.accentPrimaryDark,
              ),
              title: Text(L.of(context).statusCamera),
              onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source != null) await _pickMedia(video: video, source: source);
  }

  Future<void> _pickMedia({
    required bool video,
    required ImageSource source,
  }) async {
    final picker = ImagePicker();
    final picked = video
        ? await picker.pickVideo(
            source: source,
            maxDuration: kStatusMaxVideoDuration,
          )
        : await picker.pickImage(source: source, imageQuality: 85);
    if (picked == null) return;

    if (video) {
      final controller = VideoPlayerController.file(File(picked.path));
      await controller.initialize();
      // `maxDuration` ne borne que l'ENREGISTREMENT par la caméra : une
      // vidéo choisie dans la galerie passait quelle que soit sa durée. Un
      // statut dure 60 secondes au plus — on le dit, et on ne publie pas.
      if (controller.value.duration > kStatusMaxVideoDuration) {
        await controller.dispose();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(L.of(context).statusVideoTooLong)),
        );
        return;
      }
      controller.setLooping(true);
      controller.play();
      if (!mounted) {
        controller.dispose();
        return;
      }
      setState(() => _previewController = controller);
    }

    setState(() {
      _pickedFile = picked;
      _pickedContentType = video ? 'VIDEO' : 'IMAGE';
      _mediaStyle = StatusTextStyle.plain;
      _showMediaTextEditor = false;
      _showMediaColorBar = false;
      _mode = _Mode.mediaPreview;
    });
  }

  Future<void> _publishText() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    try {
      await ref
          .read(statusPostControllerProvider.notifier)
          .postText(text, style: _style);
    } catch (_) {
      _showPublishFailed();
      return;
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  /// L'échec se DIT. Le bouton cessait de tourner et rien d'autre ne se
  /// passait : on ne savait ni si le statut était parti, ni s'il fallait
  /// réessayer. Le texte et le média restent en place pour un nouvel essai.
  void _showPublishFailed() {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(L.of(context).statusPublishFailed)));
  }

  Future<void> _publishMedia() async {
    final file = _pickedFile;
    final contentType = _pickedContentType;
    if (file == null || contentType == null) return;
    final rawCaption = _captionController.text.trim();
    final hasCustomStyle = _mediaStyle.background != 0 || _mediaStyle.font != 0;
    final encodedCaption = rawCaption.isEmpty && !hasCustomStyle
        ? null
        : StatusTextStyle.encode(_mediaStyle, rawCaption);
    try {
      final bytes = await file.readAsBytes();
      await ref
          .read(statusPostControllerProvider.notifier)
          .postMedia(
            bytes: bytes,
            filename: file.name,
            mimeType:
                lookupMimeType(file.name) ??
                (contentType == 'VIDEO' ? 'video/mp4' : 'image/jpeg'),
            contentType: contentType,
            caption: encodedCaption,
          );
    } catch (_) {
      _showPublishFailed();
      return;
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  void _backToText() {
    _previewController?.dispose();
    setState(() {
      _previewController = null;
      _pickedFile = null;
      _pickedContentType = null;
      _mediaStyle = StatusTextStyle.plain;
      _showMediaTextEditor = false;
      _showMediaColorBar = false;
      _mode = _Mode.text;
    });
  }

  void _toggleMediaTextEditor() {
    setState(() {
      _showMediaTextEditor = !_showMediaTextEditor;
      if (_showMediaTextEditor) {
        _showMediaColorBar = false;
      }
    });
    if (_showMediaTextEditor) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _mediaOverlayFocus.requestFocus();
      });
    } else {
      _mediaOverlayFocus.unfocus();
    }
  }

  void _toggleMediaColorBar() {
    _mediaOverlayFocus.unfocus();
    setState(() {
      _showMediaColorBar = !_showMediaColorBar;
      if (_showMediaColorBar) {
        _showMediaTextEditor = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final posting = ref.watch(statusPostControllerProvider);
    final onMedia = _mode == _Mode.mediaPreview;
    // Les icônes de la barre du téléphone suivent le fond : sombres sur un
    // fond clair (or, crème), claires sinon.
    final lightInk = onMedia || _style.look.ink == Colors.white;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: lightInk ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: onMedia
            ? _buildMediaPreview(posting)
            : _buildTextComposer(posting),
      ),
    );
  }

  Widget _buildTextComposer(bool posting) {
    final l = L.of(context);
    final ink = _style.look.ink;
    final text = _textController.text;
    final count = text.runes.length;
    return StatusTextCanvas(
      style: _style,
      child: SafeArea(
        child: Column(
          children: [
            // ── En haut : fermer, police, fond ─────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 12, 0),
              child: Row(
                children: [
                  IconButton(
                    tooltip: l.actionClose,
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: Icon(Icons.close, color: ink),
                  ),
                  const Spacer(),
                  _GlassButton(
                    tooltip: l.statusChangeFont,
                    ink: ink,
                    onTap: () => setState(
                      () => _style = _style.copyWith(
                        font: (_style.font + 1) % statusFonts.length,
                      ),
                    ),
                    child: Text(
                      'Aa',
                      style: _style
                          .textStyle('Aa')
                          .copyWith(fontSize: 17, height: 1),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _GlassButton(
                    tooltip: l.statusChangeBackground,
                    ink: ink,
                    onTap: () => setState(
                      () => _style = _style.copyWith(
                        background:
                            (_style.background + 1) % statusBackgrounds.length,
                      ),
                    ),
                    child: Icon(Icons.palette_outlined, color: ink, size: 20),
                  ),
                ],
              ),
            ),
            // ── Le texte, au centre, à la taille qu'il aura une fois publié
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: TextField(
                    contextMenuBuilder: pokouContextMenuBuilder,
                    controller: _textController,
                    autofocus: true,
                    maxLines: null,
                    maxLength: 700,
                    textAlign: TextAlign.center,
                    textCapitalization: TextCapitalization.sentences,
                    cursorColor: ink,
                    cursorWidth: 2.5,
                    onChanged: (_) => setState(() {}),
                    style: _style.textStyle(text),
                    decoration: InputDecoration(
                      hintText: l.statusTypeHint,
                      hintStyle: _style
                          .textStyle('')
                          .copyWith(color: ink.withValues(alpha: 0.55)),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      counterText: '',
                    ),
                  ),
                ),
              ),
            ),
            if (count > 560)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '$count / 700',
                  style: TextStyle(
                    color: ink.withValues(alpha: 0.75),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            // ── Les fonds, d'un geste ──────────────────────────────────
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: statusBackgrounds.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) => _Swatch(
                  background: statusBackgrounds[index],
                  selected: index == _style.background,
                  ring: ink,
                  label: l.statusBackgroundNumber('${index + 1}'),
                  onTap: () => setState(
                    () => _style = _style.copyWith(background: index),
                  ),
                ),
              ),
            ),
            // ── Puces Texte / Photo / Vidéo ─────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(
                children: [
                  _ModePill(
                    label: l.statusText,
                    ink: ink,
                    selected: true,
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _ModePill(
                    label: l.mediaPhoto,
                    ink: ink,
                    selected: false,
                    onTap: posting ? null : () => _chooseSource(video: false),
                  ),
                  const SizedBox(width: 8),
                  _ModePill(
                    label: l.mediaVideo,
                    ink: ink,
                    selected: false,
                    onTap: posting ? null : () => _chooseSource(video: true),
                  ),
                ],
              ),
            ),
            // ── En bas : à qui, publier ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: _AudienceChip(
                      ink: ink,
                      label: _audience?.labelOf(l) ?? l.audienceContacts,
                      onTap: _chooseAudience,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _SendButton(
                    label: l.statusPublish,
                    busy: posting,
                    enabled: text.trim().isNotEmpty,
                    // Le bouton prend la couleur du TEXTE : il se détache
                    // de n'importe quel fond de la palette.
                    color: ink,
                    onColor: _style.look.bottom,
                    onTap: _publishText,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaPreview(bool posting) {
    final l = L.of(context);
    final file = _pickedFile;
    if (file == null) return const SizedBox.shrink();
    final previewController = _previewController;
    final isVideo =
        _pickedContentType == 'VIDEO' &&
        previewController != null &&
        previewController.value.isInitialized;

    return Stack(
      fit: StackFit.expand,
      children: [
        Center(
          child: StatusMediaTint(
            backgroundIndex: _mediaStyle.background,
            child: isVideo
                ? AspectRatio(
                    aspectRatio: previewController.value.aspectRatio,
                    child: VideoPlayer(previewController),
                  )
                : Image.file(File(file.path), fit: BoxFit.contain),
          ),
        ),
        // Un voile en haut et en bas : les commandes restent lisibles sur
        // une photo claire.
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x99000000),
                  Color(0x00000000),
                  Color(0x00000000),
                  Color(0xB3000000),
                ],
                stops: [0, 0.18, 0.68, 1],
              ),
            ),
          ),
        ),
        if (_showMediaTextEditor)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                contextMenuBuilder: pokouContextMenuBuilder,
                controller: _captionController,
                focusNode: _mediaOverlayFocus,
                maxLines: null,
                maxLength: 700,
                textAlign: TextAlign.center,
                textCapitalization: TextCapitalization.sentences,
                cursorColor: Colors.white,
                style: _mediaStyle
                    .textStyle(_captionController.text)
                    .copyWith(
                      color: Colors.white,
                      fontSize: 28,
                      shadows: const [
                        Shadow(blurRadius: 8, color: Colors.black87),
                      ],
                    ),
                decoration: InputDecoration(
                  hintText: l.statusOverlayTextHint,
                  hintStyle: const TextStyle(
                    color: Colors.white70,
                    fontSize: 22,
                  ),
                  filled: true,
                  fillColor: Colors.black45,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  counterText: '',
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 12, 0),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: l.actionClose,
                      onPressed: posting ? null : _backToText,
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                    const Spacer(),
                    if (_showMediaTextEditor) ...[
                      _GlassButton(
                        tooltip: l.statusChangeFont,
                        ink: Colors.white,
                        onTap: posting
                            ? null
                            : () => setState(
                                () => _mediaStyle = _mediaStyle.copyWith(
                                  font:
                                      (_mediaStyle.font + 1) %
                                      statusFonts.length,
                                ),
                              ),
                        child: Text(
                          'Aa',
                          style: _mediaStyle
                              .textStyle('Aa')
                              .copyWith(color: Colors.white, fontSize: 17, height: 1),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    // « T » : ajouter une légende texte par-dessus le média.
                    _GlassButton(
                      tooltip: l.statusText,
                      ink: Colors.white,
                      onTap: posting ? null : _toggleMediaTextEditor,
                      child: const Text(
                        'T',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Crayon : filtre couleur optionnel sur le média.
                    _GlassButton(
                      tooltip: l.statusColorFilter,
                      ink: Colors.white,
                      onTap: posting ? null : _toggleMediaColorBar,
                      child: const Icon(
                        Icons.edit_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (_showMediaColorBar)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: statusBackgrounds.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) => index == 0
                          ? Semantics(
                              button: true,
                              selected: _mediaStyle.background == 0,
                              label: l.statusOriginalColor,
                              child: GestureDetector(
                                onTap: () => setState(
                                  () => _mediaStyle = _mediaStyle.copyWith(
                                    background: 0,
                                  ),
                                ),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 160),
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black54,
                                    border: Border.all(
                                      color: _mediaStyle.background == 0
                                          ? Colors.white
                                          : Colors.white38,
                                      width: _mediaStyle.background == 0 ? 2 : 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.block,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            )
                          : _Swatch(
                              background: statusBackgrounds[index],
                              selected: index == _mediaStyle.background,
                              ring: Colors.white,
                              label: l.statusBackgroundNumber('$index'),
                              onTap: () => setState(
                                () => _mediaStyle = _mediaStyle.copyWith(
                                  background: index,
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              if (!_showMediaTextEditor)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: TextField(
                  contextMenuBuilder: pokouContextMenuBuilder,
                  controller: _captionController,
                  minLines: 1,
                  maxLines: 4,
                  maxLength: 700,
                  textCapitalization: TextCapitalization.sentences,
                  cursorColor: Colors.white,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  decoration: InputDecoration(
                    hintText: l.composerCaptionHint,
                    hintStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(26),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(alpha: 0.28),
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    counterText: '',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: _AudienceChip(
                        ink: Colors.white,
                        label: l.statusVisibleBy(
                          _audience?.labelOf(l) ?? l.audienceContacts,
                        ),
                        onTap: _chooseAudience,
                      ),
                    ),
                    const SizedBox(width: 12),
                    _SendButton(
                      label: l.statusPublish,
                      busy: posting,
                      enabled: true,
                      color: Colors.white,
                      onColor: AppColors.accentPrimary,
                      onTap: _publishMedia,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// « Texte » / « Photo » / « Vidéo » — le mode en cours est plein, les
/// deux autres ouvrent directement le bon chemin (pas un détour par le
/// texte).
class _ModePill extends StatelessWidget {
  const _ModePill({
    required this.label,
    required this.ink,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color ink;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? ink.withValues(alpha: 0.22) : Colors.transparent,
      shape: StadiumBorder(side: BorderSide(color: ink.withValues(alpha: 0.4))),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              color: ink,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

/// « Mes contacts ⌄ » / « Visible par : Mes contacts › » — le réglage
/// d'audience, à portée de main avant de publier.
class _AudienceChip extends StatelessWidget {
  const _AudienceChip({
    required this.ink,
    required this.label,
    required this.onTap,
  });

  final Color ink;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ink.withValues(alpha: 0.14),
      shape: StadiumBorder(side: BorderSide(color: ink.withValues(alpha: 0.3))),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.people_outline, size: 16, color: ink),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.expand_more, size: 16, color: ink),
            ],
          ),
        ),
      ),
    );
  }
}

/// Un bouton rond translucide, lisible sur tous les fonds de la palette.
class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.tooltip,
    required this.ink,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final Color ink;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: Material(
          color: ink.withValues(alpha: 0.14),
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 48,
              height: 48,
              child: Center(child: ExcludeSemantics(child: child)),
            ),
          ),
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.background,
    required this.selected,
    required this.ring,
    required this.label,
    required this.onTap,
  });

  final StatusBackground background;
  final bool selected;
  final Color ring;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 44,
          height: 44,
          padding: EdgeInsets.all(selected ? 3 : 7),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? ring : Colors.transparent,
              width: 2,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: background.gradient,
              border: Border.all(color: ring.withValues(alpha: 0.35)),
            ),
          ),
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({
    required this.label,
    required this.busy,
    required this.enabled,
    required this.color,
    required this.onColor,
    required this.onTap,
  });

  final String label;
  final bool busy;
  final bool enabled;
  final Color color;
  final Color onColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = enabled && !busy;
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        enabled: active,
        label: label,
        child: Material(
          color: enabled ? color : color.withValues(alpha: 0.35),
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: active ? onTap : null,
            child: SizedBox(
              width: 56,
              height: 56,
              child: Center(
                child: busy
                    ? SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: onColor,
                        ),
                      )
                    : ExcludeSemantics(
                        child: Icon(Icons.send_rounded, color: onColor),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
