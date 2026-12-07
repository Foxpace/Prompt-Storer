import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:path/path.dart' as p;
import 'package:win32/win32.dart';

import '../platform/desktop_paths.dart';
import '../platform/desktop_platform.dart';
import '../support/records.dart';
import '../support/user_exception.dart';

part 'key_stores/linux.dart';
part 'key_stores/macos.dart';
part 'key_stores/windows.dart';

const _service = 'local.prompt-storer.archive';
const _keyLength = 32;

abstract interface class ArchiveKeyStore {
  factory ArchiveKeyStore.forPlatform(
    DesktopPaths desktop,
    Uint8List Function() generateKey,
  ) {
    final key = desktop.environment['PROMPT_STORER_KEY'];
    if (key != null) {
      return EnvironmentArchiveKeyStore(key);
    }
    return switch (desktop.platform) {
      DesktopPlatform.macOS => KeychainArchiveKeyStore(generateKey),
      DesktopPlatform.linux => SecretServiceArchiveKeyStore(generateKey),
      DesktopPlatform.windows => WindowsArchiveKeyStore(generateKey),
    };
  }

  /// Get the archive key. When creating a database, native stores replace any
  /// key at this path. An environment-supplied key is always used as provided.
  Future<Uint8List> read(String archivePath, {required bool create});
}

class EnvironmentArchiveKeyStore implements ArchiveKeyStore {
  const EnvironmentArchiveKeyStore(this.encodedKey);

  final String encodedKey;

  @override
  Future<Uint8List> read(String archivePath, {required bool create}) async =>
      encodedKey.decodeArchiveKey();
}

Uint8List generateArchiveKey(Random random) =>
    Uint8List.fromList(List.generate(_keyLength, (_) => random.nextInt(256)));

extension _EncodedArchiveKey on String {
  Uint8List decodeArchiveKey() {
    const invalidKey = UserException(
      'The archive key must contain 32 base64-encoded bytes.',
    );
    final Uint8List decodedKey;
    try {
      decodedKey = base64Decode(trim());
    } on FormatException {
      // Replace the decoding error so its source cannot expose key bytes.
      throw invalidKey;
    }
    if (decodedKey.length != _keyLength) {
      throw invalidKey;
    }
    return decodedKey;
  }
}
