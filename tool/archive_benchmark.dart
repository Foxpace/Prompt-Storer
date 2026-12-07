import 'dart:io';

import 'package:prompt_storer/src/platform/path_extensions.dart';

import 'archive_benchmark/runner.dart';
import 'archive_benchmark/worker.dart';
import 'archive_benchmark/workload.dart';

Future<void> main(List<String> arguments) async {
  if (arguments.firstOrNull == '--worker') {
    await measureWorker(arguments[1], arguments[2], arguments[3]);
    return;
  }
  final openOnly = arguments.contains('--open-only');
  final workloads = _selectWorkloads(arguments);
  if (workloads.isEmpty) {
    stderr.writeln(
      'Usage: archive-benchmark [--open-only] [light|regular|heavy]',
    );
    exitCode = 64;
    return;
  }
  if (Platform.resolvedExecutable.isDartRuntime) {
    stderr.writeln(
      'Build this benchmark with dart build cli before running it.',
    );
    exitCode = 64;
    return;
  }
  for (final workload in workloads) {
    await runBenchmark(workload, openOnly: openOnly);
  }
}

List<Workload> _selectWorkloads(List<String> arguments) {
  final workloadNames = arguments
      .where((argument) => argument != '--open-only')
      .toList();
  return switch (workloadNames) {
    [] => Workload.values,
    [final name] =>
      Workload.values.where((workload) => workload.name == name).toList(),
    _ => [],
  };
}
