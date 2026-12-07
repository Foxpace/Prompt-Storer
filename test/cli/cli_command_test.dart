import 'package:args/command_runner.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:test/test.dart';

import '../fixtures/cli/invalid_invocations.dart';
import '../support/cli_fixture.dart';

void main() {
  test('Given a session and dates with mixed offsets, when list filters by date, then it matches using UTC', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);

    // When
    final result = await cli.run([
      'list',
      '--since',
      '2026-12-06T13:00:02+01:00',
      '--until',
      '2026-12-07',
    ]);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('codex:example'));
  });

  test('Given three forms of sync help, when each is invoked, then all print the same usage', () async {
    // Given
    final cli = await CliFixture.create();

    // When
    final leading = await cli.run(['--help', 'sync']);
    final trailing = await cli.run(['sync', '--help']);
    final helpCommand = await cli.run(['help', 'sync']);

    // Then
    expect(leading, trailing);
    expect(leading, helpCommand);
    expect(leading.output, contains('--backfill'));
  });

  for (final (label, arguments, message) in invalidInvocations) {
    test(
      'Given $label, when the CLI runs, then it reports a usage error',
      () async {
        // Given
        final cli = await CliFixture.create();

        // When
        final run = cli.run(arguments);

        // Then
        await expectLater(
          run,
          throwsA(
            isA<UsageException>().having(
              (error) => error.message,
              'message',
              contains(message),
            ),
          ),
        );
      },
    );
  }
}
