import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/archive/archive_keys.dart';
import 'package:prompt_storer/src/archive/archive_storage.dart';
import 'package:prompt_storer/src/archive/sql/archive_connection.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/hooks/hook_notification.dart';
import 'package:prompt_storer/src/platform/desktop_files.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

typedef TestArchive = ({Directory root, String key, Archive archive});

final testDesktopFiles = DesktopFiles.forPlatform(DesktopPaths.local());
final testArchiveStorage = _createStorage();

ArchiveStorage _createStorage() {
  return ArchiveStorage(
    testDesktopFiles,
    ArchiveConnection(() {
      sqfliteFfiInit();
      return databaseFactoryFfi;
    }),
    DateTime.now,
  );
}

Future<TestArchive> createTestArchive({bool initialize = true}) async {
  final root = await Directory.systemTemp.createTemp('prompt-storer-test-');
  try {
    return await _prepareArchive(root, initialize: initialize);
  } catch (_) {
    await root.delete(recursive: true);
    rethrow;
  }
}

Future<TestArchive> _prepareArchive(
  Directory root, {
  required bool initialize,
}) async {
  final key = base64Encode(List.filled(32, 63));
  final archive = Archive(
    p.join(root.path, 'archive', archiveDatabaseFileName),
    keys: EnvironmentArchiveKeyStore(key),
    storage: testArchiveStorage,
  );
  if (initialize) {
    await archive.withDatabase((_) async {}, initialize: true);
  }
  return (root: root, key: key, archive: archive);
}

const testHookTime = '2026-12-06T12:05:00.000000Z';

Future<void> saveTestHook(
  Archive archive,
  String sessionId, {
  String event = 'Stop',
  String? reason,
}) => archive.withDatabase(
  (db) => db.saveHookNotification(
    Provider.codex,
    HookNotification(
      sessionId: sessionId,
      event: event,
      at: testHookTime,
      reason: reason,
    ),
  ),
  write: true,
);

Future<Database> openTestSqlite(TestArchive fixture) async {
  sqfliteFfiInit();
  final key = base64Decode(fixture.key);
  final hex = key.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  final db = await databaseFactoryFfi.openDatabase(
    fixture.archive.databasePath,
    options: OpenDatabaseOptions(singleInstance: false),
  );
  try {
    await db.execute("PRAGMA key = \"x'$hex'\"");
    return db;
  } catch (_) {
    await db.close();
    rethrow;
  }
}
