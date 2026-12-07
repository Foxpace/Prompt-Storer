import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import '../../archive/event_records.dart';
import '../../support/records.dart';
import '../importer.dart';
import '../projection_fields.dart';
import '../source.dart';
import '../transcript.dart';

class CopilotTranscriptImporter extends ProviderTranscriptImporter {
  CopilotTranscriptImporter(File Function(String) fileAt)
    : super(
        CopilotEventFactory((source) => readCopilotWorkspace(source, fileAt)),
        fileAt,
      );
}

class CopilotEventFactory extends TranscriptEventFactory {
  const CopilotEventFactory(this._readWorkspace);

  final Future<Json> Function(Source) _readWorkspace;

  static const _activityTypes = {
    'assistant.turn_start',
    'assistant.turn_end',
    'abort',
    'session.error',
    'session.truncation',
    'session.compaction_start',
    'session.compaction_complete',
    'subagent.started',
    'subagent.completed',
    'subagent.failed',
    'permission.completed',
  };

  @override
  void recordEvents(LineProjectionBuilder line, Json entry) {
    final copilotEntry = _CopilotEntry(entry, line.lineHash);
    line.setTurn(copilotEntry.payload['turnId'].shortLine());
    switch (copilotEntry.type) {
      case 'session.start' ||
          'session.resume' ||
          'session.model_change' ||
          'session.auto_mode_resolved' ||
          'session.shutdown':
        _recordSessionEvent(line, copilotEntry);
      case 'user.message' ||
          'assistant.message' ||
          'tool.execution_start' ||
          'tool.execution_complete':
        _recordConversationEvent(line, copilotEntry);
      case final String eventType &&
          ('session.usage_record' || 'assistant.usage'):
        _recordRequestUsage(line, copilotEntry, eventType);
      case final String eventType when _activityTypes.contains(eventType):
        _recordActivity(line, copilotEntry, eventType);
    }
  }

  void _recordSessionEvent(LineProjectionBuilder line, _CopilotEntry entry) {
    final payload = entry.payload;
    switch (entry.type) {
      case 'session.start':
        _recordSessionStart(line, payload);
      case 'session.resume':
        line.recordEvent(entry.id, const ArchiveEvent.activity(type: 'resume'));
      case 'session.model_change' || 'session.auto_mode_resolved':
        line.setModel(payload['newModel'] ?? payload['chosenModel']);
        final modelChange = ActivityEvent(
          type: 'model_change',
          previousModel: payload['previousModel'].shortLine(),
          reasoningEffort: payload['reasoningEffort'].shortLine(),
          contextTier: payload['contextTier'].shortLine(),
        );
        line.recordEvent(entry.id, modelChange);
      case 'session.shutdown':
        _recordSessionShutdown(line, payload, entryId: entry.id);
    }
  }

  void _recordConversationEvent(
    LineProjectionBuilder line,
    _CopilotEntry entry,
  ) {
    final payload = entry.payload;
    switch (entry.type) {
      case 'user.message' || 'assistant.message':
        _recordMessage(line, entry);
        _recordToolRequests(line, payload, agentId: entry.agentId);
      case 'tool.execution_start':
        final tool = ToolEvent(
          name: payload['toolName'].shortLine(),
          startedAt: line.timestamp,
          agentId: entry.agentId,
        ).withArguments(payload['arguments']);
        line.recordEvent(payload['toolCallId'], tool, inheritAgent: false);
      case 'tool.execution_complete':
        final tool = _completedTool(line, payload, agentId: entry.agentId);
        line.recordEvent(payload['toolCallId'], tool, inheritAgent: false);
    }
  }

  void _recordActivity(
    LineProjectionBuilder line,
    _CopilotEntry entry,
    String eventType,
  ) {
    final payload = entry.payload;
    final activity = ActivityEvent(
      type: eventType,
      agentId: entry.agentId,
      agentName: payload['agentName'].shortLine(),
      parentToolCallId: payload['toolCallId'].shortLine(),
      errorType: (payload['errorType'] ?? payload['errorCode']).shortLine(),
      decision: payload['result'].objectOrEmpty['kind'].shortLine(),
    );
    line.recordEvent(entry.id, activity, inheritAgent: false);
  }

