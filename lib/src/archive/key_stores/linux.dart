part of '../archive_keys.dart';

/// Use libsecret's CLI to keep the key in the active desktop keyring.
class SecretServiceArchiveKeyStore implements ArchiveKeyStore {
  const SecretServiceArchiveKeyStore(this._generateKey);

  final Uint8List Function() _generateKey;
  static const _executable = 'secret-tool';

  @override
  Future<Uint8List> read(String archivePath, {required bool create}) async {
    final attributes = [
      'service',
      _service,
      'archive',
      archivePath.jsonFingerprint,
    ];
    try {
      if (create) {
        return await _writeKey(attributes);
      }
      final encodedKey = await _lookupEncodedKey(attributes);
      return encodedKey.decodeArchiveKey();
    } on ProcessException {
      throw const UserException(
        'Install secret-tool to use Linux Secret Service, or set PROMPT_STORER_KEY.',
      );
    }
  }

  Future<String> _lookupEncodedKey(List<String> attributes) async {
    final result = await Process.run(_executable, ['lookup', ...attributes]);
    if (result.exitCode == 0) {
      return (result.stdout as String).trim();
    }
    throw _inaccessibleKey;
  }

  Future<Uint8List> _writeKey(List<String> attributes) async {
    final key = _generateKey();
    final encodedKey = base64Encode(key);
    final process = await Process.start(_executable, [
      'store',
      '--label=prompt-storer archive key',
      ...attributes,
    ]);
    // Keep the key out of the command line and drain both pipes before returning.
    final streams = Future.wait([
      process.stdout.drain<void>(),
      process.stderr.drain<void>(),
    ]);
    process.stdin.write(encodedKey);
    await process.stdin.close();
    final status = await process.exitCode;
    await streams;
    if (status != 0 || await _lookupEncodedKey(attributes) != encodedKey) {
      throw _inaccessibleKey;
    }
    return key;
  }

  static const _inaccessibleKey = UserException(
    'Cannot access the archive key in Linux Secret Service. Unlock your keyring or set PROMPT_STORER_KEY.',
  );
}
