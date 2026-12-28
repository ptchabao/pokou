import 'package:mime/mime.dart';
import 'package:path/path.dart' as p;

/// Ce qu'une autre application vient de confier à Pokou par sa feuille de
/// partage — Galerie, navigateur, Fichiers, YouTube, Contacts.
///
/// ── Pourquoi un modèle à nous, et pas celui du greffon ───────────────
///
/// `receive_sharing_intent` livre une liste plate d'éléments typés à sa
/// façon (`text`, `url`, `image`, `video`, `file`), et ce typage n'est pas
/// le même sur Android et sur iOS : une fiche contact arrive en `text` sur
/// Android (son type MIME commence par `text/`), un fichier `.txt` aussi.
/// L'écran « Envoyer à… » et l'envoi n'ont pas à connaître ces détails :
/// ils reçoivent ce modèle, construit et vérifié ici une fois pour toutes —
/// et testable sans greffon.

/// La nature d'un fichier partagé — elle décide du type de message.
enum SharedFileKind { image, video, audio, document, contact }

/// Un élément brut, tel que le greffon le rend. Séparé de `SharedMediaFile`
/// pour que l'analyse se teste sans canal de plateforme.
class RawSharedItem {
  const RawSharedItem({
    required this.path,
    required this.type,
    this.mimeType,
    this.thumbnail,
  });

  /// Le chemin d'un fichier copié par le greffon, ou le texte lui-même.
  final String path;

  /// `text`, `url`, `image`, `video` ou `file` (le vocabulaire du greffon).
  final String type;
  final String? mimeType;

  /// La vignette d'une vidéo, quand la plateforme en a produit une.
  final String? thumbnail;
}

/// Un fichier prêt à partir.
class SharedFile {
  const SharedFile({
    required this.path,
    required this.name,
    required this.mimeType,
    required this.kind,
    required this.sizeBytes,
    this.thumbnailPath,
  });

  final String path;
  final String name;
  final String mimeType;
  final SharedFileKind kind;
  final int sizeBytes;
  final String? thumbnailPath;

  /// Le `message_type` que l'envoi normal emploierait pour ce fichier.
  ///
  /// Une fiche contact n'en a pas : elle part en message `CONTACT` chiffré
  /// (voir `SealedRichContent.contacts`), jamais en pièce jointe.
  String get messageType => switch (kind) {
    SharedFileKind.image => 'IMAGE',
    SharedFileKind.video => 'VIDEO',
    SharedFileKind.audio => 'AUDIO',
    SharedFileKind.document || SharedFileKind.contact => 'DOCUMENT',
  };

  SharedFile copyWith({String? path}) => SharedFile(
    path: path ?? this.path,
    name: name,
    mimeType: mimeType,
    kind: kind,
    sizeBytes: sizeBytes,
    thumbnailPath: thumbnailPath,
  );
}

/// Le contenu d'un partage, vérifié : du texte, des fichiers, ou les deux
/// (un navigateur joint parfois le titre de la page à une image).
class SharedContent {
  const SharedContent({
    this.text,
    this.files = const [],
    this.directTargetKey,
    this.receivedAt,
  });

  /// Le texte ou le lien partagé, déjà borné à [ShareLimits.maxTextLength].
  final String? text;
  final List<SharedFile> files;

  /// Partage fait vers un raccourci de discussion (Android Sharing
  /// Shortcuts, suggestion de partage iOS) : la clé `c<id>` ou `g<id>` de
  /// la discussion visée — on saute alors l'écran « Envoyer à… ».
  final String? directTargetKey;
  final DateTime? receivedAt;

  bool get hasText => (text ?? '').trim().isNotEmpty;
  bool get hasFiles => files.isNotEmpty;
  bool get isEmpty => !hasText && !hasFiles;

  /// Toutes des photos : elles passent par l'écran d'aperçu de la
  /// discussion (Discussions · 24), qui sait recadrer et compresser.
  bool get onlyImages =>
      hasFiles && files.every((f) => f.kind == SharedFileKind.image);

  /// Des fiches contact : elles ne vont jamais dans un groupe (même règle
  /// que le transfert, voir `ForwardPayload.canGoToGroup`).
  bool get hasContacts => files.any((f) => f.kind == SharedFileKind.contact);

  bool get canGoToGroup => !hasContacts;

  /// « Mon statut » n'accepte qu'UNE photo ou vidéo, ou un texte seul —
  /// c'est ce que sait publier l'écran de statut.
  bool get canGoToStatus {
    if (hasContacts) return false;
    if (!hasFiles) return hasText;
    if (files.length != 1) return false;
    final kind = files.single.kind;
    return kind == SharedFileKind.image || kind == SharedFileKind.video;
  }

