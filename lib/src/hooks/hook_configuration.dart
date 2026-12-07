import '../support/records.dart';
import '../support/user_exception.dart';
import 'hook_command_renderer.dart';

import 'provider_hook_format.dart';

class HookConfiguration {
  const HookConfiguration(this._format, this._contents);

  final ProviderHookFormat _format;
  final Json _contents;

  int get managedHookCount => _contents['hooks'].objectOrEmpty.values
      .expand((entries) => entries.listOrEmpty)
      .expand(_format.handlersIn)
      .where((handler) => handler.isManagedHook)
      .length;

  Json render(HookInvocation? invocation, HookCommandRenderer renderer) {
    final hooksByEvent = _removeManagedHooks(_contents['hooks'].objectOrEmpty);
    final updatedConfiguration = {..._contents}..remove('hooks');
    if (invocation != null) {
      _format.applyInstallDefaults(updatedConfiguration);
      _appendManagedHooks(hooksByEvent, invocation, renderer);
    }
    return {
      ...updatedConfiguration,
      if (hooksByEvent.isNotEmpty) 'hooks': hooksByEvent,
    };
  }

  Json _removeManagedHooks(Json hooksByEvent) {
    final unmanagedHooks = <String, Object?>{};
    for (final MapEntry(key: event, value: hooks) in hooksByEvent.entries) {
      if (hooks is! List) {
        unmanagedHooks[event] = hooks;
        continue;
      }
      final entries = hooks.cast<Object?>();
      final remaining = entries.expand(_format.unmanagedEntries).toList();
      final preserveEvent = remaining.isNotEmpty || entries.isEmpty;
      if (preserveEvent) {
        unmanagedHooks[event] = remaining;
      }
    }
    return unmanagedHooks;
  }

  void _appendManagedHooks(
    Json hooksByEvent,
    HookInvocation invocation,
    HookCommandRenderer renderer,
  ) {
    for (final event in _format.events) {
      final existingHooks = hooksByEvent[event];
      final hasInvalidHooks = existingHooks != null && existingHooks is! List;
      if (hasInvalidHooks) {
        throw UserException('Expected a list of existing $event hooks.');
      }
      final command = (
        cliPath: invocation.cliPath,
        arguments: 'hook ${_format.provider.name} $event $managedHookMarker',
      );
      final rendered = renderer.render(command, invocation.pathOverrides);
      final handler = {'type': 'command', ..._format.commandFields(rendered)};
      hooksByEvent[event] = [
        ...existingHooks.listOrEmpty,
        _format.wrapHandler(handler),
      ];
    }
  }
}

typedef HookInvocation = ({String cliPath, Map<String, String> pathOverrides});
