import 'dart:io';

import 'package:path/path.dart' as p;

import '../support/user_exception.dart';
import 'desktop_paths.dart';
import 'desktop_platform.dart';
import 'windows/powershell_files.dart';

part 'posix/files.dart';
part 'windows/files.dart';

sealed class DesktopFiles {
  const DesktopFiles._();

  factory DesktopFiles.forPlatform(DesktopPaths desktop) =>
      switch (desktop.platform) {
        DesktopPlatform.macOS || DesktopPlatform.linux => const _PosixFiles(),
        DesktopPlatform.windows => _WindowsFiles(
          PowerShellFiles(desktop.environment['SystemRoot'] ?? r'C:\Windows'),
        ),
      };

  String lockIdentity(String path);

  Future<void> prepareArchiveDirectory(
    Directory directory, {
    required bool initialize,
  });

  Future<bool> _ensureArchiveDirectory(
    Directory directory, {
    required bool initialize,
  }) async {
    final create = initialize && !directory.existsSync();
    if (create) {
      await directory.create(recursive: true);
    }
    if (!directory.existsSync()) {
      throw const UserException('Run prompt-storer init first.');
    }
    return create;
  }

  /// Protect a new file before the caller writes sensitive content to it.
  Future<void> createPrivateFile(File file) async {
    await file.create();
    await _protectPrivateFile(file);
  }

  /// Restrict an empty staging directory before the caller writes to it.
  Future<T> withPrivateTempDirectory<T>(
    Directory parent,
    String prefix,
    Future<T> Function(Directory) action,
  ) async {
    final staging = await parent.createTemp(prefix);
    try {
      await _protectPrivateDirectory(staging);
      return await action(staging);
    } finally {
      await staging.delete(recursive: true);
    }
  }

  Future<void> writeConfiguration(File target, String contents) async {
    await target.parent.create(recursive: true);
    await withPrivateTempDirectory(target.parent, '.prompt-storer-', (staging) {
      final stagedFile = File(p.join(staging.path, 'hooks.json'));
      return _writeStagedConfiguration(stagedFile, target, contents);
    });
  }

  Future<void> _protectPrivateDirectory(Directory directory);

  Future<void> _protectPrivateFile(File file);

  Future<void> _writeStagedConfiguration(
    File staged,
    File target,
    String contents,
  );
}