  SharedContent withDirectTarget(String? key) => SharedContent(
    text: text,
    files: files,
    directTargetKey: key,
    receivedAt: receivedAt,
  );

  SharedContent withFiles(List<SharedFile> files) => SharedContent(
    text: text,
    files: files,
    directTargetKey: directTargetKey,
    receivedAt: receivedAt,
  );
}

/// Les limites d'un partage — celles de l'envoi normal, pas de nouvelles.
abstract final class ShareLimits {
  /// Le serveur refuse tout fichier de plus de 25 Mo
  /// (`media_max_size_mb`, backend/app/core/config.py, 413 sinon). Le
  /// chiffrement ajoute 16 octets d'étiquette : on garde une petite marge
  /// pour ne jamais présenter comme envoyable un fichier qu'il refusera.
  static const maxFileBytes = 25 * 1024 * 1024 - 1024;

  /// Trente médias d'un coup, comme WhatsApp — et comme l'extension iOS le
  /// déclare (`NSExtensionActivationSupportsImageWithMaxCount`).
  static const maxFiles = 30;

  /// Le serveur borne un texte à 4 000 caractères (`content`,
  /// backend/app/api/v1/messaging/messages.py).
  static const maxTextLength = 4000;

  /// Cinq discussions au plus, comme pour un transfert
  /// (`kMaxForwardTargets`) : un partage reçu d'ailleurs ne doit pas devenir
  /// la façon de contourner le frein à la rumeur.
  static const maxTargets = 5;
}

/// Le résultat de l'analyse : le contenu gardé, et ce qu'on a dû écarter —
/// pour le dire à l'utilisateur plutôt que de le perdre en silence.
class SharedContentParse {
  const SharedContentParse({
    required this.content,
    this.tooLarge = const [],
    this.droppedOverCount = 0,
    this.textTruncated = false,
  });

  /// `null` quand il ne reste rien d'envoyable.
  final SharedContent? content;

  /// Les noms des fichiers trop lourds, écartés.
  final List<String> tooLarge;

  /// Combien de fichiers au-delà de [ShareLimits.maxFiles].
  final int droppedOverCount;
  final bool textTruncated;

  bool get hasWarnings =>
      tooLarge.isNotEmpty || droppedOverCount > 0 || textTruncated;
}

/// La taille d'un fichier, ou `null` s'il n'existe pas. Injectée : les
/// tests n'ont pas de vrais fichiers.
typedef FileSizeOf = int? Function(String path);

/// Construit le [SharedContent] depuis les éléments bruts du greffon.
///
/// - les URL et les textes se rejoignent en un seul texte (Safari partage
///   l'adresse ET le titre) ;
/// - un élément `text` qui désigne un fichier existant est un fichier
///   (fiche contact `text/x-vcard`, fichier `.txt` sur Android) ;
/// - un fichier introuvable est ignoré, un fichier trop lourd est écarté et
///   nommé, au-delà de trente on garde les trente premiers.
///
/// [includeUrlItems] : sur Android, le greffon rend AUSSI les liens qui
/// ouvrent l'application (App Links `deep.pokou.app`, type `url`) — ce ne
/// sont pas des partages, et `DeepLinkService` s'en occupe déjà. Sur iOS,
/// l'extension de partage ne produit jamais ce type.
SharedContentParse parseSharedItems(
  List<RawSharedItem> items, {
  required FileSizeOf sizeOf,
  bool includeUrlItems = false,
  DateTime? now,
}) {
  final texts = <String>[];
  final files = <SharedFile>[];
  final tooLarge = <String>[];
  var dropped = 0;

  for (final item in items) {
    final raw = item.path;
    if (raw.trim().isEmpty) continue;
    if (item.type == 'url') {
      if (includeUrlItems) texts.add(raw.trim());
      continue;
    }
    final filePath = _asFilePath(raw);
    final size = filePath == null ? null : sizeOf(filePath);
    if (item.type == 'text' && size == null) {
      texts.add(raw.trim());
      continue;
    }
    if (filePath == null || size == null) continue; // fichier disparu
    final name = p.basename(filePath);
    if (size > ShareLimits.maxFileBytes) {
      tooLarge.add(name);
      continue;
    }
    if (files.length >= ShareLimits.maxFiles) {
      dropped++;
      continue;
    }
    final mime = _mimeOf(item, filePath);
    files.add(
      SharedFile(
        path: filePath,
        name: name,
        mimeType: mime,
        kind: kindOfShared(mime, item.type, name),
        sizeBytes: size,
        thumbnailPath: item.thumbnail == null
            ? null
            : _asFilePath(item.thumbnail!),
      ),
    );
  }

  var text = _dedupeLines(texts).join('\n').trim();
  var truncated = false;
  if (text.length > ShareLimits.maxTextLength) {
    text = text.substring(0, ShareLimits.maxTextLength);
    truncated = true;
  }
  final content = SharedContent(
    text: text.isEmpty ? null : text,
    files: files,
    receivedAt: now ?? DateTime.now(),
  );
  return SharedContentParse(
    content: content.isEmpty ? null : content,
    tooLarge: tooLarge,
    droppedOverCount: dropped,
    textTruncated: truncated,
  );
}

