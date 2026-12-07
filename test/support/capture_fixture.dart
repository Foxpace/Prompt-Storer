import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:prompt_storer/src/archive/archive_session.dart';
import 'package:prompt_storer/src/archive/event_records.dart';
import 'package:prompt_storer/src/archive/export.dart';
import 'package:prompt_storer/src/archive/export_files.dart';
import 'package:prompt_storer/src/capture/import_models.dart';
import 'package:prompt_storer/src/capture/providers/providers.dart';
import 'package:prompt_storer/src/capture/source.dart';
import 'package:test/test.dart';

import 'test_archive.dart';

class CaptureFixture {
  CaptureFixture._(this.storage);

  final TestArchive storage;
  final _importer = providerTranscriptImporter(File.new);

  static Future<CaptureFixture> create() async {
    final storage = await createTestArchive();
    addTearDown(() => storage.root.delete(recursive: true));
    return CaptureFixture._(storage);
  }

  static File _fixture(String name) =>
      File(p.join('test', 'fixtures', 'capture', name));

  File tempFile(String name) => File(p.join(storage.root.path, name));

  Future<Source> codex() async {
    final file = await _fixture('codex.jsonl')
        .copy(tempFile('rollout-t1.jsonl').path);
    return Source(Provider.codex, file.path);
  }

  Future<Source> claudeWithPartialResult() async {
    final file = await _fixture('claude-parent.jsonl')
        .copy(tempFile('parent.jsonl').path);
    final result = await _fixture('claude-result.jsonl').readAsString();
    await file.writeAsString(
      result.substring(0, _claudeSplit),
      mode: FileMode.append,
    );
    return Source(Provider.claude, file.path);
  }

  static const _claudeSplit = 20;

  Future<void> completeClaudeResult(Source source) async {
    final result = await _fixture('claude-result.jsonl').readAsString();
    await File(source.path)
        .writeAsString(result.substring(_claudeSplit), mode: FileMode.append);
  }

  Future<Source> claudeAgent() async {
    final file = await _fixture('claude-agent.jsonl')
        .copy(tempFile('agent-worker.jsonl').path);
    return Source(Provider.claude, file.path, parentId: 'parent');
  }

  Future<Source> copilot() async {
    final directory = await Directory(p.join(storage.root.path, 'cp1'))
        .create();
    final file = await _fixture('copilot.jsonl')
        .copy(p.join(directory.path, 'events.jsonl'));
    await _fixture('copilot-workspace.yaml')
        .copy(p.join(directory.path, 'workspace.yaml'));
    return Source(Provider.copilot, file.path);
  }

  Future<ImportResult> importSource(Source source) => storage.archive
      .withDatabase((db) => _importer.importSource(db, source), write: true);

  Future<ArchiveSession> session(String id) =>
      storage.archive.withDatabase((db) => db.findSession(id));

  Future<List<ArchiveEvent>> events(String key) =>
      storage.archive.withDatabase((db) => db.listSessionEvents(key));

  Future<void> writeMetadataExport(ArchiveSession session, File file) =>
      storage.archive.withReadSnapshot(
        (db) => ExportFiles(testDesktopFiles).write(
          file.path,
          (sink) => ArchiveExporter(db).writeSessions(
            sink,
            [session],
            (format: ExportFormat.jsonl, metadataOnly: true),
          ),
        ),
      );
}
