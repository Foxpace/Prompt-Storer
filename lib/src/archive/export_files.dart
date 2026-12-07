import 'dart:io';

import 'package:path/path.dart' as p;

import '../platform/desktop_files.dart';

class ExportFiles {
  const ExportFiles(this._files);

  final DesktopFiles _files;

  /// Publish only completed exports and reserve the destination exclusively.
  Future<void> write(String path, Future<void> Function(IOSink) render) async {
    final destination = File(p.absolute(path));
    await _files.withPrivateTempDirectory(
      destination.parent,
      '.prompt-storer-export-',
      (staging) {
        final stagedFile = File(p.join(staging.path, 'export'));
        return _publishExport(stagedFile, destination, render);
      },
    );
  }

  Future<void> _publishExport(
    File stagedFile,
    File destination,
    Future<void> Function(IOSink) render,
  ) async {
    await _writePrivateExport(stagedFile, render);
    await destination.create(exclusive: true);
    await stagedFile.rename(destination.path);
  }

  Future<void> _writePrivateExport(
    File stagedFile,
    Future<void> Function(IOSink) render,
  ) async {
    await _files.createPrivateFile(stagedFile);
    final output = stagedFile.openWrite();
    try {
      await render(output);
    } finally {
      await output.close();
    }
  }
}
