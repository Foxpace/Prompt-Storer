part of '../desktop_files.dart';

final class _WindowsFiles extends DesktopFiles {
  const _WindowsFiles(this._powershell) : super._();

  final PowerShellFiles _powershell;

  @override
  String lockIdentity(String path) => p.windows.canonicalize(path);

  @override
  Future<void> prepareArchiveDirectory(
    Directory directory, {
    required bool initialize,
  }) async {
    if (await _ensureArchiveDirectory(directory, initialize: initialize)) {
      await _protectPrivateDirectory(directory);
    }
  }

  @override
  Future<void> _protectPrivateDirectory(Directory directory) =>
      _powershell.restrictAccess(directory.path, directory: true);

  @override
  Future<void> _protectPrivateFile(File file) =>
      _powershell.restrictAccess(file.path);

  @override
  Future<void> _writeStagedConfiguration(
    File staged,
    File target,
    String contents,
  ) async {
    await createPrivateFile(staged);
    await staged.writeAsString(contents, flush: true);
    // The same-volume rename publishes the staged file with its private ACL.
    await staged.rename(target.path);
  }
}
