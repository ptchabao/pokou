import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'dart:io';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:path/path.dart';
// SQLCipher et non sqflite ordinaire : ce fichier contient les messages
// DÉCHIFFRÉS, y compris ceux des conversations chiffrées de bout en bout.
// L'API est la même, à la clé près (voir DatabaseKey).
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'database_key.dart';
import 'database_recovery.dart';

import '../../features/groups/data/group_model.dart';
import '../../features/messaging/data/direct_message_model.dart';

/// Messages Pokou sur l'appareil — ce qui rend l'app lisible hors ligne et
/// permet de composer sans réseau, façon WhatsApp.
///
/// Ce cache est la SOURCE DE VÉRITÉ de ce qu'affiche une conversation : le
/// réseau ne fait que l'alimenter (historique au chargement, événements
/// WebSocket) et le vider de ses messages en attente. Les écrans lisent
/// toujours ici, jamais directement la réponse HTTP — un seul chemin de
/// lecture, donc un seul ordre de tri et pas de logique de fusion dupliquée
/// entre « en ligne » et « hors ligne ».
///
/// Base séparée de celle de l'assistant (ChatLocalStore) : deux
/// domaines différents, deux durées de vie différentes.
///
/// Chaque ligne garde la charge utile de l'API en JSON dans une colonne, plus
/// les quelques champs nécessaires aux requêtes (interlocuteur, date, état
/// d'envoi). C'est volontairement plus souple qu'une colonne par champ : un
/// champ ajouté côté API n'impose pas de migration de schéma local.
class PokouMessageStore {
  PokouMessageStore({Database? database, DatabaseKey? key})
    : _injectedDb = database,
      _key = key ?? const DatabaseKey();

  final Database? _injectedDb;
  final DatabaseKey _key;
  Database? _db;

  final _updates = StreamController<OutboxUpdate>.broadcast();
  final _syncUpdates = StreamController<SyncInboxEvent>.broadcast();

  /// Résultats des renvois de la file d'attente, pour que les écrans ouverts
  /// remplacent leur message « en attente » par la version confirmée sans
  /// recharger toute la conversation.
  Stream<OutboxUpdate> get updates => _updates.stream;

  Stream<SyncInboxEvent> get syncUpdates => _syncUpdates.stream;

  /// Un message ENVOYÉ hors de l'écran de conversation — une réponse écrite
  /// depuis une notification : la conversation ouverte l'affiche aussitôt,
  /// au lieu d'attendre un rechargement. `localId` vide = rien à remplacer.
  void announceSent({DirectMessage? direct, GroupMessage? group}) {
    if (_updates.isClosed) return;
    _updates.add(OutboxUpdate(localId: '', direct: direct, group: group));
  }

  static const _pendingTrue = 1;
  static const _pendingFalse = 0;

  /// Le nom du fichier chiffré. Différent de l'ancien (`pokou_messages.db`)
  /// et c'est voulu : les deux doivent pouvoir coexister le temps de la
  /// migration, et un nom distinct rend impossible d'ouvrir l'un en croyant
  /// ouvrir l'autre.
  static const encryptedFileName = 'pokou_messages_enc.db';
  static const legacyFileName = 'pokou_messages.db';

  Future<Database> get _database async {
    if (_injectedDb != null) return _injectedDb;
    if (_db != null) return _db!;

    final directory = await getDatabasesPath();
    final password = await _key.read();
    await _migrateLegacyDatabase(directory, password);
    final path = join(directory, encryptedFileName);
    try {
      _db = await _openDatabase(path, password);
    } on DatabaseException {
      // A key mismatch or an incompatible/corrupt SQLCipher file must not
      // make every cache read crash. Preserve it before rebuilding; if a
      // plaintext legacy database exists, the migration gets another chance.
      await DatabaseRecovery.quarantine(path);
      await _migrateLegacyDatabase(directory, password);
      _db = await _openDatabase(path, password);
    }

    final legacy = File(join(directory, legacyFileName));
    if (await legacy.exists()) await legacy.delete();
    return _db!;
  }

