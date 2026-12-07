// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcript.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Transcript {

 Source get source; CheckpointState get state;
/// Create a copy of Transcript
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranscriptCopyWith<Transcript> get copyWith => _$TranscriptCopyWithImpl<Transcript>(this as Transcript, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Transcript;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Transcript&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.state, _this.state) || other.state == _this.state));
}


@override
int get hashCode {
  final _this = this as Transcript;
  return Object.hash(runtimeType,_this.source,_this.state);
}

@override
String toString() {
  final _this = this as Transcript;
  return 'Transcript(source: ${_this.source}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $TranscriptCopyWith<$Res>  {
  factory $TranscriptCopyWith(Transcript value, $Res Function(Transcript) _then) = _$TranscriptCopyWithImpl;
@useResult
$Res call({
 Source source, CheckpointState state
});


$CheckpointStateCopyWith<$Res> get state;

}
/// @nodoc
class _$TranscriptCopyWithImpl<$Res>
    implements $TranscriptCopyWith<$Res> {
  _$TranscriptCopyWithImpl(this._self, this._then);

  final Transcript _self;
  final $Res Function(Transcript) _then;

/// Create a copy of Transcript
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? state = null,}) {
  return _then(Transcript(
null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Source,null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CheckpointState,
  ));
}
/// Create a copy of Transcript
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckpointStateCopyWith<$Res> get state {

  return $CheckpointStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}
}


/// Adds pattern-matching-related methods to [Transcript].
extension TranscriptPatterns on Transcript {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Transcript value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Transcript() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Transcript value)  $default,){
final _that = this;
switch (_that) {
case _Transcript():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Transcript value)?  $default,){
final _that = this;
switch (_that) {
case _Transcript() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Source source,  CheckpointState state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Transcript() when $default != null:
return $default(_that.source,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Source source,  CheckpointState state)  $default,) {final _that = this;
switch (_that) {
case _Transcript():
return $default(_that.source,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Source source,  CheckpointState state)?  $default,) {final _that = this;
switch (_that) {
case _Transcript() when $default != null:
return $default(_that.source,_that.state);case _:
  return null;

}
}

}

/// @nodoc


class _Transcript implements Transcript {
  const _Transcript(this.source, this.state);


@override final  Source source;
@override final  CheckpointState state;

/// Create a copy of Transcript
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranscriptCopyWith<_Transcript> get copyWith => __$TranscriptCopyWithImpl<_Transcript>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transcript&&(identical(other.source, source) || other.source == source)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,state);
}

@override
String toString() {
    return 'Transcript(source: $source, state: $state)';
}


}

/// @nodoc
abstract mixin class _$TranscriptCopyWith<$Res> implements $TranscriptCopyWith<$Res> {
  factory _$TranscriptCopyWith(_Transcript value, $Res Function(_Transcript) _then) = __$TranscriptCopyWithImpl;
@override @useResult
$Res call({
 Source source, CheckpointState state
});


@override $CheckpointStateCopyWith<$Res> get state;

}
/// @nodoc
class __$TranscriptCopyWithImpl<$Res>
    implements _$TranscriptCopyWith<$Res> {
  __$TranscriptCopyWithImpl(this._self, this._then);

  final _Transcript _self;
  final $Res Function(_Transcript) _then;

/// Create a copy of Transcript
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? state = null,}) {
  return _then(_Transcript(
null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Source,null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CheckpointState,
  ));
}

/// Create a copy of Transcript
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckpointStateCopyWith<$Res> get state {

  return $CheckpointStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}
}

/// @nodoc
mixin _$LineProjection {

 Transcript get transcript; String? get timestamp; Json get sessionFields; Map<String, ArchiveEvent> get events;
/// Create a copy of LineProjection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineProjectionCopyWith<LineProjection> get copyWith => _$LineProjectionCopyWithImpl<LineProjection>(this as LineProjection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LineProjection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LineProjection&&(identical(other.transcript, _this.transcript) || other.transcript == _this.transcript)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&const DeepCollectionEquality().equals(other.sessionFields, _this.sessionFields)&&const DeepCollectionEquality().equals(other.events, _this.events));
}


@override
int get hashCode {
  final _this = this as LineProjection;
  return Object.hash(runtimeType,_this.transcript,_this.timestamp,const DeepCollectionEquality().hash(_this.sessionFields),const DeepCollectionEquality().hash(_this.events));
}

@override
String toString() {
  final _this = this as LineProjection;
  return 'LineProjection(transcript: ${_this.transcript}, timestamp: ${_this.timestamp}, sessionFields: ${_this.sessionFields}, events: ${_this.events})';
}


}

