import 'dart:convert';
import 'dart:io';

import 'archive_database.dart';
import 'archive_markdown.dart';
import 'archive_session.dart';
import 'event_records.dart';
import 'export_renderer.dart';
import 'export_rows.dart';

enum ExportFormat {
  markdown(MarkdownRenderer()),
  jsonl(JsonlRenderer());

  const ExportFormat(this.renderer);

  final SessionExportRenderer renderer;
}

typedef ExportOptions = ({ExportFormat format, bool metadataOnly});

class ArchiveExporter {
  const ArchiveExporter(this._archive);

  final ArchiveDatabase _archive;

  Future<void> writeSessions(
    IOSink sink,
    List<ArchiveSession> sessions,
    ExportOptions options,
  ) async {
    for (final session in sessions) {
      final events = await _archive.listSessionEvents(session.key);
      final counts = EventCounts.fromEvents(events);
      Iterable<ArchiveEvent> exportEvents = events;
      if (options.metadataOnly) {
        exportEvents = events.map((event) => event.redactContent());
      }
      final header = SessionExportRow(session: session, counts: counts);
      options.format.renderer.render(sink, header, exportEvents);
      await sink.flush();
    }
  }
}

extension SessionListOutput on StringSink {
  void writeSessionList(
    Iterable<ArchiveSession> sessions, {
    required bool json,
  }) {
    final format = json ? _SessionListFormat.jsonl : _SessionListFormat.text;
    final emptyMessage = format.emptyMessage;
    if (emptyMessage != null && sessions.isEmpty) {
      writeln(emptyMessage);
      return;
    }
    for (final session in sessions) {
      writeln(format.formatLine(session));
    }
  }
}

enum _SessionListFormat {
  text(_textLine, emptyMessage: 'No matching sessions.'),
  jsonl(jsonEncode);

  const _SessionListFormat(this.formatLine, {this.emptyMessage});

  final String Function(ArchiveSession) formatLine;
  final String? emptyMessage;

  static String _textLine(ArchiveSession session) => session.listLabel;
}

extension _SessionListLabel on ArchiveSession {
  String get listLabel {
    final label = title ?? cwd ?? '';
    final activityTimestamp = lastActivityAt ?? '';
    return '$key  $activityTimestamp  $label'.trimRight();
  }
}
