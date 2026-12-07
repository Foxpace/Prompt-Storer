import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/capture/source_paths.dart';
import 'package:prompt_storer/src/hooks/config.dart';
import 'package:prompt_storer/src/hooks/hook_command_renderer.dart';
import 'package:prompt_storer/src/hooks/hook_configuration.dart';
import 'package:prompt_storer/src/hooks/hook_transport.dart';
import 'package:prompt_storer/src/hooks/provider_hook_format.dart';
import 'package:prompt_storer/src/platform/desktop_files.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:prompt_storer/src/platform/desktop_platform.dart';
import 'package:prompt_storer/src/support/records.dart';
import 'package:test/test.dart';

void main() {
  test('Given Windows paths with special characters, when Claude hooks are rendered, then PowerShell receives literal paths', () {
    // Given
    final paths = _windowsPathOverrides();

    // When
    final configuration = _renderWindows(Provider.claude, paths);
    final stop = _eventHandler(configuration, 'Stop');
    final handler = (stop['hooks'] as List).single as Map;

    // Then
    expect(handler['shell'], 'powershell');
    expect(handler['command'], contains(_windowsOverride));
    expect(
      handler['command'],
      contains("& '$_windowsExecutable' hook claude Stop"),
    );
  });

  test('Given Windows path overrides and a key, when Copilot hooks are rendered, then they use PowerShell and omit the key', () {
    // Given
    final paths = _windowsPathOverrides();
    final format = ProviderHookFormat.forProvider(Provider.copilot);

    // When
    final configuration = _renderWindows(Provider.copilot, paths);
    final stop = _eventHandler(configuration, 'agentStop');
    final installed = HookConfiguration(format, configuration);

    // Then
    expect(
      stop['powershell'],
      contains("& '$_windowsExecutable' hook copilot agentStop"),
    );
    expect(jsonEncode(configuration), isNot(contains('never-in-hook-config')));
    expect(installed.managedHookCount, format.events.length);
    expect(installed.render(null, _windowsRenderer), {'version': 1});
  });

  test('Given a CLI path with an apostrophe, when a POSIX Copilot hook is rendered, then it uses a flat Bash command', () {
    // Given
    final format = ProviderHookFormat.forProvider(Provider.copilot);
    final renderer = HookCommandRenderer.forPlatform(DesktopPlatform.linux);
    const invocation = (
      cliPath: "/tmp/cli's path",
      pathOverrides: <String, String>{},
    );

    // When
    final configuration = HookConfiguration(
      format,
      {},
    ).render(invocation, renderer);

    // Then
    expect(_eventHandler(configuration, 'agentStop'), _posixCopilotStop);
    expect(configuration['version'], 1);
  });

  test('Given an ASCII worker record containing a Unicode Windows path, when decoded, then the original path is restored', () async {
    // Given
    final bytes = await File('test/fixtures/hooks/windows-worker.json')
        .readAsBytes();
    final record = 'b64:${base64Encode(bytes)}';

    // When
    final notification = decodeHookWorkerRecord(record);

    // Then
    expect(
      notification?.transcriptPath,
      r'C:\Users\Žofia\資料🚀\rollout-1.jsonl',
    );
  });

  test('Given existing Claude settings, when hooks are installed and removed, then the original settings are restored', () async {
    // Given
    final (hooks, file, cliPath) = await _claudeWithExistingSettings();
    final original = jsonDecode(await file.readAsString());

    // When
    final installed = await hooks.renderConfiguration(
      Provider.claude,
      cliPath: cliPath,
    );
    await hooks.writeConfiguration(Provider.claude, installed);
    final count = await hooks.countManagedHooks(Provider.claude);
    final reinstalled = await hooks.renderConfiguration(
      Provider.claude,
      cliPath: cliPath,
    );
    final uninstalled = await hooks.renderConfiguration(Provider.claude);
    await hooks.writeConfiguration(Provider.claude, uninstalled);

    // Then
    expect(count, 3);
    expect(reinstalled, installed);
    expect(jsonDecode(await file.readAsString()), original);
  });
}

const _windowsExecutable = r'C:\Program Files\prompt-storer.exe';
const _windowsOverride =
    r"$env:PROMPT_STORER_DB = 'C:\Work\archive & logs\agent''s history.db'";
final _windowsRenderer = HookCommandRenderer.forPlatform(
  DesktopPlatform.windows,
);

const _posixCopilotStop = {
  'type': 'command',
  'bash': """
'/tmp/cli'"'"'s path' hook copilot agentStop --managed-by-prompt-storer""",
  'timeoutSec': 1,
};

Map<String, String> _windowsPathOverrides() {
  final desktop = DesktopPaths.forPlatform(DesktopPlatform.windows, {
    'PROMPT_STORER_DB': "archive & logs/agent's history.db",
    'PROMPT_STORER_KEY': 'never-in-hook-config',
  }, current: r'C:\Work');
  return _hooksFor(desktop).pathOverrides;
}

Json _renderWindows(Provider provider, Map<String, String> paths) =>
    HookConfiguration(ProviderHookFormat.forProvider(provider), {}).render((
      cliPath: _windowsExecutable,
      pathOverrides: paths,
    ), _windowsRenderer);

Map _eventHandler(Json configuration, String event) =>
    ((configuration['hooks'] as Map)[event] as List).single as Map;

Future<(Hooks, File, String)> _claudeWithExistingSettings() async {
  final root = await Directory.systemTemp.createTemp(
    'prompt-storer-hooks-test-',
  );
  addTearDown(() => root.delete(recursive: true));
  final desktop = DesktopPaths.local(
    environment: {'CLAUDE_CONFIG_DIR': p.join(root.path, '.claude')},
  );
  final hooks = _hooksFor(desktop);
  final file = hooks.configurationFile(Provider.claude);
  await file.parent.create();
  await File('test/fixtures/hooks/existing-claude-settings.json')
      .copy(file.path);
  return (hooks, file, p.join(root.path, "cli's path"));
}

Hooks _hooksFor(DesktopPaths desktop) => Hooks(
  SourcePaths(desktop, File.new, Directory.new),
  DesktopFiles.forPlatform(desktop),
  HookCommandRenderer.forPlatform(desktop.platform),
);
