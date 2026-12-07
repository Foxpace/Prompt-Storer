import '../command_options.dart';
import '../command_runner.dart';
import '../hook_setup.dart';

class InstallHooksCommand extends PromptCommand {
  InstallHooksCommand(this._setup) {
    argParser
      ..addProviderOption()
      ..addOption('executable', help: 'Absolute path to the compiled CLI.')
      ..addFlag(
        'print',
        negatable: false,
        help: 'Print the change without writing provider settings.',
      );
  }

  final HookSetup _setup;
  @override
  final name = 'install-hooks';
  @override
  final description = 'Register user-level capture hooks.';
  @override
  bool get takesArguments => false;

  @override
  Future<int> run() async {
    final provider = arguments.provider;
    final preview = arguments.flag('print');
    if (preview && provider == null) {
      usageException('--print requires --provider.');
    }
    await _setup.install(
      provider: provider,
      cliPath: arguments.option('executable'),
      preview: preview,
    );
    return 0;
  }
}
