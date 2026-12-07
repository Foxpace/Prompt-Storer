import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../archive/archive.dart';
import '../archive/archive_database.dart';
import 'import_models.dart';
import 'importer.dart';
import 'source.dart';
import 'source_paths.dart';

part 'archive_sync.freezed.dart';

typedef _TranscriptReader = Future<ImportResult?> Function(
  ArchiveDatabase database,
  Source source,
);

typedef _SyncPlan = ({
  Stream<Source> sources,
  _TranscriptReader readTranscript,
});

class ArchiveSync {
  const ArchiveSync({
    required this._archive,
    required this._paths,
    required this._importer,
  });

  final Archive _archive;
  final SourcePaths _paths;
  final TranscriptImporter _importer;

  Future<SyncReport> syncTranscripts({
    Provider? provider,
    bool backfill = false,
    Source? explicit,
  }) {
    final _SyncPlan plan = switch (explicit) {
      final source? => (
        sources: Stream.value(source),
        readTranscript: _importer.importSource,
      ),
      null => (
        sources: _discoverSources(provider, includeArchived: backfill),
        readTranscript: _readDiscoveredTranscript,
      ),
    };
    return _archive.withDatabase(
      (database) => _importSources(database, plan),
      write: true,
    );
  }

  Future<SyncReport> _importSources(
    ArchiveDatabase database,
    _SyncPlan plan,
  ) async {
    var importedFiles = 0;
    var writtenEvents = 0;
    var invalidLines = 0;
    final failedPaths = <String>[];
    await for (final source in plan.sources) {
      final imported = await plan.readTranscript(database, source);
      if (imported == null) {
        failedPaths.add(source.path);
        continue;
      }
      importedFiles++;
      writtenEvents += imported.events;
      invalidLines += imported.invalidLines;
    }
    return SyncReport(
      files: importedFiles,
      events: writtenEvents,
      invalid: invalidLines,
      failedPaths: failedPaths,
    );
  }

  Future<ImportResult?> _readDiscoveredTranscript(
    ArchiveDatabase database,
    Source source,
  ) async {
    try {
      return await _importer.importSource(database, source);
    } on FileSystemException {
      // A file found during discovery may move during sync, so continue scanning.
      return null;
    }
  }

  Stream<Source> _discoverSources(
    Provider? provider, {
    required bool includeArchived,
  }) async* {
    for (final selectedProvider
        in provider == null ? Provider.values : [provider]) {
      yield* _paths.discoverTranscripts(
        selectedProvider,
        archived: includeArchived,
      );
    }
  }
}

@freezed
abstract class SyncReport with _$SyncReport {
  const factory SyncReport({
    required int files,
    required int events,
    @Default(0) int invalid,
    @Default([]) List<String> failedPaths,
  }) = _SyncReport;
}
