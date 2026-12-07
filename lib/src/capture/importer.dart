import 'dart:convert';
import 'dart:io';

import '../archive/archive_database.dart';
import '../support/records.dart';
import 'import_batch.dart';
import 'import_models.dart';
import 'source.dart';
import 'transcript.dart';
import 'transcript_file.dart';

class TranscriptImporter {
  TranscriptImporter(Map<Provider, ProviderTranscriptImporter> providers)
    : _providers = Map.unmodifiable(providers);

  final Map<Provider, ProviderTranscriptImporter> _providers;

  Future<ImportResult> importSource(ArchiveDatabase archive, Source source) {
    final importer = _providers[source.provider];
    if (importer == null) {
      throw StateError('No transcript importer for ${source.provider.name}.');
    }
    return importer.importSource(archive, source);
  }
}

abstract class ProviderTranscriptImporter {
  const ProviderTranscriptImporter(this._eventFactory, this._fileAt);

  final TranscriptEventFactory _eventFactory;
  final File Function(String) _fileAt;

  Future<ImportResult> importSource(
    ArchiveDatabase archive,
    Source input,
  ) async {
    final path = await _fileAt(input.path).resolveSymbolicLinks();
    final source = Source(input.provider, path, parentId: input.parentId);
    return importFile(archive, source, _fileAt(path));
  }

  Future<ImportResult> importFile(
    ArchiveDatabase archive,
    Source source,
    File transcriptFile,
  ) async {
    final fileSize = await transcriptFile.length();
    if (fileSize == 0) {
      return const ImportResult(0, 0);
    }
    final file = TranscriptFile(
      transcriptFile,
      await transcriptFile.open(),
      fileSize,
    );
    try {
      return await _TranscriptImport(
        archive,
        source,
        file,
        _eventFactory,
      ).run();
    } finally {
      await file.close();
    }
  }
}

class _TranscriptImport {
  _TranscriptImport(
    this._archive,
    this._source,
    this._file,
    this._eventFactory,
  );

  // Bump when changing how a saved parser state or line offset is interpreted.
  static const _parserVersion = 1;
  // Bound memory use and save progress without a transaction for every line.
  static const _batchSize = 300;

  final ArchiveDatabase _archive;
  final Source _source;
  final TranscriptFile _file;
  final TranscriptEventFactory _eventFactory;
  late Transcript _transcript;
  late final Json _sessionMetadata;
  var _pendingBatch = ImportBatch();
  var _batchEndOffset = 0;
  var _writtenEvents = 0;
  var _invalidLines = 0;

  Future<ImportResult> run() async {
    final savedCheckpoint = await _findResumableCheckpoint();
    final startOffset = savedCheckpoint?.offset ?? 0;
    if (startOffset == _file.size) {
      return const ImportResult(0, 0);
    }
    _transcript = Transcript(
      _source,
      savedCheckpoint?.state ?? const CheckpointState(),
    );
    _sessionMetadata = await _eventFactory.readSessionMetadata(_source);
    await _processCompleteLines(startOffset);
    return ImportResult(_writtenEvents, _invalidLines);
  }

  Future<void> _processCompleteLines(int startOffset) async {
    await for (final (:endOffset, :bytes) in _file.completeLinesFrom(
      startOffset,
    )) {
      _batchEndOffset = endOffset;
      _pendingBatch.linesRead++;
      if (!_tryAddTranscriptLine(bytes, endOffset: endOffset)) {
        _invalidLines++;
      }
      if (_pendingBatch.linesRead >= _batchSize) {
        await _commitBatch();
      }
    }
    if (_pendingBatch.linesRead > 0) {
      await _commitBatch();
    }
  }

  Future<void> _commitBatch() async {
    final checkpoint = ImportCheckpoint(
      offset: _batchEndOffset,
      signature: await _file.checkpointSignature(_batchEndOffset),
      state: _transcript.state,
      parserVersion: _parserVersion,
    );
    // The archive saves the events and this checkpoint in the same transaction.
    final importedSession = SessionImport(
      _source,
      _transcript.sessionId,
      _sessionMetadata,
    );
    await _archive.commitImportBatch(
      importedSession,
      checkpoint,
      _pendingBatch,
    );
    _writtenEvents += _pendingBatch.events.length;
    _pendingBatch = ImportBatch();
  }

  Future<ImportCheckpoint?> _findResumableCheckpoint() async {
    final checkpoint = await _archive.readImportCheckpoint(_source);
    if (checkpoint == null) {
      return null;
    }
    final offsetIsValid =
        checkpoint.offset >= 0 && checkpoint.offset <= _file.size;
    final parserMatches = checkpoint.parserVersion == _parserVersion;
    if (!offsetIsValid || !parserMatches) {
      return null;
    }
    final currentSignature = await _file.checkpointSignature(checkpoint.offset);
    return currentSignature == checkpoint.signature ? checkpoint : null;
  }

  bool _tryAddTranscriptLine(List<int> bytes, {required int endOffset}) {
    try {
      return _addTranscriptLine(bytes, endOffset: endOffset);
    } on FormatException {
      return false;
    }
  }

  bool _addTranscriptLine(List<int> bytes, {required int endOffset}) {
    final decodedRecord = jsonDecode(utf8.decode(bytes));
    if (decodedRecord is! Map) {
      return false;
    }
    final projection = _transcript.projectLine(
      decodedRecord.objectOrEmpty,
      bytes.sha256Hex,
      _eventFactory,
    );
    _transcript = projection.transcript;
    _pendingBatch.addProjection(projection, endOffset: endOffset);
    return true;
  }
}
