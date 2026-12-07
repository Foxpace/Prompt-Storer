part of '../hook_command_renderer.dart';

final class _PowerShellHookCommand extends HookCommandRenderer {
  const _PowerShellHookCommand() : super._();

  @override
  RenderedHookCommand render(
    HookCommand invocation,
    Map<String, String> pathOverrides,
  ) {
    final (:cliPath, :arguments) = invocation;
    // Set path overrides in the hook shell and invoke the CLI with provider stdin.
    final command = [
      for (final entry in pathOverrides.entries)
        '\$env:${entry.key} = ${entry.value.powerShellLiteral}',
      '& ${cliPath.powerShellLiteral} $arguments',
    ].join('; ');
    // Allow time for Windows to start PowerShell before the hook dispatches.
    const timeout = 5;
    return (
      shell: HookShell.powerShell,
      command: command,
      timeoutSeconds: timeout,
    );
  }
}
