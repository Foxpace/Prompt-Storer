import 'dart:io';

import '../../archive/event_records.dart';
import '../../support/records.dart';
import '../importer.dart';
import '../projection_fields.dart';
import '../transcript.dart';

class ClaudeTranscriptImporter extends ProviderTranscriptImporter {
  const ClaudeTranscriptImporter(File Function(String) fileAt)
    : super(const ClaudeEventFactory(), fileAt);
}

class ClaudeEventFactory extends TranscriptEventFactory {
  const ClaudeEventFactory();

  @override
  void recordEvents(LineProjectionBuilder line, Json entry) {
    line.identifySession(entry['sessionId']);
    if (line.transcript.agentId == null) {
      _recordSessionMetadata(line, entry);
    }

    final entryId = entry['uuid'].shortLine() ?? line.lineHash;
    switch (entry['type']) {
      case final String role && ('user' || 'assistant'):
        _recordChatEntry(line, _ClaudeChatEntry(entry, entryId, role));
      case 'summary':
        final summary = ActivityEvent(
          type: 'summary',
          text: entry['summary'].nonEmptyString,
        );
        line.recordEvent(entryId, summary);
      case 'system':
        _recordSystemEvent(line, entry, entryId);
      case 'progress':
        _recordAgentProgress(line, entry);
    }
  }

  void _recordSystemEvent(
    LineProjectionBuilder line,
    Json entry,
    String entryId,
  ) {
    switch (entry['subtype']) {
      case final String eventType &&
          ('compact_boundary' || 'microcompact_boundary' || 'api_error'):
        final activity = ActivityEvent(
          type: eventType,
          errorType: entry['error'].shortLine(),
        );
        line.recordEvent(entryId, activity);
    }
  }

  void _recordAgentProgress(LineProjectionBuilder line, Json entry) {
    final progress = entry['data'].objectOrEmpty;
    final childAgentId = progress['agentId'].shortLine();
    final isAgentProgress = progress['type'] == 'agent_progress';
    if (isAgentProgress && childAgentId != null) {
      final activity = ActivityEvent(
        type: 'subagent',
        childAgentId: childAgentId,
        parentToolCallId: entry['parentToolUseID'].shortLine(),
      );
      line.recordEvent(childAgentId, activity);
    }
  }

  void _recordSessionMetadata(LineProjectionBuilder line, Json entry) {
    line.sessionFields.addAll(
      {
        ...entry.toRepositoryFields(),
        'cliVersion': entry['version'].shortLine(),
        'title': (entry['customTitle'] ?? entry['summary']).shortLine(),
        'mode': entry['permissionMode'].shortLine(),
      }.removeNullValues(),
    );
  }

  void _recordChatEntry(
    LineProjectionBuilder line,
    _ClaudeChatEntry chatEntry,
  ) {
    _updateChatContext(line, chatEntry);
    _recordChatContent(line, chatEntry);
    if (chatEntry.isAssistant) {
      _recordAssistantMeasurements(line, chatEntry);
    }
  }

  void _updateChatContext(
    LineProjectionBuilder line,
    _ClaudeChatEntry chatEntry,
  ) {
    if (chatEntry.isAssistant) {
      line.setModel(chatEntry.message['model']);
      return;
    }
    final startsTurn =
        !chatEntry.isMetadata && chatEntry.content.conversationText != null;
    if (startsTurn) {
      line.setTurn(chatEntry.entryId);
    }
  }

  void _recordChatContent(
    LineProjectionBuilder line,
    _ClaudeChatEntry chatEntry,
  ) {
    final content = chatEntry.content;
    final isVisibleText = content is String && !chatEntry.isMetadata;
    if (isVisibleText) {
      line.recordEvent(chatEntry.entryId, chatEntry.messageWithText(content));
    }
    final blocks = content.listOrEmpty;
    for (var index = 0; index < blocks.length; index++) {
      _recordContentBlock(line, chatEntry, (
        block: blocks[index].objectOrEmpty,
        id: '${chatEntry.entryId}/$index',
      ));
    }
  }

  void _recordContentBlock(
    LineProjectionBuilder line,
    _ClaudeChatEntry chatEntry,
    ({Json block, String id}) content,
  ) {
    final (:block, :id) = content;
    switch (block['type']) {
      case 'tool_use' || 'server_tool_use':
        final tool = ToolEvent(
          name: block['name'].shortLine(),
          startedAt: line.timestamp,
        ).withArguments(block['input']);
        line.recordEvent(block['id'], tool);
      case 'tool_result':
        final toolResult = chatEntry.record['toolUseResult'].objectOrEmpty;
        line.recordEvent(
          block['tool_use_id'],
          _completedTool(line, block, toolResult),
        );
      case 'text' || 'image' || 'document' when !chatEntry.isMetadata:
        line.recordEvent(id, chatEntry.messageWithText([block]));
    }
  }

  ToolEvent _completedTool(
    LineProjectionBuilder line,
    Json block,
    Json result,
  ) {
    final failed = block['is_error'] == true;
    return ToolEvent(
      completedAt: line.timestamp,
      outcome: failed ? 'error' : 'success',
      exitCode: result['exitCode'].intOrNull,
      errorSummary: failed ? result['message'].shortLine(200) : null,
    );
  }

  void _recordAssistantMeasurements(
    LineProjectionBuilder line,
    _ClaudeChatEntry chatEntry,
  ) {
    final entryId = chatEntry.entryId;
    final messageId = chatEntry.message['id'].shortLine();
    final usage = chatEntry.message['usage'];
    line.recordEvent(
      messageId ?? entryId,
      UsageEvent(
        scope: 'request',
        usageSource: 'claude.message.usage',
        messageId: messageId,
        serviceTier: usage.objectOrEmpty['service_tier'].shortLine(),
      ).withTokenCounts(usage),
    );
    if (chatEntry.record['isApiErrorMessage'] == true) {
      line.recordEvent(
        entryId,
        ArchiveEvent.activity(
          type: 'api_error',
          errorType: chatEntry.record['error'].shortLine(),
        ),
      );
    }
  }
}

class _ClaudeChatEntry {
  _ClaudeChatEntry(this.record, this.entryId, this.role)
    : message = record['message'].objectOrEmpty;

  final Json record;
  final String entryId;
  final String role;
  final Json message;

  bool get isAssistant => role == 'assistant';
  bool get isMetadata => record['isMeta'] == true;
  Object? get content => message['content'];

  MessageEvent messageWithText(Object? content) => MessageEvent(
    text: content.conversationText,
    role: role,
    messageId: message['id'].shortLine(),
    parentId: record['parentUuid'].shortLine(),
    finishReason: message['stop_reason'].shortLine(),
  );
}