  void _recordSessionStart(LineProjectionBuilder line, Json data) {
    line.identifySession(data['sessionId']);
    line.setModel(data['selectedModel']);
    line.sessionFields.addAll(
      {
        ...data['context'].objectOrEmpty.toRepositoryFields(),
        'startedAt': data['startTime'].utcTimestamp ?? line.timestamp,
        'cliVersion': data['copilotVersion'].shortLine(),
        'producer': data['producer'].shortLine(),
        'contextTier': data['contextTier'].shortLine(),
      }.removeNullValues(),
    );
  }

  void _recordMessage(LineProjectionBuilder line, _CopilotEntry entry) {
    final data = entry.payload;
    final text = data['content'].conversationText;
    final attachments = data['attachments'].listOrEmpty.take(100);
    final content = [
      ?text,
      for (final attachment in attachments)
        '[Attachment: ${_attachmentLabel(attachment.objectOrEmpty)}]',
    ].join('\n');
    line.recordEvent(
      entry.id,
      ArchiveEvent.message(
        role: entry.type == 'user.message' ? 'user' : 'assistant',
        text: content.nonEmptyString,
        messageId: data['messageId'].shortLine(),
        parentId: entry.parentId,
        agentId: entry.agentId,
        phase: data['phase'].shortLine(),
        model: data['model'].nonEmptyString,
      ),
      inheritAgent: false,
    );
  }

  void _recordToolRequests(
    LineProjectionBuilder line,
    Json data, {
    required String? agentId,
  }) {
    // Match requests to their execution records by call ID.
    for (final rawRequest in data['toolRequests'].listOrEmpty) {
      final request = rawRequest.objectOrEmpty;
      final callId = (request['toolCallId'] ?? request['id']).shortLine();
      if (callId == null) {
        continue;
      }
      final tool = ToolEvent(
        name: (request['name'] ?? request['toolName']).shortLine(),
        requestedAt: line.timestamp,
        agentId: agentId,
      ).withArguments(request['arguments']);
      line.recordEvent(callId, tool, inheritAgent: false);
    }
  }

  String _attachmentLabel(Json attachment) =>
      (attachment['displayName'] ?? attachment['name'] ?? attachment['type'])
          .shortLine(160) ??
      'attachment';

  ToolEvent _completedTool(
    LineProjectionBuilder line,
    Json data, {
    required String? agentId,
  }) {
    final shell = data['shellExecution'].objectOrEmpty;
    final error = data['error'].objectOrEmpty;
    final outcome = switch (data['success']) {
      true => 'success',
      false => 'error',
      _ => null,
    };
    final edits = data['fileEdits'].listOrEmpty;
    final paths = [
      for (final edit in edits.take(100)) ...edit.objectOrEmpty.filePaths,
    ];
    return ToolEvent(
      completedAt: line.timestamp,
      agentId: agentId,
      outcome: outcome,
      exitCode: shell['exitCode'].intOrNull,
      errorType: (error['code'] ?? error['name']).shortLine(),
      errorSummary: error['message'].shortLine(200),
      paths: paths.isEmpty ? null : paths,
      fileEditCount: edits.isEmpty ? null : edits.length,
    );
  }

  void _recordRequestUsage(
    LineProjectionBuilder line,
    _CopilotEntry entry,
    String type,
  ) {
    final usage = switch (type) {
      'assistant.usage' => entry.payload,
      _ => entry.payload['usage'].objectOrEmpty,
    };
    final accounting = usage['accounting'].objectOrEmpty;
    final provider = usage['provider'].objectOrEmpty;
    line.recordEvent(
      accounting['usageId'] ?? usage['apiCallId'] ?? entry.id,
      UsageEvent(
        scope: 'request',
        usageSource: type,
        model: usage['model'].shortLine(),
        modelProvider: provider['id'].shortLine(),
        durationMs: usage['duration'].numOrNull,
        timeToFirstTokenMs: usage['timeToFirstTokenMs'].numOrNull,
        billingMultiplier: usage['cost'].numOrNull,
        providerCallId: usage['providerCallId'].shortLine(),
      ).withTokenCounts(usage),
    );
  }

