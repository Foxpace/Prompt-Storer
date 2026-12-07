// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_rows.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventCounts _$EventCountsFromJson(Map<String, dynamic> json) => _EventCounts(
  userMessages: (json['userMessages'] as num).toInt(),
  assistantMessages: (json['assistantMessages'] as num).toInt(),
  toolCalls: (json['toolCalls'] as num).toInt(),
  failedTools: (json['failedTools'] as num).toInt(),
  turnsWithIds: (json['turnsWithIds'] as num).toInt(),
);

Map<String, dynamic> _$EventCountsToJson(_EventCounts instance) =>
    <String, dynamic>{
      'userMessages': instance.userMessages,
      'assistantMessages': instance.assistantMessages,
      'toolCalls': instance.toolCalls,
      'failedTools': instance.failedTools,
      'turnsWithIds': instance.turnsWithIds,
    };
