import 'dart:io';

import '../../archive/archive_database.dart';
import '../../archive/event_records.dart';
import '../../support/records.dart';
import '../../support/user_exception.dart';
import '../import_models.dart';
import '../importer.dart';
import '../projection_fields.dart';
import '../source.dart';
import '../transcript.dart';
import '../transcript_layout.dart';

class CodexTranscriptImporter extends ProviderTranscriptImporter {
  const CodexTranscriptImporter(File Function(String) fileAt)
    : super(const CodexEventFactory(), fileAt);

  @override
  Future<ImportResult> importFile(
    ArchiveDatabase archive,
    Source source,
    File transcriptFile,
  ) {
    if (!CodexTranscriptLayout.isCompressed(source.path)) {
      return super.importFile(archive, source, transcriptFile);
    }
    // Both representations share a checkpoint in uncompressed byte offsets.
    final plainSource = Source(
      source.provider,
      CodexTranscriptLayout.plainPath(source.path),
      parentId: source.parentId,
    );
    return _withDecodedZstd(
      transcriptFile,
      (decoded) => super.importFile(archive, plainSource, decoded),
    );
  }
}

class CodexEventFactory extends TranscriptEventFactory {
  const CodexEventFactory();

  @override
  void recordEvents(LineProjectionBuilder line, Json entry) {
    final payload = entry['payload'].objectOrEmpty;
    switch (entry['type']) {
      case 'session_meta':
        _recordSessionMetadata(line, payload);
      case 'turn_context':
        _recordTurnContext(line, payload);
      case 'response_item':
        _recordResponseItem(
          line,
          payload,
          hasOrdinals: entry['ordinal'] is int,
        );
      case 'token_usage_record':
        _recordRequestUsage(line, payload);
      case 'compacted':
        final compaction = ArchiveEvent.activity(
          type: 'compaction',
          text: payload['message'].nonEmptyString,
        );
        line.recordEvent(null, compaction);
      case 'event_msg':
        line.setTurn(payload['turn_id']);
        _recordEventMessage(line, payload);
    }
  }

  void _recordRequestUsage(LineProjectionBuilder line, Json payload) {
    line.setTurn(payload['turn_id']);
    line.setModel(payload['model']);
    final responseId = payload['response_id'];
    final usage = UsageEvent(
      scope: 'request',
      usageSource: 'codex.token_usage_record',
      responseId: responseId.shortLine(),
    ).withTokenCounts(payload['usage']);
    line.recordEvent(responseId, usage);
  }

  void _recordSessionMetadata(LineProjectionBuilder line, Json payload) {
    line.identifySession(payload['id'] ?? payload['session_id']);
    line.setModel(payload['model']);
    final repositoryContext = payload['git'].objectOrEmpty;
    line.sessionFields.addAll(
      {
        ...({...repositoryContext, 'cwd': payload['cwd']}).toRepositoryFields(),
        'startedAt': payload['timestamp'].utcTimestamp ?? line.timestamp,
        'cliVersion': payload['cli_version'].shortLine(),
        'modelProvider': payload['model_provider'].shortLine(),
        'parentSessionId': payload['parent_thread_id'].shortLine(),
        'producer': payload['originator'].shortLine(),
        'mode': payload['history_mode'].shortLine(),
        'contextWindow': payload['context_window'].intOrNull,
      }.removeNullValues(),
    );
  }

  void _recordTurnContext(LineProjectionBuilder line, Json payload) {
    line.setTurn(payload['turn_id']);
    line.setModel(payload['model']);
    final sandboxPolicy = payload['sandbox_policy'].objectOrEmpty;
    line.recordEvent(
      line.transcript.turnId,
      ArchiveEvent.activity(
        type: 'turn_context',
        cwd: payload['cwd'].shortLine(2048),
        reasoningEffort: payload['effort'].shortLine(),
        permissionMode: payload['approval_policy'].shortLine(),
        sandboxMode: sandboxPolicy['type'].shortLine(),
      ),
    );
  }