  void _recordSessionShutdown(
    LineProjectionBuilder line,
    Json data, {
    required String entryId,
  }) {
    _recordShutdownMetadata(line, data);
    _recordShutdownUsage(line, data['modelMetrics'].objectOrEmpty, entryId);
    line.recordEvent(
      entryId,
      ArchiveEvent.activity(
        type: 'session_shutdown',
        totalNanoAiu: data['totalNanoAiu'].intOrNull,
        totalApiDurationMs: data['totalApiDurationMs'].intOrNull,
        totalPremiumRequests: data['totalPremiumRequests'].numOrNull,
      ),
    );
  }

  void _recordShutdownMetadata(LineProjectionBuilder line, Json data) {
    final codeChanges = data['codeChanges'].objectOrEmpty;
    final modifiedFiles = codeChanges['filesModified'];
    line.sessionFields.addAll(
      {
        'endedAt': line.timestamp,
        'endReason': data['shutdownType'].shortLine(),
        'linesAdded': codeChanges['linesAdded'].intOrNull,
        'linesRemoved': codeChanges['linesRemoved'].intOrNull,
        'filesModifiedCount': modifiedFiles is List
            ? modifiedFiles.length
            : null,
      }.removeNullValues(),
    );
  }

  void _recordShutdownUsage(
    LineProjectionBuilder line,
    Json modelMetrics,
    String entryId,
  ) {
    for (final modelEntry in modelMetrics.entries) {
      final metric = modelEntry.value.objectOrEmpty;
      line.recordEvent(
        '$entryId/${modelEntry.key}',
        UsageEvent(
          scope: 'session_snapshot',
          usageSource: 'copilot.session.shutdown',
          model: modelEntry.key.shortLine(),
          nanoAiu: metric['totalNanoAiu'].intOrNull,
        ).withTokenCounts(metric['usage']),
      );
    }
  }

  @override
  Future<Json> readSessionMetadata(Source source) => _readWorkspace(source);
}

Future<Json> readCopilotWorkspace(
  Source source,
  File Function(String) fileAt,
) async {
  // Current Copilot transcripts have a YAML sidecar. Flat legacy JSONL files do not.
  if (p.basename(source.path) != 'events.jsonl') {
    return {};
  }
  final workspaceFile = fileAt(
    p.join(p.dirname(source.path), 'workspace.yaml'),
  );
  try {
    return await workspaceFile.readWorkspaceFields();
  } on YamlException {
    return {};
  } on FileSystemException {
    return {};
  }
}

extension _CopilotWorkspaceFile on File {
  Future<Json> readWorkspaceFields() async {
    // Metadata is optional and small. Skip unusually large sidecars before decoding.
    const maxWorkspaceBytes = 256 * 1024;
    final exists = existsSync();
    if (!exists) {
      return {};
    }
    if (await length() > maxWorkspaceBytes) {
      return {};
    }
    final decodedWorkspace = loadYaml(await readAsString());
    if (decodedWorkspace is! YamlMap) {
      return {};
    }
    final workspace = decodedWorkspace.cast<String, Object?>();
    return {
      ...workspace.toRepositoryFields(),
      'title': (workspace['summary'] ?? workspace['title']).shortLine(),
      'startedAt':
          (workspace['created_at'] ?? workspace['createdAt']).utcTimestamp,
    }.removeNullValues();
  }
}

class _CopilotEntry {
  _CopilotEntry(Json entry, String lineHash)
    : type = entry['type'],
      id = entry['id'].shortLine() ?? lineHash,
      parentId = entry['parentId'].shortLine(),
      payload = entry['data'].objectOrEmpty {
    agentId =
        (entry['agentId'] ?? payload['agentId'] ?? payload['parentAgentTaskId'])
            .shortLine();
  }

  final Object? type;
  final String id;
  final String? parentId;
  final Json payload;
  late final String? agentId;
}
