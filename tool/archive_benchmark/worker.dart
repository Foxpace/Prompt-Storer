import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/capture/source_paths.dart';
import 'package:prompt_storer/src/hooks/hook_capture.dart';
import 'package:prompt_storer/src/hooks/hook_notification.dart';
import 'package:prompt_storer/src/hooks/hook_transport.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:prompt_storer/src/support/records.dart';

import 'codex_transcript.dart';
import 'fixture.dart';

Future<Json> runReadWorker(String root, int session) =>
    _runWorker(root, 'read', '$session');

Future<Json> runHookWorker(String root, int session, int turn) =>
    _runWorker(root, 'hook', '$session:$turn');

Future<Json> _runWorker(String root, String operation, String target) async {
  final clock = Stopwatch()..start();
  final result = await Process.run(Platform.resolvedExecutable, [
    '--worker',
    operation,
    root,
    target,
  ]);
  if (result.exitCode != 0) {
    throw StateError('$operation failed: ${result.stderr}');
  }
  final processUs = clock.elapsedMicroseconds;
  return {
    ...JsonValue(jsonDecode(result.stdout as String)).objectOrEmpty,
    'processUs': processUs,
  };
}

Future<void> measureWorker(String operation, String root, String target) async {
  final fixture = BenchmarkFixture(root);
  final sample = switch (operation) {
    'hook' => await _measureHookWorker(fixture, target),
    _ => await _measureReadWorker(fixture.archive, int.parse(target)),
  };
  stdout.writeln(jsonEncode({...sample, 'peakBytes': ProcessInfo.maxRss}));
}

Future<Json> _measureHookWorker(BenchmarkFixture fixture, String target) async {
  final [session, turn] = target.split(':').map(int.parse).toList();
  final desktop = DesktopPaths.local(
    environment: {'CODEX_HOME': fixture.codexHome},
  );
  final paths = SourcePaths(desktop, File.new, Directory.new);
  final collector = HookCollector(
    fixture.archive,
    HookTranscripts(paths, fixture.importer),
    () => waitForTranscriptFlush(Random()),
  );
  final stoppedAt = codexTurnTime(
    session,
    turn,
  ).add(const Duration(minutes: 1));
  final hook = HookNotification(
    sessionId: codexSessionId(session),
    event: 'Stop',
    at: stoppedAt.toUtcTimestamp(),
    turnId: 'turn-$turn',
    transcriptPath: fixture.transcript(session).path,
  );
  final capture = HookCapture(
    (_, _) async => throw StateError('Unexpected hook dispatch'),
    collector,
    DateTime.now,
  );
  await capture.collect(Provider.codex, encodeHookWorkerRecord(hook));
  return {};
}

Future<Json> _measureReadWorker(Archive archive, int session) {
  final clock = Stopwatch()..start();
  return archive.withDatabase((database) async {
    final openedAt = clock.elapsedMicroseconds;
    final sessions = await database.listSessions();
    final listedAt = clock.elapsedMicroseconds;
    final events = await database.listSessionEvents(
      'codex:${codexSessionId(session)}',
    );
    return {
      'openUs': openedAt,
      'listUs': listedAt - openedAt,
      'eventsUs': clock.elapsedMicroseconds - listedAt,
      'sessions': sessions.length,
      'events': events.length,
    };
  });
}
