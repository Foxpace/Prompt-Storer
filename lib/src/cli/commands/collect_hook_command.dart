import '../../hooks/hook_capture.dart';
import '../command_options.dart';
import '../command_runner.dart';

class CollectHookCommand extends PromptCommand {
  CollectHookCommand(this._capture, this._workerRecord);

  final HookCapture _capture;
  final String? _workerRecord;
  @override
  final name = 'collect-hook';
  @override
  final description = 'Collect an event and import its provider transcripts.';
  @override
  bool get hidden => true;

  @override
  Future<int> run() async {
    final provider = providerNamed(arguments.rest.firstOrNull);
    if (provider != null) {
      await _capture.collect(provider, _workerRecord);
    }
    return 0;
  }
}
