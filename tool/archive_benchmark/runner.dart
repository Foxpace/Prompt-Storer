import 'dart:io';

import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/support/records.dart';

import 'codex_transcript.dart';
import 'fixture.dart';
import 'worker.dart';
import 'workload.dart';

const _readRepetitions = 3;
const _hookBurstSize = 3;

Future<void> runBenchmark(Workload workload, {required bool openOnly}) async {
  final root = await Directory.systemTemp.createTemp(
    'prompt-storer-benchmark-',
  );
  try {
    final fixture = BenchmarkFixture(root.path);
    await _seedArchive(fixture, workload);
    await _benchmarkReads(fixture, workload, openOnly: openOnly);
    if (!openOnly) {
      await _benchmarkHooks(fixture, workload);
    }
  } finally {
    await root.delete(recursive: true);
  }
}

Future<void> _seedArchive(BenchmarkFixture fixture, Workload workload) async {
  stdout.writeln(
    '${workload.name}: ${workload.sessions} sessions, ${workload.events} events',
  );
  final seedTime = Stopwatch()..start();
  await fixture.seed(workload);
  final archiveBytes = await File(fixture.archive.databasePath).length();
  stdout.writeln(
    '  Seed time ${_seconds(seedTime.elapsedMicroseconds)} s, '
    'archive ${_mebibytes(archiveBytes)} MiB',
  );
}

Future<void> _benchmarkReads(
  BenchmarkFixture fixture,
  Workload workload, {
  required bool openOnly,
}) async {
  // Each read opens a fresh connection. The filesystem cache can stay warm.
  final lastSession = workload.sessions - 1;
  final reads = <Json>[];
  final repetitions = openOnly ? 1 : _readRepetitions;
  for (var index = 0; index < repetitions; index++) {
    final sample = await runReadWorker(fixture.root, lastSession);
    final countsMatch =
        sample['sessions'] == workload.sessions &&
        sample['events'] == workload.eventsPerSession;
    if (!countsMatch) {
      throw StateError('The read returned unexpected record counts: $sample');
    }
    reads.add(sample);
  }
  _printReadSamples(reads, openOnly: openOnly);
}

void _printReadSamples(List<Json> reads, {required bool openOnly}) {
  final statistic = openOnly ? '' : ' median';
  stdout.writeln('  Open$statistic ${_seconds(_median(reads, 'openUs'))} s');
  stdout.writeln(
    '  List sessions after open ${_milliseconds(_median(reads, 'listUs'))} ms',
  );
  stdout.writeln(
    '  Find one session’s events after open '
    '${_milliseconds(_median(reads, 'eventsUs'))} ms',
  );
  stdout.writeln(
    '  Read process peak RSS$statistic '
    '${_mebibytes(_median(reads, 'peakBytes'))} MiB',
  );
}

Future<void> _benchmarkHooks(
  BenchmarkFixture fixture,
  Workload workload,
) async {
  final lastSession = workload.sessions - 1;
  final singleTurn = workload.turnsPerSession;
  await fixture.appendTurn(lastSession, singleTurn, workload.eventsPerTurn);
  final hook = await runHookWorker(fixture.root, lastSession, singleTurn);
  stdout.writeln(
    '  Single hook ${_seconds(hook['processUs'] as int)} s, '
    'peak RSS ${_mebibytes(hook['peakBytes'] as int)} MiB',
  );

  final burstSessions = [
    for (var index = 0; index < _hookBurstSize; index++) lastSession - index,
  ];
  final burstTurn = singleTurn + 1;
  for (final session in burstSessions) {
    await fixture.appendTurn(session, burstTurn, workload.eventsPerTurn);
  }
  final burst = await Future.wait([
    for (final session in burstSessions)
      runHookWorker(fixture.root, session, burstTurn),
  ]);
  final completions = burst.map((sample) => sample['processUs'] as int).toList()
    ..sort();
  stdout.writeln(
    '  $_hookBurstSize simultaneous hooks finish in '
    '${completions.map(_seconds).join(', ')} s',
  );
  await _checkHookImports(fixture.archive, workload, burstSessions);
}

Future<void> _checkHookImports(
  Archive archive,
  Workload workload,
  List<int> sessions,
) => archive.withDatabase((database) async {
  final lastSession = workload.sessions - 1;
  for (final session in sessions) {
    final events = await database.listSessionEvents(
      'codex:${codexSessionId(session)}',
    );
    final addedTurns = session == lastSession ? 2 : 1;
    // Each added turn also produces a separate Stop hook row.
    final expectedEvents =
        workload.eventsPerSession + addedTurns * (workload.eventsPerTurn + 1);
    if (events.length != expectedEvents) {
      throw StateError(
        'Hook workers did not import all rows for session $session.',
      );
    }
  }
});

int _median(List<Json> samples, String metric) {
  final values = samples.map((sample) => sample[metric] as int).toList()
    ..sort();
  return values[values.length ~/ 2];
}

String _seconds(int microseconds) =>
    (microseconds / 1000000).toStringAsFixed(3);
String _milliseconds(int microseconds) =>
    (microseconds / 1000).toStringAsFixed(1);
String _mebibytes(int bytes) => (bytes / (1024 * 1024)).toStringAsFixed(1);
