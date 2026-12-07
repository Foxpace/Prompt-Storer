// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_records.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ArchiveEvent _$ArchiveEventFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'message':
          return MessageEvent.fromJson(
            json
          );
                case 'tool':
          return ToolEvent.fromJson(
            json
          );
                case 'usage':
          return UsageEvent.fromJson(
            json
          );
                case 'activity':
          return ActivityEvent.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'kind',
  'ArchiveEvent',
  'Invalid union type "${json['kind']}"!'
);
        }
      
}

/// @nodoc
mixin _$ArchiveEvent {

 String? get sessionKey; String? get sourceOrder; String? get at; String? get model; String? get turnId; String? get agentId; int? get sequence; int? get part;
/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArchiveEventCopyWith<ArchiveEvent> get copyWith => _$ArchiveEventCopyWithImpl<ArchiveEvent>(this as ArchiveEvent, _$identity);

  /// Serializes this ArchiveEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArchiveEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArchiveEvent&&(identical(other.sessionKey, _this.sessionKey) || other.sessionKey == _this.sessionKey)&&(identical(other.sourceOrder, _this.sourceOrder) || other.sourceOrder == _this.sourceOrder)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.turnId, _this.turnId) || other.turnId == _this.turnId)&&(identical(other.agentId, _this.agentId) || other.agentId == _this.agentId)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence)&&(identical(other.part, _this.part) || other.part == _this.part));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArchiveEvent;
  return Object.hash(runtimeType,_this.sessionKey,_this.sourceOrder,_this.at,_this.model,_this.turnId,_this.agentId,_this.sequence,_this.part);
}

@override
String toString() {
  final _this = this as ArchiveEvent;
  return 'ArchiveEvent(sessionKey: ${_this.sessionKey}, sourceOrder: ${_this.sourceOrder}, at: ${_this.at}, model: ${_this.model}, turnId: ${_this.turnId}, agentId: ${_this.agentId}, sequence: ${_this.sequence}, part: ${_this.part})';
}


}

