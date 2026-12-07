import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../capture/import_batch.dart';
import '../capture/import_models.dart';
import '../capture/source.dart';
import '../hooks/hook_notification.dart';
import '../support/records.dart';
import '../support/user_exception.dart';
import 'archive_session.dart';
import 'event_records.dart';
import 'session_updates.dart';
import 'sql/archive_schema.dart';

class ArchiveDatabase {
  ArchiveDatabase(this._database, this._now);

  final Database _database;
  final DateTime Function() _now;

  Future<int> countSessions() async {
    final rows = await _database.rawQuery(
      'SELECT COUNT(*) AS count FROM sessions',
    );
    return rows.single['count'] as int;
  }

  Future<List<ArchiveSession>> listSessions() async {
    final rows = await _database.query('sessions', orderBy: sessionSortOrder);
    return rows.map(ArchiveSession.fromSqlRow).toList();
  }

  Future<ArchiveSession> findSession(String id) async {
    final rows = await _database.query(
      'sessions',
      where: 'id = ? OR session_id = ?',
      whereArgs: [id, id],
      limit: 2,
    );
    return switch (rows) {
      [final row] => ArchiveSession.fromSqlRow(row),
      [] => throw UserException('Session $id was not found.'),
      _ => throw const UserException(
        'Session ID is ambiguous. Use the provider-prefixed ID from list.',
      ),
    };
  }

  Future<List<ArchiveEvent>> listSessionEvents(String sessionKey) async {
    final rows = await _database.query(
      'events',
      where: 'session_key = ?',
      whereArgs: [sessionKey],
      orderBy: eventSortOrder,
    );
    return rows.map(ArchiveEvent.fromSqlRow).toList();
  }

  Future<T> readSnapshot<T>(Future<T> Function() read) async {
    // sqflite starts write transactions with BEGIN IMMEDIATE. Use a deferred
    // transaction so exporting a stable snapshot can run alongside imports.
    await _database.execute('BEGIN DEFERRED');
    try {
      return await read();
    } finally {
      await _database.execute('ROLLBACK');
    }
  }

  Future<void> saveHookNotification(
    Provider provider,
    HookNotification notification,
  ) async {
    final sessionKey = archiveSessionKey(provider, notification.sessionId);
    await _database.transaction((transaction) async {
      final previous = await transaction.readById(
        'sessions',
        sessionKey,
        ArchiveSession.fromSqlRow,
      );
      final session = sessionAfterHook(
        previous: previous,
        provider: provider,
        hook: notification,
      );
      await transaction.replaceRow('sessions', session.toSqlRow());
      await transaction.replaceRow(
        'events',
        notification.toEventRow(sessionKey),
      );
    });
  }

  Future<ImportCheckpoint?> readImportCheckpoint(Source source) => _database
      .readById('cursors', source.cursorKey, ImportCheckpoint.fromSqlRow);

  Future<void> commitImportBatch(
    SessionImport importedSession,
    ImportCheckpoint checkpoint,
    ImportBatch batch,
  ) async {
    final source = importedSession.source;
    final sessionKey = archiveSessionKey(
      source.provider,
      importedSession.sessionId,
    );
    await _database.transaction((transaction) async {
      await _saveImportedSession(transaction, importedSession, (
        key: sessionKey,
        batch: batch,
      ));
      final sourceOrder = source.parentId == null ? '' : source.defaultId;
      await _saveImportedEvents(transaction, batch.events, (
        sessionKey: sessionKey,
        sourceOrder: sourceOrder,
      ));
      await transaction.replaceRow(
        'cursors',
        checkpoint.toSqlRow(id: source.cursorKey),
      );
    });
  }

  Future<void> _saveImportedSession(
    Transaction transaction,
    SessionImport importedSession,
    ({String key, ImportBatch batch}) update,
  ) async {
    final previous = await transaction.readById(
      'sessions',
      update.key,
      ArchiveSession.fromSqlRow,
    );
    final session = sessionAfterImport(previous, importedSession, (
      batch: update.batch,
      syncedAt: _now().toUtcTimestamp(),
    ));
    if (session != null) {
      await transaction.replaceRow('sessions', session.toSqlRow());
    }
  }

  Future<void> _saveImportedEvents(
    Transaction transaction,
    Map<String, ArchiveEvent> events,
    ({String sessionKey, String sourceOrder}) location,
  ) async {
    for (final entry in events.entries) {
      final eventKey = [location.sessionKey, entry.key].jsonFingerprint;
      final previous = await transaction.readById(
        'events',
        eventKey,
        ArchiveEvent.fromSqlRow,
      );
      final event = entry.value
          .mergeOver(previous)
          .copyWith(
            sessionKey: location.sessionKey,
            sourceOrder: location.sourceOrder,
          );
      await transaction.replaceRow('events', event.toSqlRow(id: eventKey));
    }
  }
}

extension _SqlRows on DatabaseExecutor {
  Future<T?> readById<T>(
    String table,
    String id,
    T Function(Json) decode,
  ) async {
    final rows = await query(table, where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : decode(rows.single);
  }

  Future<void> replaceRow(String table, Json row) async {
    await insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}

extension _HookEventRow on HookNotification {
  Json toEventRow(String sessionKey) {
    // Retries of the same notification use the same event row.
    final eventKey = [sessionKey, at, event, turnId].jsonFingerprint;
    final activity = ArchiveEvent.activity(
      sessionKey: sessionKey,
      type: event,
      at: at,
      turnId: turnId,
      model: model,
      reason: reason,
      permissionMode: permissionMode,
    );
    return activity.toSqlRow(id: eventKey);
  }
}
