part of '../archive_keys.dart';

/// Keep a per-user generic credential indexed by the case-normalized archive path.
class WindowsArchiveKeyStore implements ArchiveKeyStore {
  const WindowsArchiveKeyStore(this._generateKey);

  final Uint8List Function() _generateKey;

  @override
  Future<Uint8List> read(String archivePath, {required bool create}) async =>
      using((arena) {
        final account = p.windows.canonicalize(archivePath).jsonFingerprint;
        final target = '$_service/$account'.toNativeUtf16(allocator: arena);
        if (create) {
          return _writeEntry(arena, target);
        }
        final credential = arena<Pointer<CREDENTIAL>>();
        final result = CredRead(PCWSTR(target), CRED_TYPE_GENERIC, credential);
        if (result.value) {
          return credential.value.readStoredArchiveKey();
        }
        throw _inaccessibleKey;
      });

  Uint8List _writeEntry(Arena arena, Pointer<Utf16> target) {
    final key = _generateKey();
    final blob = arena<Uint8>(_keyLength);
    final bytes = blob.asTypedList(_keyLength)..setAll(0, key);
    final entry = arena<CREDENTIAL>();
    entry.ref
      ..Type = CRED_TYPE_GENERIC
      ..Persist = CRED_PERSIST_LOCAL_MACHINE
      ..TargetName = PWSTR(target)
      ..CredentialBlobSize = _keyLength
      ..CredentialBlob = blob;
    final bool saved;
    try {
      saved = CredWrite(entry, 0).value;
    } finally {
      // Clear the native copy before its allocator releases it.
      bytes.fillRange(0, _keyLength, 0);
    }
    if (!saved) {
      throw _inaccessibleKey;
    }
    return key;
  }

  static const _inaccessibleKey = UserException(
    'Cannot access the archive key in Windows Credential Manager. Check your Windows sign-in or set PROMPT_STORER_KEY.',
  );
}

extension _StoredArchiveKey on Pointer<CREDENTIAL> {
  Uint8List readStoredArchiveKey() {
    try {
      return _copyArchiveKey();
    } finally {
      CredFree(this);
    }
  }

  Uint8List _copyArchiveKey() {
    final entry = ref;
    if (entry.CredentialBlobSize != _keyLength) {
      throw const UserException(
        'The stored archive key must contain 32 bytes.',
      );
    }
    // Copy the key before releasing the credential buffer owned by Windows.
    return Uint8List.fromList(entry.CredentialBlob.asTypedList(_keyLength));
  }
}