  Future<Database> _openDatabase(String path, String password) => openDatabase(
    path,
    password: password,
    version: 6,
    onCreate: (db, version) => createSchema(db),
    // Existing databases are migrated rather than silently recreated.
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 2) await _createConversationsTable(db);
      if (oldVersion < 3) await _createPendingActionsTable(db);
      if (oldVersion < 4) await _createSyncTables(db);
      if (oldVersion < 5) await _createStarredTable(db);
      if (oldVersion < 6) await _createRetryStateTable(db);
    },
  );

  /// Reprend le contenu de la base EN CLAIR laissée par les versions
  /// précédentes, puis la supprime.
  ///
  /// Sans cette étape, la mise à jour ferait perdre deux choses que le
  /// serveur ne peut PAS renvoyer :
  ///
  /// - les messages composés hors ligne et pas encore partis ;
  /// - le texte déchiffré des messages chiffrés déjà reçus. Le cliquet a
  ///   avancé, personne ne peut les rouvrir — ils seraient définitivement
  ///   illisibles.
  ///
  /// `sqlcipher_export` plutôt qu'une recopie ligne à ligne : c'est la
  /// fonction prévue pour ça, elle copie le schéma et les données d'un coup,
  /// et une recopie manuelle devrait être tenue à jour à chaque changement
  /// de schéma — donc oubliée un jour.
  ///
  /// L'ancien fichier n'est supprimé qu'APRÈS un export réussi. Une coupure
  /// de courant au milieu laisse donc l'original intact et la migration
  /// recommence au prochain lancement.
  Future<void> _migrateLegacyDatabase(String directory, String password) async {
    final legacy = File(join(directory, legacyFileName));
    if (!legacy.existsSync()) return;
    // The encrypted target is removed only after it opens successfully. Do
    // not discard the only plaintext copy just because a target file exists.
    if (File(join(directory, encryptedFileName)).existsSync()) {
      return;
    }

    Database? plain;
    try {
      plain = await openDatabase(legacy.path);
      final target = join(directory, encryptedFileName);
      await plain.rawQuery("ATTACH DATABASE ? AS chiffre KEY ?", [
        target,
        password,
      ]);
      await plain.rawQuery("SELECT sqlcipher_export('chiffre')");
      // La version du schéma ne fait pas partie de l'export : sans cette
      // ligne, la base chiffrée se déclarerait en version 0 et `onCreate`
      // tenterait de recréer des tables déjà présentes.
      await plain.rawQuery('PRAGMA chiffre.user_version = 2');
      await plain.rawQuery('DETACH DATABASE chiffre');
      await plain.close();
      plain = null;
      await legacy.delete();
    } catch (_) {
      // Migration impossible : on laisse l'ancien fichier EN PLACE plutôt
      // que de détruire un historique qu'on ne sait pas récupérer. La base
      // chiffrée repart alors vide et se remplit depuis le serveur ; c'est
      // dégradé, mais réversible.
      await plain?.close();
    }
  }

  /// Schéma exposé pour que les tests ouvrent une base en mémoire avec
  /// EXACTEMENT celui de la production — le redéclarer dans les tests le
  /// laisserait dériver du vrai sans que rien ne le signale.
  static Future<void> createSchema(Database db) async {
    await db.execute('''
          CREATE TABLE direct_messages (
            id TEXT PRIMARY KEY,
            sender_id INTEGER NOT NULL,
            recipient_id INTEGER NOT NULL,
            created_at TEXT NOT NULL,
            pending INTEGER NOT NULL DEFAULT 0,
            failed INTEGER NOT NULL DEFAULT 0,
            payload TEXT NOT NULL
          )
        ''');
    await db.execute(
      'CREATE INDEX idx_direct_participants ON direct_messages(sender_id, recipient_id)',
    );
    await db.execute(
      'CREATE INDEX idx_direct_pending ON direct_messages(pending)',
    );
    await db.execute('''
          CREATE TABLE group_messages (
            id TEXT PRIMARY KEY,
            group_id INTEGER NOT NULL,
            created_at TEXT NOT NULL,
            pending INTEGER NOT NULL DEFAULT 0,
            failed INTEGER NOT NULL DEFAULT 0,
            payload TEXT NOT NULL
          )
        ''');
    await db.execute(
      'CREATE INDEX idx_group_messages_group ON group_messages(group_id)',
    );
    await db.execute(
      'CREATE INDEX idx_group_messages_pending ON group_messages(pending)',
    );
    await _createConversationsTable(db);
    await _createPendingActionsTable(db);
    await _createSyncTables(db);
    await _createStarredTable(db);
    await _createRetryStateTable(db);
  }

  /// Où en est la re-livraison d'un message illisible (voir
  /// e2ee_retry_service.dart).
  ///
  /// - `ASK` : la demande n'a pas pu partir (hors ligne) ; elle repart au
  ///   retour du réseau, même après un redémarrage de l'application.
  /// - `UNAVAILABLE` : l'expéditeur ne peut plus le re-livrer. La bulle le
  ///   dit, au lieu d'attendre pour toujours.
  static Future<void> _createRetryStateTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS e2ee_retry_state (
        kind TEXT NOT NULL,
        message_id TEXT NOT NULL,
        state TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        PRIMARY KEY (kind, message_id)
      )
    ''');
  }

  Future<void> setRetryState(
    String kind,
    String messageId,
    String state,
  ) async {
    final db = await _database;
    await db.insert('e2ee_retry_state', {
      'kind': kind,
      'message_id': messageId,
      'state': state,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> clearRetryState(String kind, String messageId) async {
    final db = await _database;
    await db.delete(
      'e2ee_retry_state',
      where: 'kind = ? AND message_id = ?',
      whereArgs: [kind, messageId],
    );
  }

  /// L'état de re-livraison de ce message, s'il en a un.
  Future<String?> retryStateOf(String kind, String messageId) async {
    final db = await _database;
    final rows = await db.query(
      'e2ee_retry_state',
      columns: ['state'],
      where: 'kind = ? AND message_id = ?',
      whereArgs: [kind, messageId],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.single['state'] as String;
  }

  /// Les messages dans l'état [state].
  Future<List<({String kind, String messageId})>> retryStates(
    String state,
  ) async {
    final db = await _database;
    final rows = await db.query(
      'e2ee_retry_state',
      columns: ['kind', 'message_id'],
      where: 'state = ?',
      whereArgs: [state],
    );
    return [
      for (final r in rows)
        (kind: r['kind'] as String, messageId: r['message_id'] as String),
    ];
  }

  /// Messages marqués « importants » (l'étoile de WhatsApp).
  ///
  /// ── Pourquoi sur le téléphone, et pas sur le serveur ────────────────
  ///
  /// C'est une préférence PERSONNELLE : personne d'autre ne la voit, et le
  /// serveur n'en a besoin pour rien. La lui confier ajouterait une trace
  /// de plus de ce qui compte pour quelqu'un, dans une messagerie chiffrée
  /// de bout en bout dont le serveur ne doit savoir que le strict
  /// nécessaire. Et le texte affiché dans « Messages importants » vient de
  /// toute façon de ce cache-ci, le seul endroit où il existe en clair.
  ///
  /// Le nom de la discussion est retenu au moment du marquage : la liste
  /// des importants se lit sans aller chercher le carnet ni les groupes.
  static Future<void> _createStarredTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS starred_messages (
        message_id TEXT PRIMARY KEY,
        scope TEXT NOT NULL,
        conversation_id INTEGER NOT NULL,
        conversation_name TEXT NOT NULL,
        starred_at TEXT NOT NULL
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_starred_conversation '
      'ON starred_messages(scope, conversation_id)',
    );
  }

  // ── Messages importants ──────────────────────────────────────────────

  /// Marque (ou démarque) un message comme important.
  Future<void> setStarred({
    required String messageId,
    required StarScope scope,
    required int conversationId,
    required String conversationName,
    required bool starred,
  }) async {
    final db = await _database;
    if (!starred) {
      await db.delete(
        'starred_messages',
        where: 'message_id = ?',
        whereArgs: [messageId],
      );
      return;
    }
    await db.insert('starred_messages', {
      'message_id': messageId,
      'scope': scope.name,
      'conversation_id': conversationId,
      'conversation_name': conversationName,
      'starred_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Les identifiants marqués importants dans une discussion.
  Future<Set<String>> starredIds(StarScope scope, int conversationId) async {
    final db = await _database;
    final rows = await db.query(
      'starred_messages',
      columns: ['message_id'],
      where: 'scope = ? AND conversation_id = ?',
      whereArgs: [scope.name, conversationId],
    );
    return {for (final row in rows) row['message_id'] as String};
  }

  /// Les messages importants, le plus récemment marqué d'abord, avec le
  /// message tel que ce téléphone l'a déchiffré.
  ///
  /// Un message qui n'est plus dans le cache (supprimé pour tous, éphémère
  /// échu) ou supprimé en mode preuve n'y figure plus : il n'y a plus rien
  /// d'important à relire.
  Future<List<StarredEntry>> starredMessages({
    StarScope? scope,
    int? conversationId,
  }) async {
    final db = await _database;
    final where = <String>[];
    final args = <Object>[];
    if (scope != null) {
      where.add('s.scope = ?');
      args.add(scope.name);
    }
    if (conversationId != null) {
      where.add('s.conversation_id = ?');
      args.add(conversationId);
    }
    final rows = await db.rawQuery('''
      SELECT s.message_id, s.scope, s.conversation_id, s.conversation_name,
             s.starred_at, d.payload AS direct_payload,
             g.payload AS group_payload
      FROM starred_messages s
      LEFT JOIN direct_messages d
        ON s.scope = 'direct' AND d.id = s.message_id
      LEFT JOIN group_messages g
        ON s.scope = 'group' AND g.id = s.message_id
      ${where.isEmpty ? '' : 'WHERE ${where.join(' AND ')}'}
      ORDER BY s.starred_at DESC
    ''', args);
    final entries = <StarredEntry>[];
    for (final row in rows) {
      final directPayload = row['direct_payload'] as String?;
      final groupPayload = row['group_payload'] as String?;
      final direct = directPayload == null
          ? null
          : DirectMessage.fromJson(
              jsonDecode(directPayload) as Map<String, dynamic>,
              fromCache: true,
            );
      final group = groupPayload == null
          ? null
          : GroupMessage.fromJson(
              jsonDecode(groupPayload) as Map<String, dynamic>,
            );
      if (direct == null && group == null) continue;
      if (direct?.deletedAt != null || group?.deletedAt != null) continue;
      entries.add(
        StarredEntry(
          messageId: row['message_id'] as String,
          scope: StarScope.values.byName(row['scope'] as String),
          conversationId: row['conversation_id'] as int,
          conversationName: row['conversation_name'] as String,
          starredAt: DateTime.parse(row['starred_at'] as String),
          direct: direct,
          group: group,
        ),
      );
    }
    return entries;
  }

  /// La liste d'accueil, telle que le serveur l'a renvoyée la dernière fois.
  ///
  /// Le JSON BRUT, et non des colonnes : cette liste est composée et triée
  /// par le serveur (épinglées d'abord, puis activité, aperçus, compteurs de
  /// non-lus), et la redécouper en colonnes ici reviendrait à recopier cette
  /// logique — pour ensuite la voir diverger. Ce qu'on veut en cache, c'est
  /// exactement ce qui a été affiché.
  static Future<void> _createConversationsTable(Database db) async {
    // `IF NOT EXISTS` et non `CREATE TABLE` : cette instruction tourne à la
    // fois dans onCreate et dans onUpgrade. Si la table est déjà là, un
    // CREATE nu lève — et c'est l'OUVERTURE de la base qui échoue, donc tout
    // le cache local : conversations illisibles, écrans vides, alors que
    // seule cette table posait problème.
    await db.execute('''
      CREATE TABLE IF NOT EXISTS conversations_cache (
        scope TEXT PRIMARY KEY,
        payload TEXT NOT NULL,
        saved_at TEXT NOT NULL
      )
    ''');
  }

  /// Les gestes posés sans réseau, qui ne sont pas des messages.
  ///
  /// ── Pourquoi une table, et pas une file en mémoire ──────────────────
  ///
  /// Réagir à un message, en supprimer un : ces gestes échouaient
  /// silencieusement hors ligne. On voyait l'emoji apparaître, puis
  /// disparaître au rechargement — sans explication, et sans moyen de
  /// savoir lequel des deux états était le vrai.
  ///
  /// ── La clé d'idempotence, qui porte tout ────────────────────────────
  ///
  /// La colonne s'appelle `idempotency_ref` et non `..._key`, pour une
  /// raison qui n'est pas cosmétique : un test de sécurité refuse toute
  /// colonne dont le nom contient « key », « secret » ou « token » — les
  /// clés de chiffrement vont au Keystore, jamais dans SQLite. Le garde-fou
  /// est une heuristique sur les noms ; l'affaiblir pour accommoder une
  /// colonne inoffensive aurait coûté plus qu'un mot.
  ///
  /// `idempotency_ref` vaut `{famille}:{cible}` — par exemple
  /// `reaction:abc-123`. Elle est UNIQUE, et une nouvelle action REMPLACE
  /// celle qui attendait sur la même clé.
  ///
  /// C'est ce qui interdit l'état contradictoire. Réagir 👍, retirer, puis
  /// réagir ❤️ hors ligne laisserait sinon trois actions en file, rejouées
  /// dans un ordre qu'on ne contrôle pas, pour un résultat qui n'est aucun
  /// des trois. Ici il n'en reste qu'une : la dernière, celle que la
  /// personne voit à l'écran.
  ///
  /// Même raisonnement que la marque `thread_message_id` des appels
  /// (api/app/services/call_thread_service.py) : ce n'est pas le rejeu
  /// qu'on empêche, c'est le DOUBLON.
  static Future<void> _createPendingActionsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS pending_actions (
        id TEXT PRIMARY KEY,
        idempotency_ref TEXT NOT NULL UNIQUE,
        kind TEXT NOT NULL,
        target_id TEXT NOT NULL,
        payload TEXT,
        created_at TEXT NOT NULL
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_pending_actions_created '
      'ON pending_actions(created_at)',
    );
  }

  static Future<void> _createSyncTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sync_state (
        scope TEXT PRIMARY KEY,
        cursor TEXT,
        updated_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sync_inbox (
        event_id TEXT PRIMARY KEY,
        event_type TEXT NOT NULL,
        payload TEXT NOT NULL,
        received_at TEXT NOT NULL,
        processed INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_sync_inbox_pending '
      'ON sync_inbox(processed, received_at)',
    );
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sync_outbox (
        operation_id TEXT PRIMARY KEY,
        idempotency_ref TEXT NOT NULL UNIQUE,
        operation_type TEXT NOT NULL,
        payload TEXT NOT NULL,
        created_at TEXT NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_sync_outbox_created '
      'ON sync_outbox(created_at)',
    );
  }

  /// The last server cursor committed together with its corresponding inbox
  /// events. Cursors are opaque: only the server may interpret their order.
  /// Le compte à qui appartiennent les données de ce téléphone.
  static const _ownerScope = '__owner__';

  /// À appeler à chaque connexion, AVANT d'afficher quoi que ce soit.
  ///
  /// Si la base locale appartient à un AUTRE compte, elle est effacée. Une
  /// déconnexion volontaire l'efface déjà ; une session coupée par le
  /// serveur (remise à zéro, nouveau téléphone, suspension) ne passait pas
  /// par là, et le compte suivant héritait des conversations en cache et du
  /// curseur de rattrapage du précédent — il sautait alors des messages.
  ///
  /// Le même compte qui se reconnecte garde tout : son historique n'existe
  /// que sur ce téléphone. Renvoie `true` si la base a été effacée.
  ///
  /// [owner] désigne le compte ET le serveur (`<instance>:<compte>`) : après
  /// une remise à zéro du serveur, le même numéro de compte peut désigner
  /// quelqu'un d'autre. Une base sans propriétaire connu est effacée aussi.
  Future<bool> claimFor(String owner) async {
    final previous = await syncCursor(_ownerScope);
    var cleared = false;
    if (previous != owner) {
      await clear();
      cleared = true;
    }
    final db = await _database;
    await db.insert('sync_state', {
      'scope': _ownerScope,
      'cursor': owner,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    return cleared;
  }

  /// Le compte propriétaire de cette base (`<instance>:<compte>`, voir
  /// [claimFor]) — `null` si inconnu.
  Future<int?> _ownerUserId(DatabaseExecutor db) async {
    final rows = await db.query(
      'sync_state',
      columns: ['cursor'],
      where: 'scope = ?',
      whereArgs: [_ownerScope],
      limit: 1,
    );
    final owner = rows.isEmpty ? null : rows.single['cursor'] as String?;
    if (owner == null) return null;
    return int.tryParse(owner.split(':').last);
  }

  /// Les réactions d'un événement `group:message:reaction`, avec `mine`
  /// recalculé pour [me] : l'événement est UN objet envoyé à tous les
  /// membres, il ne peut pas le porter (voir groups.py::_serialize_reactions).
  static List<Map<String, dynamic>> groupReactionsFor(
    List<dynamic> reactions,
    int? me,
  ) => [
    for (final raw in reactions)
      if (raw is Map)
        {
          ...Map<String, dynamic>.from(raw),
          'mine':
              me != null &&
              ((raw['user_ids'] as List<dynamic>?) ?? const []).contains(me),
        },
  ];

  Future<String?> syncCursor(String scope) async {
    final db = await _database;
    final rows = await db.query(
      'sync_state',
      columns: ['cursor'],
      where: 'scope = ?',
      whereArgs: [scope],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.single['cursor'] as String?;
  }

  /// Persists changes and advances the cursor atomically. Duplicate event IDs
  /// are ignored, so reconnecting or receiving an event over both transports
  /// cannot apply it twice.
  Future<void> saveSyncBatch({
    required String scope,
    required Iterable<SyncInboxEvent> events,
    required String? cursor,
  }) async {
    final db = await _database;
    await db.transaction((txn) async {
      final now = DateTime.now().toUtc().toIso8601String();
      for (final event in events) {
        await txn.insert('sync_inbox', {
          'event_id': event.id,
          'event_type': event.type,
          'payload': jsonEncode(event.payload),
          'received_at': now,
          'processed': 0,
        }, conflictAlgorithm: ConflictAlgorithm.ignore);
      }
      await txn.rawInsert(
        'INSERT INTO sync_state (scope, cursor, updated_at) VALUES (?, ?, ?) '
        'ON CONFLICT(scope) DO UPDATE SET '
        'cursor = COALESCE(excluded.cursor, sync_state.cursor), '
        'updated_at = excluded.updated_at',
        [scope, cursor, now],
      );
    });
  }

  /// [types] restreint aux types donnés ; [excludeTypes] écarte ceux-là —
  /// c'est ce qui permet au moteur de solder les événements qu'il ne sait
  /// pas projeter sans toucher à ceux qu'il est en train d'appliquer.
  Future<List<SyncInboxEvent>> pendingSyncEvents({
    int limit = 100,
    List<String>? types,
    List<String>? excludeTypes,
  }) async {
    final db = await _database;
    String placeholders(List<String> values) =>
        List.filled(values.length, '?').join(',');
    final conditions = [
      'processed = 0',
      if (types != null && types.isNotEmpty)
        'event_type IN (${placeholders(types)})',
      if (excludeTypes != null && excludeTypes.isNotEmpty)
        'event_type NOT IN (${placeholders(excludeTypes)})',
    ];
    final rows = await db.query(
      'sync_inbox',
      where: conditions.join(' AND '),
      whereArgs: [...?types, ...?excludeTypes],
      orderBy: 'received_at ASC',
      limit: limit,
    );
    return [
      for (final row in rows)
        SyncInboxEvent(
          id: row['event_id'] as String,
          type: row['event_type'] as String,
          payload: jsonDecode(row['payload'] as String) as Map<String, dynamic>,
        ),
    ];
  }

  Future<void> markSyncEventProcessed(String eventId) async {
    final db = await _database;
    await db.update(
      'sync_inbox',
      {'processed': 1},
      where: 'event_id = ?',
      whereArgs: [eventId],
    );
  }

  Future<bool> hasDirectMessage(String id) async {
    final db = await _database;
    final rows = await db.query(
      'direct_messages',
      columns: ['id'],
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  /// Applies supported inbox events and marks them processed in the same
  /// transaction as their local projection. Reapplying an event is harmless.
  Future<bool> applySyncEvent({
    required SyncInboxEvent event,
    DirectMessage? directMessage,
    GroupMessage? groupMessage,
  }) async {
    final db = await _database;
    final applied = await db.transaction<bool>((txn) async {
      final existing = await txn.query(
        'sync_inbox',
        columns: ['processed'],
        where: 'event_id = ?',
        whereArgs: [event.id],
        limit: 1,
      );
      if (existing.isEmpty || existing.single['processed'] == 1) return false;

      switch (event.type) {
        case 'message:new':
          if (directMessage == null) return false;
          final kept = await _keepOpened(txn, directMessage);
          await txn.insert('direct_messages', {
            'id': kept.id,
            'sender_id': kept.senderId,
            'recipient_id': kept.recipientId,
            'created_at': kept.createdAt.toUtc().toIso8601String(),
            'pending': _pendingFalse,
            'failed': _pendingFalse,
            'payload': jsonEncode(kept.toJson()),
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        case 'message:status':
          if (directMessage == null) return false;
          final rows = await txn.query(
            'direct_messages',
            where: 'id = ?',
            whereArgs: [directMessage.id],
            limit: 1,
          );
          if (rows.isNotEmpty) {
            final payload = _payloadOf(rows.single);
            payload['status'] = directMessage.toJson()['status'];
            await txn.update(
              'direct_messages',
              {'payload': jsonEncode(payload)},
              where: 'id = ?',
              whereArgs: [directMessage.id],
            );
          }
        case 'message:reaction' || 'message:viewed':
          if (directMessage == null) return false;
          final rows = await txn.query(
            'direct_messages',
            where: 'id = ?',
            whereArgs: [directMessage.id],
            limit: 1,
          );
          if (rows.isNotEmpty) {
            final payload = _payloadOf(rows.single);
            final fresh = directMessage.toJson();
            payload['reactions'] = fresh['reactions'];
            payload['viewed_at'] ??= fresh['viewed_at'];
            await txn.update(
              'direct_messages',
              {'payload': jsonEncode(payload)},
              where: 'id = ?',
              whereArgs: [directMessage.id],
            );
          }
        case 'message:deleted':
          final messageId = event.payload['message_id']?.toString();
          if (messageId == null) return false;
          if (event.payload['proof'] == true) {
            await _markDeleted(txn, messageId, DateTime.now().toUtc());
          } else {
            await _tombstone(
              txn,
              'direct_messages',
              messageId,
              DateTime.now().toUtc(),
            );
          }
        case 'group:message:new':
          if (groupMessage == null) return false;
          final keptGroup = await _keepOpenedGroup(txn, groupMessage);
          await txn.insert('group_messages', {
            'id': keptGroup.id,
            'group_id': keptGroup.groupId,
            'created_at': keptGroup.createdAt.toUtc().toIso8601String(),
            'pending': _pendingFalse,
            'failed': _pendingFalse,
            'payload': jsonEncode(keptGroup.toJson()),
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        case 'group:message:reaction':
          // Réaction de groupe reçue (en direct ou rattrapée après une
          // coupure) : écrite dans le message en cache, sans quoi elle
          // n'apparaissait qu'au rechargement de la conversation. Un message
          // absent du cache n'a rien à mettre à jour : l'événement est soldé.
          final messageId = event.payload['message_id']?.toString();
          final reactions = event.payload['reactions'];
          if (messageId == null || reactions is! List) return false;
          final rows = await txn.query(
            'group_messages',
            where: 'id = ?',
            whereArgs: [messageId],
            limit: 1,
          );
          if (rows.isNotEmpty) {
            final me = await _ownerUserId(txn);
            final payload = _payloadOf(rows.single);
            payload['reactions'] = groupReactionsFor(reactions, me);
            await txn.update(
              'group_messages',
              {'payload': jsonEncode(payload)},
              where: 'id = ?',
              whereArgs: [messageId],
            );
          }
        default:
          return false;
      }

      await txn.update(
        'sync_inbox',
        {'processed': 1},
        where: 'event_id = ?',
        whereArgs: [event.id],
      );
      return true;
    });
    if (applied) _syncUpdates.add(event);
    return applied;
  }

  /// Adds a domain operation once. The idempotency reference is supplied by
  /// the caller and remains stable across retries and app restarts.
  ///
  /// [supersede] : une opération de la même référence REMPLACE celle qui
  /// attendait, au lieu d'être ignorée. C'est le cas des réglages — suivre
  /// puis ne plus suivre une chaîne hors ligne ne doit laisser en file que
  /// la dernière intention, celle que l'écran montre.
  Future<void> enqueueSyncOperation({
    required String operationId,
    required String idempotencyRef,
    required String type,
    required Map<String, dynamic> payload,
    bool supersede = false,
  }) async {
    final db = await _database;
    await db.insert(
      'sync_outbox',
      {
        'operation_id': operationId,
        'idempotency_ref': idempotencyRef,
        'operation_type': type,
        'payload': jsonEncode(payload),
        'created_at': DateTime.now().toUtc().toIso8601String(),
        'attempts': 0,
      },
      conflictAlgorithm: supersede
          ? ConflictAlgorithm.replace
          : ConflictAlgorithm.ignore,
    );
  }

  /// Oublie l'opération en attente sur cette référence.
  ///
  /// Appelé quand le même geste vient de PASSER en direct : sans ça, une
  /// intention plus ancienne restée en file repartirait à la reconnexion et
  /// défairait ce qu'on vient de faire.
  Future<void> dropSyncOperation(String idempotencyRef) async {
    final db = await _database;
    await db.delete(
      'sync_outbox',
      where: 'idempotency_ref = ?',
      whereArgs: [idempotencyRef],
    );
  }

  Future<List<SyncOutboxOperation>> pendingSyncOperations({
    int limit = 100,
  }) async {
    final db = await _database;
    final rows = await db.query(
      'sync_outbox',
      orderBy: 'created_at ASC',
      limit: limit,
    );
    return [
      for (final row in rows)
        SyncOutboxOperation(
          id: row['operation_id'] as String,
          idempotencyRef: row['idempotency_ref'] as String,
          type: row['operation_type'] as String,
          payload: jsonDecode(row['payload'] as String) as Map<String, dynamic>,
          attempts: row['attempts'] as int,
        ),
    ];
  }

  Future<void> recordSyncOperationAttempt(String operationId) async {
    final db = await _database;
    await db.rawUpdate(
      'UPDATE sync_outbox SET attempts = attempts + 1 WHERE operation_id = ?',
      [operationId],
    );
  }

  Future<void> completeSyncOperation(String operationId) async {
    final db = await _database;
    await db.delete(
      'sync_outbox',
      where: 'operation_id = ?',
      whereArgs: [operationId],
    );
  }

  /// Identifiant provisoire d'un message composé sur l'appareil, avant que le
  /// serveur ne lui donne le sien. Préfixé pour rester reconnaissable dans
  /// les journaux et impossible à confondre avec un UUID serveur.
  String newLocalId() =>
      'local-${DateTime.now().microsecondsSinceEpoch}-${Random().nextInt(1 << 30)}';

  static bool isLocalId(String id) => id.startsWith('local-');

  // ─── Messages directs ──────────────────────────────────────────────────────

  /// Écrit (ou réécrit) des messages confirmés par le serveur. `INSERT OR
  /// REPLACE` : un message dont le statut passe à DELIVERED/READ écrase
  /// simplement sa version précédente.
  Future<void> saveDirect(
    Iterable<DirectMessage> messages, {
    bool pending = false,
    bool failed = false,
  }) async {
    final db = await _database;
    // Lecture ET écriture dans UNE transaction. Elles étaient séparées : la
    // ligne existante était lue, puis la version fusionnée écrite plus tard
    // en lot. Entre les deux, `confirmDirect` pouvait poser la copie OUVERTE
    // d'un message qu'on venait d'envoyer — et le lot l'écrasait aussitôt
    // par la copie chiffrée du serveur, lue avant. L'expéditeur perdait sa
    // photo (clé partie) ou voyait « En attente de ce message… » à la place
    // de son propre texte, pour toujours : il ne peut pas rouvrir ce qu'il a
    // chiffré lui-même.
    await db.transaction((txn) async {
      for (final incoming in messages) {
        final message = await _keepOpened(txn, incoming);
        await txn.insert('direct_messages', {
          'id': message.id,
          'sender_id': message.senderId,
          'recipient_id': message.recipientId,
          'created_at': message.createdAt.toUtc().toIso8601String(),
          'pending': pending ? _pendingTrue : _pendingFalse,
          'failed': failed ? _pendingTrue : _pendingFalse,
          'payload': jsonEncode(message.toJson()),
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  /// Une vue unique ouverte sur CET appareil — écrit tout de suite, avant
  /// même la réponse du serveur : c'est ce qui empêche de la rouvrir en
  /// touchant deux fois, ou après un redémarrage hors ligne.
  Future<DirectMessage?> markDirectViewed(String id, DateTime at) async {
    final db = await _database;
    return db.transaction((txn) async {
      final rows = await txn.query(
        'direct_messages',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      final payload = _payloadOf(rows.single);
      payload['viewed_at'] ??= at.toUtc().toIso8601String();
      await txn.update(
        'direct_messages',
        {'payload': jsonEncode(payload)},
        where: 'id = ?',
        whereArgs: [id],
      );
      return DirectMessage.fromJson(payload, fromCache: true);
    });
  }

  /// Ce que le serveur a changé d'un message déjà en cache — ses réactions,
  /// sa date d'ouverture — SANS toucher au reste de la ligne (le clair).
  /// Pour les événements `message:reaction` et `message:viewed` : ils
  /// n'étaient jamais écrits, et une réaction reçue disparaissait à la
  /// réouverture de la conversation.
  Future<DirectMessage?> patchDirectServerFields(DirectMessage server) async {
    final db = await _database;
    return db.transaction((txn) async {
      final rows = await txn.query(
        'direct_messages',
        where: 'id = ?',
        whereArgs: [server.id],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      final payload = _payloadOf(rows.single);
      final fresh = server.toJson();
      payload['reactions'] = fresh['reactions'];
      payload['viewed_at'] ??= fresh['viewed_at'];
      payload['status'] = fresh['status'];
      await txn.update(
        'direct_messages',
        {'payload': jsonEncode(payload)},
        where: 'id = ?',
        whereArgs: [server.id],
      );
      return DirectMessage.fromJson(payload, fromCache: true);
    });
  }

  /// [incoming], sans perdre ce que cet appareil a déjà DÉCHIFFRÉ.
  ///
  /// Le serveur ne renvoie jamais que le chiffré. Une réaction, un accusé de
  /// réception, un rechargement d'historique ou un événement rejoué
  /// écrasaient donc la ligne ouverte par sa version chiffrée — et comme une
  /// enveloppe ne s'ouvre qu'une fois, le texte, la légende ou la clé d'une
  /// photo étaient perdus pour de bon. Les champs du serveur (statut,
  /// réactions, vue) sont pris de [incoming] ; le clair, de la ligne
  /// existante. Une modification (`edited_at` différent) apporte un NOUVEAU
  /// chiffré : celle-là n'est pas recouverte.
  Future<DirectMessage> _keepOpened(
    DatabaseExecutor db,
    DirectMessage incoming,
  ) async {
    final rows = await db.query(
      'direct_messages',
      columns: ['payload'],
      where: 'id = ?',
      whereArgs: [incoming.id],
      limit: 1,
    );
    if (rows.isEmpty) return incoming;
    final existing = DirectMessage.fromJson(
      _payloadOf(rows.single),
      fromCache: true,
    );
    incoming = _keepProofTrace(existing, incoming);
    incoming = _keepLocalState(existing, incoming);
    if (!incoming.isEncrypted) return incoming;
    final opened =
        !existing.isEncrypted &&
        (existing.mediaKey != null ||
            existing.payload != null ||
            (existing.content?.trim().isNotEmpty ?? false));
    if (!opened || existing.editedAt != incoming.editedAt) return incoming;
    return incoming.resolvedWith(existing);
  }

  /// Ce que CET appareil sait et que la version entrante peut ignorer :
  ///
  /// - une vue unique déjà ouverte ici (`viewed_at` local, posé avant que le
  ///   serveur ne l'ait appris — hors ligne, ou réponse perdue) ne redevient
  ///   jamais « à ouvrir » parce qu'un historique plus ancien arrive ;
  /// - la clé d'une pièce jointe n'est jamais perdue au profit d'une copie
  ///   en clair qui ne la porte pas (accusé, réaction).
  DirectMessage _keepLocalState(
    DirectMessage existing,
    DirectMessage incoming,
  ) {
    var kept = incoming;
    if (kept.viewedAt == null && existing.viewedAt != null) {
      kept = kept.copyWith(viewedAt: existing.viewedAt);
    }
    if (!kept.isEncrypted &&
        kept.mediaKey == null &&
        existing.mediaKey != null &&
        existing.mediaAssetId == kept.mediaAssetId) {
      kept = kept.copyWith(mediaKey: existing.mediaKey, media: existing.media);
    }
    return kept;
  }

  /// La trace du mode preuve à deux, gardée par CET appareil.
  ///
  /// Le serveur ne peut pas garder la version d'origine d'un message
  /// chiffré : il ne l'a jamais lue. Quand une modification arrive sur un
  /// message envoyé en mode preuve, c'est donc ici que l'ancien texte est
  /// mis de côté, avant que le nouveau chiffré ne le recouvre. Une trace
  /// déjà posée n'est jamais effacée par une version plus récente.
  DirectMessage _keepProofTrace(
    DirectMessage existing,
    DirectMessage incoming,
  ) {
    var kept = incoming;
    if (kept.deletedAt == null && existing.deletedAt != null) {
      kept = kept.copyWith(deletedAt: existing.deletedAt);
    }
    if (kept.originalContent == null) {
      final original =
          existing.originalContent ??
          (incoming.proofMode &&
                  existing.editedAt != incoming.editedAt &&
                  !existing.isEncrypted
              ? existing.content
              : null);
      if (original != null) kept = kept.copyWith(originalContent: original);
    }
    return kept;
  }

  /// Un message supprimé en mode preuve : marqué, jamais retiré. Le texte
  /// déjà ouvert sur l'appareil reste lisible, barré.
  Future<void> markDirectDeleted(String id, DateTime at) async {
    final db = await _database;
    await _markDeleted(db, id, at);
  }

  /// « Ce message a été supprimé » : hors mode preuve, un message supprimé
  /// pour tous laisse une trace dans la discussion, comme ailleurs. Le
  /// CONTENU, lui, est effacé de cet appareil — texte, média, sondage,
  /// réponse citée, réactions — seule la ligne reste, marquée `tombstone`.
  Future<void> markDirectTombstone(String id, DateTime at) async {
    final db = await _database;
    await _tombstone(db, 'direct_messages', id, at);
  }

  Future<void> markGroupTombstone(String id, DateTime at) async {
    final db = await _database;
    await _tombstone(db, 'group_messages', id, at);
  }

  Future<void> _tombstone(
    DatabaseExecutor db,
    String table,
    String id,
    DateTime at,
  ) async {
    final rows = await db.query(
      table,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return;
    final payload = _payloadOf(rows.single);
    for (final key in const [
      'content',
      'media',
      'media_asset_id',
      'payload',
      'poll',
      'reply_to',
      'reply_to_id',
      'ciphertext',
      'envelope',
      'encryption',
      'crypto_epoch',
      'original_content',
      'media_key',
      'pending_media',
      'mentions',
    ]) {
      payload.remove(key);
    }
    payload['reactions'] = const [];
    payload['view_once'] = false;
    payload['deleted_at'] = at.toUtc().toIso8601String();
    payload['tombstone'] = true;
    await db.update(
      table,
      {'payload': jsonEncode(payload)},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> _markDeleted(DatabaseExecutor db, String id, DateTime at) async {
    final rows = await db.query(
      'direct_messages',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return;
    final payload = _payloadOf(rows.single)
      ..['deleted_at'] = at.toUtc().toIso8601String();
    await db.update(
      'direct_messages',
      {'payload': jsonEncode(payload)},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Toute la conversation connue localement, la plus ancienne d'abord —
  /// messages confirmés, en attente d'envoi et en échec confondus, puisque
  /// c'est exactement ce que l'écran doit montrer.
  Future<CachedConversation> directConversation({
    required int myUserId,
    required int contactUserId,
  }) async {
    final db = await _database;
    final rows = await db.query(
      'direct_messages',
      where:
          '(sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?)',
      whereArgs: [myUserId, contactUserId, contactUserId, myUserId],
      orderBy: 'created_at ASC',
    );
    return CachedConversation(
      messages: [
        for (final row in rows)
          DirectMessage.fromJson(_payloadOf(row), fromCache: true),
      ],
      pendingIds: {
        for (final row in rows)
          if (row['pending'] == 1) row['id'] as String,
      },
      failedIds: {
        for (final row in rows)
          if (row['failed'] == 1) row['id'] as String,
      },
    );
  }

  /// Le serveur a accepté un message composé localement : la ligne
  /// provisoire disparaît au profit de la version confirmée, dans la même
  /// transaction — sinon un plantage entre les deux laisserait le message en
  /// double à la réouverture.
  Future<void> confirmDirect(String localId, DirectMessage confirmed) async {
    final db = await _database;
    await db.transaction((txn) async {
      await txn.delete(
        'direct_messages',
        where: 'id = ?',
        whereArgs: [localId],
      );
      await txn.insert('direct_messages', {
        'id': confirmed.id,
        'sender_id': confirmed.senderId,
        'recipient_id': confirmed.recipientId,
        'created_at': confirmed.createdAt.toUtc().toIso8601String(),
        'pending': _pendingFalse,
        'failed': _pendingFalse,
        'payload': jsonEncode(confirmed.toJson()),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    });
    _updates.add(OutboxUpdate(localId: localId, direct: confirmed));
  }

  /// Rejet définitif par le serveur (numéro plus dans les contacts, message
  /// invalide…). On sort la ligne de la file d'attente : la retenter en
  /// boucle ne la ferait jamais passer.
  Future<void> markDirectFailed(String localId) async {
    final db = await _database;
    await db.update(
      'direct_messages',
      {'pending': _pendingFalse, 'failed': _pendingTrue},
      where: 'id = ?',
      whereArgs: [localId],
    );
    _updates.add(OutboxUpdate(localId: localId, failed: true));
  }

  /// La ligne locale [localId] a-t-elle été définitivement refusée ?
  Future<bool> isDirectFailed(String localId) async {
    final db = await _database;
    final rows = await db.query(
      'direct_messages',
      columns: ['failed'],
      where: 'id = ?',
      whereArgs: [localId],
      limit: 1,
    );
    return rows.isNotEmpty && rows.single['failed'] == _pendingTrue;
  }

  Future<void> deleteDirect(String id) async {
    final db = await _database;
    await db.delete('direct_messages', where: 'id = ?', whereArgs: [id]);
  }

  /// « Supprimer la discussion » : toute la copie locale d'une discussion
  /// à deux disparaît de cet appareil — messages ouverts, en attente et en
  /// échec, et les gestes encore en file qui les visaient.
  Future<void> clearDirectConversation({
    required int myUserId,
    required int contactUserId,
  }) async {
    final db = await _database;
    const pair =
        '(sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?)';
    final args = [myUserId, contactUserId, contactUserId, myUserId];
    final ids = [
      for (final row in await db.query(
        'direct_messages',
        columns: ['id'],
        where: pair,
        whereArgs: args,
      ))
        row['id'] as String,
    ];
    await db.delete('direct_messages', where: pair, whereArgs: args);
    for (final id in ids) {
      await dropActionsFor(id);
    }
  }

  /// Texte déchiffré de messages précis, par identifiant.
  ///
  /// Sert à l'aperçu de la liste d'accueil : le serveur ne peut pas envoyer
  /// le contenu d'un message chiffré, mais l'appareil l'a déjà déchiffré une
  /// fois et le garde en clair ici. Sans ce rattrapage, chaque conversation
  /// chiffrée afficherait une ligne blanche.
  Future<Map<String, String>> plaintextFor(Iterable<String> messageIds) async {
    final ids = messageIds.toList();
    if (ids.isEmpty) return {};

    final db = await _database;
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db.query(
      'direct_messages',
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );

    final found = <String, String>{};
    for (final row in rows) {
      final message = DirectMessage.fromJson(_payloadOf(row), fromCache: true);
      // Une ligne qui porte ENCORE son chiffré n'a jamais été ouverte : son
      // `content` est le texte d'échec, pas un clair. La retenir ici
      // rendrait cet échec définitif, y compris s'il n'était dû qu'à un
      // aléa — voir MessagingRepository._openOnce.
      if (message.isEncrypted) continue;
      final content = message.content;
      if (content != null && content.trim().isNotEmpty) {
        found[message.id] = content;
      }
    }
    return found;
  }

  /// Les messages chiffrés déjà OUVERTS sur cet appareil, par identifiant.
  ///
  /// [plaintextFor] ne rend que du texte, et ne retient une ligne que si ce
  /// texte n'est pas vide. Une photo chiffrée sans légende n'a pas de
  /// texte : elle n'y compterait jamais comme ouverte, serait redéchiffrée à
  /// chaque chargement, et ce second déchiffrement échoue — sa clé a été
  /// consommée par le cliquet. Ici, une ligne compte comme ouverte dès
  /// qu'elle porte un texte OU une clé de pièce jointe.
  /// Un message direct du cache, tel quel (chiffré ou ouvert).
  Future<DirectMessage?> directById(String id) async {
    final db = await _database;
    final rows = await db.query(
      'direct_messages',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty
        ? null
        : DirectMessage.fromJson(_payloadOf(rows.single), fromCache: true);
  }

  // ── Sauvegarde chiffrée (MSG-12, CNX-2 / CNX-3) ───────────────────────

  /// Les messages déjà DÉCHIFFRÉS, tels que la base les garde, pour la
  /// sauvegarde. Les messages en attente d'envoi n'y entrent pas : ils
  /// partiront d'abord.
  Future<
    ({List<Map<String, Object?>> direct, List<Map<String, Object?>> group})
  >
  exportForBackup() async {
    final db = await _database;
    final direct = await db.query(
      'direct_messages',
      columns: ['id', 'sender_id', 'recipient_id', 'created_at', 'payload'],
      where: 'pending = ? AND failed = ?',
      whereArgs: [_pendingFalse, _pendingFalse],
    );
    final group = await db.query(
      'group_messages',
      columns: ['id', 'group_id', 'created_at', 'payload'],
      where: 'pending = ? AND failed = ?',
      whereArgs: [_pendingFalse, _pendingFalse],
    );
    return (direct: direct, group: group);
  }

  /// REG-2 · « Gérer le stockage » : à quelle discussion appartient chaque
  /// pièce jointe. Clé : `contact:<id de l'autre>` ou `group:<id>`.
  Future<Map<int, String>> mediaOwners(int myUserId) async {
    final db = await _database;
    final owners = <int, String>{};
    for (final row in await db.query(
      'direct_messages',
      columns: ['sender_id', 'recipient_id', 'payload'],
      where: 'payload LIKE ?',
      whereArgs: ['%"media_asset_id":%'],
    )) {
      final media = _mediaIdOf(row['payload'] as String);
      if (media == null) continue;
      final other = row['sender_id'] == myUserId
          ? row['recipient_id']
          : row['sender_id'];
      owners[media] = 'contact:$other';
    }
    for (final row in await db.query(
      'group_messages',
      columns: ['group_id', 'payload'],
      where: 'payload LIKE ?',
      whereArgs: ['%"media_asset_id":%'],
    )) {
      final media = _mediaIdOf(row['payload'] as String);
      if (media != null) owners[media] = 'group:${row['group_id']}';
    }
    return owners;
  }

  static int? _mediaIdOf(String payload) {
    try {
      final value =
          (jsonDecode(payload) as Map<String, dynamic>)['media_asset_id'];
      return value is int ? value : null;
    } catch (_) {
      return null;
    }
  }

  /// Combien de messages la base garde déjà : une restauration ne se
  /// propose que sur un téléphone vide.
  Future<int> messageCount() async {
    final db = await _database;
    final a =
        Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM direct_messages'),
        ) ??
        0;
    final b =
        Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM group_messages'),
        ) ??
        0;
    return a + b;
  }

  /// Réinjecte des lignes sauvegardées. `ignore` : ce que ce téléphone a
  /// déjà (reçu depuis) n'est jamais écrasé par une copie plus ancienne.
  Future<void> importFromBackup({
    List<Map<String, dynamic>> direct = const [],
    List<Map<String, dynamic>> group = const [],
  }) async {
    final db = await _database;
    final batch = db.batch();
    for (final row in direct) {
      batch.insert('direct_messages', {
        'id': row['id'],
        'sender_id': row['sender_id'],
        'recipient_id': row['recipient_id'],
        'created_at': row['created_at'],
        'pending': _pendingFalse,
        'failed': _pendingFalse,
        'payload': row['payload'],
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
    for (final row in group) {
      batch.insert('group_messages', {
        'id': row['id'],
        'group_id': row['group_id'],
        'created_at': row['created_at'],
        'pending': _pendingFalse,
        'failed': _pendingFalse,
        'payload': row['payload'],
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
    await batch.commit(noResult: true);
  }

  /// Un message de groupe du cache, tel quel (chiffré ou ouvert).
  Future<GroupMessage?> groupById(String id) async {
    final db = await _database;
    final rows = await db.query(
      'group_messages',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : GroupMessage.fromJson(_payloadOf(rows.single));
  }

  /// Un message vient d'être RÉCUPÉRÉ par re-livraison (reçu de nouvel
  /// essai) et rangé ouvert : les conversations ouvertes le relisent par le
  /// même chemin qu'un message reçu.
  void announceRecovered({
    required bool group,
    required Map<String, dynamic> message,
  }) => _syncUpdates.add(
    SyncInboxEvent(
      id: 'retry-${message['id']}',
      type: group ? 'group:message:new' : 'message:new',
      payload: {'message': message},
    ),
  );

  Future<Map<String, DirectMessage>> decryptedFor(
    Iterable<String> messageIds,
  ) async {
    final ids = messageIds.toList();
    if (ids.isEmpty) return {};

    final db = await _database;
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db.query(
      'direct_messages',
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );

    final found = <String, DirectMessage>{};
    for (final row in rows) {
      final message = DirectMessage.fromJson(_payloadOf(row), fromCache: true);
      // Même règle que plaintextFor : une ligne qui porte encore son
      // chiffré n'a jamais été ouverte.
      if (message.isEncrypted) continue;
      final content = message.content;
      if (message.mediaKey != null ||
          message.payload != null ||
          (content != null && content.trim().isNotEmpty)) {
        found[message.id] = message;
      }
    }
    return found;
  }

  /// Messages directs restés à envoyer, les plus anciens d'abord — l'ordre
  /// de composition est l'ordre d'envoi.
  Future<List<DirectMessage>> pendingDirect() async {
    final db = await _database;
    final rows = await db.query(
      'direct_messages',
      where: 'pending = ?',
      whereArgs: [_pendingTrue],
      orderBy: 'created_at ASC',
    );
    return [
      for (final row in rows)
        DirectMessage.fromJson(_payloadOf(row), fromCache: true),
    ];
  }

  /// Aligne le cache sur l'historique renvoyé par le serveur : un message
  /// supprimé pendant qu'on était hors ligne doit disparaître, sinon il
  /// resterait affiché indéfiniment (l'événement WS `message:deleted` a été
  /// manqué). Bornée à la fenêtre couverte par la réponse, et ne touche
  /// jamais aux lignes en attente/en échec, qui n'existent que localement.
  ///
  /// `serverIds` : les identifiants de la page brute, y compris ceux que
  /// cette version n'a pas su lire (voir messaging_repository.dart::
  /// historyItemIds). Un message illisible est toujours sur le serveur : il
  /// n'est pas supprimé, et sa copie locale déjà ouverte doit rester.
  Future<void> reconcileDirect({
    required int myUserId,
    required int contactUserId,
    required List<DirectMessage> serverMessages,
    Set<String> serverIds = const {},
  }) async {
    if (serverMessages.isEmpty) return;
    final db = await _database;
    final oldest = serverMessages
        .map((message) => message.createdAt)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    final keptIds = {
      ...serverMessages.map((message) => message.id),
      ...serverIds,
    };
    final rows = await db.query(
      'direct_messages',
      columns: ['id', 'created_at', 'payload'],
      where:
          '((sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?)) '
          'AND pending = 0 AND failed = 0',
      whereArgs: [myUserId, contactUserId, contactUserId, myUserId],
    );
    final gone = staleIds(rows, keptIds: keptIds, oldest: oldest);
    if (gone.isEmpty) return;
    final placeholders = List.filled(gone.length, '?').join(',');
    await db.delete(
      'direct_messages',
      where: 'id IN ($placeholders)',
      whereArgs: gone,
    );
  }

  /// Les lignes du cache que la page du serveur dit SUPPRIMÉES.
  ///
  /// Deux erreurs faisaient disparaître des messages bien vivants :
  ///
  /// - la comparaison des dates se faisait sur leur TEXTE. `…:00.123Z` et
  ///   `…:00.123400Z` (millisecondes contre microsecondes, selon que la date
  ///   en a ou non) se classent à l'envers — `Z` vient après les chiffres —
  ///   et un message plus ANCIEN que la page passait pour couvert par elle ;
  /// - la borne était INCLUSE : plusieurs messages de la même seconde au
  ///   bord de la page (une rafale, un transfert multiple), le serveur n'en
  ///   rend qu'une partie, et les autres étaient effacés.
  ///
  /// Seul un message strictement plus récent que le plus ancien de la page,
  /// et absent d'elle, a vraiment disparu du serveur. Ceux du mode preuve
  /// restent quoi qu'il arrive.
  @visibleForTesting
  static List<String> staleIds(
    List<Map<String, Object?>> rows, {
    required Set<String> keptIds,
    required DateTime oldest,
  }) {
    final gone = <String>[];
    for (final row in rows) {
      final id = row['id'] as String;
      if (keptIds.contains(id)) continue;
      final at = DateTime.tryParse(row['created_at'] as String? ?? '');
      if (at == null || !at.isAfter(oldest)) continue;
      final payload = row['payload'] as String? ?? '';
      if (payload.contains('"proof_mode":true')) continue;
      // Un message supprimé laisse sa trace (« Ce message a été
      // supprimé ») : le serveur ne le rend plus, il reste ici.
      if (payload.contains('"tombstone":true')) continue;
      gone.add(id);
    }
    return gone;
  }

  // ─── Messages de groupe ────────────────────────────────────────────────────

  Future<void> saveGroup(
    Iterable<GroupMessage> messages, {
    bool pending = false,
    bool failed = false,
  }) async {
    final db = await _database;
    // Même transaction que saveDirect, pour la même raison : une lecture
    // suivie d'une écriture différée laissait une copie chiffrée écraser la
    // copie ouverte posée entre-temps.
    await db.transaction((txn) async {
      for (final incoming in messages) {
        final message = await _keepOpenedGroup(txn, incoming);
        await txn.insert('group_messages', {
          'id': message.id,
          'group_id': message.groupId,
          'created_at': message.createdAt.toUtc().toIso8601String(),
          'pending': pending ? _pendingTrue : _pendingFalse,
          'failed': failed ? _pendingTrue : _pendingFalse,
          'payload': jsonEncode(message.toJson()),
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  /// Discussions · 22 — chercher dans les messages GARDÉS SUR CET APPAREIL.
  ///
  /// Ici et non sur le serveur : les messages chiffrés de bout en bout n'y
  /// sont lisibles nulle part ailleurs. Le cache local (lui-même chiffré)
  /// les tient déjà en clair. Le `LIKE` dégrossit, le filtre Dart tranche
  /// (insensible à la casse, sur le texte seulement — pas sur le JSON).
  Future<({List<DirectMessage> direct, List<GroupMessage> group})> searchLocal(
    String query, {
    int limit = 80,
  }) async {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) {
      return (direct: <DirectMessage>[], group: <GroupMessage>[]);
    }
    final db = await _database;
    final like = '%${needle.replaceAll('%', r'\%').replaceAll('_', r'\_')}%';
    bool matches(String? content) =>
        content != null && content.toLowerCase().contains(needle);
    final direct = <DirectMessage>[
      for (final row in await db.query(
        'direct_messages',
        where: "payload LIKE ? ESCAPE '\\' AND pending = 0",
        whereArgs: [like],
        orderBy: 'created_at DESC',
        limit: limit,
      ))
        DirectMessage.fromJson(_payloadOf(row), fromCache: true),
    ].where((m) => !m.isEncrypted && matches(m.content)).toList();
    final group = <GroupMessage>[
      for (final row in await db.query(
        'group_messages',
        where: "payload LIKE ? ESCAPE '\\' AND pending = 0",
        whereArgs: [like],
        orderBy: 'created_at DESC',
        limit: limit,
      ))
        GroupMessage.fromJson(_payloadOf(row)),
    ].where((m) => !m.isEncrypted && matches(m.content)).toList();
    return (direct: direct, group: group);
  }

  Future<CachedGroupConversation> groupConversation(int groupId) async {
    final db = await _database;
    final rows = await db.query(
      'group_messages',
      where: 'group_id = ?',
      whereArgs: [groupId],
      orderBy: 'created_at ASC',
    );
    return CachedGroupConversation(
      messages: [
        for (final row in rows) GroupMessage.fromJson(_payloadOf(row)),
      ],
      pendingIds: {
        for (final row in rows)
          if (row['pending'] == 1) row['id'] as String,
      },
      failedIds: {
        for (final row in rows)
          if (row['failed'] == 1) row['id'] as String,
      },
    );
  }

  Future<void> confirmGroup(String localId, GroupMessage confirmed) async {
    final db = await _database;
    await db.transaction((txn) async {
      await txn.delete('group_messages', where: 'id = ?', whereArgs: [localId]);
      await txn.insert('group_messages', {
        'id': confirmed.id,
        'group_id': confirmed.groupId,
        'created_at': confirmed.createdAt.toUtc().toIso8601String(),
        'pending': _pendingFalse,
        'failed': _pendingFalse,
        'payload': jsonEncode(confirmed.toJson()),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    });
    _updates.add(OutboxUpdate(localId: localId, group: confirmed));
  }

  Future<void> markGroupFailed(String localId) async {
    final db = await _database;
    await db.update(
      'group_messages',
      {'pending': _pendingFalse, 'failed': _pendingTrue},
      where: 'id = ?',
      whereArgs: [localId],
    );
    _updates.add(OutboxUpdate(localId: localId, failed: true));
  }

  Future<List<GroupMessage>> pendingGroup() async {
    final db = await _database;
    final rows = await db.query(
      'group_messages',
      where: 'pending = ?',
      whereArgs: [_pendingTrue],
      orderBy: 'created_at ASC',
    );
    return [for (final row in rows) GroupMessage.fromJson(_payloadOf(row))];
  }

  /// Le pendant de [_keepOpened] pour les groupes.
  ///
  /// Une clé d'expéditeur (Signal sender key) ne déchiffre un message
  /// qu'UNE fois. Le moteur de synchronisation rangeait chaque
  /// `group:message:new` tel quel, CHIFFRÉ, en remplaçant la ligne — et
  /// quand la conversation ouverte l'avait déjà déchiffré une seconde plus
  /// tôt, le clair était écrasé pour de bon : une bulle vide, qu'aucun
  /// rechargement ne pouvait plus ouvrir. Un message encore chiffré ne
  /// recouvre donc jamais une ligne déjà ouverte ; il n'en apporte que les
  /// champs du serveur (réactions, suppression). Une modification
  /// (`edited_at` différent) apporte un nouveau chiffré : celle-là passe.
  Future<GroupMessage> _keepOpenedGroup(
    DatabaseExecutor db,
    GroupMessage incoming,
  ) async {
    if (!incoming.isEncrypted) return incoming;
    final rows = await db.query(
      'group_messages',
      columns: ['payload'],
      where: 'id = ?',
      whereArgs: [incoming.id],
      limit: 1,
    );
    if (rows.isEmpty) return incoming;
    final existing = GroupMessage.fromJson(_payloadOf(rows.single));
    if (existing.isEncrypted || existing.editedAt != incoming.editedAt) {
      return incoming;
    }
    return existing.copyWith(
      reactions: incoming.reactions,
      deletedAt: incoming.deletedAt ?? existing.deletedAt,
      viewedAt: incoming.viewedAt,
    );
  }

  Future<void> reconcileGroup({
    required int groupId,
    required List<GroupMessage> serverMessages,
  }) async {
    if (serverMessages.isEmpty) return;
    final db = await _database;
    final oldest = serverMessages
        .map((message) => message.createdAt)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    final rows = await db.query(
      'group_messages',
      columns: ['id', 'created_at', 'payload'],
      where: 'group_id = ? AND pending = 0 AND failed = 0',
      whereArgs: [groupId],
    );
    // Mêmes deux erreurs qu'en tête-à-tête — voir staleIds.
    final gone = staleIds(
      rows,
      keptIds: serverMessages.map((message) => message.id).toSet(),
      oldest: oldest,
    );
    if (gone.isEmpty) return;
    final placeholders = List.filled(gone.length, '?').join(',');
    await db.delete(
      'group_messages',
      where: 'id IN ($placeholders)',
      whereArgs: gone,
    );
  }

  /// Déconnexion — le cache contient des conversations, il ne doit pas
  /// survivre au compte qui les a reçues sur un appareil partagé.
  // ─── La liste d'accueil, hors ligne ────────────────────────────────────

  /// Garde la dernière liste connue.
  ///
  /// Sans elle, ouvrir l'application sans réseau donnait un écran d'accueil
  /// VIDE — alors que toutes les conversations sont sur l'appareil. C'est ce
  /// qui donnait l'impression que le mode hors ligne ne marchait plus nulle
  /// part : c'est le premier écran, et il ne montrait rien.
  Future<void> saveConversations(String scope, List<dynamic> items) async {
    final db = await _database;
    await db.insert('conversations_cache', {
      'scope': scope,
      'payload': jsonEncode(items),
      'saved_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// La dernière liste connue, ou `null` si on n'en a jamais reçu.
  ///
  /// `null` et non une liste vide : « je ne sais pas » et « vous n'avez
  /// aucune conversation » demandent deux écrans différents.
  Future<List<dynamic>?> cachedConversations(String scope) async {
    final db = await _database;
    final rows = await db.query(
      'conversations_cache',
      where: 'scope = ?',
      whereArgs: [scope],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    try {
      return jsonDecode(rows.first['payload'] as String) as List<dynamic>;
    } catch (_) {
      // Cache illisible (format changé) : on l'ignore plutôt que de planter
      // au démarrage.
      return null;
    }
  }

  /// Retouche une liste gardée, sans attendre le serveur.
  ///
  /// Pour un réglage qui attend le réseau (voir core/sync/queued_mutation.dart) :
  /// relire la liste hors ligne ressert le cache TEL QUEL, et le geste
  /// semblait n'avoir rien fait. La prochaine réponse du serveur écrase de
  /// toute façon cette retouche — c'est lui qui a le dernier mot.
  Future<void> updateCachedConversations(
    String scope,
    List<dynamic> Function(List<dynamic> items) transform,
  ) async {
    final items = await cachedConversations(scope);
    if (items == null) return;
    await saveConversations(scope, transform(items));
  }

  /// Déconnexion : ne laisse rien de lisible derrière.
  ///
  /// Supprimer des LIGNES ne suffit pas. SQLite libère les pages sans les
  /// écraser, et leur contenu reste récupérable dans le fichier — ce qui,
  /// sur un téléphone partagé, laisse l'historique de quelqu'un à
  /// disposition du suivant. C'est exactement le scénario que le chiffrement
  /// est censé couvrir.
  ///
  /// On détruit donc la CLÉ, ce qui rend le fichier entier définitivement
  /// inexploitable, puis le fichier lui-même. Les lignes sont quand même
  /// effacées d'abord : une base injectée (tests) n'a ni clé ni fichier, et
  /// doit se vider comme avant.
  Future<void> clear() async {
    final db = await _database;
    await db.delete('direct_messages');
    await db.delete('group_messages');
    await db.delete('conversations_cache');
    // Les gestes en attente aussi : ils portent des identifiants de
    // messages du compte qu'on quitte, et les laisser les ferait rejouer
    // sous le compte suivant — vers des messages qui ne lui appartiennent
    // pas.
    await db.delete('pending_actions');
    await db.delete('sync_state');
    await db.delete('sync_inbox');
    await db.delete('sync_outbox');
    await db.delete('starred_messages');
    await db.delete('e2ee_retry_state');

    if (_injectedDb != null) return;

    await db.close();
    _db = null;
    await _key.destroy();
    final file = File(join(await getDatabasesPath(), encryptedFileName));
    if (file.existsSync()) await file.delete();
  }

  Map<String, dynamic> _payloadOf(Map<String, Object?> row) =>
      jsonDecode(row['payload'] as String) as Map<String, dynamic>;

  void dispose() {
    _updates.close();
    _syncUpdates.close();
  }
}

/// Ce qu'une conversation directe contient localement. Les identifiants en
/// attente/en échec sont sortis à part plutôt qu'ajoutés au modèle
/// `DirectMessage` : celui-ci décrit ce que le SERVEUR connaît, et n'a pas à
/// porter un état propre à cet appareil.
class CachedConversation {
  const CachedConversation({
    required this.messages,
    required this.pendingIds,
    required this.failedIds,
  });

  final List<DirectMessage> messages;
  final Set<String> pendingIds;
  final Set<String> failedIds;

  bool get isEmpty => messages.isEmpty;
}

class CachedGroupConversation {
  const CachedGroupConversation({
    required this.messages,
    required this.pendingIds,
    required this.failedIds,
  });

  final List<GroupMessage> messages;
  final Set<String> pendingIds;
  final Set<String> failedIds;

  bool get isEmpty => messages.isEmpty;
}

/// Sort de la file d'attente : soit le serveur a accepté le message (`direct`
/// ou `group` renseigné, avec son identifiant définitif), soit il l'a rejeté
/// pour de bon (`failed`).
class OutboxUpdate {
  const OutboxUpdate({
    required this.localId,
    this.direct,
    this.group,
    this.failed = false,
  });

  final String localId;
  final DirectMessage? direct;
  final GroupMessage? group;
  final bool failed;
}

class SyncInboxEvent {
  const SyncInboxEvent({
    required this.id,
    required this.type,
    required this.payload,
  });

  final String id;
  final String type;
  final Map<String, dynamic> payload;
}

class SyncOutboxOperation {
  const SyncOutboxOperation({
    required this.id,
    required this.idempotencyRef,
    required this.type,
    required this.payload,
    required this.attempts,
  });

  final String id;
  final String idempotencyRef;
  final String type;
  final Map<String, dynamic> payload;
  final int attempts;
}

/// Un geste posé sans réseau : réaction, suppression.
///
/// Ce n'est pas un message, et c'est pourquoi il ne vit pas dans la file des
/// messages : il n'a pas de bulle, pas d'expéditeur, pas d'accusé de
/// réception. Ce qu'il a, c'est une CIBLE et un effet à reproduire.
class PendingAction {
  const PendingAction({
    required this.id,
    required this.kind,
    required this.targetId,
    required this.payload,
    required this.createdAt,
  });

  final String id;

  /// `reaction:set`, `reaction:remove`, `message:delete`.
  final String kind;

  /// Le message visé.
  final String targetId;

  final Map<String, dynamic>? payload;
  final DateTime createdAt;

  /// La clé qui interdit le doublon ET l'état contradictoire.
  ///
  /// Une FAMILLE, pas le type exact : `reaction:set` et `reaction:remove`
  /// partagent la même clé sur une même cible, donc l'un remplace l'autre.
  /// Sans ça, réagir puis retirer laisserait les deux en file, rejoués dans
  /// un ordre qu'on ne contrôle pas.
  static String cle(String kind, String targetId) =>
      '${kind.split(':').first}:$targetId';
}

/// L'accès à la file des gestes en attente.
///
/// Séparé de `PokouMessageStore` par une extension plutôt que fondu dedans :
/// le magasin de messages est déjà long, et ces quatre méthodes forment un
/// sujet à part entière qu'on lit mieux ensemble.
extension PendingActionsStore on PokouMessageStore {
  /// Met un geste en file. Un geste de la MÊME famille sur la MÊME cible
  /// remplace celui qui attendait.
  Future<void> enqueueAction({
    required String kind,
    required String targetId,
    Map<String, dynamic>? payload,
  }) async {
    final db = await _database;
    await db.insert('pending_actions', {
      'id': newLocalId(),
      'idempotency_ref': PendingAction.cle(kind, targetId),
      'kind': kind,
      'target_id': targetId,
      'payload': payload == null ? null : jsonEncode(payload),
      'created_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Les gestes en attente, du plus ancien au plus récent.
  Future<List<PendingAction>> pendingActions() async {
    final db = await _database;
    final lignes = await db.query('pending_actions', orderBy: 'created_at ASC');
    return [
      for (final ligne in lignes)
        PendingAction(
          id: ligne['id'] as String,
          kind: ligne['kind'] as String,
          targetId: ligne['target_id'] as String,
          payload: ligne['payload'] == null
              ? null
              : jsonDecode(ligne['payload'] as String) as Map<String, dynamic>,
          createdAt: DateTime.parse(ligne['created_at'] as String),
        ),
    ];
  }

  Future<void> removeAction(String id) async {
    final db = await _database;
    await db.delete('pending_actions', where: 'id = ?', whereArgs: [id]);
  }

  /// Retire les gestes visant un message qui n'existe plus localement —
  /// typiquement après sa suppression. Sans ce nettoyage, une réaction en
  /// file repartirait vers un message effacé et échouerait indéfiniment.
  Future<void> dropActionsFor(String targetId) async {
    final db = await _database;
    await db.delete(
      'pending_actions',
      where: 'target_id = ?',
      whereArgs: [targetId],
    );
  }
}

/// Où vit un message marqué important : discussion à deux ou groupe.
enum StarScope { direct, group }

/// Un message important, avec sa version déchiffrée du cache.
class StarredEntry {
  const StarredEntry({
    required this.messageId,
    required this.scope,
    required this.conversationId,
    required this.conversationName,
    required this.starredAt,
    this.direct,
    this.group,
  });

  final String messageId;
  final StarScope scope;

  /// L'autre personne (discussion à deux) ou le groupe.
  final int conversationId;
  final String conversationName;
  final DateTime starredAt;
  final DirectMessage? direct;
  final GroupMessage? group;
}
