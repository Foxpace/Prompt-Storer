import '../capture/source.dart';
import '../support/records.dart';
import 'hook_command_renderer.dart';

const managedHookMarker = '--managed-by-prompt-storer';

abstract class ProviderHookFormat {
  const ProviderHookFormat(this.provider, this.configPath, this.events);

  factory ProviderHookFormat.forProvider(Provider provider) =>
      switch (provider) {
        Provider.codex => const _GroupedHookFormat(Provider.codex, [
          'hooks.json',
        ]),
        Provider.claude => const _ClaudeHookFormat(),
        Provider.copilot => const _CopilotHookFormat(),
      };

  final Provider provider;
  final List<String> configPath;
  final List<String> events;

  Iterable<Object?> handlersIn(Object? entry);
  Iterable<Object?> unmanagedEntries(Object? entry);
  Json wrapHandler(Json handler);
  Json commandFields(RenderedHookCommand command);

  void applyInstallDefaults(Json configuration) {}
}

class _GroupedHookFormat extends ProviderHookFormat {
  const _GroupedHookFormat(Provider provider, List<String> configPath)
    : super(provider, configPath, const ['SessionStart', 'Stop', 'SessionEnd']);

  @override
  List<Object?> handlersIn(Object? entry) =>
      entry.objectOrEmpty['hooks'].listOrEmpty;

  @override
  Iterable<Object?> unmanagedEntries(Object? entry) {
    final handlers = handlersIn(entry);
    final remaining = handlers
        .where((handler) => !handler.isManagedHook)
        .toList();
    // Keep an untouched entry verbatim, including unknown fields and empty groups.
    if (remaining.length == handlers.length) {
      return [entry];
    }
    if (remaining.isEmpty) {
      return [];
    }
    return [
      {...entry.objectOrEmpty, 'hooks': remaining},
    ];
  }

  @override
  Json wrapHandler(Json handler) => {
    'hooks': [handler],
  };

  @override
  Json commandFields(RenderedHookCommand command) => {
    'command': command.command,
    'timeout': command.timeoutSeconds,
  };
}

class _ClaudeHookFormat extends _GroupedHookFormat {
  const _ClaudeHookFormat() : super(Provider.claude, const ['settings.json']);

  @override
  Json commandFields(RenderedHookCommand command) => {
    ...super.commandFields(command),
    if (command.shell == HookShell.powerShell) 'shell': 'powershell',
  };
}

class _CopilotHookFormat extends ProviderHookFormat {
  const _CopilotHookFormat()
    : super(
        Provider.copilot,
        const ['hooks', 'prompt-storer.json'],
        const ['sessionStart', 'agentStop', 'sessionEnd'],
      );

  @override
  Iterable<Object?> handlersIn(Object? entry) => [entry];

  @override
  Iterable<Object?> unmanagedEntries(Object? entry) {
    if (entry.isManagedHook) {
      return [];
    }
    return [entry];
  }

  @override
  Json wrapHandler(Json handler) => handler;

  @override
  Json commandFields(RenderedHookCommand command) {
    final commandField = switch (command.shell) {
      HookShell.posix => 'bash',
      HookShell.powerShell => 'powershell',
    };
    return {
      commandField: command.command,
      'timeoutSec': command.timeoutSeconds,
    };
  }

  @override
  void applyInstallDefaults(Json configuration) {
    // Copilot's hook configuration format requires a version field.
    configuration['version'] ??= 1;
  }
}

extension ManagedHookEntry on Object? {
  bool get isManagedHook {
    final hook = objectOrEmpty;
    // Recognize managed commands in configurations copied between platforms.
    return const ['command', 'bash', 'powershell'].any((field) {
      final command = hook[field];
      return command is String && command.endsWith(' $managedHookMarker');
    });
  }
}