/// @nodoc
abstract mixin class $LineProjectionCopyWith<$Res>  {
  factory $LineProjectionCopyWith(LineProjection value, $Res Function(LineProjection) _then) = _$LineProjectionCopyWithImpl;
@useResult
$Res call({
 Transcript transcript, String? timestamp, Json sessionFields, Map<String, ArchiveEvent> events
});


$TranscriptCopyWith<$Res> get transcript;

}
/// @nodoc
class _$LineProjectionCopyWithImpl<$Res>
    implements $LineProjectionCopyWith<$Res> {
  _$LineProjectionCopyWithImpl(this._self, this._then);

  final LineProjection _self;
  final $Res Function(LineProjection) _then;

/// Create a copy of LineProjection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transcript = null,Object? timestamp = freezed,Object? sessionFields = null,Object? events = null,}) {
  return _then(LineProjection(
transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as Transcript,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String?,sessionFields: null == sessionFields ? _self.sessionFields : sessionFields // ignore: cast_nullable_to_non_nullable
as Json,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as Map<String, ArchiveEvent>,
  ));
}
/// Create a copy of LineProjection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TranscriptCopyWith<$Res> get transcript {

  return $TranscriptCopyWith<$Res>(_self.transcript, (value) {
    return _then(_self.copyWith(transcript: value));
  });
}
}


/// Adds pattern-matching-related methods to [LineProjection].
extension LineProjectionPatterns on LineProjection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LineProjection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LineProjection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LineProjection value)  $default,){
final _that = this;
switch (_that) {
case _LineProjection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LineProjection value)?  $default,){
final _that = this;
switch (_that) {
case _LineProjection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Transcript transcript,  String? timestamp,  Json sessionFields,  Map<String, ArchiveEvent> events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LineProjection() when $default != null:
return $default(_that.transcript,_that.timestamp,_that.sessionFields,_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Transcript transcript,  String? timestamp,  Json sessionFields,  Map<String, ArchiveEvent> events)  $default,) {final _that = this;
switch (_that) {
case _LineProjection():
return $default(_that.transcript,_that.timestamp,_that.sessionFields,_that.events);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Transcript transcript,  String? timestamp,  Json sessionFields,  Map<String, ArchiveEvent> events)?  $default,) {final _that = this;
switch (_that) {
case _LineProjection() when $default != null:
return $default(_that.transcript,_that.timestamp,_that.sessionFields,_that.events);case _:
  return null;

}
}

}

/// @nodoc


class _LineProjection implements LineProjection {
  const _LineProjection({required this.transcript, required this.timestamp, required  Json sessionFields, required  Map<String, ArchiveEvent> events}): _sessionFields = sessionFields,_events = events;


@override final  Transcript transcript;
@override final  String? timestamp;
 final  Json _sessionFields;
@override Json get sessionFields {
  if (_sessionFields is EqualUnmodifiableMapView) return _sessionFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sessionFields);
}

 final  Map<String, ArchiveEvent> _events;
@override Map<String, ArchiveEvent> get events {
  if (_events is EqualUnmodifiableMapView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_events);
}


/// Create a copy of LineProjection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineProjectionCopyWith<_LineProjection> get copyWith => __$LineProjectionCopyWithImpl<_LineProjection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineProjection&&(identical(other.transcript, transcript) || other.transcript == transcript)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.sessionFields, _sessionFields)&&const DeepCollectionEquality().equals(other.events, _events));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transcript,timestamp,const DeepCollectionEquality().hash(_sessionFields),const DeepCollectionEquality().hash(_events));
}

@override
String toString() {
    return 'LineProjection(transcript: $transcript, timestamp: $timestamp, sessionFields: $sessionFields, events: $events)';
}


}

/// @nodoc
abstract mixin class _$LineProjectionCopyWith<$Res> implements $LineProjectionCopyWith<$Res> {
  factory _$LineProjectionCopyWith(_LineProjection value, $Res Function(_LineProjection) _then) = __$LineProjectionCopyWithImpl;
@override @useResult
$Res call({
 Transcript transcript, String? timestamp, Json sessionFields, Map<String, ArchiveEvent> events
});


@override $TranscriptCopyWith<$Res> get transcript;

}
/// @nodoc
class __$LineProjectionCopyWithImpl<$Res>
    implements _$LineProjectionCopyWith<$Res> {
  __$LineProjectionCopyWithImpl(this._self, this._then);

  final _LineProjection _self;
  final $Res Function(_LineProjection) _then;

/// Create a copy of LineProjection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transcript = null,Object? timestamp = freezed,Object? sessionFields = null,Object? events = null,}) {
  return _then(_LineProjection(
transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as Transcript,timestamp: freezed == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String?,sessionFields: null == sessionFields ? _self._sessionFields : sessionFields // ignore: cast_nullable_to_non_nullable
as Json,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as Map<String, ArchiveEvent>,
  ));
}

/// Create a copy of LineProjection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TranscriptCopyWith<$Res> get transcript {

  return $TranscriptCopyWith<$Res>(_self.transcript, (value) {
    return _then(_self.copyWith(transcript: value));
  });
}
}

// dart format on
