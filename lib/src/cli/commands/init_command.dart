import '../archive_commands.dart';
import '../command_runner.dart';

class InitCommand extends PromptCommand {
  InitCommand(this._archive);

  final ArchiveCommands _archive;
  @override
  final name = 'init';
  @override
  final description = 'Create the encrypted archive.';
  @override
  bool get takesArguments => false;

  @override
  Future<int> run() async {
    await _archive.initialize();
    return 0;
  }
}
