// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../support/records.dart';
import 'source.dart';

part 'import_models.freezed.dart';
part 'import_models.g.dart';

@freezed
abstract class ImportCheckpoint with _$ImportCheckpoint {
  const ImportCheckpoint._();

  @JsonSerializable(checked: true, explicitToJson: true)
  const factory ImportCheckpoint({
    @JsonKey(fromJson: _checkpointInt) required int offset,
    required String signature,
    required CheckpointState state,
    @JsonKey(fromJson: _checkpointInt) required int parserVersion,
  }) = _ImportCheckpoint;

  factory ImportCheckpoint.fromJson(Json json) =>
      _$ImportCheckpointFromJson(json);

  factory ImportCheckpoint.fromSqlRow(Json row) => ImportCheckpoint(
    offset: row['byte_offset'] as int,
    signature: row['signature'] as String,
    parserVersion: row['parser_version'] as int,
    state: CheckpointState(
      id: row['state_id'] as String?,
      model: row['state_model'] as String?,
      turn: row['state_turn'] as String?,
    ),
  );

  Json toSqlRow({required String id}) => {
    'id': id,
    'byte_offset': offset,
    'signature': signature,
    'parser_version': parserVersion,
    'state_id': state.id,
    'state_model': state.model,
    'state_turn': state.turn,
  };
}

int _checkpointInt(Object? value) => value as int;

@freezed
abstract class CheckpointState with _$CheckpointState {
  @JsonSerializable(includeIfNull: false)
  const factory CheckpointState({String? id, String? model, String? turn}) =
      _CheckpointState;

  factory CheckpointState.fromJson(Json json) =>
      _$CheckpointStateFromJson(json);
}

@freezed
abstract class ImportResult with _$ImportResult {
  const factory ImportResult(int events, int invalidLines) = _ImportResult;
}

/// Identifies the session and its sidecar metadata across checkpoint commits.
@freezed
abstract class SessionImport with _$SessionImport {
  const factory SessionImport(Source source, String sessionId, Json metadata) =
      _SessionImport;
}
