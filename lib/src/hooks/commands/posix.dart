part of '../hook_command_renderer.dart';

final class _PosixHookCommand extends HookCommandRenderer {
  const _PosixHookCommand() : super._();

  @override
  RenderedHookCommand render(
    HookCommand invocation,
    Map<String, String> pathOverrides,
  ) {
    final (:cliPath, :arguments) = invocation;
    // Apply the path overrides to the hook process while preserving provider stdin.
    final command = [
      for (final entry in pathOverrides.entries)
        '${entry.key}=${entry.value.posixShellLiteral}',
      cliPath.posixShellLiteral,
      arguments,
    ].join(' ');
    // The hook only parses stdin and dispatches a detached worker.
    return (shell: HookShell.posix, command: command, timeoutSeconds: 1);
  }
}

extension _PosixShellString on String {
  // Close the single-quoted string around each literal apostrophe.
  String get posixShellLiteral {
    final escaped = replaceAll("'", """'"'"'""");
    return "'$escaped'";
  }
}
