// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_rows.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExportRow {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportRow);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ExportRow()';
}


}

/// @nodoc
class $ExportRowCopyWith<$Res>  {
$ExportRowCopyWith(ExportRow _, $Res Function(ExportRow) __);
}


/// Adds pattern-matching-related methods to [ExportRow].
extension ExportRowPatterns on ExportRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionExportRow value)?  session,TResult Function( EventExportRow value)?  event,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionExportRow() when session != null:
return session(_that);case EventExportRow() when event != null:
return event(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionExportRow value)  session,required TResult Function( EventExportRow value)  event,}){
final _that = this;
switch (_that) {
case SessionExportRow():
return session(_that);case EventExportRow():
return event(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionExportRow value)?  session,TResult? Function( EventExportRow value)?  event,}){
final _that = this;
switch (_that) {
case SessionExportRow() when session != null:
return session(_that);case EventExportRow() when event != null:
return event(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ArchiveSession session,  EventCounts counts)?  session,TResult Function( ArchiveEvent event)?  event,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionExportRow() when session != null:
return session(_that.session,_that.counts);case EventExportRow() when event != null:
return event(_that.event);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ArchiveSession session,  EventCounts counts)  session,required TResult Function( ArchiveEvent event)  event,}) {final _that = this;
switch (_that) {
case SessionExportRow():
return session(_that.session,_that.counts);case EventExportRow():
return event(_that.event);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ArchiveSession session,  EventCounts counts)?  session,TResult? Function( ArchiveEvent event)?  event,}) {final _that = this;
switch (_that) {
case SessionExportRow() when session != null:
return session(_that.session,_that.counts);case EventExportRow() when event != null:
return event(_that.event);case _:
  return null;

}
}

}

/// @nodoc


class SessionExportRow extends ExportRow {
  const SessionExportRow({required this.session, required this.counts}): super._();
  

 final  ArchiveSession session;
 final  EventCounts counts;

/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionExportRowCopyWith<SessionExportRow> get copyWith => _$SessionExportRowCopyWithImpl<SessionExportRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionExportRow&&(identical(other.session, session) || other.session == session)&&(identical(other.counts, counts) || other.counts == counts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session,counts);
}

@override
String toString() {
    return 'ExportRow.session(session: $session, counts: $counts)';
}


}

/// @nodoc
abstract mixin class $SessionExportRowCopyWith<$Res> implements $ExportRowCopyWith<$Res> {
  factory $SessionExportRowCopyWith(SessionExportRow value, $Res Function(SessionExportRow) _then) = _$SessionExportRowCopyWithImpl;
@useResult
$Res call({
 ArchiveSession session, EventCounts counts
});


$ArchiveSessionCopyWith<$Res> get session;$EventCountsCopyWith<$Res> get counts;

}
/// @nodoc
class _$SessionExportRowCopyWithImpl<$Res>
    implements $SessionExportRowCopyWith<$Res> {
  _$SessionExportRowCopyWithImpl(this._self, this._then);

  final SessionExportRow _self;
  final $Res Function(SessionExportRow) _then;

/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,Object? counts = null,}) {
  return _then(SessionExportRow(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as ArchiveSession,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as EventCounts,
  ));
}

/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArchiveSessionCopyWith<$Res> get session {
  
  return $ArchiveSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventCountsCopyWith<$Res> get counts {
  
  return $EventCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc


class EventExportRow extends ExportRow {
  const EventExportRow(this.event): super._();
  

 final  ArchiveEvent event;

/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventExportRowCopyWith<EventExportRow> get copyWith => _$EventExportRowCopyWithImpl<EventExportRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EventExportRow&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,event);
}

@override
String toString() {
    return 'ExportRow.event(event: $event)';
}


}

/// @nodoc
abstract mixin class $EventExportRowCopyWith<$Res> implements $ExportRowCopyWith<$Res> {
  factory $EventExportRowCopyWith(EventExportRow value, $Res Function(EventExportRow) _then) = _$EventExportRowCopyWithImpl;
@useResult
$Res call({
 ArchiveEvent event
});


$ArchiveEventCopyWith<$Res> get event;

}
/// @nodoc
class _$EventExportRowCopyWithImpl<$Res>
    implements $EventExportRowCopyWith<$Res> {
  _$EventExportRowCopyWithImpl(this._self, this._then);

  final EventExportRow _self;
  final $Res Function(EventExportRow) _then;

/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = null,}) {
  return _then(EventExportRow(
null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as ArchiveEvent,
  ));
}

/// Create a copy of ExportRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArchiveEventCopyWith<$Res> get event {
  
  return $ArchiveEventCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}


/// @nodoc
mixin _$EventCounts {

 int get userMessages; int get assistantMessages; int get toolCalls; int get failedTools; int get turnsWithIds;
/// Create a copy of EventCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventCountsCopyWith<EventCounts> get copyWith => _$EventCountsCopyWithImpl<EventCounts>(this as EventCounts, _$identity);

  /// Serializes this EventCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventCounts&&(identical(other.userMessages, _this.userMessages) || other.userMessages == _this.userMessages)&&(identical(other.assistantMessages, _this.assistantMessages) || other.assistantMessages == _this.assistantMessages)&&(identical(other.toolCalls, _this.toolCalls) || other.toolCalls == _this.toolCalls)&&(identical(other.failedTools, _this.failedTools) || other.failedTools == _this.failedTools)&&(identical(other.turnsWithIds, _this.turnsWithIds) || other.turnsWithIds == _this.turnsWithIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventCounts;
  return Object.hash(runtimeType,_this.userMessages,_this.assistantMessages,_this.toolCalls,_this.failedTools,_this.turnsWithIds);
}