  void _recordResponseItem(
    LineProjectionBuilder line,
    Json item, {
    required bool hasOrdinals,
  }) {
    switch (item['type']) {
      case 'message':
        _recordResponseMessage(line, item, hasOrdinals: hasOrdinals);
      case 'function_call' || 'custom_tool_call' when !hasOrdinals:
        line.recordEvent(item['call_id'], _requestedTool(line, item));
      case 'function_call_output' || 'custom_tool_call_output'
          when !hasOrdinals:
        line.recordEvent(
          item['call_id'],
          ArchiveEvent.tool(completedAt: line.timestamp),
        );
    }
  }

  void _recordResponseMessage(
    LineProjectionBuilder line,
    Json item, {
    required bool hasOrdinals,
  }) {
    final role = item['role'];
    // Rollouts with ordinals record real prompts as UserMessage items.
    // Response inputs can contain synthetic context.
    final isLegacyPrompt = role == 'user' && !hasOrdinals;
    final isAssistantResponse = role == 'assistant';
    if (!isLegacyPrompt && !isAssistantResponse) {
      return;
    }
    final message = MessageEvent(
      role: role as String,
      text: item['content'].conversationText,
      phase: item['phase'].shortLine(),
    );
    line.recordEvent(item['id'], message);
  }

  ToolEvent _requestedTool(LineProjectionBuilder line, Json item) {
    final toolName = item['name'].shortLine();
    final tool = ToolEvent(
      name: toolName,
      startedAt: line.timestamp,
    ).withArguments(item['arguments'] ?? item['input']);
    if (toolName == 'apply_patch') {
      return tool.withPatchSummary(item['input']);
    }
    return tool;
  }

  void _recordEventMessage(LineProjectionBuilder line, Json payload) {
    switch (payload['type']) {
      case 'item_completed':
        _recordCompletedItem(line, payload, payload['item'].objectOrEmpty);
      case 'token_count':
        _recordUsageSnapshot(line, payload['info'].objectOrEmpty);
      case 'exec_command_end':
        line.recordEvent(payload['call_id'], _completedCommand(line, payload));
      case final String type &&
          ('task_started' ||
              'task_complete' ||
              'turn_aborted' ||
              'error' ||
              'thread_rolled_back' ||
              'context_compacted'):
        line.recordEvent(null, _taskActivity(type, payload));
    }
  }

  void _recordUsageSnapshot(LineProjectionBuilder line, Json usageInfo) {
    final snapshot = UsageEvent(
      scope: 'session_snapshot',
      usageSource: 'codex.token_count',
      contextWindow: usageInfo['model_context_window'].intOrNull,
    ).withTokenCounts(usageInfo['total_token_usage']);
    line.recordEvent(null, snapshot);
  }

  ToolEvent _completedCommand(LineProjectionBuilder line, Json payload) =>
      ToolEvent(
        name: 'exec_command',
        command: payload['command'].commandLabel,
        exitCode: payload['exit_code'].intOrNull,
        outcome: payload['status'].shortLine(),
        durationMs: payload['duration'].codexDurationMs,
        completedAt: line.timestamp,
      );

  ActivityEvent _taskActivity(String eventType, Json payload) => ActivityEvent(
    type: eventType,
    durationMs: payload['duration_ms'].intOrNull,
    timeToFirstTokenMs: payload['time_to_first_token_ms'].intOrNull,
    reason: payload['reason'].shortLine(),
    errorType: payload['codex_error_info'].shortLine(),
  );

  void _recordCompletedItem(LineProjectionBuilder line, Json event, Json item) {
    final itemId = item['id'];
    switch (item['type']) {
      case 'UserMessage':
        line.recordEvent(itemId, _completedMessage(item, role: 'user'));
      case 'AgentMessage':
        line.recordEvent(itemId, _completedMessage(item, role: 'assistant'));
      case 'ContextCompaction':
        line.recordEvent(
          itemId,
          const ArchiveEvent.activity(type: 'compaction'),
        );
      case final String itemType:
        _recordCompletedTool(line, item, (
          itemType: itemType,
          startedAt: event['started_at_ms'],
          completedAt: event['completed_at_ms'],
        ));
    }
  }

  MessageEvent _completedMessage(Json item, {required String role}) =>
      MessageEvent(
        role: role,
        text: item['content'].conversationText,
        phase: role == 'assistant' ? item['phase'].shortLine() : null,
      );

