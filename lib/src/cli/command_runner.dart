import 'package:args/args.dart';
import 'package:args/command_runner.dart';

class PromptStorerRunner extends CommandRunner<int> {
  PromptStorerRunner(this._output, Iterable<Command<int>> commands)
    : super(
        'prompt-storer',
        'Archive Codex, Claude Code, and Copilot CLI sessions locally.',
      ) {
    for (final command in commands) {
      addCommand(command);
    }
  }

  final StringSink _output;

  @override
  void printUsage() => _output.writeln(usage);
}

abstract class PromptCommand extends Command<int> {
  ArgResults get arguments => argResults!;

  @override
  void printUsage() {
    final owner = runner;
    if (owner is PromptStorerRunner) {
      owner._output.writeln(usage);
    } else {
      super.printUsage();
    }
  }
}
