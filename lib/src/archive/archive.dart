import 'dart:io';

import 'package:path/path.dart' as p;

import '../support/user_exception.dart';
import 'archive_database.dart';
import 'archive_keys.dart';
import 'archive_storage.dart';

const archiveDatabaseFileName = 'archive.sqlite3';

class Archive {
  Archive(this.databasePath, {required this.keys, required this._storage});

  final String databasePath;
  final ArchiveKeyStore keys;
  final ArchiveStorage _storage;

  Future<T> withDatabase<T>(
    Future<T> Function(ArchiveDatabase) action, {
    bool initialize = false,
    bool write = false,
  }) async {
    final databaseFile = await _storage.resolveDatabaseFile(
      File(databasePath),
      initialize: initialize,
    );
    final requiresLock = initialize || write || !databaseFile.existsSync();
    if (requiresLock) {
      return _storage.withArchiveLock(
        databaseFile.lockFile,
        () =>
            _runWithOpenDatabase(databaseFile, action, initialize: initialize),
      );
    }
    return _runWithOpenDatabase(databaseFile, action, initialize: initialize);
  }

  Future<T> withReadSnapshot<T>(Future<T> Function(ArchiveDatabase) action) =>
      withDatabase((database) => database.readSnapshot(() => action(database)));

  Future<T> _runWithOpenDatabase<T>(
    File databaseFile,
    Future<T> Function(ArchiveDatabase) action, {
    required bool initialize,
  }) async {
    final databaseExists = databaseFile.existsSync();
    final requiresInitialization = !databaseExists && !initialize;
    if (requiresInitialization) {
      throw const UserException('Run prompt-storer init first.');
    }
    final key = await keys.read(databaseFile.path, create: !databaseExists);
    if (!databaseExists) {
      await _storage.publishDatabase(
        databaseFile,
        key,
        archiveDatabaseFileName,
      );
    }
    return _storage.withOpenDatabase(databaseFile, key, action);
  }
}

extension _ArchiveLockFile on File {
  File get lockFile {
    final databaseName = p.basename(path);
    // Keep the historical lock name so older CLI processes serialize with us.
    final lockName = p.equals(databaseName, archiveDatabaseFileName)
        ? 'archive.lock'
        : '$databaseName.lock';
    return File(p.join(parent.path, lockName));
  }
}
