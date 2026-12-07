import '../command_runner.dart';
import '../hook_setup.dart';

class DoctorCommand extends PromptCommand {
  DoctorCommand(this._setup);

  final HookSetup _setup;
  @override
  final name = 'doctor';
  @override
  final description = 'Check the archive and provider configuration.';
  @override
  bool get takesArguments => false;

  @override
  Future<int> run() => _setup.doctor();
}