/// La nature d'un fichier, d'après son type MIME puis le type du greffon.
SharedFileKind kindOfShared(String mime, String pluginType, String name) {
  final lower = mime.toLowerCase();
  final ext = p.extension(name).toLowerCase();
  if (lower == 'text/x-vcard' ||
      lower == 'text/vcard' ||
      lower == 'text/directory' ||
      ext == '.vcf') {
    return SharedFileKind.contact;
  }
  if (lower.startsWith('image/')) return SharedFileKind.image;
  if (lower.startsWith('video/')) return SharedFileKind.video;
  if (lower.startsWith('audio/')) return SharedFileKind.audio;
  if (pluginType == 'image') return SharedFileKind.image;
  if (pluginType == 'video') return SharedFileKind.video;
  return SharedFileKind.document;
}

String _mimeOf(RawSharedItem item, String path) {
  final declared = item.mimeType?.trim();
  // `*/*` ou `application/octet-stream` ne disent rien : l'extension, si.
  if (declared != null &&
      declared.isNotEmpty &&
      !declared.contains('*') &&
      declared != 'application/octet-stream') {
    return declared;
  }
  return lookupMimeType(path) ??
      switch (item.type) {
        'image' => 'image/jpeg',
        'video' => 'video/mp4',
        _ => 'application/octet-stream',
      };
}

/// Le chemin d'un fichier local, `file://` retiré ; `null` pour un texte.
String? _asFilePath(String raw) {
  var value = raw.trim();
  if (value.startsWith('file://')) {
    value = Uri.decodeFull(value.substring('file://'.length));
  }
  return value.startsWith('/') ? value : null;
}

List<String> _dedupeLines(List<String> texts) {
  final seen = <String>{};
  return [
    for (final t in texts)
      if (t.isNotEmpty && seen.add(t)) t,
  ];
}

/// Le premier lien d'un texte partagé — pour l'aperçu de lien.
String? firstSharedUrl(String? text) {
  if (text == null) return null;
  final match = RegExp(
    r'https?://[^\s<>"]+',
    caseSensitive: false,
  ).firstMatch(text);
  if (match == null) return null;
  return match.group(0)!.replaceAll(RegExp(r'[.,;:!?)\]]+$'), '');
}

/// Les fiches d'un fichier vCard : nom affiché et premier numéro de
/// chacune. Volontairement minimal (FN, N, TEL) : c'est tout ce qu'une
/// fiche Pokou transporte (`SealedRichContent.contacts`).
List<({String displayName, String phone})> parseVCards(String source) {
  final cards = <({String displayName, String phone})>[];
  // Les lignes repliées (RFC 6350 §3.2) commencent par une espace.
  final unfolded = source.replaceAll(RegExp(r'\r?\n[ \t]'), '');
  String? name;
  String? structured;
  String? phone;
  for (final rawLine in unfolded.split(RegExp(r'\r?\n'))) {
    final line = rawLine.trim();
    final upper = line.toUpperCase();
    if (upper == 'BEGIN:VCARD') {
      name = null;
      structured = null;
      phone = null;
    } else if (upper == 'END:VCARD') {
      final display = (name ?? structured ?? '').trim();
      if (phone != null && phone.isNotEmpty) {
        cards.add((displayName: display.isEmpty ? phone : display, phone: phone));
      }
    } else {
      final colon = line.indexOf(':');
      if (colon <= 0) continue;
      final key = upper.substring(0, colon).split(';').first;
      final value = line.substring(colon + 1).trim();
      if (key == 'FN' || key.endsWith('.FN')) {
        name ??= value;
      } else if (key == 'N' || key.endsWith('.N')) {
        final parts = value.split(';');
        final given = parts.length > 1 ? parts[1] : '';
        structured ??= '$given ${parts.first}'.trim();
      } else if ((key == 'TEL' || key.endsWith('.TEL')) && phone == null) {
        phone = value.replaceFirst(RegExp(r'^tel:', caseSensitive: false), '');
      }
    }
  }
  return cards;
}
