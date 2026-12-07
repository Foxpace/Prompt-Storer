import 'dart:io';
import 'dart:math';

import '../archive/archive.dart';
import '../archive/archive_database.dart';
import '../capture/importer.dart';
import '../capture/source.dart';
import '../capture/source_paths.dart';
import 'hook_notification.dart';
import 'hook_transport.dart';

typedef HookDispatch = Future<void> Function(Provider, HookNotification);

class HookCapture {
  const HookCapture(this._dispatch, this._collector, this._now);

  final HookDispatch _dispatch;
  final HookCollector _collector;
  final DateTime Function() _now;

  Future<void> notify(
    Provider provider,
    String event,
    Stream<List<int>> input,
  ) async {
    final hook = await readHookNotification(input, event, _now);
    if (hook == null) {
      return;
    }
    try {
      await _dispatch(provider, hook);
    } on ProcessException {
      // Capture is advisory. The next sync can recover transcript data.
    }
  }

  Future<void> collect(Provider provider, String? input) async {
    final hook = decodeHookWorkerRecord(input);
    if (hook != null) {
      await _collector.collect(provider, hook);
    }
  }
}

class HookCollector {
  const HookCollector(
    this._archive,
    this._transcripts,
    this._waitForTranscript,
  );

  final Archive _archive;
  final HookTranscripts _transcripts;
  final Future<void> Function() _waitForTranscript;

  Future<void> collect(Provider provider, HookNotification notification) async {
    await _waitForTranscript();
    final hintedSource = await _transcripts.findHint(provider, notification);
    await _archive.withDatabase((database) async {
      await database.saveHookNotification(provider, notification);
      await _transcripts.importTranscripts(database, provider, (
        sessionId: notification.sessionId,
        hint: hintedSource,
      ));
    }, write: true);
  }
}

class HookTranscripts {
  const HookTranscripts(this._paths, this._importer);

  final SourcePaths _paths;
  final TranscriptImporter _importer;

  Future<Source?> findHint(Provider provider, HookNotification notification) =>
      _paths.findHookTranscript(provider, notification.transcriptPath);

  Future<void> importTranscripts(
    ArchiveDatabase database,
    Provider provider,
    ({String sessionId, Source? hint}) session,
  ) async {
    final hintedSource = session.hint;
    if (hintedSource != null) {
      await _importer.importSource(database, hintedSource);
    }
    final shouldDiscover =
        hintedSource == null || provider.transcriptLayout.discoverAlongsideHint;
    if (!shouldDiscover) {
      return;
    }
    await for (final source in _paths.discoverTranscripts(
      provider,
      sessionId: session.sessionId,
    )) {
      if (source.path != hintedSource?.path) {
        await _importer.importSource(database, source);
      }
    }
  }
}

Future<void> waitForTranscriptFlush(Random random) {
  // Hooks can fire before the transcript has been flushed. Stagger workers
  // from nearby hooks so they are less likely to compete for the archive lock.
  const minimumDelayMs = 350;
  const jitterMs = 150;
  return Future<void>.delayed(
    Duration(milliseconds: minimumDelayMs + random.nextInt(jitterMs)),
  );
}
