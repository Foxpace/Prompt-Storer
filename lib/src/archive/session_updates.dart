import '../capture/import_batch.dart';
import '../capture/import_models.dart';
import '../capture/source.dart';
import '../hooks/hook_notification.dart';
import 'archive_session.dart';

String archiveSessionKey(Provider provider, String sessionId) =>
    '${provider.name}:$sessionId';

ArchiveSession sessionAfterHook({
  required ArchiveSession? previous,
  required Provider provider,
  required HookNotification hook,
}) {
  final session =
      previous ??
      ArchiveSession(
        key: archiveSessionKey(provider, hook.sessionId),
        provider: provider,
        sessionId: hook.sessionId,
      );
  final isSessionEnd = hook.event.toLowerCase() == 'sessionend';
  return session
      .copyWith(
        cwd: session.cwd ?? hook.cwd,
        endedAt: isSessionEnd ? hook.at : session.endedAt,
        endReason: hook.reason ?? session.endReason,
      )
      .mergeActivity(previous, (
        startedAt: hook.at,
        lastActivityAt: hook.at,
        models: {?hook.model},
      ));
}

ArchiveSession? sessionAfterImport(
  ArchiveSession? previous,
  SessionImport importedSession,
  ({ImportBatch batch, String syncedAt}) update,
) {
  final (:batch, :syncedAt) = update;
  if (previous == null && !batch.hasSessionData) {
    return null;
  }

  final source = importedSession.source;
  final sessionId = importedSession.sessionId;
  // Projections contain sparse session fields. Keep fields a provider omitted.
  final updatedFields = {...importedSession.metadata, ...batch.sessionFields};
  final session = ArchiveSession.fromJson({
    ...?previous?.toJson(),
    ...updatedFields,
    'key': archiveSessionKey(source.provider, sessionId),
    'provider': source.provider.name,
    'sessionId': sessionId,
    if (source.parentId == null) 'transcriptPath': source.path,
    'lastSyncedAt': syncedAt,
  });
  final startedAt = updatedFields['startedAt'];
  return session.mergeActivity(previous, (
    startedAt: startedAt is String ? startedAt : batch.earliestActivityAt,
    lastActivityAt: batch.latestActivityAt,
    models: batch.models,
  ));
}
