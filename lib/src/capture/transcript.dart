import 'package:freezed_annotation/freezed_annotation.dart';

import '../archive/event_records.dart';
import '../support/records.dart' show Json, JsonValue;
import 'import_models.dart';
import 'source.dart';

part 'transcript.freezed.dart';

abstract class TranscriptEventFactory {
  const TranscriptEventFactory();

  void recordEvents(LineProjectionBuilder line, Json entry);

  Future<Json> readSessionMetadata(Source source) async => {};
}

/// Context carried between lines and persisted in import checkpoints.
@freezed
abstract class Transcript with _$Transcript {
  const factory Transcript(Source source, CheckpointState state) = _Transcript;
}

extension TranscriptContext on Transcript {
  String get sessionId =>
      state.id.nonEmptyString ?? source.parentId ?? source.defaultId;
  String? get model => state.model.nonEmptyString;
  String? get turnId => state.turn.nonEmptyString;
  String? get agentId => source.parentId == null ? null : source.defaultId;

  LineProjection projectLine(
    Json entry,
    String lineHash,
    TranscriptEventFactory factory,
  ) {
    final line = LineProjectionBuilder(
      this,
      entry['timestamp'].utcTimestamp,
      lineHash,
    );
    factory.recordEvents(line, entry);
    return line._build();
  }
}

@freezed
abstract class LineProjection with _$LineProjection {
  const factory LineProjection({
    required Transcript transcript,
    required String? timestamp,
    required Json sessionFields,
    required Map<String, ArchiveEvent> events,
  }) = _LineProjection;
}

/// Accumulates context and events for one record before the importer commits it.
class LineProjectionBuilder {
  LineProjectionBuilder(this._transcript, this.timestamp, this.lineHash);

  Transcript _transcript;
  Transcript get transcript => _transcript;
  final String? timestamp;
  final String lineHash;
  final Json sessionFields = {};
  final Map<String, ArchiveEvent> _events = {};

  void identifySession(Object? candidate) {
    final id =
        transcript.source.parentId ??
        candidate.shortLine(200) ??
        transcript.sessionId;
    _transcript = transcript.copyWith.state(id: id);
  }

  void setModel(Object? value) {
    if (value.shortLine(160) case final model?) {
      _transcript = transcript.copyWith.state(model: model);
    }
  }

  void setTurn(Object? value) {
    if (value.shortLine(200) case final turn?) {
      _transcript = transcript.copyWith.state(turn: turn);
    }
  }

  LineProjection _build() => LineProjection(
    transcript: transcript,
    timestamp: timestamp,
    sessionFields: sessionFields,
    events: _events,
  );

  void recordEvent(Object? id, ArchiveEvent event, {bool inheritAgent = true}) {
    if (!event.hasRecordableContent) {
      return;
    }

    final providerId = id.shortLine(240);
    // Lines without provider IDs need a stable key when imports are replayed.
    final itemId = providerId ?? '$lineHash/${_events.length}';
    final agentId = transcript.agentId;
    final eventKey = '${event.kind}:${agentId ?? ''}:$itemId';
    final eventAgentId = event.agentId;
    final inheritedAgentId = inheritAgent ? agentId : null;
    final attributed = event.copyWith(
      at: timestamp,
      turnId: transcript.turnId,
      agentId: eventAgentId ?? inheritedAgentId,
      model: event.model ?? transcript.model,
    );
    _events[eventKey] = switch (attributed) {
      ToolEvent() => attributed.copyWith(callId: providerId),
      _ => attributed,
    };
  }
}

extension _RecordableEvent on ArchiveEvent {
  bool get hasRecordableContent => switch (this) {
    MessageEvent(:final text) => text != null,
    final UsageEvent usage => usage.hasMeasurements,
    _ => true,
  };
}
