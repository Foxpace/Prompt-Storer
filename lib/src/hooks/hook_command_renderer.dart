import '../platform/desktop_platform.dart';
import '../platform/windows/powershell.dart';

part 'commands/posix.dart';
part 'commands/powershell.dart';

sealed class HookCommandRenderer {
  const HookCommandRenderer._();

  factory HookCommandRenderer.forPlatform(DesktopPlatform platform) =>
      switch (platform) {
        DesktopPlatform.macOS ||
        DesktopPlatform.linux => const _PosixHookCommand(),
        DesktopPlatform.windows => const _PowerShellHookCommand(),
      };

  RenderedHookCommand render(
    HookCommand command,
    Map<String, String> pathOverrides,
  );
}

typedef HookCommand = ({String cliPath, String arguments});

enum HookShell { posix, powerShell }

typedef RenderedHookCommand = ({
  HookShell shell,
  String command,
  int timeoutSeconds,
});
