import 'package:flutter_test/flutter_test.dart';
import 'package:pokou/core/sharing/incoming/shared_content.dart';

/// L'analyse d'un partage reçu : types, limites, liens d'ouverture écartés.
void main() {
  // Faux système de fichiers : chemin → taille.
  Map<String, int> files = {};
  int? sizeOf(String path) => files[path];

  setUp(() => files = {});

  SharedContentParse parse(List<RawSharedItem> items, {bool urls = false}) =>
      parseSharedItems(items, sizeOf: sizeOf, includeUrlItems: urls);

  group('types', () {
    test('un texte seul devient le texte du partage', () {
      final result = parse([
        const RawSharedItem(path: 'Regarde ça', type: 'text'),
      ]);
      expect(result.content!.text, 'Regarde ça');
      expect(result.content!.files, isEmpty);
      expect(result.hasWarnings, isFalse);
    });

    test('image, vidéo, audio et document gardent leur nature', () {
      files = {
        '/c/a.jpg': 1000,
        '/c/b.mp4': 2000,
        '/c/c.mp3': 3000,
        '/c/d.pdf': 4000,
      };
      final result = parse([
        const RawSharedItem(path: '/c/a.jpg', type: 'image', mimeType: 'image/jpeg'),
        const RawSharedItem(path: '/c/b.mp4', type: 'video', mimeType: 'video/mp4'),
        const RawSharedItem(path: '/c/c.mp3', type: 'file', mimeType: 'audio/mpeg'),
        const RawSharedItem(path: '/c/d.pdf', type: 'file'),
      ]);
      final kinds = result.content!.files.map((f) => f.kind).toList();
      expect(kinds, [
        SharedFileKind.image,
        SharedFileKind.video,
        SharedFileKind.audio,
        SharedFileKind.document,
      ]);
      final types = result.content!.files.map((f) => f.messageType).toList();
      expect(types, ['IMAGE', 'VIDEO', 'AUDIO', 'DOCUMENT']);
      // Le type MIME manquant se déduit de l'extension.
      expect(result.content!.files.last.mimeType, 'application/pdf');
      expect(result.content!.files.first.sizeBytes, 1000);
    });

    test('une fiche contact (text/x-vcard sur Android) est un fichier contact', () {
      files = {'/c/Awa.vcf': 300};
      final result = parse([
        const RawSharedItem(path: '/c/Awa.vcf', type: 'text', mimeType: 'text/x-vcard'),
      ]);
      expect(result.content!.text, isNull);
      expect(result.content!.files.single.kind, SharedFileKind.contact);
      expect(result.content!.hasContacts, isTrue);
      expect(result.content!.canGoToGroup, isFalse);
      expect(result.content!.canGoToStatus, isFalse);
    });

    test('un chemin file:// (iOS) est décodé', () {
      files = {'/var/Partages/ma photo.jpg': 10};
      final result = parse([
        const RawSharedItem(
          path: 'file:///var/Partages/ma%20photo.jpg',
          type: 'image',
        ),
      ]);
      expect(result.content!.files.single.path, '/var/Partages/ma photo.jpg');
    });

    test('texte et fichier ensemble : les deux sont gardés', () {
      files = {'/c/a.png': 10};
      final result = parse([
        const RawSharedItem(path: '/c/a.png', type: 'image'),
        const RawSharedItem(path: 'Le titre de la page', type: 'text'),
      ]);
      expect(result.content!.files, hasLength(1));
      expect(result.content!.text, 'Le titre de la page');
    });

    test('un fichier disparu est ignoré sans bruit', () {
      final result = parse([
        const RawSharedItem(path: '/c/parti.jpg', type: 'image'),
      ]);
      expect(result.content, isNull);
      expect(result.hasWarnings, isFalse);
    });
  });

  group('liens', () {
    test("Android : les App Links (type url) ne sont PAS des partages", () {
      final result = parse([
        const RawSharedItem(path: 'https://deep.pokou.app/invite/abc', type: 'url'),
      ]);
      expect(result.content, isNull);
    });

    test('iOS : un lien partagé devient du texte, et les doublons tombent', () {
      final result = parse([
        const RawSharedItem(path: 'https://exemple.ci/article', type: 'url'),
        const RawSharedItem(path: 'https://exemple.ci/article', type: 'text'),
      ], urls: true);
      expect(result.content!.text, 'https://exemple.ci/article');
    });

    test('firstSharedUrl trouve le lien et retire la ponctuation finale', () {
      expect(
        firstSharedUrl('Lis ça : https://exemple.ci/a?b=1). Merci'),
        'https://exemple.ci/a?b=1',
      );
      expect(firstSharedUrl('pas de lien'), isNull);
    });
  });

  group('limites', () {
    test('un fichier de plus de 25 Mo est écarté et nommé', () {
      files = {
        '/c/film.mp4': ShareLimits.maxFileBytes + 1,
        '/c/ok.jpg': ShareLimits.maxFileBytes,
      };
      final result = parse([
        const RawSharedItem(path: '/c/film.mp4', type: 'video'),
        const RawSharedItem(path: '/c/ok.jpg', type: 'image'),
      ]);
      expect(result.tooLarge, ['film.mp4']);
      expect(result.content!.files.single.name, 'ok.jpg');
    });

    test('tout trop lourd : rien à envoyer, mais l\'avertissement reste', () {
      files = {'/c/film.mp4': ShareLimits.maxFileBytes * 2};
      final result = parse([
        const RawSharedItem(path: '/c/film.mp4', type: 'video'),
      ]);
      expect(result.content, isNull);
      expect(result.tooLarge, ['film.mp4']);
    });

    test('au-delà de 30 fichiers, les 30 premiers sont gardés', () {
      final items = <RawSharedItem>[];
      for (var i = 0; i < 33; i++) {
        files['/c/$i.jpg'] = 10;
        items.add(RawSharedItem(path: '/c/$i.jpg', type: 'image'));
      }
      final result = parse(items);
      expect(result.content!.files, hasLength(ShareLimits.maxFiles));
      expect(result.droppedOverCount, 3);
      expect(result.content!.files.last.name, '29.jpg');
    });

    test('un texte de plus de 4 000 caractères est raccourci', () {
      final result = parse([
        RawSharedItem(path: 'a' * 4100, type: 'text'),
      ]);
      expect(result.content!.text!.length, ShareLimits.maxTextLength);
      expect(result.textTruncated, isTrue);
    });

    test('le plafond de destinataires est celui du transfert (5)', () {
      expect(ShareLimits.maxTargets, 5);
    });
  });

  group('« Mon statut »', () {
    test('une photo, une vidéo ou un texte seul s\'y prêtent', () {
      files = {'/c/a.jpg': 1, '/c/b.mp4': 1, '/c/c.pdf': 1};
      expect(parse([const RawSharedItem(path: '/c/a.jpg', type: 'image')])
          .content!.canGoToStatus, isTrue);
      expect(parse([const RawSharedItem(path: '/c/b.mp4', type: 'video')])
          .content!.canGoToStatus, isTrue);
      expect(parse([const RawSharedItem(path: 'Bonjour', type: 'text')])
          .content!.canGoToStatus, isTrue);
    });

    test('plusieurs fichiers, ou un document, ne s\'y prêtent pas', () {
      files = {'/c/a.jpg': 1, '/c/b.jpg': 1, '/c/c.pdf': 1};
      expect(parse([
        const RawSharedItem(path: '/c/a.jpg', type: 'image'),
        const RawSharedItem(path: '/c/b.jpg', type: 'image'),
      ]).content!.canGoToStatus, isFalse);
      expect(parse([const RawSharedItem(path: '/c/c.pdf', type: 'file')])
          .content!.canGoToStatus, isFalse);
    });
  });

  group('vCard', () {
    test('nom affiché et premier numéro de chaque fiche', () {
      const source = 'BEGIN:VCARD\r\nVERSION:3.0\r\nN:Koné;Awa;;;\r\n'
          'FN:Awa Koné\r\nTEL;TYPE=CELL:+225 07 00 00 00 01\r\n'
          'TEL;TYPE=HOME:+225 27 00 00 00 02\r\nEND:VCARD\r\n'
          'BEGIN:VCARD\r\nN:Traoré;Moussa;;;\r\nitem1.TEL:0102030405\r\nEND:VCARD\r\n'
          'BEGIN:VCARD\r\nFN:Sans numéro\r\nEND:VCARD\r\n';
      final cards = parseVCards(source);
      expect(cards, hasLength(2));
      expect(cards.first.displayName, 'Awa Koné');
      expect(cards.first.phone, '+225 07 00 00 00 01');
      expect(cards.last.displayName, 'Moussa Traoré');
      expect(cards.last.phone, '0102030405');
    });
  });
}
