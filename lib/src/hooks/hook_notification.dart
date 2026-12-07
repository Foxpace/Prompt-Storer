import 'package:freezed_annotation/freezed_annotation.dart';

part 'hook_notification.freezed.dart';

@freezed
abstract class HookNotification with _$HookNotification {
  const factory HookNotification({
    required String sessionId,
    required String event,
    required String at,
    String? cwd,
    String? model,
    String? turnId,
    String? permissionMode,
    String? reason,
    String? transcriptPath,
  }) = _HookNotification;
}
