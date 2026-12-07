import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/capture/archive_sync.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/support/records.dart';
import 'package:test/test.dart';

import '../support/cli_fixture.dart';

void main() {
  test('Given no archive, when help runs, then usage prints without creating an archive', () async {
    // Given
    final cli = await CliFixture.create();

    // When
    final result = await cli.run(['--help']);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('Usage: prompt-storer'));
    expect(result.output, isNot(contains('watch')));
    expect(cli.databaseFile.existsSync(), isFalse);
  });

  test(
    'Given no archive, when init runs, then it creates an encrypted archive',
    () async {
      // Given
      final cli = await CliFixture.create();

      // When
      final result = await cli.run(['init']);

      // Then
      expect(result.exitCode, 0);
      expect(result.output, contains('Encrypted archive ready'));
      expect(cli.databaseFile.existsSync(), isTrue);
    },
  );

  test('Given an explicit Codex transcript, when sync runs, then it imports three events', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    final arguments = _codexSyncArguments();

    // When
    final result = await cli.run(arguments);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('Wrote or updated 3 events.'));
    expect(result.errors, isEmpty);
  });

  test('Given an archived rollout and unrelated JSONL, when Codex backfills, then only the rollout is imported', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await _seedArchivedRollouts(cli);

    // When
    final regular = await cli.run(_codexDiscovery);
    final backfill = await cli.run([..._codexDiscovery, '--backfill']);

    // Then
    expect(regular.exitCode, 0);
    expect(regular.output, contains('Scanned 0 transcripts.'));
    expect(backfill.exitCode, 0);
    expect(
      backfill.output,
      contains('Scanned 1 transcripts. Wrote or updated 3 events.'),
    );
  });

  test('Given a saved checkpoint, when the transcript is synced again, then no events are written', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);

    // When
    final result = await cli.run(_codexSyncArguments());

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('Wrote or updated 0 events.'));
  });

  test('Given a synced Codex rollout, when only its compressed copy is available on the next sync, then the checkpoint is reused', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    final plain = await cli.copyCodexRollout();
    if (!await _compressRollout(plain)) {
      markTestSkipped('zstd is unavailable');
      return;
    }

    // When
    final both = await cli.run(_codexDiscovery);
    await plain.delete();
    final compressedOnly = await cli.run(_codexDiscovery);

    // Then
    _expectCodexSync(both, events: 3);
    _expectCodexSync(compressedOnly, events: 0);
  });

  test('Given a compressed Codex rollout, when synced by path, then it imports three events', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    final plain = await cli.copyCodexRollout();
    if (!await _compressRollout(plain)) {
      markTestSkipped('zstd is unavailable');
      return;
    }

    // When
    final result = await cli.run([
      ..._codexDiscovery,
      '--file',
      '${plain.path}.zst',
    ]);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('Wrote or updated 3 events.'));
  });

  test('Given an unreadable file and invalid records, when sync runs, then it reports both issues and exits with an error', () async {
    // Given
    final cli = await CliFixture.create(syncReports: [_syncReport]);

    // When
    final result = await cli.run(['sync', '--provider', 'codex', '--backfill']);

    // Then
    expect(result.exitCode, 1);
    expect(result.output, contains('Wrote or updated 3 events.'));
    expect(result.errors, contains('Skipped 2 invalid JSONL records.'));
    expect(
      result.errors,
      contains('Could not read /fixtures/unreadable.jsonl.'),
    );
    expect(cli.syncRequests.single, (
      provider: Provider.codex,
      backfill: true,
      source: null,
    ));
  });

  test('Given an archived session, when list runs, then it shows the session key and project', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);

    // When
    final result = await cli.run(['list']);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('codex:example'));
    expect(result.output, contains('/projects/example'));
  });

  test('Given sessions from two providers, when list filters by Codex, then JSONL contains only the Codex session', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);
    await cli.seedTranscript(Provider.claude);

    // When
    final result = await cli.run(['list', '--json', '--provider', 'codex']);

    // Then
    expect(result.exitCode, 0);
    final session = _decodeJsonl(result.output).single;
    expect(session, containsPair('key', 'codex:example'));
  });

  test('Given sessions on both sides of a cutoff, when list uses --until, then only the earlier session appears', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);
    await cli.seedTranscript(Provider.claude);
    const cutoff = '2026-12-06T12:00:00Z';

    // When
    final result = await cli.run(['list', '--json', '--until', cutoff]);

    // Then
    expect(result.exitCode, 0);
    final session = _decodeJsonl(result.output).single;
    expect(session, containsPair('key', 'claude:example'));
  });

  test('Given an empty archive, when list runs, then it reports no matching sessions', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);

    // When
    final result = await cli.run(['list']);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, 'No matching sessions.\n');
  });

  test('Given an archived session, when show uses a short ID, then it renders the session as Markdown', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);

    // When
    final result = await cli.run(['show', 'example']);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('# codex:example'));
    expect(result.output, contains('> A private prompt.'));
  });

  test('Given an archived prompt, when show uses --metadata-only, then Markdown keeps counts and omits text', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);

    // When
    final result = await cli.run(['show', 'codex:example', '--metadata-only']);

    // Then
    expect(result.exitCode, 0);
    expect(result.output, contains('1 user, 1 assistant'));
    expect(result.output, isNot(contains('A private')));
  });

  test('Given an archived reply, when JSONL export targets stdout, then it writes the session and reply text', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);

    // When
    final result = await cli.run([
      'export',
      'codex:example',
      '--format',
      'jsonl',
    ]);

    // Then
    expect(result.exitCode, 0);
    final rows = _decodeJsonl(result.output);
    expect(rows.first, containsPair('record', 'session'));
    expect(rows.last, containsPair('text', 'A private reply.'));
  });

  test('Given an archived session, when metadata-only JSONL is exported to a file, then its event text is omitted', () async {
    // Given
    final cli = await CliFixture.create(initialize: true);
    await cli.seedTranscript(Provider.codex);
    final destination = cli.tempFile('metadata.jsonl');

    // When
    final result = await cli.run(_metadataExportArguments(destination.path));

    // Then
    expect(result.exitCode, 0);
    expect(result.output, isEmpty);
    final rows = _decodeJsonl(await destination.readAsString());
    expect(rows.first, containsPair('schemaVersion', 1));
    expect(rows.skip(1), everyElement(isNot(contains('text'))));
  });
}

