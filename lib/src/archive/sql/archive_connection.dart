import 'dart:io';
import 'dart:typed_data';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../support/user_exception.dart';
import 'archive_schema.dart';

const _unsupportedSchema = UserException(
  'Unsupported SQLite archive schema version. Use a new archive path to initialize a fresh archive.',
);

// Give ordinary operations time to wait for an in-flight write transaction.
const _busyTimeoutMs = 5000;

class ArchiveConnection {
  ArchiveConnection(this._initializeDatabaseFactory);

  final DatabaseFactory Function() _initializeDatabaseFactory;
  // Windows loads SQLite in the main isolate. Defer that work until a command opens an archive.
  late final _databaseFactory = _initializeDatabaseFactory();

  Future<Database> open(
    File file,
    Uint8List key, {
    bool initialize = false,
  }) async {
    if (key.length != 32) {
      throw ArgumentError('Encryption key must be 32 bytes.');
    }
    final database = await _databaseFactory.openDatabase(
      file.path,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    try {
      await _prepareConnection(database, key, initialize: initialize);
    } catch (_) {
      await database.close();
      rethrow;
    }
    return database;
  }

  Future<void> _prepareConnection(
    Database database,
    Uint8List key, {
    required bool initialize,
  }) async {
    await _configureEncryption(database, key);
    if (initialize) {
      await _initializeSchema(database);
      return;
    }
    await _ensureArchiveSchema(database);
  }

  Future<void> _initializeSchema(Database database) async {
    await database.transaction((transaction) async {
      await createArchiveTables(transaction);
      await transaction.execute('PRAGMA user_version = $archiveSchemaVersion');
    });
    // WAL allows snapshot readers to run while transcripts are imported.
    await database.rawQuery('PRAGMA journal_mode = WAL');
  }

  Future<void> _configureEncryption(Database database, Uint8List key) async {
    // Apply the raw key before accessing the schema or database pages.
    final hexKey = key
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    await database.execute('''PRAGMA key = "x'$hexKey'"''');
    if ((await database.rawQuery('PRAGMA cipher_version')).isEmpty) {
      throw const UserException(
        'The archive requires a SQLCipher-enabled build.',
      );
    }
    await database.rawQuery('PRAGMA busy_timeout = $_busyTimeoutMs');
  }

  Future<void> _ensureArchiveSchema(Database database) async {
    // Reading user_version requires decrypting the first database page.
    if (await database.getVersion() != archiveSchemaVersion) {
      throw _unsupportedSchema;
    }
  }
}