/// @nodoc
abstract mixin class $ArchiveEventCopyWith<$Res>  {
  factory $ArchiveEventCopyWith(ArchiveEvent value, $Res Function(ArchiveEvent) _then) = _$ArchiveEventCopyWithImpl;
@useResult
$Res call({
 String? sessionKey, String? sourceOrder, String? at, String? model, String? turnId, String? agentId, int? sequence, int? part
});




}
/// @nodoc
class _$ArchiveEventCopyWithImpl<$Res>
    implements $ArchiveEventCopyWith<$Res> {
  _$ArchiveEventCopyWithImpl(this._self, this._then);

  final ArchiveEvent _self;
  final $Res Function(ArchiveEvent) _then;

/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionKey = freezed,Object? sourceOrder = freezed,Object? at = freezed,Object? model = freezed,Object? turnId = freezed,Object? agentId = freezed,Object? sequence = freezed,Object? part = freezed,}) {
  return _then(_self.copyWith(
sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as String?,sourceOrder: freezed == sourceOrder ? _self.sourceOrder : sourceOrder // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,agentId: freezed == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArchiveEvent].
extension ArchiveEventPatterns on ArchiveEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MessageEvent value)?  message,TResult Function( ToolEvent value)?  tool,TResult Function( UsageEvent value)?  usage,TResult Function( ActivityEvent value)?  activity,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MessageEvent() when message != null:
return message(_that);case ToolEvent() when tool != null:
return tool(_that);case UsageEvent() when usage != null:
return usage(_that);case ActivityEvent() when activity != null:
return activity(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MessageEvent value)  message,required TResult Function( ToolEvent value)  tool,required TResult Function( UsageEvent value)  usage,required TResult Function( ActivityEvent value)  activity,}){
final _that = this;
switch (_that) {
case MessageEvent():
return message(_that);case ToolEvent():
return tool(_that);case UsageEvent():
return usage(_that);case ActivityEvent():
return activity(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MessageEvent value)?  message,TResult? Function( ToolEvent value)?  tool,TResult? Function( UsageEvent value)?  usage,TResult? Function( ActivityEvent value)?  activity,}){
final _that = this;
switch (_that) {
case MessageEvent() when message != null:
return message(_that);case ToolEvent() when tool != null:
return tool(_that);case UsageEvent() when usage != null:
return usage(_that);case ActivityEvent() when activity != null:
return activity(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String role,  String? text,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? messageId,  String? parentId,  String? phase,  String? finishReason)?  message,TResult Function( String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? callId,  String? name,  String? itemType,  List<String>? actions,  String? command,  List<String>? paths,  String? outcome,  int? exitCode,  int? durationMs,  String? requestedAt,  String? startedAt,  String? completedAt,  String? errorType,  String? errorSummary,  int? fileEditCount,  int? linesAdded,  int? linesRemoved)?  tool,TResult Function( String scope,  String usageSource,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  int? inputTokens,  int? outputTokens,  int? totalTokens,  int? cacheReadTokens,  int? cacheWriteTokens,  int? reasoningTokens,  int? contextWindow,  String? responseId,  String? messageId,  String? serviceTier,  String? modelProvider,  num? durationMs,  num? timeToFirstTokenMs,  num? billingMultiplier,  String? providerCallId,  int? nanoAiu)?  usage,TResult Function( String type,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? text,  String? reason,  String? permissionMode,  String? cwd,  String? reasoningEffort,  String? sandboxMode,  int? durationMs,  int? timeToFirstTokenMs,  String? errorType,  String? childAgentId,  String? parentToolCallId,  String? previousModel,  String? contextTier,  int? totalNanoAiu,  int? totalApiDurationMs,  num? totalPremiumRequests,  String? agentName,  String? decision)?  activity,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MessageEvent() when message != null:
return message(_that.role,_that.text,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.messageId,_that.parentId,_that.phase,_that.finishReason);case ToolEvent() when tool != null:
return tool(_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.callId,_that.name,_that.itemType,_that.actions,_that.command,_that.paths,_that.outcome,_that.exitCode,_that.durationMs,_that.requestedAt,_that.startedAt,_that.completedAt,_that.errorType,_that.errorSummary,_that.fileEditCount,_that.linesAdded,_that.linesRemoved);case UsageEvent() when usage != null:
return usage(_that.scope,_that.usageSource,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.inputTokens,_that.outputTokens,_that.totalTokens,_that.cacheReadTokens,_that.cacheWriteTokens,_that.reasoningTokens,_that.contextWindow,_that.responseId,_that.messageId,_that.serviceTier,_that.modelProvider,_that.durationMs,_that.timeToFirstTokenMs,_that.billingMultiplier,_that.providerCallId,_that.nanoAiu);case ActivityEvent() when activity != null:
return activity(_that.type,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.text,_that.reason,_that.permissionMode,_that.cwd,_that.reasoningEffort,_that.sandboxMode,_that.durationMs,_that.timeToFirstTokenMs,_that.errorType,_that.childAgentId,_that.parentToolCallId,_that.previousModel,_that.contextTier,_that.totalNanoAiu,_that.totalApiDurationMs,_that.totalPremiumRequests,_that.agentName,_that.decision);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String role,  String? text,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? messageId,  String? parentId,  String? phase,  String? finishReason)  message,required TResult Function( String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? callId,  String? name,  String? itemType,  List<String>? actions,  String? command,  List<String>? paths,  String? outcome,  int? exitCode,  int? durationMs,  String? requestedAt,  String? startedAt,  String? completedAt,  String? errorType,  String? errorSummary,  int? fileEditCount,  int? linesAdded,  int? linesRemoved)  tool,required TResult Function( String scope,  String usageSource,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  int? inputTokens,  int? outputTokens,  int? totalTokens,  int? cacheReadTokens,  int? cacheWriteTokens,  int? reasoningTokens,  int? contextWindow,  String? responseId,  String? messageId,  String? serviceTier,  String? modelProvider,  num? durationMs,  num? timeToFirstTokenMs,  num? billingMultiplier,  String? providerCallId,  int? nanoAiu)  usage,required TResult Function( String type,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? text,  String? reason,  String? permissionMode,  String? cwd,  String? reasoningEffort,  String? sandboxMode,  int? durationMs,  int? timeToFirstTokenMs,  String? errorType,  String? childAgentId,  String? parentToolCallId,  String? previousModel,  String? contextTier,  int? totalNanoAiu,  int? totalApiDurationMs,  num? totalPremiumRequests,  String? agentName,  String? decision)  activity,}) {final _that = this;
switch (_that) {
case MessageEvent():
return message(_that.role,_that.text,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.messageId,_that.parentId,_that.phase,_that.finishReason);case ToolEvent():
return tool(_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.callId,_that.name,_that.itemType,_that.actions,_that.command,_that.paths,_that.outcome,_that.exitCode,_that.durationMs,_that.requestedAt,_that.startedAt,_that.completedAt,_that.errorType,_that.errorSummary,_that.fileEditCount,_that.linesAdded,_that.linesRemoved);case UsageEvent():
return usage(_that.scope,_that.usageSource,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.inputTokens,_that.outputTokens,_that.totalTokens,_that.cacheReadTokens,_that.cacheWriteTokens,_that.reasoningTokens,_that.contextWindow,_that.responseId,_that.messageId,_that.serviceTier,_that.modelProvider,_that.durationMs,_that.timeToFirstTokenMs,_that.billingMultiplier,_that.providerCallId,_that.nanoAiu);case ActivityEvent():
return activity(_that.type,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.text,_that.reason,_that.permissionMode,_that.cwd,_that.reasoningEffort,_that.sandboxMode,_that.durationMs,_that.timeToFirstTokenMs,_that.errorType,_that.childAgentId,_that.parentToolCallId,_that.previousModel,_that.contextTier,_that.totalNanoAiu,_that.totalApiDurationMs,_that.totalPremiumRequests,_that.agentName,_that.decision);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String role,  String? text,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? messageId,  String? parentId,  String? phase,  String? finishReason)?  message,TResult? Function( String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? callId,  String? name,  String? itemType,  List<String>? actions,  String? command,  List<String>? paths,  String? outcome,  int? exitCode,  int? durationMs,  String? requestedAt,  String? startedAt,  String? completedAt,  String? errorType,  String? errorSummary,  int? fileEditCount,  int? linesAdded,  int? linesRemoved)?  tool,TResult? Function( String scope,  String usageSource,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  int? inputTokens,  int? outputTokens,  int? totalTokens,  int? cacheReadTokens,  int? cacheWriteTokens,  int? reasoningTokens,  int? contextWindow,  String? responseId,  String? messageId,  String? serviceTier,  String? modelProvider,  num? durationMs,  num? timeToFirstTokenMs,  num? billingMultiplier,  String? providerCallId,  int? nanoAiu)?  usage,TResult? Function( String type,  String? sessionKey,  String? sourceOrder,  String? at,  String? model,  String? turnId,  String? agentId,  int? sequence,  int? part,  String? text,  String? reason,  String? permissionMode,  String? cwd,  String? reasoningEffort,  String? sandboxMode,  int? durationMs,  int? timeToFirstTokenMs,  String? errorType,  String? childAgentId,  String? parentToolCallId,  String? previousModel,  String? contextTier,  int? totalNanoAiu,  int? totalApiDurationMs,  num? totalPremiumRequests,  String? agentName,  String? decision)?  activity,}) {final _that = this;
switch (_that) {
case MessageEvent() when message != null:
return message(_that.role,_that.text,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.messageId,_that.parentId,_that.phase,_that.finishReason);case ToolEvent() when tool != null:
return tool(_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.callId,_that.name,_that.itemType,_that.actions,_that.command,_that.paths,_that.outcome,_that.exitCode,_that.durationMs,_that.requestedAt,_that.startedAt,_that.completedAt,_that.errorType,_that.errorSummary,_that.fileEditCount,_that.linesAdded,_that.linesRemoved);case UsageEvent() when usage != null:
return usage(_that.scope,_that.usageSource,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.inputTokens,_that.outputTokens,_that.totalTokens,_that.cacheReadTokens,_that.cacheWriteTokens,_that.reasoningTokens,_that.contextWindow,_that.responseId,_that.messageId,_that.serviceTier,_that.modelProvider,_that.durationMs,_that.timeToFirstTokenMs,_that.billingMultiplier,_that.providerCallId,_that.nanoAiu);case ActivityEvent() when activity != null:
return activity(_that.type,_that.sessionKey,_that.sourceOrder,_that.at,_that.model,_that.turnId,_that.agentId,_that.sequence,_that.part,_that.text,_that.reason,_that.permissionMode,_that.cwd,_that.reasoningEffort,_that.sandboxMode,_that.durationMs,_that.timeToFirstTokenMs,_that.errorType,_that.childAgentId,_that.parentToolCallId,_that.previousModel,_that.contextTier,_that.totalNanoAiu,_that.totalApiDurationMs,_that.totalPremiumRequests,_that.agentName,_that.decision);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class MessageEvent extends ArchiveEvent {
  const MessageEvent({required this.role, this.text, this.sessionKey, this.sourceOrder, this.at, this.model, this.turnId, this.agentId, this.sequence, this.part, this.messageId, this.parentId, this.phase, this.finishReason,  String? $type}): $type = $type ?? 'message',super._();
  factory MessageEvent.fromJson(Map<String, dynamic> json) => _$MessageEventFromJson(json);

 final  String role;
 final  String? text;
@override final  String? sessionKey;
@override final  String? sourceOrder;
@override final  String? at;
@override final  String? model;
@override final  String? turnId;
@override final  String? agentId;
@override final  int? sequence;
@override final  int? part;
 final  String? messageId;
 final  String? parentId;
 final  String? phase;
 final  String? finishReason;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageEventCopyWith<MessageEvent> get copyWith => _$MessageEventCopyWithImpl<MessageEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageEvent&&(identical(other.role, role) || other.role == role)&&(identical(other.text, text) || other.text == text)&&(identical(other.sessionKey, sessionKey) || other.sessionKey == sessionKey)&&(identical(other.sourceOrder, sourceOrder) || other.sourceOrder == sourceOrder)&&(identical(other.at, at) || other.at == at)&&(identical(other.model, model) || other.model == model)&&(identical(other.turnId, turnId) || other.turnId == turnId)&&(identical(other.agentId, agentId) || other.agentId == agentId)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.part, part) || other.part == part)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.finishReason, finishReason) || other.finishReason == finishReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,role,text,sessionKey,sourceOrder,at,model,turnId,agentId,sequence,part,messageId,parentId,phase,finishReason);
}

