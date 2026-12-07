part of '../archive_keys.dart';

/// Look up each archive key in the login Keychain by archive fingerprint.
class KeychainArchiveKeyStore implements ArchiveKeyStore {
  const KeychainArchiveKeyStore(this._generateKey);

  final Uint8List Function() _generateKey;

  static const _executable = '/usr/bin/security';

  @override
  Future<Uint8List> read(String archivePath, {required bool create}) async {
    final account = archivePath.jsonFingerprint;
    if (create) {
      return _writeKeychainEntry(account);
    }
    final result = await _findKeychainEntry(account);
    if (result.exitCode == 0) {
      return (result.stdout as String).decodeArchiveKey();
    }
    throw const UserException(
      'Cannot read the archive key from macOS Keychain.',
    );
  }

  Future<Uint8List> _writeKeychainEntry(String account) async {
    final newKey = _generateKey();
    final encodedKey = base64Encode(newKey);
    final process = await Process.start(_executable, ['-i']);
    final streams = Future.wait([
      process.stdout.drain<void>(),
      process.stderr.drain<void>(),
    ]);

    // Send the key over stdin so it does not appear in the process arguments.
    process.stdin.writeln(
      'add-generic-password -U -s $_service -a $account -w $encodedKey',
    );
    await process.stdin.close();
    final creationStatus = await process.exitCode;
    await streams;

    final verification = await _findKeychainEntry(account);
    final created = creationStatus == 0;
    final keyMatches =
        verification.exitCode == 0 &&
        (verification.stdout as String).trim() == encodedKey;
    if (!created || !keyMatches) {
      throw const UserException(
        'Cannot store the archive key in macOS Keychain.',
      );
    }
    return newKey;
  }

  Future<ProcessResult> _findKeychainEntry(String account) => Process.run(
    _executable,
    ['find-generic-password', '-s', _service, '-a', account, '-w'],
  );
}
