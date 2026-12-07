import '../../capture/archive_sync.dart';
import '../../capture/source_paths.dart';
import '../command_options.dart';
import '../command_runner.dart';

class SyncCommand extends PromptCommand {
  SyncCommand(this._sync, this._paths, this._console) {
    argParser
      ..addProviderOption()
      ..addFlag(
        'backfill',
        negatable: false,
        help: 'Include transcripts moved to Codex archived_sessions.',
      )
      ..addOption('file', help: 'Import this transcript. Requires --provider.');
  }

  @override
  final name = 'sync';
  @override
  final description = 'Import new transcript records.';
  @override
  bool get takesArguments => false;

  final ArchiveSync _sync;
  final SourcePaths _paths;
  final ({StringSink output, StringSink errors}) _console;

  @override
  Future<int> run() async {
    final provider = arguments.provider;
    final path = arguments.option('file');
    if (path != null && provider == null) {
      usageException('--file requires --provider.');
    }
    final report = await _sync.syncTranscripts(
      provider: provider,
      backfill: arguments.flag('backfill'),
      explicit: path == null
          ? null
          : _paths.explicitTranscript(provider!, path),
    );
    _console.output.writeln(
      'Scanned ${report.files} transcripts. Wrote or updated ${report.events} events.',
    );
    if (report.invalid > 0) {
      _console.errors.writeln(
        'Skipped ${report.invalid} invalid JSONL records.',
      );
    }
    for (final failedPath in report.failedPaths) {
      _console.errors.writeln(
        'Could not read $failedPath. A later sync can retry.',
      );
    }
    return report.failedPaths.isEmpty ? 0 : 1;
  }
}