@override
String toString() {
    return 'ArchiveEvent.message(role: $role, text: $text, sessionKey: $sessionKey, sourceOrder: $sourceOrder, at: $at, model: $model, turnId: $turnId, agentId: $agentId, sequence: $sequence, part: $part, messageId: $messageId, parentId: $parentId, phase: $phase, finishReason: $finishReason)';
}


}

/// @nodoc
abstract mixin class $MessageEventCopyWith<$Res> implements $ArchiveEventCopyWith<$Res> {
  factory $MessageEventCopyWith(MessageEvent value, $Res Function(MessageEvent) _then) = _$MessageEventCopyWithImpl;
@override @useResult
$Res call({
 String role, String? text, String? sessionKey, String? sourceOrder, String? at, String? model, String? turnId, String? agentId, int? sequence, int? part, String? messageId, String? parentId, String? phase, String? finishReason
});




}
/// @nodoc
class _$MessageEventCopyWithImpl<$Res>
    implements $MessageEventCopyWith<$Res> {
  _$MessageEventCopyWithImpl(this._self, this._then);

  final MessageEvent _self;
  final $Res Function(MessageEvent) _then;

/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? role = null,Object? text = freezed,Object? sessionKey = freezed,Object? sourceOrder = freezed,Object? at = freezed,Object? model = freezed,Object? turnId = freezed,Object? agentId = freezed,Object? sequence = freezed,Object? part = freezed,Object? messageId = freezed,Object? parentId = freezed,Object? phase = freezed,Object? finishReason = freezed,}) {
  return _then(MessageEvent(
role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as String?,sourceOrder: freezed == sourceOrder ? _self.sourceOrder : sourceOrder // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,agentId: freezed == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,messageId: freezed == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,finishReason: freezed == finishReason ? _self.finishReason : finishReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class ToolEvent extends ArchiveEvent {
  const ToolEvent({this.sessionKey, this.sourceOrder, this.at, this.model, this.turnId, this.agentId, this.sequence, this.part, this.callId, this.name, this.itemType,  List<String>? actions, this.command,  List<String>? paths, this.outcome, this.exitCode, this.durationMs, this.requestedAt, this.startedAt, this.completedAt, this.errorType, this.errorSummary, this.fileEditCount, this.linesAdded, this.linesRemoved,  String? $type}): _actions = actions,_paths = paths,$type = $type ?? 'tool',super._();
  factory ToolEvent.fromJson(Map<String, dynamic> json) => _$ToolEventFromJson(json);

@override final  String? sessionKey;
@override final  String? sourceOrder;
@override final  String? at;
@override final  String? model;
@override final  String? turnId;
@override final  String? agentId;
@override final  int? sequence;
@override final  int? part;
 final  String? callId;
 final  String? name;
 final  String? itemType;
 final  List<String>? _actions;
 List<String>? get actions {
  final value = _actions;
  if (value == null) return null;
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  String? command;
 final  List<String>? _paths;
 List<String>? get paths {
  final value = _paths;
  if (value == null) return null;
  if (_paths is EqualUnmodifiableListView) return _paths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  String? outcome;
 final  int? exitCode;
 final  int? durationMs;
 final  String? requestedAt;
 final  String? startedAt;
 final  String? completedAt;
 final  String? errorType;
 final  String? errorSummary;
 final  int? fileEditCount;
 final  int? linesAdded;
 final  int? linesRemoved;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToolEventCopyWith<ToolEvent> get copyWith => _$ToolEventCopyWithImpl<ToolEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToolEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToolEvent&&(identical(other.sessionKey, sessionKey) || other.sessionKey == sessionKey)&&(identical(other.sourceOrder, sourceOrder) || other.sourceOrder == sourceOrder)&&(identical(other.at, at) || other.at == at)&&(identical(other.model, model) || other.model == model)&&(identical(other.turnId, turnId) || other.turnId == turnId)&&(identical(other.agentId, agentId) || other.agentId == agentId)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.part, part) || other.part == part)&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.name, name) || other.name == name)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&const DeepCollectionEquality().equals(other.actions, _actions)&&(identical(other.command, command) || other.command == command)&&const DeepCollectionEquality().equals(other.paths, _paths)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.exitCode, exitCode) || other.exitCode == exitCode)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.errorType, errorType) || other.errorType == errorType)&&(identical(other.errorSummary, errorSummary) || other.errorSummary == errorSummary)&&(identical(other.fileEditCount, fileEditCount) || other.fileEditCount == fileEditCount)&&(identical(other.linesAdded, linesAdded) || other.linesAdded == linesAdded)&&(identical(other.linesRemoved, linesRemoved) || other.linesRemoved == linesRemoved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,sessionKey,sourceOrder,at,model,turnId,agentId,sequence,part,callId,name,itemType,const DeepCollectionEquality().hash(_actions),command,const DeepCollectionEquality().hash(_paths),outcome,exitCode,durationMs,requestedAt,startedAt,completedAt,errorType,errorSummary,fileEditCount,linesAdded,linesRemoved]);
}

