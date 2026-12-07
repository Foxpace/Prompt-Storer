part of '../desktop_files.dart';

final class _PosixFiles extends DesktopFiles {
  const _PosixFiles() : super._();

  @override
  String lockIdentity(String path) => path;

  @override
  Future<void> prepareArchiveDirectory(
    Directory directory, {
    required bool initialize,
  }) async {
    await _ensureArchiveDirectory(directory, initialize: initialize);
    if (directory.hasPrivatePermissions) {
      return;
    }
    if (!initialize) {
      throw const UserException('Archive directory must have mode 700.');
    }
    // Restrict an empty directory without changing permissions on existing data.
    if (!await directory.list().isEmpty) {
      throw const UserException(
        'Choose an empty private archive directory or set its mode to 700.',
      );
    }
    await _protectPrivateDirectory(directory);
  }

  @override
  Future<void> _protectPrivateDirectory(Directory directory) =>
      _setMode(directory.path, '700');

  @override
  Future<void> _protectPrivateFile(File file) => _setMode(file.path, '600');

  @override
  Future<void> _writeStagedConfiguration(
    File staged,
    File target,
    String contents,
  ) async {
    await staged.writeAsString(contents, flush: true);
    final mode = target.existsSync() ? target.permissionMode : '600';
    await _setMode(staged.path, mode);
    await staged.rename(target.path);
  }

  /// Apply POSIX permission bits through chmod without invoking a shell.
  Future<void> _setMode(String path, String mode) async {
    final result = await Process.run('chmod', [mode, path]);
    if (result.exitCode != 0) {
      throw FileSystemException('Cannot set private permissions', path);
    }
  }
}

extension _PosixPermissions on FileSystemEntity {
  // FileStat includes file-type bits. chmod accepts only the permission bits.
  String get permissionMode => (statSync().mode & 0x1ff).toRadixString(8);

  // The six low bits are the group and other read/write/execute permissions.
  bool get hasPrivatePermissions => (statSync().mode & 0x3f) == 0;
}