  String? _completedToolName(Json item, String itemType) => switch (itemType) {
    'CommandExecution' => 'exec_command',
    'FileChange' => 'apply_patch',
    'McpToolCall' => [
      item['server'].shortLine(),
      item['tool'].shortLine(),
    ].nonNulls.join('/'),
    'ImageView' => 'view_image',
    'WebSearch' => 'web_search',
    'CollabAgentToolCall' => item['tool'].shortLine() ?? 'subagent',
    'DynamicToolCall' => item['tool'].shortLine() ?? 'dynamic_tool',
    'Extension' => item['action'].shortLine() ?? 'extension',
    _ => null,
  };

  void _recordCompletedTool(
    LineProjectionBuilder line,
    Json item,
    ({String itemType, Object? startedAt, Object? completedAt}) completion,
  ) {
    final (:itemType, :startedAt, :completedAt) = completion;
    final toolName = _completedToolName(item, itemType);
    if (toolName == null) {
      return;
    }
    final parsedCommands = _readParsedCommands(item);
    final actions = _collectCommandActions(parsedCommands);
    final paths = _collectToolPaths(item, parsedCommands);
    final elapsed = (startedAt, completedAt).elapsedMilliseconds;
    final tool = ToolEvent(
      name: toolName,
      itemType: itemType,
      actions: actions.isEmpty ? null : actions,
      command: item['command'].commandLabel,
      paths: paths.isEmpty ? null : paths,
      outcome: item['status'].shortLine(),
      exitCode: item['exit_code'].intOrNull,
      durationMs: elapsed ?? item['duration'].codexDurationMs,
      startedAt: startedAt.utcTimestamp,
      completedAt: completedAt.utcTimestamp ?? line.timestamp,
    );
    line.recordEvent(item['id'], tool);
  }

  // Only the first commands and paths contribute to the compact tool summary.
  List<Json> _readParsedCommands(Json item) => item['parsed_cmd'].listOrEmpty
      .take(20)
      .map((command) => command.objectOrEmpty)
      .toList();

  List<String> _collectCommandActions(List<Json> parsedCommands) =>
      parsedCommands
          .map((command) => command['type'].shortLine())
          .nonNulls
          .where((action) => action != 'unknown')
          .toSet()
          .toList();

  List<String> _collectToolPaths(Json item, List<Json> parsedCommands) {
    final changes = item['changes'].objectOrEmpty;
    return [
      ...changes.keys.take(100).map((path) => path.shortLine(1024)).nonNulls,
      ...item.filePaths,
      for (final command in parsedCommands) ...command.filePaths,
    ];
  }
}

extension _CodexDuration on Object? {
  int? get codexDurationMs {
    if (this case final int milliseconds) {
      return milliseconds;
    }
    // Older rollouts serialize a duration as a seconds/nanoseconds object.
    final duration = objectOrEmpty;
    final seconds = duration['secs'];
    final nanos = duration['nanos'];
    if (seconds is! int || nanos is! int) {
      return null;
    }
    return seconds * 1000 + nanos ~/ 1000000;
  }
}

extension _CodexToolTimes on (Object?, Object?) {
  int? get elapsedMilliseconds => switch (this) {
    (final int startedAt, final int completedAt) => completedAt - startedAt,
    _ => null,
  };
}

/// Gives the importer a seekable snapshot without changing the Codex file.
Future<T> _withDecodedZstd<T>(File input, Future<T> Function(File) read) async {
  final directory = await Directory.systemTemp.createTemp('prompt-storer-');
  try {
    final output = File.fromUri(directory.uri.resolve('transcript.jsonl'));
    final ProcessResult result;
    try {
      result = await Process.run('zstd', [
        '--decompress',
        '--keep',
        '--quiet',
        '-o',
        output.path,
        '--',
        input.path,
      ]);
    } on ProcessException {
      throw const UserException(
        'Reading compressed Codex transcripts requires zstd on PATH.',
      );
    }
    if (result.exitCode != 0) {
      throw FileSystemException('Could not decompress transcript', input.path);
    }
    return await read(output);
  } finally {
    await directory.delete(recursive: true);
  }
}
