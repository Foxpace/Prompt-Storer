import 'dart:convert';

import 'event_records.dart';
import 'export_rows.dart';

abstract interface class SessionExportRenderer {
  void render(
    StringSink sink,
    SessionExportRow header,
    Iterable<ArchiveEvent> events,
  );
}

final class JsonlRenderer implements SessionExportRenderer {
  const JsonlRenderer();

  @override
  void render(
    StringSink sink,
    SessionExportRow header,
    Iterable<ArchiveEvent> events,
  ) {
    sink.writeln(jsonEncode(header.toJson()));
    for (final event in events) {
      sink.writeln(jsonEncode(ExportRow.event(event).toJson()));
    }
  }
}
