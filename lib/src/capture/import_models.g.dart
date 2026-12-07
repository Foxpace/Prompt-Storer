// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImportCheckpoint _$ImportCheckpointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ImportCheckpoint', json, ($checkedConvert) {
      final val = _ImportCheckpoint(
        offset: $checkedConvert('offset', (v) => _checkpointInt(v)),
        signature: $checkedConvert('signature', (v) => v as String),
        state: $checkedConvert(
          'state',
          (v) => CheckpointState.fromJson(v as Map<String, dynamic>),
        ),
        parserVersion: $checkedConvert(
          'parserVersion',
          (v) => _checkpointInt(v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ImportCheckpointToJson(_ImportCheckpoint instance) =>
    <String, dynamic>{
      'offset': instance.offset,
      'signature': instance.signature,
      'state': instance.state.toJson(),
      'parserVersion': instance.parserVersion,
    };

_CheckpointState _$CheckpointStateFromJson(Map<String, dynamic> json) =>
    _CheckpointState(
      id: json['id'] as String?,
      model: json['model'] as String?,
      turn: json['turn'] as String?,
    );

Map<String, dynamic> _$CheckpointStateToJson(_CheckpointState instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'model': ?instance.model,
      'turn': ?instance.turn,
    };
