import '../archive_commands.dart';
import '../command_runner.dart';

class ShowCommand extends PromptCommand {
  ShowCommand(this._archive) {
    argParser.addFlag('metadata-only', negatable: false);
  }

  final ArchiveCommands _archive;
  @override
  final name = 'show';
  @override
  final description = 'Read one session as Markdown.';
  @override
  String get invocation => '${runner!.executableName} $name <session>';

  @override
  Future<int> run() async {
    if (arguments.rest case [final id]) {
      await _archive.show(id, metadataOnly: arguments.flag('metadata-only'));
      return 0;
    }
    usageException('show requires one session ID.');
  }
}
