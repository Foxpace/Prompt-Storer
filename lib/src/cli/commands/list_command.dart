import '../archive_commands.dart';
import '../command_options.dart';
import '../command_runner.dart';

class ListCommand extends PromptCommand {
  ListCommand(this._archive) {
    argParser
      ..addSessionFilterOptions()
      ..addFlag(
        'json',
        negatable: false,
        help: 'Print session metadata as JSONL.',
      );
  }

  final ArchiveCommands _archive;
  @override
  final name = 'list';
  @override
  final description = 'List archived sessions.';
  @override
  bool get takesArguments => false;

  @override
  Future<int> run() async {
    await _archive.list(
      arguments.readSessionFilter(usageException),
      json: arguments.flag('json'),
    );
    return 0;
  }
}