List<String> _codexSyncArguments() => [
  'sync',
  '--provider',
  'codex',
  '--file',
  CliFixture.transcriptPath(Provider.codex),
];

List<String> _metadataExportArguments(String destination) => [
  'export',
  'codex:example',
  '--format',
  'jsonl',
  '--metadata-only',
  '-o',
  destination,
];

List<Json> _decodeJsonl(String output) => [
  for (final row in const LineSplitter().convert(output))
    JsonValue(jsonDecode(row)).objectOrEmpty,
];

const _codexDiscovery = ['sync', '--provider', 'codex'];

const _syncReport = SyncReport(
  files: 1,
  events: 3,
  invalid: 2,
  failedPaths: ['/fixtures/unreadable.jsonl'],
);

Future<void> _seedArchivedRollouts(CliFixture cli) async {
  final root = cli.paths.transcriptRoots(Provider.codex).last;
  await Directory(root).create(recursive: true);
  final fixture = File(CliFixture.transcriptPath(Provider.codex));
  await fixture.copy(p.join(root, 'rollout-example.jsonl'));
  await fixture.copy(p.join(root, 'unrelated.jsonl'));
}

Future<bool> _compressRollout(File plain) async {
  final ProcessResult result;
  try {
    result = await Process.run('zstd', [
      '--quiet',
      '-o',
      '${plain.path}.zst',
      '--',
      plain.path,
    ]);
  } on ProcessException {
    return false;
  }
  expect(result.exitCode, 0, reason: result.stderr.toString());
  return true;
}

void _expectCodexSync(CliResult result, {required int events}) {
  expect(result.exitCode, 0);
  expect(
    result.output,
    contains('Scanned 1 transcripts. Wrote or updated $events events.'),
  );
}