@override
String toString() {
    return 'ArchiveEvent.tool(sessionKey: $sessionKey, sourceOrder: $sourceOrder, at: $at, model: $model, turnId: $turnId, agentId: $agentId, sequence: $sequence, part: $part, callId: $callId, name: $name, itemType: $itemType, actions: $actions, command: $command, paths: $paths, outcome: $outcome, exitCode: $exitCode, durationMs: $durationMs, requestedAt: $requestedAt, startedAt: $startedAt, completedAt: $completedAt, errorType: $errorType, errorSummary: $errorSummary, fileEditCount: $fileEditCount, linesAdded: $linesAdded, linesRemoved: $linesRemoved)';
}


}

/// @nodoc
abstract mixin class $ToolEventCopyWith<$Res> implements $ArchiveEventCopyWith<$Res> {
  factory $ToolEventCopyWith(ToolEvent value, $Res Function(ToolEvent) _then) = _$ToolEventCopyWithImpl;
@override @useResult
$Res call({
 String? sessionKey, String? sourceOrder, String? at, String? model, String? turnId, String? agentId, int? sequence, int? part, String? callId, String? name, String? itemType, List<String>? actions, String? command, List<String>? paths, String? outcome, int? exitCode, int? durationMs, String? requestedAt, String? startedAt, String? completedAt, String? errorType, String? errorSummary, int? fileEditCount, int? linesAdded, int? linesRemoved
});




}
/// @nodoc
class _$ToolEventCopyWithImpl<$Res>
    implements $ToolEventCopyWith<$Res> {
  _$ToolEventCopyWithImpl(this._self, this._then);

  final ToolEvent _self;
  final $Res Function(ToolEvent) _then;

/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionKey = freezed,Object? sourceOrder = freezed,Object? at = freezed,Object? model = freezed,Object? turnId = freezed,Object? agentId = freezed,Object? sequence = freezed,Object? part = freezed,Object? callId = freezed,Object? name = freezed,Object? itemType = freezed,Object? actions = freezed,Object? command = freezed,Object? paths = freezed,Object? outcome = freezed,Object? exitCode = freezed,Object? durationMs = freezed,Object? requestedAt = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? errorType = freezed,Object? errorSummary = freezed,Object? fileEditCount = freezed,Object? linesAdded = freezed,Object? linesRemoved = freezed,}) {
  return _then(ToolEvent(
sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as String?,sourceOrder: freezed == sourceOrder ? _self.sourceOrder : sourceOrder // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,agentId: freezed == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,callId: freezed == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,actions: freezed == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<String>?,command: freezed == command ? _self.command : command // ignore: cast_nullable_to_non_nullable
as String?,paths: freezed == paths ? _self._paths : paths // ignore: cast_nullable_to_non_nullable
as List<String>?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,exitCode: freezed == exitCode ? _self.exitCode : exitCode // ignore: cast_nullable_to_non_nullable
as int?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as String?,errorType: freezed == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as String?,errorSummary: freezed == errorSummary ? _self.errorSummary : errorSummary // ignore: cast_nullable_to_non_nullable
as String?,fileEditCount: freezed == fileEditCount ? _self.fileEditCount : fileEditCount // ignore: cast_nullable_to_non_nullable
as int?,linesAdded: freezed == linesAdded ? _self.linesAdded : linesAdded // ignore: cast_nullable_to_non_nullable
as int?,linesRemoved: freezed == linesRemoved ? _self.linesRemoved : linesRemoved // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class UsageEvent extends ArchiveEvent {
  const UsageEvent({required this.scope, required this.usageSource, this.sessionKey, this.sourceOrder, this.at, this.model, this.turnId, this.agentId, this.sequence, this.part, this.inputTokens, this.outputTokens, this.totalTokens, this.cacheReadTokens, this.cacheWriteTokens, this.reasoningTokens, this.contextWindow, this.responseId, this.messageId, this.serviceTier, this.modelProvider, this.durationMs, this.timeToFirstTokenMs, this.billingMultiplier, this.providerCallId, this.nanoAiu,  String? $type}): $type = $type ?? 'usage',super._();
  factory UsageEvent.fromJson(Map<String, dynamic> json) => _$UsageEventFromJson(json);

 final  String scope;
 final  String usageSource;
@override final  String? sessionKey;
@override final  String? sourceOrder;
@override final  String? at;
@override final  String? model;
@override final  String? turnId;
@override final  String? agentId;
@override final  int? sequence;
@override final  int? part;
 final  int? inputTokens;
 final  int? outputTokens;
 final  int? totalTokens;
 final  int? cacheReadTokens;
 final  int? cacheWriteTokens;
 final  int? reasoningTokens;
 final  int? contextWindow;
 final  String? responseId;
 final  String? messageId;
 final  String? serviceTier;
 final  String? modelProvider;
 final  num? durationMs;
 final  num? timeToFirstTokenMs;
 final  num? billingMultiplier;
 final  String? providerCallId;
 final  int? nanoAiu;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsageEventCopyWith<UsageEvent> get copyWith => _$UsageEventCopyWithImpl<UsageEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsageEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsageEvent&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.usageSource, usageSource) || other.usageSource == usageSource)&&(identical(other.sessionKey, sessionKey) || other.sessionKey == sessionKey)&&(identical(other.sourceOrder, sourceOrder) || other.sourceOrder == sourceOrder)&&(identical(other.at, at) || other.at == at)&&(identical(other.model, model) || other.model == model)&&(identical(other.turnId, turnId) || other.turnId == turnId)&&(identical(other.agentId, agentId) || other.agentId == agentId)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.part, part) || other.part == part)&&(identical(other.inputTokens, inputTokens) || other.inputTokens == inputTokens)&&(identical(other.outputTokens, outputTokens) || other.outputTokens == outputTokens)&&(identical(other.totalTokens, totalTokens) || other.totalTokens == totalTokens)&&(identical(other.cacheReadTokens, cacheReadTokens) || other.cacheReadTokens == cacheReadTokens)&&(identical(other.cacheWriteTokens, cacheWriteTokens) || other.cacheWriteTokens == cacheWriteTokens)&&(identical(other.reasoningTokens, reasoningTokens) || other.reasoningTokens == reasoningTokens)&&(identical(other.contextWindow, contextWindow) || other.contextWindow == contextWindow)&&(identical(other.responseId, responseId) || other.responseId == responseId)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.serviceTier, serviceTier) || other.serviceTier == serviceTier)&&(identical(other.modelProvider, modelProvider) || other.modelProvider == modelProvider)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.timeToFirstTokenMs, timeToFirstTokenMs) || other.timeToFirstTokenMs == timeToFirstTokenMs)&&(identical(other.billingMultiplier, billingMultiplier) || other.billingMultiplier == billingMultiplier)&&(identical(other.providerCallId, providerCallId) || other.providerCallId == providerCallId)&&(identical(other.nanoAiu, nanoAiu) || other.nanoAiu == nanoAiu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,scope,usageSource,sessionKey,sourceOrder,at,model,turnId,agentId,sequence,part,inputTokens,outputTokens,totalTokens,cacheReadTokens,cacheWriteTokens,reasoningTokens,contextWindow,responseId,messageId,serviceTier,modelProvider,durationMs,timeToFirstTokenMs,billingMultiplier,providerCallId,nanoAiu]);
}