@override
String toString() {
  final _this = this as EventCounts;
  return 'EventCounts(userMessages: ${_this.userMessages}, assistantMessages: ${_this.assistantMessages}, toolCalls: ${_this.toolCalls}, failedTools: ${_this.failedTools}, turnsWithIds: ${_this.turnsWithIds})';
}


}

/// @nodoc
abstract mixin class $EventCountsCopyWith<$Res>  {
  factory $EventCountsCopyWith(EventCounts value, $Res Function(EventCounts) _then) = _$EventCountsCopyWithImpl;
@useResult
$Res call({
 int userMessages, int assistantMessages, int toolCalls, int failedTools, int turnsWithIds
});




}
/// @nodoc
class _$EventCountsCopyWithImpl<$Res>
    implements $EventCountsCopyWith<$Res> {
  _$EventCountsCopyWithImpl(this._self, this._then);

  final EventCounts _self;
  final $Res Function(EventCounts) _then;

/// Create a copy of EventCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userMessages = null,Object? assistantMessages = null,Object? toolCalls = null,Object? failedTools = null,Object? turnsWithIds = null,}) {
  return _then(EventCounts(
userMessages: null == userMessages ? _self.userMessages : userMessages // ignore: cast_nullable_to_non_nullable
as int,assistantMessages: null == assistantMessages ? _self.assistantMessages : assistantMessages // ignore: cast_nullable_to_non_nullable
as int,toolCalls: null == toolCalls ? _self.toolCalls : toolCalls // ignore: cast_nullable_to_non_nullable
as int,failedTools: null == failedTools ? _self.failedTools : failedTools // ignore: cast_nullable_to_non_nullable
as int,turnsWithIds: null == turnsWithIds ? _self.turnsWithIds : turnsWithIds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EventCounts].
extension EventCountsPatterns on EventCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventCounts() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventCounts value)  $default,){
final _that = this;
switch (_that) {
case _EventCounts():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventCounts value)?  $default,){
final _that = this;
switch (_that) {
case _EventCounts() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userMessages,  int assistantMessages,  int toolCalls,  int failedTools,  int turnsWithIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventCounts() when $default != null:
return $default(_that.userMessages,_that.assistantMessages,_that.toolCalls,_that.failedTools,_that.turnsWithIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userMessages,  int assistantMessages,  int toolCalls,  int failedTools,  int turnsWithIds)  $default,) {final _that = this;
switch (_that) {
case _EventCounts():
return $default(_that.userMessages,_that.assistantMessages,_that.toolCalls,_that.failedTools,_that.turnsWithIds);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userMessages,  int assistantMessages,  int toolCalls,  int failedTools,  int turnsWithIds)?  $default,) {final _that = this;
switch (_that) {
case _EventCounts() when $default != null:
return $default(_that.userMessages,_that.assistantMessages,_that.toolCalls,_that.failedTools,_that.turnsWithIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventCounts implements EventCounts {
  const _EventCounts({required this.userMessages, required this.assistantMessages, required this.toolCalls, required this.failedTools, required this.turnsWithIds});
  factory _EventCounts.fromJson(Map<String, dynamic> json) => _$EventCountsFromJson(json);

@override final  int userMessages;
@override final  int assistantMessages;
@override final  int toolCalls;
@override final  int failedTools;
@override final  int turnsWithIds;

/// Create a copy of EventCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventCountsCopyWith<_EventCounts> get copyWith => __$EventCountsCopyWithImpl<_EventCounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventCountsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventCounts&&(identical(other.userMessages, userMessages) || other.userMessages == userMessages)&&(identical(other.assistantMessages, assistantMessages) || other.assistantMessages == assistantMessages)&&(identical(other.toolCalls, toolCalls) || other.toolCalls == toolCalls)&&(identical(other.failedTools, failedTools) || other.failedTools == failedTools)&&(identical(other.turnsWithIds, turnsWithIds) || other.turnsWithIds == turnsWithIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userMessages,assistantMessages,toolCalls,failedTools,turnsWithIds);
}

@override
String toString() {
    return 'EventCounts(userMessages: $userMessages, assistantMessages: $assistantMessages, toolCalls: $toolCalls, failedTools: $failedTools, turnsWithIds: $turnsWithIds)';
}


}

/// @nodoc
abstract mixin class _$EventCountsCopyWith<$Res> implements $EventCountsCopyWith<$Res> {
  factory _$EventCountsCopyWith(_EventCounts value, $Res Function(_EventCounts) _then) = __$EventCountsCopyWithImpl;
@override @useResult
$Res call({
 int userMessages, int assistantMessages, int toolCalls, int failedTools, int turnsWithIds
});




}
/// @nodoc
class __$EventCountsCopyWithImpl<$Res>
    implements _$EventCountsCopyWith<$Res> {
  __$EventCountsCopyWithImpl(this._self, this._then);

  final _EventCounts _self;
  final $Res Function(_EventCounts) _then;

/// Create a copy of EventCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userMessages = null,Object? assistantMessages = null,Object? toolCalls = null,Object? failedTools = null,Object? turnsWithIds = null,}) {
  return _then(_EventCounts(
userMessages: null == userMessages ? _self.userMessages : userMessages // ignore: cast_nullable_to_non_nullable
as int,assistantMessages: null == assistantMessages ? _self.assistantMessages : assistantMessages // ignore: cast_nullable_to_non_nullable
as int,toolCalls: null == toolCalls ? _self.toolCalls : toolCalls // ignore: cast_nullable_to_non_nullable
as int,failedTools: null == failedTools ? _self.failedTools : failedTools // ignore: cast_nullable_to_non_nullable
as int,turnsWithIds: null == turnsWithIds ? _self.turnsWithIds : turnsWithIds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
