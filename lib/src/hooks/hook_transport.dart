import 'dart:convert';
import 'dart:io';

import '../capture/source.dart';
import '../support/records.dart';
import 'hook_notification.dart';

const hookRecordVariable = 'PROMPT_STORER_HOOK_RECORD';
const _workerEncodingPrefix = 'b64:';

Future<HookNotification?> readHookNotification(
  Stream<List<int>> input,
  String event,
  DateTime Function() now,
) async {
  // Bound memory if a provider sends an oversized hook payload through stdin.
  const maxInputBytes = 1024 * 1024;
  final bytes = <int>[];
  await for (final chunk in input) {
    if (bytes.length + chunk.length > maxInputBytes) {
      return null;
    }
    bytes.addAll(chunk);
  }
  return _parseOrNull(() {
    final fields = JsonValue(jsonDecode(utf8.decode(bytes))).objectOrEmpty;
    final path =
        (fields['transcript_path'] ?? fields['transcriptPath']).nonEmptyString;
    fields['sessionId'] = fields['session_id'] ?? fields['sessionId'];
    fields['turnId'] = fields['turn_id'] ?? fields['turnId'];
    fields['permissionMode'] = fields['permission_mode'];
    fields['reason'] ??= fields['stopReason'];
    fields['at'] = fields['timestamp'];
    // Drop oversized hints whole so truncation cannot select a different path.
    fields['transcriptPath'] = path != null && path.length <= 4096
        ? path
        : null;
    return _readNotification(fields, providerEvent: event, fallbackTime: now);
  });
}

HookNotification? decodeHookWorkerRecord(String? record) {
  // The worker record travels in one environment variable. Stay below the Windows limit.
  const maxEncodedLength = 32000;
  const maxJsonLength = 16000;
  if (record == null || record.length > maxEncodedLength) {
    return null;
  }
  return _parseOrNull(() {
    // Older workers passed raw JSON.
    final json = record.startsWith(_workerEncodingPrefix)
        ? utf8.decode(
            base64Decode(record.substring(_workerEncodingPrefix.length)),
          )
        : record;
    if (json.length > maxJsonLength) {
      return null;
    }
    return _readNotification(JsonValue(jsonDecode(json)).objectOrEmpty);
  });
}

String encodeHookWorkerRecord(HookNotification hook) {
  final json = jsonEncode(
    {
      'sessionId': hook.sessionId,
      'event': hook.event,
      'at': hook.at,
      'cwd': hook.cwd,
      'model': hook.model,
      'turnId': hook.turnId,
      'permissionMode': hook.permissionMode,
      'reason': hook.reason,
      'transcriptPath': hook.transcriptPath,
    }.removeNullValues(),
  );
  // Encode Unicode paths as ASCII for the process environment.
  return '$_workerEncodingPrefix${base64Encode(utf8.encode(json))}';
}

/// Starts collection without keeping the provider hook open during the import.
Future<void> dispatchHookWorker(
  String cliPath,
  Provider provider,
  HookNotification hook,
) async {
  await Process.start(
    cliPath,
    ['collect-hook', provider.name],
    environment: {hookRecordVariable: encodeHookWorkerRecord(hook)},
    mode: ProcessStartMode.detached,
  );
}

HookNotification? _parseOrNull(HookNotification? Function() parse) {
  try {
    return parse();
  } on FormatException {
    return null;
  }
}

HookNotification? _readNotification(
  Json fields, {
  String? providerEvent,
  DateTime Function()? fallbackTime,
}) {
  final sessionId = fields['sessionId'].shortLine(200);
  final event = providerEvent ?? fields['event'].shortLine(64);
  if (sessionId == null || event == null) {
    return null;
  }
  final at = fields['at'].utcTimestamp ?? fallbackTime?.call().toUtcTimestamp();
  if (at == null) {
    return null;
  }
  return HookNotification(
    sessionId: sessionId,
    event: event,
    at: at,
    cwd: fields['cwd'].shortLine(2048),
    model: fields['model'].shortLine(160),
    turnId: fields['turnId'].shortLine(200),
    permissionMode: fields['permissionMode'].shortLine(100),
    reason: fields['reason'].shortLine(100),
    transcriptPath: fields['transcriptPath'].nonEmptyString,
  );
}
