import 'dart:convert';
import 'dart:io';

import '../capture/source.dart';
import '../capture/source_paths.dart';
import '../platform/desktop_files.dart';
import '../support/records.dart';
import '../support/user_exception.dart';

import 'hook_command_renderer.dart';
import 'hook_configuration.dart';

import 'provider_hook_format.dart';

class Hooks {
  Hooks(this.paths, this._files, this._renderer);

  final DesktopFiles _files;
  final HookCommandRenderer _renderer;
  final SourcePaths paths;

  File configurationFile(Provider provider) => paths.fileAt(
    paths.desktop.path.joinAll([
      paths.providerConfigDirectory(provider),
      ...ProviderHookFormat.forProvider(provider).configPath,
    ]),
  );

  Future<int> countManagedHooks(Provider provider) async =>
      (await _loadConfiguration(provider)).managedHookCount;

  Future<Json> renderConfiguration(Provider provider, {String? cliPath}) async {
    final configuration = await _loadConfiguration(provider);
    if (cliPath == null) {
      return configuration.render(null, _renderer);
    }
    final invocation = (cliPath: cliPath, pathOverrides: pathOverrides);
    return configuration.render(invocation, _renderer);
  }

  Map<String, String> get pathOverrides => {
    // Forward only overrides that affect path resolution. Keys stay in the CLI environment.
    for (final name in const [
      'PROMPT_STORER_DB',
      'CODEX_HOME',
      'CLAUDE_CONFIG_DIR',
      'COPILOT_HOME',
    ])
      if (paths.desktop.environment[name] case final value?)
        name: paths.desktop.absolute(value),
  };

  Future<HookConfiguration> _loadConfiguration(Provider provider) async =>
      HookConfiguration(
        ProviderHookFormat.forProvider(provider),
        await configurationFile(provider).readHookConfiguration(),
      );

  Future<void> writeConfiguration(Provider provider, Json config) async {
    final target = configurationFile(provider);
    final alreadyExists = target.existsSync();
    if (!alreadyExists && config.isEmpty) {
      return;
    }
    if (alreadyExists && await target.hasConfiguration(config)) {
      return;
    }
    await _files.writeConfiguration(target, formatConfiguration(config));
  }

  static String formatConfiguration(Json config) =>
      '${const JsonEncoder.withIndent('  ').convert(config)}\n';
}

extension _HookConfigurationFile on File {
  Future<bool> hasConfiguration(Json config) async =>
      (await readHookConfiguration()).jsonFingerprint == config.jsonFingerprint;

  Future<Json> readHookConfiguration() async {
    final fileType = FileSystemEntity.typeSync(path, followLinks: false);
    if (fileType == FileSystemEntityType.notFound) {
      return {};
    }
    if (fileType != FileSystemEntityType.file) {
      throw UserException(
        'Expected a regular hook configuration file at $path.',
      );
    }
    try {
      return _decodeConfiguration(await readAsString());
    } on FormatException {
      throw UserException('Invalid hook configuration at $path.');
    }
  }

  Json _decodeConfiguration(String contents) {
    final decoded = jsonDecode(contents);
    if (decoded is! Map) {
      throw UserException('Invalid hook configuration at $path.');
    }
    final hooks = decoded['hooks'];
    if (hooks == null || hooks is Map) {
      return decoded.objectOrEmpty;
    }
    throw UserException('Invalid hook configuration at $path.');
  }
}
