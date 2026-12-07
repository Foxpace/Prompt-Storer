import 'dart:io';
import 'dart:typed_data';

import 'package:prompt_storer/src/archive/archive_keys.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/capture/source_paths.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:prompt_storer/src/platform/desktop_platform.dart';
import 'package:prompt_storer/src/support/user_exception.dart';
import 'package:test/test.dart';

const _fileName = 'archive.sqlite3';

void main() {
  test('Given a Windows profile and local app data path, when paths are resolved, then provider and archive roots are distinct', () {
    // Given
    final desktop = _windowsPaths(
      _profileEnvironment,
      current: r'C:\Work\Project',
    );
    final sources = SourcePaths(desktop, File.new, Directory.new);

    // When
    final archive = desktop.archiveFile(_fileName);
    final claude = sources.providerConfigDirectory(Provider.claude);
    final codex = sources.transcriptRoots(Provider.codex);
    final keys = ArchiveKeyStore.forPlatform(desktop, _unusedKeyGenerator);

    // Then
    expect(archive, r'D:\App Data\prompt-storer\archive.sqlite3');
    expect(claude, r'C:\Users\Agent Name\.claude');
    expect(codex, [
      r'C:\Work\Custom Codex\sessions',
      r'C:\Work\Custom Codex\archived_sessions',
    ]);
    expect(keys, isA<WindowsArchiveKeyStore>());
  });

  test('Given a relative Claude subagent path on Windows, when resolved, then it has an absolute path and parent session', () {
    // Given
    final desktop = _windowsPaths(
      _profileEnvironment,
      current: r'C:\Work\Project',
    );
    final sources = SourcePaths(desktop, File.new, Directory.new);

    // When
    final transcript = sources.explicitTranscript(
      Provider.claude,
      r'.\session/SUBAGENTS\child.jsonl',
    );

    // Then
    expect(transcript.path, r'C:\Work\Project\session\SUBAGENTS\child.jsonl');
    expect(transcript.parentId, 'session');
  });

  test('Given Windows database and key overrides, when resolved, then the relative path is expanded and the key override is used', () {
    // Given
    final environment = {
      ..._fallbackEnvironment,
      'PROMPT_STORER_KEY': 'encoded-key',
    };
    final desktop = _windowsPaths(environment);

    // When
    final defaultPath = desktop.archiveFile(_fileName);
    environment['PROMPT_STORER_DB'] = 'archive data/archive.db';
    final customPath = desktop.archiveFile(_fileName);
    final keys = ArchiveKeyStore.forPlatform(desktop, _unusedKeyGenerator);

    // Then
    expect(
      defaultPath,
      r'D:\Users\Me\AppData\Local\prompt-storer\archive.sqlite3',
    );
    expect(customPath, r'C:\Work\archive data\archive.db');
    expect(keys, isA<EnvironmentArchiveKeyStore>());
  });

  for (final directory in _invalidDatabaseOverrides) {
    test(
      'Given a Windows directory override of $directory, when the archive path is resolved, then the override is rejected',
      () {
        // Given
        final desktop = _windowsPaths({
          ..._fallbackEnvironment,
          'PROMPT_STORER_DB': directory,
        });

        // When
        String resolve() => desktop.archiveFile(_fileName);

        // Then
        expect(resolve, throwsA(isA<UserException>()));
      },
    );
  }

  test('Given XDG_DATA_HOME on Linux, when the archive path is resolved, then absolute values are used and relative values fall back to HOME', () {
    // Given
    final environment = {..._linuxEnvironment};
    final desktop = DesktopPaths.forPlatform(
      DesktopPlatform.linux,
      environment,
      current: '/work',
    );

    // When
    final xdgPath = desktop.archiveFile(_fileName);
    environment['XDG_DATA_HOME'] = 'relative/data';
    final homePath = desktop.archiveFile(_fileName);
    final keys = ArchiveKeyStore.forPlatform(desktop, _unusedKeyGenerator);

    // Then
    expect(xdgPath, '/mnt/user-data/prompt-storer/archive.sqlite3');
    expect(homePath, '/home/me/.local/share/prompt-storer/archive.sqlite3');
    expect(keys, isA<SecretServiceArchiveKeyStore>());
  });

  test('Given Windows profile and drive settings, when home is resolved, then it uses the qualified profile or drive fallback', () {
    // Given
    final environment = {
      ..._fallbackEnvironment,
      'USERPROFILE': r'D:\Profiles\Me',
      'HOMEDRIVE': 'C:',
    };
    final desktop = _windowsPaths(environment);

    // When
    final profile = desktop.home;
    environment['USERPROFILE'] = r'\Profiles\Me';
    final fallback = desktop.home;
    environment.remove('HOMEDRIVE');

    // Then
    expect(profile, r'D:\Profiles\Me');
    expect(fallback, r'C:\Users\Me');
    expect(() => desktop.home, throwsA(isA<UserException>()));
  });

  test('Given a macOS home directory, when archive settings are resolved, then they use Application Support and Keychain', () {
    // Given
    final desktop = DesktopPaths.forPlatform(DesktopPlatform.macOS, {
      'HOME': '/Users/me',
    }, current: '/work');

    // When
    final archive = desktop.archiveFile(_fileName);
    final keys = ArchiveKeyStore.forPlatform(desktop, _unusedKeyGenerator);

    // Then
    expect(
      archive,
      '/Users/me/Library/Application Support/prompt-storer/archive.sqlite3',
    );
    expect(keys, isA<KeychainArchiveKeyStore>());
  });
}

const _profileEnvironment = {
  'USERPROFILE': r'C:\Users\Agent Name',
  'LOCALAPPDATA': r'D:\App Data',
  'CODEX_HOME': '../Custom Codex',
};
const _linuxEnvironment = {
  'HOME': '/home/me',
  'XDG_DATA_HOME': '/mnt/user-data',
};
const _fallbackEnvironment = {'HOMEDRIVE': 'D:', 'HOMEPATH': r'\Users\Me'};
const _invalidDatabaseOverrides = [
  'archive data/',
  'archive data\\',
  r'C:\',
  r'\\server\share',
];

DesktopPaths _windowsPaths(
  Map<String, String> environment, {
  String current = r'C:\Work',
}) => DesktopPaths.forPlatform(
  DesktopPlatform.windows,
  environment,
  current: current,
);

Uint8List _unusedKeyGenerator() =>
    throw StateError('Unexpected key generation');
