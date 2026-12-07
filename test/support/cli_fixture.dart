import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/archive/export_files.dart';
import 'package:prompt_storer/src/capture/archive_sync.dart';
import 'package:prompt_storer/src/capture/importer.dart';
import 'package:prompt_storer/src/capture/providers/providers.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/capture/source_paths.dart';
import 'package:prompt_storer/src/cli/archive_commands.dart';
import 'package:prompt_storer/src/cli/cli_application.dart';
import 'package:prompt_storer/src/cli/hook_setup.dart';
import 'package:prompt_storer/src/hooks/config.dart';
import 'package:prompt_storer/src/hooks/hook_command_renderer.dart';
import 'package:prompt_storer/src/hooks/hook_capture.dart';
import 'package:prompt_storer/src/hooks/hook_notification.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:test/test.dart';

import 'test_archive.dart';

typedef CliResult = ({int exitCode, String output, String errors});
typedef SyncRequest = ({Provider? provider, bool backfill, Source? source});

class CliFixture {
  CliFixture._(this.storage, this.paths, this.executable);

  final TestArchive storage;
  final SourcePaths paths;
  final File executable;
  final _importer = providerTranscriptImporter(File.new);
  final workerCalls = <({Provider provider, HookNotification notification})>[];
  late final ArchiveSync _sync;
  late final _hooks = Hooks(
    paths,
    testDesktopFiles,
    HookCommandRenderer.forPlatform(paths.desktop.platform),
  );

  static Future<CliFixture> create({
    bool initialize = false,
    List<SyncReport>? syncReports,
  }) async {
    final storage = await createTestArchive(initialize: initialize);
    addTearDown(() => storage.root.delete(recursive: true));
    final executable = await File(p.join(storage.root.path, 'test-cli'))
        .create();
    final fixture = CliFixture._(
      storage,
      SourcePaths(
        DesktopPaths.local(
          environment: {
            'HOME': storage.root.path,
            'USERPROFILE': storage.root.path,
          },
        ),
        File.new,
        Directory.new,
      ),
      executable,
    );
    fixture._sync = fixture._createSync(syncReports);
    return fixture;
  }

  List<SyncRequest> get syncRequests => switch (_sync) {
    _ScriptedArchiveSync(:final requests) => requests,
    _ => const [],
  };

  ArchiveSync _createSync(List<SyncReport>? reports) => reports == null
      ? ArchiveSync(archive: storage.archive, paths: paths, importer: _importer)
      : _ScriptedArchiveSync(storage.archive, paths, (
          importer: _importer,
          reports: reports,
        ));

  File get databaseFile => File(storage.archive.databasePath);

  File configurationFile(Provider provider) =>
      _hooks.configurationFile(provider);

  File tempFile(String name) => File(p.join(storage.root.path, name));

  Future<File> copyCodexRollout() async {
    final root = paths.transcriptRoots(Provider.codex).first;
    await Directory(root).create(recursive: true);
    return File(transcriptPath(Provider.codex))
        .copy(p.join(root, 'rollout-example.jsonl'));
  }

  static String transcriptPath(Provider provider) =>
      p.join('test', 'fixtures', 'cli', '${provider.name}.jsonl');

  Future<void> seedTranscript(Provider provider) async {
    final source = paths.explicitTranscript(provider, transcriptPath(provider));
    await storage.archive.withDatabase(
      (database) => _importer.importSource(database, source),
    );
  }

  Future<CliResult> run(
    List<String> arguments, {
    String input = '',
    String? workerRecord,
  }) async {
    final streams = (output: _BufferedOutput(), errors: _BufferedOutput());
    final application = _createRunner(
      (output: streams.output.sink, errors: streams.errors.sink),
      input,
      workerRecord,
    );
    try {
      final exitCode = await application.run(arguments) ?? 0;
      return (
        exitCode: exitCode,
        output: await streams.output.read(),
        errors: await streams.errors.read(),
      );
    } finally {
      await streams.output.sink.close();
      await streams.errors.sink.close();
    }
  }

  CommandRunner<int> _createRunner(
    ({IOSink output, IOSink errors}) console,
    String input,
    String? workerRecord,
  ) {
    final archive = storage.archive;
    final archiveCommands = ArchiveCommands(
      archive,
      ArchiveOutput(console.output, ExportFiles(testDesktopFiles)),
    );
    final collector = HookCollector(
      archive,
      HookTranscripts(paths, _importer),
      () async {},
    );
    return createCommandRunner(
      archive: archiveCommands,
      sync: _sync,
      paths: paths,
      hooks: HookSetup(archive, _hooks, (
        output: console.output,
        cliPath: executable.path,
      )),
      capture: HookCapture(_recordDispatch, collector, DateTime.now),
      notifications: Stream.value(utf8.encode(input)),
      workerRecord: workerRecord,
      output: console.output,
      errors: console.errors,
    );
  }

  Future<void> _recordDispatch(
    Provider provider,
    HookNotification notification,
  ) async {
    workerCalls.add((provider: provider, notification: notification));
  }

  Future<ProcessResult> runExecutable(
    List<String> arguments, {
    Map<String, String> environment = const {},
  }) => Process.run(
    Platform.resolvedExecutable,
    ['--suppress-analytics', 'run', 'bin/prompt-storer.dart', ...arguments],
    environment: {
      'PROMPT_STORER_DB': storage.archive.databasePath,
      'PROMPT_STORER_KEY': storage.key,
      ...environment,
    },
  );
}

class _BufferedOutput implements StreamConsumer<List<int>> {
  final _bytes = BytesBuilder();
  late final sink = IOSink(this);

  @override
  Future<void> addStream(Stream<List<int>> stream) async {
    await for (final chunk in stream) {
      _bytes.add(chunk);
    }
  }

  @override
  Future<void> close() async {}

  Future<String> read() async {
    await sink.flush();
    return utf8.decode(_bytes.toBytes());
  }
}

class _ScriptedArchiveSync extends ArchiveSync {
  _ScriptedArchiveSync(
    Archive archive,
    SourcePaths paths,
    ({TranscriptImporter importer, List<SyncReport> reports}) script,
  ) : reports = script.reports,
      super(archive: archive, paths: paths, importer: script.importer);

  final List<SyncReport> reports;
  final requests = <SyncRequest>[];

  @override
  Future<SyncReport> syncTranscripts({
    Provider? provider,
    bool backfill = false,
    Source? explicit,
  }) async {
    final reportIndex = requests.length;
    requests.add((provider: provider, backfill: backfill, source: explicit));
    if (reportIndex >= reports.length) {
      throw StateError('Unexpected sync after all scripted reports.');
    }
    return reports[reportIndex];
  }
}