@override
String toString() {
    return 'ArchiveEvent.usage(scope: $scope, usageSource: $usageSource, sessionKey: $sessionKey, sourceOrder: $sourceOrder, at: $at, model: $model, turnId: $turnId, agentId: $agentId, sequence: $sequence, part: $part, inputTokens: $inputTokens, outputTokens: $outputTokens, totalTokens: $totalTokens, cacheReadTokens: $cacheReadTokens, cacheWriteTokens: $cacheWriteTokens, reasoningTokens: $reasoningTokens, contextWindow: $contextWindow, responseId: $responseId, messageId: $messageId, serviceTier: $serviceTier, modelProvider: $modelProvider, durationMs: $durationMs, timeToFirstTokenMs: $timeToFirstTokenMs, billingMultiplier: $billingMultiplier, providerCallId: $providerCallId, nanoAiu: $nanoAiu)';
}


}

/// @nodoc
abstract mixin class $UsageEventCopyWith<$Res> implements $ArchiveEventCopyWith<$Res> {
  factory $UsageEventCopyWith(UsageEvent value, $Res Function(UsageEvent) _then) = _$UsageEventCopyWithImpl;
@override @useResult
$Res call({
 String scope, String usageSource, String? sessionKey, String? sourceOrder, String? at, String? model, String? turnId, String? agentId, int? sequence, int? part, int? inputTokens, int? outputTokens, int? totalTokens, int? cacheReadTokens, int? cacheWriteTokens, int? reasoningTokens, int? contextWindow, String? responseId, String? messageId, String? serviceTier, String? modelProvider, num? durationMs, num? timeToFirstTokenMs, num? billingMultiplier, String? providerCallId, int? nanoAiu
});




}
/// @nodoc
class _$UsageEventCopyWithImpl<$Res>
    implements $UsageEventCopyWith<$Res> {
  _$UsageEventCopyWithImpl(this._self, this._then);

  final UsageEvent _self;
  final $Res Function(UsageEvent) _then;

/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? usageSource = null,Object? sessionKey = freezed,Object? sourceOrder = freezed,Object? at = freezed,Object? model = freezed,Object? turnId = freezed,Object? agentId = freezed,Object? sequence = freezed,Object? part = freezed,Object? inputTokens = freezed,Object? outputTokens = freezed,Object? totalTokens = freezed,Object? cacheReadTokens = freezed,Object? cacheWriteTokens = freezed,Object? reasoningTokens = freezed,Object? contextWindow = freezed,Object? responseId = freezed,Object? messageId = freezed,Object? serviceTier = freezed,Object? modelProvider = freezed,Object? durationMs = freezed,Object? timeToFirstTokenMs = freezed,Object? billingMultiplier = freezed,Object? providerCallId = freezed,Object? nanoAiu = freezed,}) {
  return _then(UsageEvent(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,usageSource: null == usageSource ? _self.usageSource : usageSource // ignore: cast_nullable_to_non_nullable
as String,sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as String?,sourceOrder: freezed == sourceOrder ? _self.sourceOrder : sourceOrder // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,agentId: freezed == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,inputTokens: freezed == inputTokens ? _self.inputTokens : inputTokens // ignore: cast_nullable_to_non_nullable
as int?,outputTokens: freezed == outputTokens ? _self.outputTokens : outputTokens // ignore: cast_nullable_to_non_nullable
as int?,totalTokens: freezed == totalTokens ? _self.totalTokens : totalTokens // ignore: cast_nullable_to_non_nullable
as int?,cacheReadTokens: freezed == cacheReadTokens ? _self.cacheReadTokens : cacheReadTokens // ignore: cast_nullable_to_non_nullable
as int?,cacheWriteTokens: freezed == cacheWriteTokens ? _self.cacheWriteTokens : cacheWriteTokens // ignore: cast_nullable_to_non_nullable
as int?,reasoningTokens: freezed == reasoningTokens ? _self.reasoningTokens : reasoningTokens // ignore: cast_nullable_to_non_nullable
as int?,contextWindow: freezed == contextWindow ? _self.contextWindow : contextWindow // ignore: cast_nullable_to_non_nullable
as int?,responseId: freezed == responseId ? _self.responseId : responseId // ignore: cast_nullable_to_non_nullable
as String?,messageId: freezed == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String?,serviceTier: freezed == serviceTier ? _self.serviceTier : serviceTier // ignore: cast_nullable_to_non_nullable
as String?,modelProvider: freezed == modelProvider ? _self.modelProvider : modelProvider // ignore: cast_nullable_to_non_nullable
as String?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as num?,timeToFirstTokenMs: freezed == timeToFirstTokenMs ? _self.timeToFirstTokenMs : timeToFirstTokenMs // ignore: cast_nullable_to_non_nullable
as num?,billingMultiplier: freezed == billingMultiplier ? _self.billingMultiplier : billingMultiplier // ignore: cast_nullable_to_non_nullable
as num?,providerCallId: freezed == providerCallId ? _self.providerCallId : providerCallId // ignore: cast_nullable_to_non_nullable
as String?,nanoAiu: freezed == nanoAiu ? _self.nanoAiu : nanoAiu // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class ActivityEvent extends ArchiveEvent {
  const ActivityEvent({required this.type, this.sessionKey, this.sourceOrder, this.at, this.model, this.turnId, this.agentId, this.sequence, this.part, this.text, this.reason, this.permissionMode, this.cwd, this.reasoningEffort, this.sandboxMode, this.durationMs, this.timeToFirstTokenMs, this.errorType, this.childAgentId, this.parentToolCallId, this.previousModel, this.contextTier, this.totalNanoAiu, this.totalApiDurationMs, this.totalPremiumRequests, this.agentName, this.decision,  String? $type}): $type = $type ?? 'activity',super._();
  factory ActivityEvent.fromJson(Map<String, dynamic> json) => _$ActivityEventFromJson(json);

 final  String type;
@override final  String? sessionKey;
@override final  String? sourceOrder;
@override final  String? at;
@override final  String? model;
@override final  String? turnId;
@override final  String? agentId;
@override final  int? sequence;
@override final  int? part;
 final  String? text;
 final  String? reason;
 final  String? permissionMode;
 final  String? cwd;
 final  String? reasoningEffort;
 final  String? sandboxMode;
 final  int? durationMs;
 final  int? timeToFirstTokenMs;
 final  String? errorType;
 final  String? childAgentId;
 final  String? parentToolCallId;
 final  String? previousModel;
 final  String? contextTier;
 final  int? totalNanoAiu;
 final  int? totalApiDurationMs;
 final  num? totalPremiumRequests;
 final  String? agentName;
 final  String? decision;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityEventCopyWith<ActivityEvent> get copyWith => _$ActivityEventCopyWithImpl<ActivityEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.sessionKey, sessionKey) || other.sessionKey == sessionKey)&&(identical(other.sourceOrder, sourceOrder) || other.sourceOrder == sourceOrder)&&(identical(other.at, at) || other.at == at)&&(identical(other.model, model) || other.model == model)&&(identical(other.turnId, turnId) || other.turnId == turnId)&&(identical(other.agentId, agentId) || other.agentId == agentId)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.part, part) || other.part == part)&&(identical(other.text, text) || other.text == text)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.permissionMode, permissionMode) || other.permissionMode == permissionMode)&&(identical(other.cwd, cwd) || other.cwd == cwd)&&(identical(other.reasoningEffort, reasoningEffort) || other.reasoningEffort == reasoningEffort)&&(identical(other.sandboxMode, sandboxMode) || other.sandboxMode == sandboxMode)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.timeToFirstTokenMs, timeToFirstTokenMs) || other.timeToFirstTokenMs == timeToFirstTokenMs)&&(identical(other.errorType, errorType) || other.errorType == errorType)&&(identical(other.childAgentId, childAgentId) || other.childAgentId == childAgentId)&&(identical(other.parentToolCallId, parentToolCallId) || other.parentToolCallId == parentToolCallId)&&(identical(other.previousModel, previousModel) || other.previousModel == previousModel)&&(identical(other.contextTier, contextTier) || other.contextTier == contextTier)&&(identical(other.totalNanoAiu, totalNanoAiu) || other.totalNanoAiu == totalNanoAiu)&&(identical(other.totalApiDurationMs, totalApiDurationMs) || other.totalApiDurationMs == totalApiDurationMs)&&(identical(other.totalPremiumRequests, totalPremiumRequests) || other.totalPremiumRequests == totalPremiumRequests)&&(identical(other.agentName, agentName) || other.agentName == agentName)&&(identical(other.decision, decision) || other.decision == decision));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,type,sessionKey,sourceOrder,at,model,turnId,agentId,sequence,part,text,reason,permissionMode,cwd,reasoningEffort,sandboxMode,durationMs,timeToFirstTokenMs,errorType,childAgentId,parentToolCallId,previousModel,contextTier,totalNanoAiu,totalApiDurationMs,totalPremiumRequests,agentName,decision]);
}

