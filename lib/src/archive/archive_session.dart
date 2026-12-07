// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../capture/source.dart';
import '../support/records.dart';
import 'sql/string_lists.dart';

part 'archive_session.freezed.dart';
part 'archive_session.g.dart';

@freezed
abstract class ArchiveSession with _$ArchiveSession {
  const ArchiveSession._();

  @JsonSerializable(includeIfNull: false)
  const factory ArchiveSession({
    required String key,
    required Provider provider,
    required String sessionId,
    @Default(<String>[]) List<String> models,
    String? cwd,
    String? gitRoot,
    String? branch,
    String? commit,
    String? repository,
    String? title,
    String? startedAt,
    String? lastActivityAt,
    String? endedAt,
    String? endReason,
    String? cliVersion,
    String? modelProvider,
    String? parentSessionId,
    String? producer,
    String? mode,
    int? contextWindow,
    String? contextTier,
    int? linesAdded,
    int? linesRemoved,
    int? filesModifiedCount,
    String? transcriptPath,
    String? lastSyncedAt,
  }) = _ArchiveSession;

  factory ArchiveSession.fromJson(Json json) => _$ArchiveSessionFromJson(json);

  factory ArchiveSession.fromSqlRow(Json row) => ArchiveSession(
    key: row['id'] as String,
    provider: Provider.values.byName(row['provider'] as String),
    sessionId: row['session_id'] as String,
    models: decodeSqlStringList(row['models'] as String?)!,
    cwd: row['cwd'] as String?,
    gitRoot: row['git_root'] as String?,
    branch: row['branch'] as String?,
    commit: row['commit_hash'] as String?,
    repository: row['repository'] as String?,
    title: row['title'] as String?,
    startedAt: row['started_at'] as String?,
    lastActivityAt: row['last_activity_at'] as String?,
    endedAt: row['ended_at'] as String?,
    endReason: row['end_reason'] as String?,
    cliVersion: row['cli_version'] as String?,
    modelProvider: row['model_provider'] as String?,
    parentSessionId: row['parent_session_id'] as String?,
    producer: row['producer'] as String?,
    mode: row['mode'] as String?,
    contextWindow: row['context_window'] as int?,
    contextTier: row['context_tier'] as String?,
    linesAdded: row['lines_added'] as int?,
    linesRemoved: row['lines_removed'] as int?,
    filesModifiedCount: row['files_modified_count'] as int?,
    transcriptPath: row['transcript_path'] as String?,
    lastSyncedAt: row['last_synced_at'] as String?,
  );

  Json toSqlRow() => {
    'id': key,
    'provider': provider.name,
    'session_id': sessionId,
    'models': encodeSqlStringList(models),
    'cwd': cwd,
    'git_root': gitRoot,
    'branch': branch,
    'commit_hash': commit,
    'repository': repository,
    'title': title,
    'started_at': startedAt,
    'last_activity_at': lastActivityAt,
    'ended_at': endedAt,
    'end_reason': endReason,
    'cli_version': cliVersion,
    'model_provider': modelProvider,
    'parent_session_id': parentSessionId,
    'producer': producer,
    'mode': mode,
    'context_window': contextWindow,
    'context_tier': contextTier,
    'lines_added': linesAdded,
    'lines_removed': linesRemoved,
    'files_modified_count': filesModifiedCount,
    'transcript_path': transcriptPath,
    'last_synced_at': lastSyncedAt,
  };

  ArchiveSession mergeActivity(
    ArchiveSession? existing,
    SessionActivity activity,
  ) => copyWith(
    startedAt: activity.startedAt.earliestWith(existing?.startedAt),
    lastActivityAt: activity.lastActivityAt.latestWith(
      existing?.lastActivityAt,
    ),
    models: {...?existing?.models, ...activity.models}.toList()..sort(),
  );
}

typedef SessionActivity = ({
  String? startedAt,
  String? lastActivityAt,
  Set<String> models,
});
