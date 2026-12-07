import '../command_options.dart';
import '../command_runner.dart';
import '../hook_setup.dart';

class UninstallHooksCommand extends PromptCommand {
  UninstallHooksCommand(this._setup) {
    argParser.addProviderOption();
  }

  final HookSetup _setup;
  @override
  final name = 'uninstall-hooks';
  @override
  final description = 'Remove hooks installed by this CLI.';
  @override
  bool get takesArguments => false;

  @override
  Future<int> run() async {
    await _setup.uninstall(arguments.provider);
    return 0;
  }
}
