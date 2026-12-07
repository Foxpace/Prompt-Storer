import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/archive/archive.dart';
import 'package:prompt_storer/src/archive/archive_database.dart';
import 'package:prompt_storer/src/archive/archive_keys.dart';
import 'package:prompt_storer/src/archive/archive_storage.dart';
import 'package:prompt_storer/src/archive/sql/archive_connection.dart';
import 'package:prompt_storer/src/capture/importer.dart';
import 'package:prompt_storer/src/capture/providers/providers.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:prompt_storer/src/platform/desktop_files.dart';
import 'package:prompt_storer/src/platform/desktop_paths.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'codex_transcript.dart';
import 'workload.dart';

class BenchmarkFixture {
  BenchmarkFixture(this.root)
    : archive = _createArchive(root),
      importer = providerTranscriptImporter(File.new);

  final String root;
  final Archive archive;
  final TranscriptImporter importer;
  late final codexHome = p.join(root, 'codex');

  File transcript(int session) => File(
    p.join(codexHome, 'sessions', 'rollout-${codexSessionId(session)}.jsonl'),
  );

  Future<void> seed(Workload workload) async {
    await transcript(0).parent.create(recursive: true);
    await archive.withDatabase((database) async {
      for (var session = 0; session < workload.sessions; session++) {
        await _seedSession(database, workload, session);
      }
    }, initialize: true);
  }

  Future<void> _seedSession(
    ArchiveDatabase database,
    Workload workload,
    int session,
  ) async {
    final file = transcript(session);
    await file.writeAsString(
      codexTranscript(
        session,
        turns: workload.turnsPerSession,
        eventsPerTurn: workload.eventsPerTurn,
      ),
    );
    final result = await importer.importSource(
      database,
      Source(Provider.codex, file.path),
    );
    final importedExpectedEvents =
        result.invalidLines == 0 && result.events == workload.eventsPerSession;
    if (!importedExpectedEvents) {
      throw StateError('Unexpected import counts for ${file.path}.');
    }
  }

  Future<void> appendTurn(int session, int turn, int eventCount) async {
    final file = transcript(session);
    await file.writeAsString(
      codexTurn(session, turn, eventCount),
      mode: FileMode.append,
    );
  }
}

Archive _createArchive(String root) {
  final files = DesktopFiles.forPlatform(DesktopPaths.local());
  final storage = ArchiveStorage(
    files,
    ArchiveConnection(() {
      sqfliteFfiInit();
      return databaseFactoryFfi;
    }),
    DateTime.now,
  );
  // A fixed test key keeps each worker on the same synthetic archive.
  final key = EnvironmentArchiveKeyStore(base64Encode(List.filled(32, 63)));
  return Archive(
    p.join(root, 'archive', archiveDatabaseFileName),
    keys: key,
    storage: storage,
  );
}