@override
String toString() {
    return 'ArchiveEvent.activity(type: $type, sessionKey: $sessionKey, sourceOrder: $sourceOrder, at: $at, model: $model, turnId: $turnId, agentId: $agentId, sequence: $sequence, part: $part, text: $text, reason: $reason, permissionMode: $permissionMode, cwd: $cwd, reasoningEffort: $reasoningEffort, sandboxMode: $sandboxMode, durationMs: $durationMs, timeToFirstTokenMs: $timeToFirstTokenMs, errorType: $errorType, childAgentId: $childAgentId, parentToolCallId: $parentToolCallId, previousModel: $previousModel, contextTier: $contextTier, totalNanoAiu: $totalNanoAiu, totalApiDurationMs: $totalApiDurationMs, totalPremiumRequests: $totalPremiumRequests, agentName: $agentName, decision: $decision)';
}


}

/// @nodoc
abstract mixin class $ActivityEventCopyWith<$Res> implements $ArchiveEventCopyWith<$Res> {
  factory $ActivityEventCopyWith(ActivityEvent value, $Res Function(ActivityEvent) _then) = _$ActivityEventCopyWithImpl;
@override @useResult
$Res call({
 String type, String? sessionKey, String? sourceOrder, String? at, String? model, String? turnId, String? agentId, int? sequence, int? part, String? text, String? reason, String? permissionMode, String? cwd, String? reasoningEffort, String? sandboxMode, int? durationMs, int? timeToFirstTokenMs, String? errorType, String? childAgentId, String? parentToolCallId, String? previousModel, String? contextTier, int? totalNanoAiu, int? totalApiDurationMs, num? totalPremiumRequests, String? agentName, String? decision
});




}
/// @nodoc
class _$ActivityEventCopyWithImpl<$Res>
    implements $ActivityEventCopyWith<$Res> {
  _$ActivityEventCopyWithImpl(this._self, this._then);

  final ActivityEvent _self;
  final $Res Function(ActivityEvent) _then;

/// Create a copy of ArchiveEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? sessionKey = freezed,Object? sourceOrder = freezed,Object? at = freezed,Object? model = freezed,Object? turnId = freezed,Object? agentId = freezed,Object? sequence = freezed,Object? part = freezed,Object? text = freezed,Object? reason = freezed,Object? permissionMode = freezed,Object? cwd = freezed,Object? reasoningEffort = freezed,Object? sandboxMode = freezed,Object? durationMs = freezed,Object? timeToFirstTokenMs = freezed,Object? errorType = freezed,Object? childAgentId = freezed,Object? parentToolCallId = freezed,Object? previousModel = freezed,Object? contextTier = freezed,Object? totalNanoAiu = freezed,Object? totalApiDurationMs = freezed,Object? totalPremiumRequests = freezed,Object? agentName = freezed,Object? decision = freezed,}) {
  return _then(ActivityEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as String?,sourceOrder: freezed == sourceOrder ? _self.sourceOrder : sourceOrder // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,agentId: freezed == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,permissionMode: freezed == permissionMode ? _self.permissionMode : permissionMode // ignore: cast_nullable_to_non_nullable
as String?,cwd: freezed == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String?,reasoningEffort: freezed == reasoningEffort ? _self.reasoningEffort : reasoningEffort // ignore: cast_nullable_to_non_nullable
as String?,sandboxMode: freezed == sandboxMode ? _self.sandboxMode : sandboxMode // ignore: cast_nullable_to_non_nullable
as String?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,timeToFirstTokenMs: freezed == timeToFirstTokenMs ? _self.timeToFirstTokenMs : timeToFirstTokenMs // ignore: cast_nullable_to_non_nullable
as int?,errorType: freezed == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as String?,childAgentId: freezed == childAgentId ? _self.childAgentId : childAgentId // ignore: cast_nullable_to_non_nullable
as String?,parentToolCallId: freezed == parentToolCallId ? _self.parentToolCallId : parentToolCallId // ignore: cast_nullable_to_non_nullable
as String?,previousModel: freezed == previousModel ? _self.previousModel : previousModel // ignore: cast_nullable_to_non_nullable
as String?,contextTier: freezed == contextTier ? _self.contextTier : contextTier // ignore: cast_nullable_to_non_nullable
as String?,totalNanoAiu: freezed == totalNanoAiu ? _self.totalNanoAiu : totalNanoAiu // ignore: cast_nullable_to_non_nullable
as int?,totalApiDurationMs: freezed == totalApiDurationMs ? _self.totalApiDurationMs : totalApiDurationMs // ignore: cast_nullable_to_non_nullable
as int?,totalPremiumRequests: freezed == totalPremiumRequests ? _self.totalPremiumRequests : totalPremiumRequests // ignore: cast_nullable_to_non_nullable
as num?,agentName: freezed == agentName ? _self.agentName : agentName // ignore: cast_nullable_to_non_nullable
as String?,decision: freezed == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
