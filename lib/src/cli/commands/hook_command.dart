import '../../hooks/hook_capture.dart';
import '../../hooks/provider_hook_format.dart';
import '../command_options.dart';
import '../command_runner.dart';

class HookCommand extends PromptCommand {
  HookCommand(this._capture, this._input) {
    argParser.addFlag(
      managedHookMarker.substring(2),
      hide: true,
      negatable: false,
    );
  }

  final HookCapture _capture;
  final Stream<List<int>> _input;
  @override
  final name = 'hook';
  @override
  final description = 'Receive a provider hook on stdin.';
  @override
  bool get hidden => true;

  @override
  Future<int> run() async {
    if (arguments.rest case [final name, final event, ...]) {
      final provider = providerNamed(name);
      if (provider != null &&
          ProviderHookFormat.forProvider(provider).events.contains(event)) {
        await _capture.notify(provider, event, _input);
      }
    }
    return 0;
  }
}
