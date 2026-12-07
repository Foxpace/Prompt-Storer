// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hook_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HookNotification {

 String get sessionId; String get event; String get at; String? get cwd; String? get model; String? get turnId; String? get permissionMode; String? get reason; String? get transcriptPath;
/// Create a copy of HookNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HookNotificationCopyWith<HookNotification> get copyWith => _$HookNotificationCopyWithImpl<HookNotification>(this as HookNotification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HookNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HookNotification&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.cwd, _this.cwd) || other.cwd == _this.cwd)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.turnId, _this.turnId) || other.turnId == _this.turnId)&&(identical(other.permissionMode, _this.permissionMode) || other.permissionMode == _this.permissionMode)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.transcriptPath, _this.transcriptPath) || other.transcriptPath == _this.transcriptPath));
}


@override
int get hashCode {
  final _this = this as HookNotification;
  return Object.hash(runtimeType,_this.sessionId,_this.event,_this.at,_this.cwd,_this.model,_this.turnId,_this.permissionMode,_this.reason,_this.transcriptPath);
}

@override
String toString() {
  final _this = this as HookNotification;
  return 'HookNotification(sessionId: ${_this.sessionId}, event: ${_this.event}, at: ${_this.at}, cwd: ${_this.cwd}, model: ${_this.model}, turnId: ${_this.turnId}, permissionMode: ${_this.permissionMode}, reason: ${_this.reason}, transcriptPath: ${_this.transcriptPath})';
}


}

/// @nodoc
abstract mixin class $HookNotificationCopyWith<$Res>  {
  factory $HookNotificationCopyWith(HookNotification value, $Res Function(HookNotification) _then) = _$HookNotificationCopyWithImpl;
@useResult
$Res call({
 String sessionId, String event, String at, String? cwd, String? model, String? turnId, String? permissionMode, String? reason, String? transcriptPath
});




}
/// @nodoc
class _$HookNotificationCopyWithImpl<$Res>
    implements $HookNotificationCopyWith<$Res> {
  _$HookNotificationCopyWithImpl(this._self, this._then);

  final HookNotification _self;
  final $Res Function(HookNotification) _then;

/// Create a copy of HookNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? event = null,Object? at = null,Object? cwd = freezed,Object? model = freezed,Object? turnId = freezed,Object? permissionMode = freezed,Object? reason = freezed,Object? transcriptPath = freezed,}) {
  return _then(HookNotification(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String,cwd: freezed == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,permissionMode: freezed == permissionMode ? _self.permissionMode : permissionMode // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,transcriptPath: freezed == transcriptPath ? _self.transcriptPath : transcriptPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HookNotification].
extension HookNotificationPatterns on HookNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HookNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HookNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HookNotification value)  $default,){
final _that = this;
switch (_that) {
case _HookNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HookNotification value)?  $default,){
final _that = this;
switch (_that) {
case _HookNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  String event,  String at,  String? cwd,  String? model,  String? turnId,  String? permissionMode,  String? reason,  String? transcriptPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HookNotification() when $default != null:
return $default(_that.sessionId,_that.event,_that.at,_that.cwd,_that.model,_that.turnId,_that.permissionMode,_that.reason,_that.transcriptPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  String event,  String at,  String? cwd,  String? model,  String? turnId,  String? permissionMode,  String? reason,  String? transcriptPath)  $default,) {final _that = this;
switch (_that) {
case _HookNotification():
return $default(_that.sessionId,_that.event,_that.at,_that.cwd,_that.model,_that.turnId,_that.permissionMode,_that.reason,_that.transcriptPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  String event,  String at,  String? cwd,  String? model,  String? turnId,  String? permissionMode,  String? reason,  String? transcriptPath)?  $default,) {final _that = this;
switch (_that) {
case _HookNotification() when $default != null:
return $default(_that.sessionId,_that.event,_that.at,_that.cwd,_that.model,_that.turnId,_that.permissionMode,_that.reason,_that.transcriptPath);case _:
  return null;

}
}

}

/// @nodoc


class _HookNotification implements HookNotification {
  const _HookNotification({required this.sessionId, required this.event, required this.at, this.cwd, this.model, this.turnId, this.permissionMode, this.reason, this.transcriptPath});
  

@override final  String sessionId;
@override final  String event;
@override final  String at;
@override final  String? cwd;
@override final  String? model;
@override final  String? turnId;
@override final  String? permissionMode;
@override final  String? reason;
@override final  String? transcriptPath;

/// Create a copy of HookNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HookNotificationCopyWith<_HookNotification> get copyWith => __$HookNotificationCopyWithImpl<_HookNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HookNotification&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.event, event) || other.event == event)&&(identical(other.at, at) || other.at == at)&&(identical(other.cwd, cwd) || other.cwd == cwd)&&(identical(other.model, model) || other.model == model)&&(identical(other.turnId, turnId) || other.turnId == turnId)&&(identical(other.permissionMode, permissionMode) || other.permissionMode == permissionMode)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.transcriptPath, transcriptPath) || other.transcriptPath == transcriptPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,event,at,cwd,model,turnId,permissionMode,reason,transcriptPath);
}

@override
String toString() {
    return 'HookNotification(sessionId: $sessionId, event: $event, at: $at, cwd: $cwd, model: $model, turnId: $turnId, permissionMode: $permissionMode, reason: $reason, transcriptPath: $transcriptPath)';
}


}

/// @nodoc
abstract mixin class _$HookNotificationCopyWith<$Res> implements $HookNotificationCopyWith<$Res> {
  factory _$HookNotificationCopyWith(_HookNotification value, $Res Function(_HookNotification) _then) = __$HookNotificationCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, String event, String at, String? cwd, String? model, String? turnId, String? permissionMode, String? reason, String? transcriptPath
});




}
/// @nodoc
class __$HookNotificationCopyWithImpl<$Res>
    implements _$HookNotificationCopyWith<$Res> {
  __$HookNotificationCopyWithImpl(this._self, this._then);

  final _HookNotification _self;
  final $Res Function(_HookNotification) _then;

/// Create a copy of HookNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? event = null,Object? at = null,Object? cwd = freezed,Object? model = freezed,Object? turnId = freezed,Object? permissionMode = freezed,Object? reason = freezed,Object? transcriptPath = freezed,}) {
  return _then(_HookNotification(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as String,cwd: freezed == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turnId: freezed == turnId ? _self.turnId : turnId // ignore: cast_nullable_to_non_nullable
as String?,permissionMode: freezed == permissionMode ? _self.permissionMode : permissionMode // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,transcriptPath: freezed == transcriptPath ? _self.transcriptPath : transcriptPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
