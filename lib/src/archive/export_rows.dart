import 'package:freezed_annotation/freezed_annotation.dart';

import '../support/records.dart';
import 'archive_session.dart';
import 'event_records.dart';

part 'export_rows.freezed.dart';
part 'export_rows.g.dart';

const _exportSchemaVersion = 1;

@freezed
sealed class ExportRow with _$ExportRow {
  const ExportRow._();

  const factory ExportRow.session({
    required ArchiveSession session,
    required EventCounts counts,
  }) = SessionExportRow;

  const factory ExportRow.event(ArchiveEvent event) = EventExportRow;

  // JSONL puts the archive fields at the top level of each row.
  Json toJson() => {
    'schemaVersion': _exportSchemaVersion,
    ...switch (this) {
      SessionExportRow(:final session, :final counts) => {
        'record': 'session',
        ...session.toJson(),
        'counts': counts.toJson(),
      },
      EventExportRow(:final event) => {
        'record': 'event',
        ...event.copyWith(sourceOrder: null).toJson(),
      },
    },
  };
}

@freezed
abstract class EventCounts with _$EventCounts {
  const factory EventCounts({
    required int userMessages,
    required int assistantMessages,
    required int toolCalls,
    required int failedTools,
    required int turnsWithIds,
  }) = _EventCounts;

  factory EventCounts.fromEvents(Iterable<ArchiveEvent> events) {
    var userMessages = 0;
    var assistantMessages = 0;
    var toolCalls = 0;
    var failedTools = 0;
    final turnIds = <String>{};
    for (final event in events) {
      turnIds.add(event.turnId ?? '');
      switch (event) {
        case MessageEvent(role: 'user'):
          userMessages++;
        case MessageEvent(role: 'assistant'):
          assistantMessages++;
        case final ToolEvent tool:
          toolCalls++;
          failedTools += _isFailedTool(tool) ? 1 : 0;
        default:
          break;
      }
    }
    turnIds.remove('');
    return EventCounts(
      userMessages: userMessages,
      assistantMessages: assistantMessages,
      toolCalls: toolCalls,
      failedTools: failedTools,
      turnsWithIds: turnIds.length,
    );
  }

  static bool _isFailedTool(ToolEvent tool) =>
      const {'error', 'failed', 'failure'}.contains(tool.outcome) ||
      (tool.exitCode ?? 0) != 0;

  factory EventCounts.fromJson(Json json) => _$EventCountsFromJson(json);
}
