import 'dart:io';

import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/hooks/hook_notification.dart';
import 'package:prompt_storer/src/hooks/hook_transport.dart';
import 'package:prompt_storer/src/hooks/provider_hook_format.dart';
import 'package:test/test.dart';

import '../support/cli_fixture.dart';

void main() {
  test('Given no Claude settings file, when hook installation is previewed, then it prints the config without writing it', () async {
    // Given
    final cli = await CliFixture.create();
    final configuration = cli.configurationFile(Provider.claude);

    // When
    final result = await cli.run(_installArguments(cli, preview: true));

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('SessionStart'));
    expect(result.output, contains('--managed-by-prompt-storer'));
    expect(configuration.existsSync(), isFalse);
  });

  test('Given an initialized archive, when hooks are installed for Claude, then only its configuration is written', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);

    // When
    final result = await cli.run(_installArguments(cli));

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('claude: installed'));
    expect(
      await cli.configurationFile(Provider.claude).readAsString(),
      contains('--managed-by-prompt-storer'),
    );
    expect(cli.configurationFile(Provider.codex).existsSync(), isFalse);
  });

  test('Given installed Claude hooks, when uninstall runs, then it removes the managed entries', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.run(_installArguments(cli));

    // When
    final result = await cli.run(['uninstall-hooks', '--provider', 'claude']);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('claude: removed'));
    expect(
      await cli.configurationFile(Provider.claude).readAsString(),
      isNot(contains('--managed-by-prompt-storer')),
    );
  });

  test('Given an archived session and installed hooks, when doctor runs, then it reports both', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);
    await cli.run(_installArguments(cli));

    // When
    final result = await cli.run(['doctor']);

    // Then
    expect(result.exitCode, 0);
    expect(
      result.output,
      contains('Encrypted archive readable with 1 sessions.'),
    );
    expect(result.output, contains('claude: 3 capture hooks'));
  });

  test(
    'Given no archive, when doctor runs, then it asks for initialization',
    () async {
      // Given
      final cli = await CliFixture.create();

      // When
      final result = await cli.run(['doctor']);

      // Then
      expect(result.exitCode, 1);
      expect(result.output, contains('Run prompt-storer init first.'));
    },
  );

  test('Given a Codex notification, when the hook reads it, then it dispatches the normalized record', () async {
    // Given
    final cli = await CliFixture.create();
    final input = await File('test/fixtures/hooks/provider-notification.json')
        .readAsString();

    // When
    final result = await cli.run([
      'hook',
      'codex',
      'SessionStart',
      managedHookMarker,
    ], input: input);

    // Then
    expect(result.exitCode, 0);
    final call = cli.workerCalls.single;
    expect(call.provider, Provider.codex);
    expect(call.notification.sessionId, 'hook-example');
    expect(call.notification.model, 'test-model');
    expect(call.notification.turnId, 'turn-example');
    expect(call.notification.permissionMode, 'ask');
  });

  test('Given malformed hook JSON, when the hook reads it, then it exits successfully without dispatching', () async {
    // Given
    final cli = await CliFixture.create();
    const invalidJson = '{';

    // When
    final result = await cli.run([
      'hook',
      'codex',
      'SessionStart',
    ], input: invalidJson);

    // Then
    expect(result.exitCode, 0);
    expect(cli.workerCalls, isEmpty);
  });

  test('Given a legacy worker record, when collected, then the session and end reason are saved', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    final rawJson = await File('test/fixtures/hooks/legacy-worker.json')
        .readAsString();

    // When
    final result = await cli.run([
      'collect-hook',
      'codex',
    ], workerRecord: rawJson);

    // Then
    expect(result.exitCode, 0);
    final listed = await cli.run(['list', '--json', '--provider', 'codex']);
    expect(listed.output, contains('"sessionId":"hook-example"'));
    expect(listed.output, contains('"endReason":"complete"'));
  });

  test('Given an encoded worker record with a transcript path, when collected, then the archive shows the hook and reply', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    final transcript = await cli.copyCodexRollout();
    final workerRecord = _workerRecordFor(transcript);

    // When
    final result = await cli.run([
      'collect-hook',
      'codex',
    ], workerRecord: workerRecord);
    final session = await cli.run(['show', 'codex:example']);

    // Then
    expect(result.exitCode, 0);
    expect(session.output, contains('A private reply.'));
    expect(session.output, contains('SessionEnd'));
  });

  test('Given an unsupported hook event, when the hook runs, then it exits successfully without dispatching', () async {
    // Given
    final cli = await CliFixture.create();
    const payload = '{"session_id":"hook-example"}';

    // When
    final result = await cli.run(['hook', 'codex', 'unknown'], input: payload);

    // Then
    expect(result.exitCode, 0);
    expect(cli.workerCalls, isEmpty);
  });
}

List<String> _installArguments(CliFixture cli, {bool preview = false}) => [
  'install-hooks',
  '--provider',
  'claude',
  '--executable',
  cli.executable.path,
  if (preview) '--print',
];

String _workerRecordFor(File transcript) => encodeHookWorkerRecord(
  HookNotification(
    sessionId: 'example',
    event: 'SessionEnd',
    at: '2026-12-06T12:05:00Z',
    transcriptPath: transcript.path,
  ),
);
