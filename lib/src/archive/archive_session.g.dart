// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'archive_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArchiveSession _$ArchiveSessionFromJson(Map<String, dynamic> json) =>
    _ArchiveSession(
      key: json['key'] as String,
      provider: $enumDecode(_$ProviderEnumMap, json['provider']),
      sessionId: json['sessionId'] as String,
      models:
          (json['models'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      cwd: json['cwd'] as String?,
      gitRoot: json['gitRoot'] as String?,
      branch: json['branch'] as String?,
      commit: json['commit'] as String?,
      repository: json['repository'] as String?,
      title: json['title'] as String?,
      startedAt: json['startedAt'] as String?,
      lastActivityAt: json['lastActivityAt'] as String?,
      endedAt: json['endedAt'] as String?,
      endReason: json['endReason'] as String?,
      cliVersion: json['cliVersion'] as String?,
      modelProvider: json['modelProvider'] as String?,
      parentSessionId: json['parentSessionId'] as String?,
      producer: json['producer'] as String?,
      mode: json['mode'] as String?,
      contextWindow: (json['contextWindow'] as num?)?.toInt(),
      contextTier: json['contextTier'] as String?,
      linesAdded: (json['linesAdded'] as num?)?.toInt(),
      linesRemoved: (json['linesRemoved'] as num?)?.toInt(),
      filesModifiedCount: (json['filesModifiedCount'] as num?)?.toInt(),
      transcriptPath: json['transcriptPath'] as String?,
      lastSyncedAt: json['lastSyncedAt'] as String?,
    );

Map<String, dynamic> _$ArchiveSessionToJson(_ArchiveSession instance) =>
    <String, dynamic>{
      'key': instance.key,
      'provider': _$ProviderEnumMap[instance.provider]!,
      'sessionId': instance.sessionId,
      'models': instance.models,
      'cwd': ?instance.cwd,
      'gitRoot': ?instance.gitRoot,
      'branch': ?instance.branch,
      'commit': ?instance.commit,
      'repository': ?instance.repository,
      'title': ?instance.title,
      'startedAt': ?instance.startedAt,
      'lastActivityAt': ?instance.lastActivityAt,
      'endedAt': ?instance.endedAt,
      'endReason': ?instance.endReason,
      'cliVersion': ?instance.cliVersion,
      'modelProvider': ?instance.modelProvider,
      'parentSessionId': ?instance.parentSessionId,
      'producer': ?instance.producer,
      'mode': ?instance.mode,
      'contextWindow': ?instance.contextWindow,
      'contextTier': ?instance.contextTier,
      'linesAdded': ?instance.linesAdded,
      'linesRemoved': ?instance.linesRemoved,
      'filesModifiedCount': ?instance.filesModifiedCount,
      'transcriptPath': ?instance.transcriptPath,
      'lastSyncedAt': ?instance.lastSyncedAt,
    };

const _$ProviderEnumMap = {
  Provider.codex: 'codex',
  Provider.claude: 'claude',
  Provider.copilot: 'copilot',
};
