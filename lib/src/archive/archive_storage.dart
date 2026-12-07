import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

import '../platform/desktop_files.dart';
import '../support/user_exception.dart';
import 'archive_database.dart';
import 'sql/archive_connection.dart';

/// Owns archive file publication and coordinates the lifetime of connections.
/// Share this storage across archive handles in an isolate so writes queue here.
class ArchiveStorage {
  ArchiveStorage(this._files, this._connection, this._now);

  final DesktopFiles _files;
  final ArchiveConnection _connection;
  final DateTime Function() _now;
  final _lockTails = <String, Future<void>>{};

  Future<File> resolveDatabaseFile(
    File requestedFile, {
    required bool initialize,
  }) async {
    final directory = requestedFile.parent;
    await _files.prepareArchiveDirectory(directory, initialize: initialize);
    final resolvedDirectory = await directory.resolveSymbolicLinks();
    final file = File(
      p.join(resolvedDirectory, p.basename(requestedFile.path)),
    );
    final type = FileSystemEntity.typeSync(file.path);
    final isRegularFile = type == FileSystemEntityType.file;
    final isMissingPath =
        type == FileSystemEntityType.notFound &&
        !FileSystemEntity.isLinkSync(file.path);
    if (isRegularFile || isMissingPath) {
      return file;
    }
    throw UserException('Expected a regular database file at ${file.path}.');
  }

  Future<T> withArchiveLock<T>(
    File lockFile,
    Future<T> Function() action,
  ) async {
    // POSIX file locks are per process. Queue writes in this isolate too.
    final lockPath = _files.lockIdentity(lockFile.path);
    final previous = _lockTails[lockPath];
    final finished = Completer<void>();
    final tail = finished.future;
    _lockTails[lockPath] = tail;
    try {
      return await lockFile.withExclusiveLock(action, after: previous);
    } finally {
      finished.complete();
      if (identical(_lockTails[lockPath], tail)) {
        unawaited(_lockTails.remove(lockPath));
      }
    }
  }

  Future<T> withOpenDatabase<T>(
    File file,
    Uint8List key,
    Future<T> Function(ArchiveDatabase) action,
  ) async {
    final database = await _connection.open(file, key);
    try {
      return await action(ArchiveDatabase(database, _now));
    } finally {
      await database.close();
    }
  }

  Future<void> publishDatabase(
    File destination,
    Uint8List key,
    String stagingName,
  ) => _files.withPrivateTempDirectory(destination.parent, 'archive-staging-', (
    staging,
  ) {
    final stagedFile = File(p.join(staging.path, stagingName));
    return _publishStagedDatabase(stagedFile, destination, key);
  });

  Future<void> _publishStagedDatabase(
    File stagedFile,
    File destination,
    Uint8List key,
  ) async {
    await _files.createPrivateFile(stagedFile);
    final database = await _connection.open(stagedFile, key, initialize: true);
    // Close before publishing so readers cannot need the staged sidecars.
    await database.close();
    await stagedFile.rename(destination.path);
  }
}

extension _ExclusiveFileLock on File {
  Future<T> withExclusiveLock<T>(
    Future<T> Function() action, {
    required Future<void>? after,
  }) async {
    await after;
    final handle = await open(mode: FileMode.append);
    try {
      return await handle.runWithExclusiveLock(action);
    } finally {
      await handle.close();
    }
  }
}

extension _ExclusiveLockHandle on RandomAccessFile {
  Future<T> runWithExclusiveLock<T>(Future<T> Function() action) async {
    await lock(FileLock.blockingExclusive);
    return action();
  }
}
