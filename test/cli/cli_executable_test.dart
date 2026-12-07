import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/platform/desktop_platform.dart';
import 'package:test/test.dart';

import '../support/cli_fixture.dart';

void main() {
  test('Given sync with a file and no provider, when the CLI runs, then it reports the usage error on stderr and exits 64', () async {
    // Given
    final cli = await CliFixture.create();
    const arguments = ['sync', '--file', 'example.jsonl'];

    // When
    final result = await cli.runExecutable(arguments);

    // Then
    expect(result.exitCode, 64);
    expect(result.stdout, isEmpty);
    expect(result.stderr, 'prompt-storer: --file requires --provider.\n');
  });

  test('Given no archive, when list runs, then it reports the missing archive on stderr and exits 1', () async {
    // Given
    final cli = await CliFixture.create();

    // When
    final result = await cli.runExecutable(['list']);

    // Then
    expect(result.exitCode, 1);
    expect(result.stdout, isEmpty);
    expect(result.stderr, contains('Run prompt-storer init first.'));
  });

  for (final (label, key) in _invalidKeys) {
    test(
      'Given $label, when list opens the archive, then it rejects the key without printing it',
      () async {
        // Given
        final cli = await CliFixture.create(initialize: true);
        final environment = {'PROMPT_STORER_KEY': key};

        // When
        final result = await cli.runExecutable([
          'list',
        ], environment: environment);

        // Then
        expect(result.exitCode, 1);
        expect(result.stdout, isEmpty);
        expect(
          result.stderr,
          'prompt-storer: The archive key must contain 32 base64-encoded bytes.\n',
        );
      },
    );
  }

  test('Given a short ID shared by two providers, when show runs, then it asks for a provider prefix', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);
    await cli.seedTranscript(Provider.claude);

    // When
    final result = await cli.runExecutable(['show', 'example']);

    // Then
    expect(result.exitCode, 1);
    expect(result.stderr, contains('Session ID is ambiguous.'));
    expect(result.stderr, contains('Use the provider-prefixed ID from list.'));
  });

  test('Given a custom database path, when init and list run, then both use that database', () async {
    // Given
    final cli = await CliFixture.create();
    final (database, environment) = _customDatabase(cli);

    // When
    final initialized = await cli.runExecutable([
      'init',
    ], environment: environment);
    final listed = await cli.runExecutable(['list'], environment: environment);

    // Then
    expect(initialized.exitCode, 0, reason: '${initialized.stderr}');
    expect(initialized.stdout, contains(p.normalize(database.path)));
    expect(database.existsSync(), isTrue);
    expect(cli.databaseFile.existsSync(), isFalse);
    expect(listed.exitCode, 0, reason: '${listed.stderr}');
    expect(listed.stdout, contains('No matching sessions.'));
  });

  test('Given a custom database path, when the Codex hook is installed, then it embeds the path and omits the key', () async {
    // Given
    final cli = await CliFixture.create();
    final (database, environment) = _customDatabase(cli);
    final initialized = await cli.runExecutable([
      'init',
    ], environment: environment);
    expect(initialized.exitCode, 0, reason: '${initialized.stderr}');

    // When
    final installed = await _installCodexHook(cli, environment);
    final script = await _codexStopScript(cli);

    // Then
    expect(installed.exitCode, 0, reason: '${installed.stderr}');
    expect(script, startsWith(_archivePathOverride(database.path)));
    expect(script, isNot(contains('PROMPT_STORER_HOME')));
    expect(script, isNot(contains('PROMPT_STORER_KEY')));
    expect(script, isNot(contains(cli.storage.key)));
  });
}

const _invalidKeys = [
  ('an invalid base64 key', 'invalid!test-key'),
  ('an undersized key', 'dGVzdA=='),
];

(File, Map<String, String>) _customDatabase(CliFixture cli) {
  final database = cli.tempFile("custom storage/agent's history.sqlite3");
  return (
    database,
    {
      'PROMPT_STORER_DB': p.relative(database.path),
      'PROMPT_STORER_HOME': cli.tempFile('old-archive-directory').path,
      'CODEX_HOME': cli.configurationFile(Provider.codex).parent.path,
    },
  );
}

Future<ProcessResult> _installCodexHook(
  CliFixture cli,
  Map<String, String> environment,
) => cli.runExecutable([
  'install-hooks',
  '--provider',
  'codex',
  '--executable',
  cli.executable.path,
], environment: environment);

Future<String> _codexStopScript(CliFixture cli) async {
  final config = jsonDecode(
    await cli.configurationFile(Provider.codex).readAsString(),
  ) as Map;
  final hooks = config['hooks'] as Map;
  final stop = (hooks['Stop'] as List).single as Map;
  final handler = (stop['hooks'] as List).single as Map;
  return handler['command'] as String;
}

String _archivePathOverride(String path) {
  final absolute = p.normalize(p.absolute(path));
  return switch (DesktopPlatform.current) {
    DesktopPlatform.windows =>
      "\$env:PROMPT_STORER_DB = '${absolute.replaceAll("'", "''")}'; ",
    DesktopPlatform.macOS || DesktopPlatform.linux =>
      "PROMPT_STORER_DB='${absolute.replaceAll("'", "'\"'\"'")}' ",
  };
}
