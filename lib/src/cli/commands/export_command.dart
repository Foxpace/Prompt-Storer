import '../../archive/export.dart';
import '../archive_commands.dart';
import '../command_options.dart';
import '../command_runner.dart';

class ExportCommand extends PromptCommand {
  ExportCommand(this._archive) {
    argParser
      ..addSessionFilterOptions()
      ..addOption(
        'format',
        allowed: ExportFormat.values.map((format) => format.name),
        defaultsTo: ExportFormat.markdown.name,
      )
      ..addOption(
        'output',
        abbr: 'o',
        help: 'Write to a new file. Defaults to stdout.',
      )
      ..addFlag('metadata-only', negatable: false);
  }

  final ArchiveCommands _archive;
  @override
  final name = 'export';
  @override
  final description = 'Write Markdown or JSONL.';
  @override
  String get invocation => '${runner!.executableName} $name [session]';

  @override
  Future<int> run() async {
    if (arguments.rest.length > 1) {
      usageException('export accepts at most one session ID.');
    }
    await _archive.export(
      arguments.readSessionFilter(usageException),
      (
        format: ExportFormat.values.byName(arguments.option('format')!),
        metadataOnly: arguments.flag('metadata-only'),
      ),
      id: arguments.rest.firstOrNull,
      path: arguments.option('output'),
    );
    return 0;
  }
}
