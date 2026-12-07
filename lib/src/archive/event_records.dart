// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../support/records.dart';
import 'sql/string_lists.dart';

part 'event_records.freezed.dart';
part 'event_records.g.dart';
part 'event_records.sql.dart';

@Freezed(unionKey: 'kind')
sealed class ArchiveEvent with _$ArchiveEvent {
  const ArchiveEvent._();

  @JsonSerializable(includeIfNull: false)
  const factory ArchiveEvent.message({
    required String role,
    String? text,
    String? sessionKey,
    String? sourceOrder,
    String? at,
    String? model,
    String? turnId,
    String? agentId,
    int? sequence,
    int? part,
    String? messageId,
    String? parentId,
    String? phase,
    String? finishReason,
  }) = MessageEvent;

  @JsonSerializable(includeIfNull: false)
  const factory ArchiveEvent.tool({
    String? sessionKey,
    String? sourceOrder,
    String? at,
    String? model,
    String? turnId,
    String? agentId,
    int? sequence,
    int? part,
    String? callId,
    String? name,
    String? itemType,
    List<String>? actions,
    String? command,
    List<String>? paths,
    String? outcome,
    int? exitCode,
    int? durationMs,
    String? requestedAt,
    String? startedAt,
    String? completedAt,
    String? errorType,
    String? errorSummary,
    int? fileEditCount,
    int? linesAdded,
    int? linesRemoved,
  }) = ToolEvent;

  @JsonSerializable(includeIfNull: false)
  const factory ArchiveEvent.usage({
    required String scope,
    required String usageSource,
    String? sessionKey,
    String? sourceOrder,
    String? at,
    String? model,
    String? turnId,
    String? agentId,
    int? sequence,
    int? part,
    int? inputTokens,
    int? outputTokens,
    int? totalTokens,
    int? cacheReadTokens,
    int? cacheWriteTokens,
    int? reasoningTokens,
    int? contextWindow,
    String? responseId,
    String? messageId,
    String? serviceTier,
    String? modelProvider,
    num? durationMs,
    num? timeToFirstTokenMs,
    num? billingMultiplier,
    String? providerCallId,
    int? nanoAiu,
  }) = UsageEvent;

  @JsonSerializable(includeIfNull: false)
  const factory ArchiveEvent.activity({
    required String type,
    String? sessionKey,
    String? sourceOrder,
    String? at,
    String? model,
    String? turnId,
    String? agentId,
    int? sequence,
    int? part,
    String? text,
    String? reason,
    String? permissionMode,
    String? cwd,
    String? reasoningEffort,
    String? sandboxMode,
    int? durationMs,
    int? timeToFirstTokenMs,
    String? errorType,
    String? childAgentId,
    String? parentToolCallId,
    String? previousModel,
    String? contextTier,
    int? totalNanoAiu,
    int? totalApiDurationMs,
    num? totalPremiumRequests,
    String? agentName,
    String? decision,
  }) = ActivityEvent;

  factory ArchiveEvent.fromJson(Json json) => _$ArchiveEventFromJson(json);

  factory ArchiveEvent.fromSqlRow(Json row) => _eventFromSqlRow(row);

  Json toSqlRow({required String id}) => _eventToSqlRow(id, this);

  String get kind => switch (this) {
    MessageEvent() => 'message',
    ToolEvent() => 'tool',
    UsageEvent() => 'usage',
    ActivityEvent() => 'activity',
  };

  ArchiveEvent mergeOver(ArchiveEvent? existing) {
    // Transcript updates are sparse. Preserve fields omitted by this event.
    final merged = switch (existing) {
      null => this,
      _ => ArchiveEvent.fromJson({...existing.toJson(), ...toJson()}),
    };
    final firstSeenAt = at.earliestWith(existing?.at);
    final firstSequence = existing?.sequence ?? sequence;
    return switch (merged) {
      MessageEvent() => merged.copyWith(
        at: firstSeenAt,
        sequence: firstSequence,
        part: existing?.part ?? part,
      ),
      ToolEvent() => merged._mergeProgress(existing, this, (
        at: firstSeenAt,
        sequence: firstSequence,
      )),
      _ => merged,
    };
  }

  ArchiveEvent redactContent() => switch (this) {
    final MessageEvent message => message.copyWith(text: null),
    final ActivityEvent activity => activity.copyWith(text: null),
    final ToolEvent tool => tool.copyWith(errorSummary: null),
    UsageEvent() => this,
  };
}

extension UsageMeasurements on UsageEvent {
  bool get hasMeasurements => [
    inputTokens,
    outputTokens,
    totalTokens,
    cacheReadTokens,
    cacheWriteTokens,
    reasoningTokens,
    contextWindow,
    durationMs,
    timeToFirstTokenMs,
    billingMultiplier,
    nanoAiu,
  ].nonNulls.isNotEmpty;
}

extension _ToolProgress on ToolEvent {
  ToolEvent _mergeProgress(
    ArchiveEvent? existing,
    ArchiveEvent incoming,
    ({String? at, int? sequence}) firstObservation,
  ) {
    final paths = {
      if (existing case ToolEvent(paths: final paths?)) ...paths,
      if (incoming case ToolEvent(paths: final paths?)) ...paths,
    };
    // A provider can report many changed paths across successive updates.
    return copyWith(
      at: firstObservation.at,
      sequence: firstObservation.sequence,
      paths: paths.isEmpty ? this.paths : paths.take(100).toList(),
      durationMs: durationMs ?? _elapsedDurationMs,
    );
  }

  int? get _elapsedDurationMs {
    final startedAt = DateTime.tryParse(this.startedAt ?? '');
    final completedAt = DateTime.tryParse(this.completedAt ?? '');
    if (startedAt == null || completedAt == null) {
      return null;
    }
    final durationMs = completedAt.difference(startedAt).inMilliseconds;
    return durationMs < 0 ? null : durationMs;
  }
}
