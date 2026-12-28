import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

import '../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:video_player/video_player.dart';

import '../../../core/theme/app_colors.dart';
import '../data/status_content.dart';
import '../data/status_model.dart';
import '../data/status_text_style.dart';
import 'status_controller.dart';
import 'status_effects_view.dart';
import 'status_photo_renderer.dart';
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

/// Poids maximal d'un GIF ou d'un fichier audio de statut : au-delà, le
/// téléversement chiffré devient long sur une connexion mobile, pour un
/// contenu qui disparaît en 24 h.
const _kMaxAttachmentBytes = 15 * 1024 * 1024;

/// L'extrait musical choisi, avant publication.
class _AudioDraft {
  const _AudioDraft({
    required this.path,
    required this.name,
    required this.total,
  });

  final String path;
  final String name;
  final Duration total;
}

/// Écran de publication d'un statut — texte, ou photo/vidéo (galerie ou
/// caméra) avec légende optionnelle. Retourne `true` via `Navigator.pop`
/// quand la publication a réussi, pour que l'appelant rafraîchisse le feed.
class PostStatusScreen extends ConsumerStatefulWidget {
  const PostStatusScreen({
    super.key,
    this.start = StatusComposerStart.text,
    this.initialText,
    this.initialMediaPath,
    this.initialMediaIsVideo = false,
  });

  final StatusComposerStart start;

  /// Contenu reçu d'une autre application (« Mon statut » dans l'écran
  /// « Envoyer à… ») : le texte, ou la photo/vidéo, déjà choisis. Le reste
  /// — style, légende, contrôle des 60 secondes — est celui d'un statut
  /// composé ici.
  final String? initialText;
  final String? initialMediaPath;
  final bool initialMediaIsVideo;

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
  final _textFocus = FocusNode();

  /// Un GIF reste un statut IMAGE, mais il n'est jamais réencodé : son
  /// filtre et son texte voyagent en effets d'affichage, comme une vidéo.
  bool _isGif = false;

  /// Largeur / hauteur du média choisi — le texte se place sur ce cadre.
  double? _aspectRatio;

  // ── Crayon : filtre de couleur (le « T » est la légende stylée) ─────
  StatusFilter _filter = StatusFilter.none;

