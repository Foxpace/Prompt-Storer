import 'dart:convert';

import 'package:prompt_storer/src/support/records.dart';

const _model = 'benchmark-model';

String codexTranscript(
  int session, {
  required int turns,
  required int eventsPerTurn,
}) {
  final metadata = _codexLine('session_meta', codexTurnTime(session, 0), {
    'id': codexSessionId(session),
    'model': _model,
    'cwd': '/benchmark/repo-${session % 10}',
    'git': {'branch': 'main'},
  });
  return [
    metadata,
    for (var turn = 0; turn < turns; turn++)
      codexTurn(session, turn, eventsPerTurn),
  ].join();
}

String codexSessionId(int session) =>
    '00000000-0000-4000-8000-${'$session'.padLeft(12, '0')}';

DateTime codexTurnTime(int session, int turn) =>
    DateTime.utc(2025).add(Duration(minutes: session * 75 + turn * 3));

String codexTurn(int session, int turn, int eventCount) {
  final at = codexTurnTime(session, turn);
  final turnId = 'turn-$turn';
  final lines = StringBuffer()
    ..write(
      _codexLine('turn_context', at, {'turn_id': turnId, 'model': _model}),
    );
  final context = (session: session, turn: turn, eventCount: eventCount);
  for (var index = 1; index < eventCount; index++) {
    final eventAt = at.add(Duration(seconds: index));
    final (type, payload) = _turnEvent(context, turnId, index);
    lines.write(_codexLine(type, eventAt, payload));
  }
  return lines.toString();
}

(String, Json) _turnEvent(
  ({int session, int turn, int eventCount}) context,
  String turnId,
  int index,
) {
  final eventId = '$turnId-event-$index';
  // Each turn has one prompt, two responses, usage records, and a completion.
  return switch (index) {
    1 || 2 || 3 => ('response_item', _messageEvent(context, eventId, index)),
    _ when index == context.eventCount - 1 => (
      'event_msg',
      {'type': 'task_complete', 'turn_id': turnId, 'duration_ms': 25000},
    ),
    _ when index % 4 == 0 => (
      'token_usage_record',
      _usageRecord(turnId, eventId),
    ),
    _ => ('event_msg', _toolCompletion(eventId)),
  };
}

Json _messageEvent(
  ({int session, int turn, int eventCount}) context,
  String eventId,
  int index,
) => {
  'type': 'message',
  'id': eventId,
  'role': index == 1 ? 'user' : 'assistant',
  'content': [
    {'type': 'text', 'text': _message(context.session, context.turn, index)},
  ],
};

Json _usageRecord(String turnId, String eventId) => {
  'turn_id': turnId,
  'response_id': eventId,
  'model': _model,
  'usage': {'input_tokens': 8500, 'output_tokens': 420, 'total_tokens': 8920},
};

Json _toolCompletion(String eventId) => {
  'type': 'item_completed',
  'item': {
    'type': 'CommandExecution',
    'id': eventId,
    'command': 'dart test',
    'status': 'completed',
    'exit_code': 0,
    'duration': {'secs': 1},
  },
};

String _message(int session, int turn, int index) {
  const sample =
      'The importer keeps the last complete line in its checkpoint. '
      'Run the archive tests and check the exported conversation order. ';
  final repeats = switch (index) {
    1 => 3,
    2 => 5,
    _ => turn % 5 == 0 ? 30 : 12,
  };
  return 'Session $session, turn $turn, message $index. ${sample * repeats}';
}

String _codexLine(String type, DateTime at, Json payload) {
  final line = jsonEncode({
    'type': type,
    'timestamp': at.toUtcTimestamp(),
    'payload': payload,
  });
  return '$line\n';
}
