import 'dart:io';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../archive/archive.dart';
import '../capture/source.dart';
import '../hooks/config.dart';
import '../platform/path_extensions.dart';
import '../support/user_exception.dart';

class HookSetup {
  const HookSetup(this._archive, this._hooks, this._console);

  final Archive _archive;
  final Hooks _hooks;
  final ({IOSink output, String cliPath}) _console;

  Future<void> install({
    required bool preview,
    Provider? provider,
    String? cliPath,
  }) async {
    final resolvedCliPath = _resolveCliPath(cliPath);
    if (!preview) {
      await _archive.withDatabase((_) async {});
    }
    await _configureHooks(provider, cliPath: resolvedCliPath, preview: preview);
  }

  Future<void> uninstall(Provider? provider) => _configureHooks(provider);

  String _resolveCliPath(String? path) {
    final cliPath = _hooks.paths.desktop.absolute(path ?? _console.cliPath);
    final isCompiledExecutable =
        !cliPath.isDartRuntime && _hooks.paths.fileAt(cliPath).existsSync();
    if (!isCompiledExecutable) {
      throw const UserException(
        'Build the CLI and pass its executable path to --executable.',
      );
    }
    return cliPath;
  }

  Future<void> _configureHooks(
    Provider? provider, {
    String? cliPath,
    bool preview = false,
  }) async {
    final selectedProviders = provider == null ? Provider.values : [provider];
    // Validate all selected configuration files before writing any of them.
    final configurations = {
      for (final selectedProvider in selectedProviders)
        selectedProvider: await _hooks.renderConfiguration(
          selectedProvider,
          cliPath: cliPath,
        ),
    };
    for (final configuration in configurations.entries) {
      final MapEntry(key: provider, value: config) = configuration;
      if (preview) {
        _console.output.write(Hooks.formatConfiguration(config));
        continue;
      }
      await _hooks.writeConfiguration(provider, config);
      final hookChange = cliPath == null ? 'removed' : 'installed';
      _console.output.writeln(
        '${provider.name}: $hookChange at ${_hooks.configurationFile(provider).path}',
      );
    }
  }

  Future<int> doctor() async {
    final (status, archiveNote) = await _checkArchiveSetup();
    final notes = [archiveNote];
    for (final provider in Provider.values) {
      notes.add(await _describeProviderSetup(provider));
    }
    _console.output.writeln(notes.join('\n'));
    return status;
  }

  Future<(int, String)> _checkArchiveSetup() async {
    try {
      return (0, await _describeReadableArchive());
    } on UserException catch (error) {
      return (1, 'Archive: ${error.message}');
    } on DatabaseException {
      return (1, 'Archive: cannot decrypt or open the database.');
    }
  }

  Future<String> _describeReadableArchive() async {
    final sessionCount = await _archive.withDatabase(
      (database) => database.countSessions(),
    );
    return 'Encrypted archive readable with $sessionCount sessions.';
  }

  Future<String> _describeProviderSetup(Provider provider) async {
    final paths = _hooks.paths;
    final existingRoots = paths
        .transcriptRoots(provider)
        .where((path) => paths.directoryAt(path).existsSync())
        .toList();
    final installedHooks = await _hooks.countManagedHooks(provider);
    final rootsLabel = existingRoots.isEmpty
        ? 'not found'
        : existingRoots.join(', ');
    return '${provider.name}: $installedHooks capture hooks, transcript roots $rootsLabel.';
  }
}