  // ── Musique (statut photo seulement) ────────────────────────────────
  _AudioDraft? _audio;
  Duration _audioStart = Duration.zero;
  AudioPlayer? _audioPreview;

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
    final initialText = widget.initialText?.trim() ?? '';
    if (initialText.isNotEmpty) _textController.text = initialText;
    final initialMedia = widget.initialMediaPath;
    if (initialMedia != null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _usePicked(
          XFile(initialMedia),
          video: widget.initialMediaIsVideo,
        ),
      );
    } else if (widget.start != StatusComposerStart.text) {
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
    _textFocus.dispose();
    unawaited(_audioPreview?.dispose());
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
        // Pas d'`imageQuality` : il réencode le fichier, et un GIF choisi
        // dans la galerie perdait son animation. Une photo ordinaire est
        // recompressée à la publication (renderStatusPhoto) ; un GIF part
        // tel quel.
        : await picker.pickImage(source: source);
    if (picked == null) return;
    await _usePicked(picked, video: video);
  }

  /// Le média choisi (galerie, caméra, ou reçu d'une autre application)
  /// devient l'aperçu du statut.
  Future<void> _usePicked(XFile picked, {required bool video}) async {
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

    var gif = false;
    double? ratio;
    if (video) {
      ratio = _previewController?.value.aspectRatio;
    } else {
      final head = await picked
          .openRead(0, 6)
          .fold<List<int>>([], (all, chunk) => all..addAll(chunk));
      gif = isGifBytes(head);
      ratio = await _imageAspectRatio(File(picked.path));
    }
    if (!mounted) return;
    _resetEdits();
    setState(() {
      _pickedFile = picked;
      _pickedContentType = video ? 'VIDEO' : 'IMAGE';
      _isGif = gif;
      _aspectRatio = ratio;
      _mediaStyle = StatusTextStyle.plain;
      _showMediaTextEditor = false;
      _showMediaColorBar = false;
      _mode = _Mode.mediaPreview;
    });
  }

  /// Un GIF animé, choisi dans les fichiers (la galerie de certains
  /// téléphones ne les montre pas, ou les convertit).
  Future<void> _pickGif() async {
    final l = L.of(context);
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['gif'],
    );
    final path = result?.files.single.path;
    if (path == null) return;
    final file = File(path);
    if (await file.length() > _kMaxAttachmentBytes) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.statusGifTooLarge)));
      }
      return;
    }
    final ratio = await _imageAspectRatio(file);
    if (!mounted) return;
    _previewController?.dispose();
    _resetEdits();
    setState(() {
      _previewController = null;
      _pickedFile = XFile(path, name: result!.files.single.name);
      _pickedContentType = 'IMAGE';
      _isGif = true;
      _aspectRatio = ratio;
      _mode = _Mode.mediaPreview;
    });
  }

  /// Les proportions de l'image TELLE QU'AFFICHÉE (orientation appliquée),
  /// lues par le même chemin que l'aperçu.
  Future<double?> _imageAspectRatio(File file) {
    final completer = Completer<double?>();
    final stream = FileImage(file).resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        final image = info.image;
        if (!completer.isCompleted) {
          completer.complete(
            image.height == 0 ? null : image.width / image.height,
          );
        }
        stream.removeListener(listener);
      },
      onError: (error, _) {
        if (!completer.isCompleted) completer.complete(null);
        stream.removeListener(listener);
      },
    );
    stream.addListener(listener);
    return completer.future;
  }

  void _resetEdits() {
    unawaited(_audioPreview?.dispose());
    _filter = StatusFilter.none;
    _audio = null;
    _audioStart = Duration.zero;
    _audioPreview = null;
  }

  /// La musique d'un statut photo : un fichier du téléphone, lu en boucle
  /// à l'aperçu sur la fenêtre choisie (30 s au plus).
  Future<void> _pickMusic() async {
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await FilePicker.pickFiles(type: FileType.audio);
    final picked = result?.files.single;
    final path = picked?.path;
    if (picked == null || path == null) return;
    if (await File(path).length() > _kMaxAttachmentBytes) {
      messenger.showSnackBar(SnackBar(content: Text(l.statusMusicTooLarge)));
      return;
    }
    final player = AudioPlayer();
    Duration? total;
    try {
      total = await player.setFilePath(path);
    } catch (error) {
      debugPrint('Musique de statut illisible : $error');
    }
    if (total == null || total <= Duration.zero || !mounted) {
      await player.dispose();
      messenger.showSnackBar(SnackBar(content: Text(l.statusMusicUnreadable)));
      return;
    }
    unawaited(_audioPreview?.dispose());
    setState(() {
      _audio = _AudioDraft(path: path, name: picked.name, total: total!);
      _audioStart = Duration.zero;
      _audioPreview = player;
    });
    await _playAudioPreview();
  }

  Duration get _audioClipLength {
    final audio = _audio;
    if (audio == null) return Duration.zero;
    final rest = audio.total - _audioStart;
    return rest < StatusAudioClip.maxDuration
        ? rest
        : StatusAudioClip.maxDuration;
  }

  Future<void> _playAudioPreview() async {
    final player = _audioPreview;
    if (player == null) return;
    try {
      await player.setClip(
        start: _audioStart,
        end: _audioStart + _audioClipLength,
      );
      await player.setLoopMode(LoopMode.one);
      unawaited(player.play());
    } catch (error) {
      debugPrint('Aperçu de la musique impossible : $error');
    }
  }

  void _removeMusic() {
    unawaited(_audioPreview?.dispose());
    setState(() {
      _audio = null;
      _audioPreview = null;
      _audioStart = Duration.zero;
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
    final direction = Directionality.of(context);
    final rawCaption = _captionController.text.trim();
    final hasCustomStyle = _mediaStyle.background != 0 || _mediaStyle.font != 0;
    final encodedCaption = rawCaption.isEmpty && !hasCustomStyle
        ? null
        : StatusTextStyle.encode(_mediaStyle, rawCaption);
    try {
      var bytes = await file.readAsBytes();
      var filename = file.name;
      var mimeType =
          lookupMimeType(file.name) ??
          (contentType == 'VIDEO' ? 'video/mp4' : 'image/jpeg');
      StatusEffects? effects;
      if (contentType == 'IMAGE' && !_isGif) {
        // Photo : filtre incrusté, et recompression (c'est elle qui
        // remplace l'ancien `imageQuality: 85`).
        try {
          bytes = await renderStatusPhoto(
            bytes,
            filter: _filter,
            textDirection: direction,
          );
          mimeType = 'image/jpeg';
          final dot = filename.lastIndexOf('.');
          filename = '${dot > 0 ? filename.substring(0, dot) : filename}.jpg';
        } catch (error) {
          debugPrint('Rendu de la photo de statut impossible : $error');
          // Sans retouche, la photo d'origine fait l'affaire ; avec, on ne
          // publie pas autre chose que ce que l'auteur a composé.
          if (_filter != StatusFilter.none) rethrow;
        }
      } else {
        // Vidéo ou GIF : pas de réencodage — le filtre voyage dans le
        // contenu chiffré et s'applique à la lecture.
        if (_isGif) mimeType = 'image/gif';
        final fx = StatusEffects(filter: _filter, aspectRatio: _aspectRatio);
        effects = fx.isEmpty ? null : fx;
      }
      final audio = _audio;
      StatusAudioUpload? audioUpload;
      if (audio != null && contentType == 'IMAGE') {
        audioUpload = StatusAudioUpload(
          bytes: await File(audio.path).readAsBytes(),
          filename: audio.name,
          mimeType: lookupMimeType(audio.name) ?? 'audio/mpeg',
          start: _audioStart,
          duration: _audioClipLength,
        );
      }
      await ref
          .read(statusPostControllerProvider.notifier)
          .postMedia(
            bytes: bytes,
            filename: filename,
            mimeType: mimeType,
            contentType: contentType,
            caption: encodedCaption,
            effects: effects,
            audio: audioUpload,
          );
    } catch (error) {
      debugPrint('Publication du statut impossible : $error');
      _showPublishFailed();
      return;
    }
    unawaited(_audioPreview?.pause());
    if (mounted) Navigator.of(context).pop(true);
  }

  void _backToText() {
    _previewController?.dispose();
    _resetEdits();
    setState(() {
      _isGif = false;
      _aspectRatio = null;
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
                    focusNode: _textFocus,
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
                    // Déjà en mode texte : la pastille ramène au champ (et
                    // au clavier) plutôt que de ne rien faire.
                    onTap: () => _textFocus.requestFocus(),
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
                  const SizedBox(width: 8),
                  _ModePill(
                    label: l.statusGif,
                    ink: ink,
                    selected: false,
                    onTap: posting ? null : _pickGif,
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

  String _filterLabel(L l, StatusFilter filter) => switch (filter) {
    StatusFilter.none => l.statusFilterNone,
    StatusFilter.warm => l.statusFilterWarm,
    StatusFilter.cool => l.statusFilterCool,
    StatusFilter.mono => l.statusFilterMono,
    StatusFilter.sepia => l.statusFilterSepia,
  };

  static String _clock(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  /// L'extrait choisi : son nom, de quoi le retirer, et — s'il dure plus de
  /// 30 s — le curseur du début de la fenêtre lue.
  Widget _buildMusicBar(L l) {
    final audio = _audio!;
    final latestStart = audio.total - StatusAudioClip.maxDuration;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(Icons.music_note, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      audio.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  IconButton(
                    tooltip: l.statusMusicRemove,
                    onPressed: _removeMusic,
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
              if (latestStart > Duration.zero) ...[
                Text(
                  l.statusMusicStart(_clock(_audioStart)),
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                Slider(
                  value: _audioStart.inMilliseconds.toDouble(),
                  max: latestStart.inMilliseconds.toDouble(),
                  onChanged: (v) => setState(
                    () => _audioStart = Duration(milliseconds: v.round()),
                  ),
                  onChangeEnd: (_) => _playAudioPreview(),
                ),
              ],
              Text(
                l.statusMusicClipNote,
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(height: 4),
            ],
          ),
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
        // L'aperçu avec le filtre choisi au crayon — le même rendu que la
        // visionneuse (StatusEffectsFrame). Un GIF s'anime ici aussi.
        StatusEffectsFrame(
          effects: StatusEffects(filter: _filter),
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
                              .copyWith(
                                color: Colors.white,
                                fontSize: 17,
                                height: 1,
                              ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              // Maquette Statuts · 8 : les outils en colonne à droite, chacun
              // avec son nom — crayon (couleur), texte, musique.
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 12, top: 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _RailTool(
                        label: l.statusColorFilter,
                        onTap: posting ? null : _toggleMediaColorBar,
                        child: const Icon(
                          Icons.edit_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      _RailTool(
                        label: l.statusText,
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
                      _RailTool(
                        label: l.statusGif,
                        onTap: posting ? null : _pickGif,
                        child: const Icon(
                          Icons.gif_box_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      _RailTool(
                        label: l.statusMusic,
                        onTap: posting ? null : _pickMusic,
                        child: Icon(
                          _audio == null
                              ? Icons.music_note_outlined
                              : Icons.music_note,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              if (_showMediaColorBar)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: StatusFilter.values.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final filter = StatusFilter.values[index];
                        return ChoiceChip(
                          label: Text(_filterLabel(l, filter)),
                          selected: filter == _filter,
                          onSelected: (_) => setState(() => _filter = filter),
                        );
                      },
                    ),
                  ),
                ),
              if (_audio != null) _buildMusicBar(l),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  l.statusMediaToolsHint,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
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
/// Un outil de la colonne de droite : le bouton rond et son nom dessous.
class _RailTool extends StatelessWidget {
  const _RailTool({
    required this.label,
    required this.onTap,
    required this.child,
  });

  final String label;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _GlassButton(
            tooltip: label,
            ink: Colors.white,
            onTap: onTap,
            child: child,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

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
