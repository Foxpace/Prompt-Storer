import 'dart:convert';
import 'dart:io';

import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/archive/archive_keys.dart';
import 'package:prompt_storer/src/archive/event_records.dart';
import 'package:prompt_storer/src/capture/projection_fields.dart';
import 'package:prompt_storer/src/platform/desktop_platform.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:test/test.dart';

import '../fixtures/capture/command_labels.dart';
import '../support/capture_fixture.dart';
import '../support/test_archive.dart';

void main() {
  for (final (command, expectedLabel) in commandLabelCases) {
    test(
      'Given a recorded command, when summarized, then its label is $expectedLabel',
      () {
        // Given
        final recordedCommand = command;

        // When
        final label = recordedCommand.commandLabel;

        // Then
        expect(label, expectedLabel);
      },
    );
  }

  test('Given a Windows Git command, when summarized, then the label is git status', () {
    // Given
    const arguments = [
      r'C:\Program Files\PowerShell\7\pwsh.exe',
      '-Command',
      r'"C:\Program Files\Git\bin\git.exe" status --private-argument',
    ];

    // When
    final label = arguments.commandLabel;

    // Then
    expect(label, 'git status');
  });

  test('Given a Codex transcript, when imported, then full messages retain transcript order', () async {
    // Given
    final fixture = await CaptureFixture.create();
    final source = await fixture.codex();

    // When
    final result = await fixture.importSource(source);
    final session = await fixture.session('codex:t1');
    final events = await fixture.events(session.key);

    // Then
    expect(result.invalidLines, 0);
    expect(session.branch, 'main');
    expect(session.models, ['gpt-test']);
    expect(events.whereType<MessageEvent>().map((event) => event.text), [
      'Private prompt\nSecond line',
      'Private response',
    ]);
  });

  test('Given Codex tool and usage events, when imported, then the archive keeps summaries and usage', () async {
    // Given
    final fixture = await CaptureFixture.create();
    final source = await fixture.codex();

    // When
    await fixture.importSource(source);
    final events = await fixture.events('codex:t1');

    // Then
    final tool = _onlyTool(events);
    expect(tool.command, 'git status');
    expect(tool.exitCode, 0);
    expect(events.whereType<UsageEvent>().single.reasoningTokens, 2);
    expect(jsonEncode(events), isNot(contains('BULKY RAW OUTPUT')));
    expect(jsonEncode(events), isNot(contains('hidden-argument')));
  });

  test('Given an imported Codex transcript, when reimported, then no events are written', () async {
    // Given
    final fixture = await CaptureFixture.create();
    final source = await fixture.codex();
    await fixture.importSource(source);

    // When
    final repeated = await fixture.importSource(source);

    // Then
    expect(repeated.events, 0);
  });

  test('Given an archived session, when exported as metadata, then JSONL rows are versioned and redacted', () async {
    // Given
    final fixture = await CaptureFixture.create();
    await fixture.importSource(await fixture.codex());
    final session = await fixture.session('codex:t1');
    final events = await fixture.events(session.key);
    final output = fixture.tempFile('metadata.jsonl');

    // When
    await fixture.writeMetadataExport(session, output);
    final rows = (await output.readAsLines()).map(jsonDecode).toList();

    // Then
    expect(rows.first, {
      'schemaVersion': 1,
      'record': 'session',
      ...session.toJson(),
      'counts': _codexEventCounts,
    });
    expect(rows.skip(1), events.map(_metadataRow));
  });

  test('Given an archived session, when exported to a file, then the file is private and protected from overwrite', () async {
    // Given
    final fixture = await CaptureFixture.create();
    await fixture.importSource(await fixture.codex());
    final session = await fixture.session('codex:t1');
    final output = fixture.tempFile('metadata.jsonl');

    // When
    await fixture.writeMetadataExport(session, output);
    final overwrite = fixture.writeMetadataExport(session, output);

    // Then
    await expectLater(overwrite, throwsA(isA<FileSystemException>()));
    if (DesktopPlatform.current
        case DesktopPlatform.macOS || DesktopPlatform.linux) {
      expect(output.statSync().mode & 0x1ff, 0x180);
    }
  });

  test('Given encrypted prompts, when opened with the wrong key, then the archive rejects access and preserves the file', () async {
    // Given
    final fixture = await CaptureFixture.create();
    await fixture.importSource(await fixture.codex());
    final file = File(fixture.storage.archive.databasePath);
    final bytes = await file.readAsBytes();
    final wrongKey = Archive(
      file.path,
      keys: _wrongKey,
      storage: testArchiveStorage,
    );

    // When
    final open = wrongKey.withDatabase((_) async {});

    // Then
    await expectLater(open, throwsA(isA<DatabaseException>()));
    expect(latin1.decode(bytes), isNot(startsWith('SQLite format 3')));
    expect(latin1.decode(bytes), isNot(contains('Private prompt')));
    expect(await file.readAsBytes(), bytes);
  });

  test('Given a partial Claude tool result, when its line is completed and imported, then the tool outcome is recorded', () async {
    // Given
    final fixture = await CaptureFixture.create();
    final source = await fixture.claudeWithPartialResult();

    // When
    final first = await fixture.importSource(source);
    final pending = _onlyTool(await fixture.events('claude:parent'));
    await fixture.completeClaudeResult(source);
    await fixture.importSource(source);
    final events = await fixture.events('claude:parent');

    // Then
    expect(first.invalidLines, 0);
    expect(pending.command, 'dart test');
    expect(pending.outcome, isNull);
    final tool = _onlyTool(events);
    expect(tool.outcome, 'error');
    expect(tool.durationMs, 1000);
    expect(jsonEncode(events), isNot(contains('TOOL RESULT BODY')));
  });

  test('Given a Claude subagent transcript, when imported, then its reply is attached to the parent session', () async {
    // Given
    final fixture = await CaptureFixture.create();
    await fixture.importSource(await fixture.claudeWithPartialResult());
    final agent = await fixture.claudeAgent();

    // When
    await fixture.importSource(agent);
    final events = await fixture.events('claude:parent');

    // Then
    final reply = events.whereType<MessageEvent>().singleWhere(
      (event) => event.text == 'Subagent reply.',
    );
    expect(reply.agentId, 'agent-worker');
  });

  test('Given a Copilot transcript and workspace, when imported, then tool events merge and workspace metadata is stored', () async {
    // Given
    final fixture = await CaptureFixture.create();
    final source = await fixture.copilot();

    // When
    await fixture.importSource(source);
    final session = await fixture.session('copilot:cp1');
    final events = await fixture.events(session.key);

    // Then
    expect(session.title, 'Bug triage');
    expect(session.branch, 'feature/example');
    final tool = _onlyTool(events);
    expect(tool.durationMs, 1000);
    expect(tool.paths, ['test/example.dart']);
    expect(jsonEncode(events), isNot(contains('IGNORED RESULT')));
  });

  test('Given Copilot usage events, when imported, then request and session scopes are preserved', () async {
    // Given
    final fixture = await CaptureFixture.create();
    final source = await fixture.copilot();

    // When
    await fixture.importSource(source);
    final usage = (await fixture.events('copilot:cp1')).whereType<UsageEvent>();

    // Then
    expect(usage.map((event) => event.scope), [
      'request',
      'session_snapshot',
      'session_snapshot',
    ]);
    expect(
      usage.singleWhere((event) => event.nanoAiu == 5).model,
      'test-model',
    );
  });
}

final _wrongKey = EnvironmentArchiveKeyStore(base64Encode(List.filled(32, 14)));

const _codexEventCounts = {
  'userMessages': 1,
  'assistantMessages': 1,
  'toolCalls': 1,
  'failedTools': 0,
  'turnsWithIds': 1,
};

Map<String, Object?> _metadataRow(ArchiveEvent event) => {
  'schemaVersion': 1,
  'record': 'event',
  ...event.toJson()
    ..remove('sourceOrder')
    ..remove('text')
    ..remove('errorSummary'),
};

ToolEvent _onlyTool(List<ArchiveEvent> events) =>
    events.whereType<ToolEvent>().single;
