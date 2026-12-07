// The entry-point filename determines the bundled executable name.
// ignore_for_file: file_names

import 'dart:io';
import 'dart:math';

import 'package:args/command_runner.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/archive/archive_keys.dart';
import 'package:prompt_storer/src/archive/archive_storage.dart';
import 'package:prompt_storer/src/archive/export_files.dart';
import 'package:prompt_storer/src/archive/sql/archive_connection.dart';
import 'package:prompt_storer/src/capture/archive_sync.dart';
import 'package:prompt_storer/src/capture/importer.dart';
import 'package:prompt_storer/src/capture/providers/providers.dart';
import 'package:prompt_storer/src/capture/source_paths.dart';
import 'package:prompt_storer/src/cli/archive_commands.dart';
import 'package:prompt_storer/src/cli/cli_application.dart';
import 'package:prompt_storer/src/cli/hook_setup.dart';
import 'package:prompt_storer/src/hooks/config.dart';
import 'package:prompt_storer/src/hooks/hook_command_renderer.dart';
import 'package:prompt_storer/src/hooks/hook_capture.dart';
import 'package:prompt_storer/src/hooks/hook_transport.dart';
import 'package:prompt_storer/src/platform/desktop_files.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:prompt_storer/src/support/user_exception.dart';

Future<void> main(List<String> arguments) async {
  try {
    final runner = _createRunner(DesktopPaths.local());
    exitCode = await runner.run(arguments) ?? 0;
  } on UsageException catch (error) {
    _reportFailure(error.message, status: 64);
  } on FormatException catch (error) {
    _reportFailure(error.message, status: 64);
  } on UserException catch (error) {
    _reportFailure(error.message);
  } on DatabaseException {
    _reportFailure(
      'Could not open or write the encrypted archive. Check the key and database file.',
    );
  } on FileSystemException catch (error) {
    _reportFailure('${error.message} (${error.path ?? 'filesystem'}).');
  } on ProcessException catch (error) {
    _reportFailure('Could not run ${error.executable}.');
  }
}

void _reportFailure(String message, {int status = 1}) {
  stderr.writeln('prompt-storer: $message');
  exitCode = status;
}

CommandRunner<int> _createRunner(DesktopPaths desktop) {
  final files = DesktopFiles.forPlatform(desktop);
  final archive = _createArchive(desktop, files);
  final paths = SourcePaths(desktop, File.new, Directory.new);
  final importer = providerTranscriptImporter(File.new);
  final sync = ArchiveSync(archive: archive, paths: paths, importer: importer);
  final archiveCommands = ArchiveCommands(
    archive,
    ArchiveOutput(stdout, ExportFiles(files)),
  );
  final hooks = Hooks(
    paths,
    files,
    HookCommandRenderer.forPlatform(desktop.platform),
  );
  final cliPath = Platform.resolvedExecutable;
  return createCommandRunner(
    archive: archiveCommands,
    sync: sync,
    paths: paths,
    hooks: HookSetup(archive, hooks, (output: stdout, cliPath: cliPath)),
    capture: _createHookCapture(archive, paths, importer, cliPath),
    notifications: stdin,
    workerRecord: desktop.environment[hookRecordVariable],
    output: stdout,
    errors: stderr,
  );
}

Archive _createArchive(DesktopPaths desktop, DesktopFiles files) {
  final storage = ArchiveStorage(
    files,
    ArchiveConnection(() {
      sqfliteFfiInit();
      return databaseFactoryFfi;
    }),
    DateTime.now,
  );
  return Archive(
    desktop.archiveFile(archiveDatabaseFileName),
    keys: ArchiveKeyStore.forPlatform(
      desktop,
      () => generateArchiveKey(Random.secure()),
    ),
    storage: storage,
  );
}

HookCapture _createHookCapture(
  Archive archive,
  SourcePaths paths,
  TranscriptImporter importer,
  String cliPath,
) {
  final collector = HookCollector(
    archive,
    HookTranscripts(paths, importer),
    () => waitForTranscriptFlush(Random()),
  );
  return HookCapture(
    (provider, notification) =>
        dispatchHookWorker(cliPath, provider, notification),
    collector,
    DateTime.now,
  );
}
