import 'dart:io';

import 'package:prompt_storer/src/archive/archive_session.dart';
import 'package:prompt_storer/src/archive/event_records.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/support/user_exception.dart';
import 'package:test/test.dart';

import '../fixtures/archive/sql_rows.dart';
import '../support/test_archive.dart';

void main() {
  test('Given stored SQLite rows, when the archive reads them, then all fields are restored', () async {
    // Given
    final fixture = await _seedCurrentArchive();
    final source = _transcriptSource();

    // When
    final (sessions, session, events, checkpoint) = await fixture.archive
        .withDatabase(
          (db) async => (
            await db.listSessions(),
            await db.findSession(sqlSessionId),
            await db.listSessionEvents(sqlSessionKey),
            await db.readImportCheckpoint(source),
          ),
        );

    // Then
    expect(sessions, [sqlSession]);
    expect(session, sqlSession);
    expect(events, sqlEvents);
    expect(checkpoint, sqlCheckpoint);
  });

  test('Given an archived session, when an end hook arrives, then activity updates and prior events remain', () async {
    // Given
    final fixture = await _seedCurrentArchive();

    // When
    await saveTestHook(
      fixture.archive,
      sqlSessionId,
      event: 'SessionEnd',
      reason: 'complete',
    );
    final (session, events) = await _readSqlSessionAndEvents(fixture);

    // Then
    expect(session, _endedSqlSession);
    expect(events.take(sqlEvents.length), sqlEvents);
    expect(events.last, isA<ActivityEvent>());
  });

  test('Given a schema v1 archive, when init opens it, then it rejects the schema and preserves the file', () async {
    // Given
    final fixture = await createTestArchive(initialize: false);
    addTearDown(() => fixture.root.delete(recursive: true));
    await _seedVersionOneArchive(fixture);
    final file = File(fixture.archive.databasePath);
    final bytes = await file.readAsBytes();

    // When
    final open = fixture.archive.withDatabase((_) async {}, initialize: true);

    // Then
    await expectLater(
      open,
      throwsA(
        isA<UserException>().having(
          (error) => error.message,
          'message',
          contains('Unsupported SQLite archive schema version'),
        ),
      ),
    );
    expect(await file.readAsBytes(), bytes);
  });
}

final _endedSqlSession = sqlSession.copyWith(
  endedAt: testHookTime,
  endReason: 'complete',
  lastActivityAt: testHookTime,
);

Future<(ArchiveSession, List<ArchiveEvent>)> _readSqlSessionAndEvents(
  TestArchive fixture,
) => fixture.archive.withDatabase(
  (db) async => (
    await db.findSession(sqlSessionKey),
    await db.listSessionEvents(sqlSessionKey),
  ),
);

Source _transcriptSource() => Source(Provider.codex, '/repo/transcript.jsonl');

Future<TestArchive> _seedCurrentArchive() async {
  final fixture = await createTestArchive();
  addTearDown(() => fixture.root.delete(recursive: true));
  final db = await openTestSqlite(fixture);
  try {
    await db.insert('sessions', sqlSession.toSqlRow());
    for (final (index, event) in sqlEvents.indexed.toList().reversed) {
      await db.insert('events', event.toSqlRow(id: 'event-$index'));
    }
    await db.insert(
      'cursors',
      sqlCheckpoint.toSqlRow(id: _transcriptSource().cursorKey),
    );
  } finally {
    await db.close();
  }
  return fixture;
}

Future<void> _seedVersionOneArchive(TestArchive fixture) async {
  final directory = File(fixture.archive.databasePath).parent;
  await testDesktopFiles.prepareArchiveDirectory(directory, initialize: true);
  final db = await openTestSqlite(fixture);
  try {
    await db.execute('CREATE TABLE events (id TEXT PRIMARY KEY, payload TEXT)');
    await db.insert('events', {
      'id': 'legacy-event',
      'payload': '{"type":"Stop"}',
    });
    await db.execute('PRAGMA user_version = 1');
  } finally {
    await db.close();
  }
}
