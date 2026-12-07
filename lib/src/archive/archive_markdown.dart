import 'dart:convert';

import 'event_records.dart';
import 'export_renderer.dart';
import 'export_rows.dart';

final class MarkdownRenderer implements SessionExportRenderer {
  const MarkdownRenderer();

  @override
  void render(
    StringSink sink,
    SessionExportRow header,
    Iterable<ArchiveEvent> events,
  ) {
    _writeHeader(sink, header);
    for (final event in events) {
      _writeEvent(sink, event);
    }
    sink.writeln('\n');
  }

  void _writeHeader(StringSink sink, SessionExportRow header) {
    final session = header.session;
    final counts = header.counts;
    sink.writeln('# ${_inline(session.title ?? session.key)}\n');
    for (final (label, value) in [
      ('Session', session.key),
      ('Started', session.startedAt),
      ('Last activity', session.lastActivityAt),
      ('Ended', session.endedAt),
      ('Project', session.cwd),
      ('Branch', session.branch),
    ]) {
      if (value != null) {
        sink.writeln('- $label: ${_inline(value)}');
      }
    }
    if (session.models.isNotEmpty) {
      sink.writeln('- Models: ${session.models.map(_inline).join(', ')}');
    }
    sink.writeln(
      '- Messages: ${counts.userMessages} user, ${counts.assistantMessages} assistant',
    );
    sink.writeln(
      '- Tools: ${counts.toolCalls} calls, ${counts.failedTools} failures\n',
    );
  }

  void _writeEvent(StringSink sink, ArchiveEvent event) {
    final timestamp = event.at;
    final timeLabel = timestamp == null ? '' : ' · ${_inline(timestamp)}';
    final agentId = event.agentId;
    final agentLabel = agentId == null ? '' : ' · agent ${_inline(agentId)}';
    switch (event) {
      case MessageEvent(:final role, :final text):
        final speaker = role == 'user' ? 'User' : 'Assistant';
        sink.writeln('## $speaker$timeLabel$agentLabel\n');
        if (text != null) {
          _writeQuote(sink, text);
        }
      case ActivityEvent(:final type, text: final text?):
        sink.writeln('## ${_inline(type)}$timeLabel$agentLabel\n');
        _writeQuote(sink, text);
      case ActivityEvent(:final type):
        sink.writeln('- **${_inline(type)}**$timeLabel$agentLabel');
      case ToolEvent():
        _writeTool(sink, event, metadataLabel: '$timeLabel$agentLabel');
      case UsageEvent():
        _writeUsage(sink, event, timeLabel: timeLabel);
    }
  }

  void _writeTool(
    StringSink sink,
    ToolEvent event, {
    required String metadataLabel,
  }) {
    final details = [
      event.name ?? 'tool',
      ?event.command,
      ?event.outcome,
      if (event.exitCode case final code?) 'exit $code',
      if (event.durationMs case final milliseconds?) '$milliseconds ms',
      ...?event.paths,
      ?event.errorSummary,
    ];
    sink.writeln(
      '- **Tool**$metadataLabel · ${details.map(_inline).join(' · ')}',
    );
  }

  void _writeUsage(
    StringSink sink,
    UsageEvent event, {
    required String timeLabel,
  }) {
    final values = [
      for (final (label, value) in [
        ('input', event.inputTokens),
        ('output', event.outputTokens),
        ('cache read', event.cacheReadTokens),
        ('cache write', event.cacheWriteTokens),
        ('reasoning', event.reasoningTokens),
        ('total', event.totalTokens),
      ])
        if (value != null) '$label $value',
    ];
    if (values.isNotEmpty) {
      sink.writeln(
        '- **Usage**$timeLabel · ${_inline(event.scope)} · '
        '${values.join(', ')}',
      );
    }
  }

  void _writeQuote(StringSink sink, String value) {
    for (final line in const LineSplitter().convert(value)) {
      sink.writeln('> $line');
    }
    sink.writeln();
  }

  static final _inlineSpecials = RegExp(r'[\\`*_[\]<>]');

  String _inline(String value) =>
      value.replaceAllMapped(_inlineSpecials, (match) => '\\${match[0]}');
}
