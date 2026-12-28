import 'package:flutter/material.dart';

import '../../../core/media/media_repository.dart' show formatBytes;
import '../../../core/sharing/incoming/shared_content.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import 'link_preview_card.dart';
import 'share_target_screen.dart' show SharedFileThumb;

/// Le texte ou le lien reçu, modifiable avant l'envoi, avec l'aperçu du
/// lien — le même que dans une bulle (`LinkPreviewCard`). Rend le texte à
/// envoyer, ou `null` si l'on revient en arrière.
class ShareTextComposeScreen extends StatefulWidget {
  const ShareTextComposeScreen({
    super.key,
    required this.initialText,
    required this.recipients,
  });

  final String initialText;

  /// « Awa, Groupe du quartier » — en tête, comme l'aperçu des photos.
  final String recipients;

  @override
  State<ShareTextComposeScreen> createState() => _ShareTextComposeScreenState();
}

class _ShareTextComposeScreenState extends State<ShareTextComposeScreen> {
  late final _controller = TextEditingController(text: widget.initialText);
  String? _url;

  @override
  void initState() {
    super.initState();
    _url = firstSharedUrl(widget.initialText);
    _controller.addListener(() {
      final url = firstSharedUrl(_controller.text);
      if (url != _url) setState(() => _url = url);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final url = _url;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Text(
          l.shareInSendTo(widget.recipients),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (url != null) ...[
                    LinkPreviewCard(key: ValueKey(url), url: url),
                    const SizedBox(height: 12),
                  ],
                  TextField(
                    key: const ValueKey('share-text-field'),
                    contextMenuBuilder: pokouContextMenuBuilder,
                    controller: _controller,
                    minLines: 3,
                    maxLines: 12,
                    maxLength: ShareLimits.maxTextLength,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: l.shareInMessageHint,
                      filled: true,
                      fillColor: AppColors.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _SendBar(onSend: _send, label: l.shareInSendTo(widget.recipients)),
          ],
        ),
      ),
    );
  }
}

/// L'aperçu des fichiers qui ne sont pas (tous) des photos : vidéos,
/// audios, documents. La liste, la taille de chacun, et une légende —
/// jointe au premier, comme depuis la conversation. Rend la légende (vide
/// si aucune), ou `null` si l'on revient en arrière.
class ShareFilesPreviewScreen extends StatefulWidget {
  const ShareFilesPreviewScreen({
    super.key,
    required this.files,
    required this.recipients,
    this.initialCaption,
  });

  final List<SharedFile> files;
  final String recipients;
  final String? initialCaption;

  @override
  State<ShareFilesPreviewScreen> createState() =>
      _ShareFilesPreviewScreenState();
}

class _ShareFilesPreviewScreenState extends State<ShareFilesPreviewScreen> {
  late final _caption = TextEditingController(text: widget.initialCaption);

  @override
  void dispose() {
    _caption.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.shareInSendTo(widget.recipients),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              l.shareInFilesCount(widget.files.length),
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: widget.files.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final file = widget.files[index];
                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        SharedFileThumb(file: file),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                file.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                formatBytes(file.sizeBytes),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                key: const ValueKey('share-caption-field'),
                contextMenuBuilder: pokouContextMenuBuilder,
                controller: _caption,
                minLines: 1,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: l.shareInCaptionHint,
                  isDense: true,
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: BorderSide(color: AppColors.border),
                  ),
                ),
              ),
            ),
            _SendBar(
              onSend: () => Navigator.of(context).pop(_caption.text.trim()),
              label: l.shareInSendTo(widget.recipients),
            ),
          ],
        ),
      ),
    );
  }
}

class _SendBar extends StatelessWidget {
  const _SendBar({required this.onSend, required this.label});

  final VoidCallback onSend;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: SizedBox(
      width: double.infinity,
      height: 50,
      child: FilledButton.icon(
        key: const ValueKey('share-compose-send'),
        onPressed: onSend,
        icon: const Icon(Icons.send),
        label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    ),
  );
}
