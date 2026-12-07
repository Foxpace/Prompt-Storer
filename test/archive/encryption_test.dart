import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/archive/sql/archive_connection.dart';
import 'package:prompt_storer/src/support/user_exception.dart';
import 'package:test/test.dart';

import '../support/test_archive.dart';

void main() {
  test('Given an invalid raw key length, when opening an archive, then SQLite is not opened', () async {
    final connection = ArchiveConnection(() => fail('SQLite should not open.'));
    final file = File('unused.sqlite3');

    for (final length in [0, 31, 33, 48]) {
      await expectLater(
        connection.open(file, Uint8List(length)),
        throwsArgumentError,
        reason: 'Rejected key length: $length bytes',
      );
    }
  });

  test('Given only a Sembast archive, when opened, then initialization is required', () async {
    // Given
    final (fixture, current, _) = await _archiveWithSembastFile();

    // When
    final open = fixture.archive.withDatabase((_) async {});

    // Then
    await expectLater(
      open,
      throwsA(
        isA<UserException>().having(
          (error) => error.message,
          'message',
          'Run prompt-storer init first.',
        ),
      ),
    );
    expect(current.existsSync(), isFalse);
  });

  test('Given a Sembast archive, when init runs, then it creates a separate encrypted database', () async {
    // Given
    final (fixture, current, previous) = await _archiveWithSembastFile();
    final bytes = await previous.readAsBytes();

    // When
    final sessions = await fixture.archive.withDatabase(
      (db) => db.listSessions(),
      initialize: true,
    );

    // Then
    expect(sessions, isEmpty);
    expect(current.existsSync(), isTrue);
    expect(await previous.readAsBytes(), bytes);
  });

  test(
    'Given a dangling archive link, when init runs, then it rejects the path',
    () async {
      final fixture = await createTestArchive(initialize: false);
      addTearDown(() => fixture.root.delete(recursive: true));
      final file = File(fixture.archive.databasePath);
      await testDesktopFiles.prepareArchiveDirectory(
        file.parent,
        initialize: true,
      );
      final target = p.join(file.parent.path, 'missing.sqlite3');
      final link = await Link(file.path).create(target);

      await expectLater(
        fixture.archive.withDatabase((_) async {}, initialize: true),
        throwsA(isA<UserException>()),
      );

      expect(await link.target(), target);
      expect(File(target).existsSync(), isFalse);
    },
    skip: Platform.isWindows
        ? 'Creating symlinks requires Windows privileges.'
        : false,
  );

  test('Given an open read snapshot, when a hook commits, then only later reads see the event', () async {
    // Given
    final fixture = await createTestArchive();
    addTearDown(() => fixture.root.delete(recursive: true));
    const key = 'codex:snapshot-test';

    // When
    final (sessions, snapshotEvents) = await fixture.archive.withReadSnapshot((
      db,
    ) async {
      final sessions = await db.listSessions();
      await saveTestHook(fixture.archive, 'snapshot-test');
      return (sessions, await db.listSessionEvents(key));
    });
    final events = await fixture.archive.withDatabase(
      (db) => db.listSessionEvents(key),
    );

    // Then
    expect(sessions, isEmpty);
    expect(snapshotEvents, isEmpty);
    expect(events.single.toJson()['type'], 'Stop');
  });
}

Future<(TestArchive, File, File)> _archiveWithSembastFile() async {
  final fixture = await createTestArchive(initialize: false);
  addTearDown(() => fixture.root.delete(recursive: true));
  final current = File(fixture.archive.databasePath);
  await testDesktopFiles.prepareArchiveDirectory(
    current.parent,
    initialize: true,
  );
  final previous = await File('test/fixtures/archive-v1.db')
      .copy(p.join(current.parent.path, 'archive.db'));
  return (fixture, current, previous);
}
