// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImportCheckpoint {

@JsonKey(fromJson: _checkpointInt) int get offset; String get signature; CheckpointState get state;@JsonKey(fromJson: _checkpointInt) int get parserVersion;
/// Create a copy of ImportCheckpoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportCheckpointCopyWith<ImportCheckpoint> get copyWith => _$ImportCheckpointCopyWithImpl<ImportCheckpoint>(this as ImportCheckpoint, _$identity);

  /// Serializes this ImportCheckpoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportCheckpoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportCheckpoint&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.signature, _this.signature) || other.signature == _this.signature)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.parserVersion, _this.parserVersion) || other.parserVersion == _this.parserVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportCheckpoint;
  return Object.hash(runtimeType,_this.offset,_this.signature,_this.state,_this.parserVersion);
}

@override
String toString() {
  final _this = this as ImportCheckpoint;
  return 'ImportCheckpoint(offset: ${_this.offset}, signature: ${_this.signature}, state: ${_this.state}, parserVersion: ${_this.parserVersion})';
}


}

/// @nodoc
abstract mixin class $ImportCheckpointCopyWith<$Res>  {
  factory $ImportCheckpointCopyWith(ImportCheckpoint value, $Res Function(ImportCheckpoint) _then) = _$ImportCheckpointCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _checkpointInt) int offset, String signature, CheckpointState state,@JsonKey(fromJson: _checkpointInt) int parserVersion
});


$CheckpointStateCopyWith<$Res> get state;

}
/// @nodoc
class _$ImportCheckpointCopyWithImpl<$Res>
    implements $ImportCheckpointCopyWith<$Res> {
  _$ImportCheckpointCopyWithImpl(this._self, this._then);

  final ImportCheckpoint _self;
  final $Res Function(ImportCheckpoint) _then;

/// Create a copy of ImportCheckpoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offset = null,Object? signature = null,Object? state = null,Object? parserVersion = null,}) {
  return _then(ImportCheckpoint(
offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,signature: null == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CheckpointState,parserVersion: null == parserVersion ? _self.parserVersion : parserVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ImportCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckpointStateCopyWith<$Res> get state {
  
  return $CheckpointStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportCheckpoint].
extension ImportCheckpointPatterns on ImportCheckpoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportCheckpoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportCheckpoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportCheckpoint value)  $default,){
final _that = this;
switch (_that) {
case _ImportCheckpoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportCheckpoint value)?  $default,){
final _that = this;
switch (_that) {
case _ImportCheckpoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _checkpointInt)  int offset,  String signature,  CheckpointState state, @JsonKey(fromJson: _checkpointInt)  int parserVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportCheckpoint() when $default != null:
return $default(_that.offset,_that.signature,_that.state,_that.parserVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _checkpointInt)  int offset,  String signature,  CheckpointState state, @JsonKey(fromJson: _checkpointInt)  int parserVersion)  $default,) {final _that = this;
switch (_that) {
case _ImportCheckpoint():
return $default(_that.offset,_that.signature,_that.state,_that.parserVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _checkpointInt)  int offset,  String signature,  CheckpointState state, @JsonKey(fromJson: _checkpointInt)  int parserVersion)?  $default,) {final _that = this;
switch (_that) {
case _ImportCheckpoint() when $default != null:
return $default(_that.offset,_that.signature,_that.state,_that.parserVersion);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(checked: true, explicitToJson: true)
class _ImportCheckpoint extends ImportCheckpoint {
  const _ImportCheckpoint({@JsonKey(fromJson: _checkpointInt) required this.offset, required this.signature, required this.state, @JsonKey(fromJson: _checkpointInt) required this.parserVersion}): super._();
  factory _ImportCheckpoint.fromJson(Map<String, dynamic> json) => _$ImportCheckpointFromJson(json);

@override@JsonKey(fromJson: _checkpointInt) final  int offset;
@override final  String signature;
@override final  CheckpointState state;
@override@JsonKey(fromJson: _checkpointInt) final  int parserVersion;

/// Create a copy of ImportCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportCheckpointCopyWith<_ImportCheckpoint> get copyWith => __$ImportCheckpointCopyWithImpl<_ImportCheckpoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportCheckpointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportCheckpoint&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.signature, signature) || other.signature == signature)&&(identical(other.state, state) || other.state == state)&&(identical(other.parserVersion, parserVersion) || other.parserVersion == parserVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,offset,signature,state,parserVersion);
}

@override
String toString() {
    return 'ImportCheckpoint(offset: $offset, signature: $signature, state: $state, parserVersion: $parserVersion)';
}


}

/// @nodoc
abstract mixin class _$ImportCheckpointCopyWith<$Res> implements $ImportCheckpointCopyWith<$Res> {
  factory _$ImportCheckpointCopyWith(_ImportCheckpoint value, $Res Function(_ImportCheckpoint) _then) = __$ImportCheckpointCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _checkpointInt) int offset, String signature, CheckpointState state,@JsonKey(fromJson: _checkpointInt) int parserVersion
});


@override $CheckpointStateCopyWith<$Res> get state;

}
/// @nodoc
class __$ImportCheckpointCopyWithImpl<$Res>
    implements _$ImportCheckpointCopyWith<$Res> {
  __$ImportCheckpointCopyWithImpl(this._self, this._then);

  final _ImportCheckpoint _self;
  final $Res Function(_ImportCheckpoint) _then;

/// Create a copy of ImportCheckpoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offset = null,Object? signature = null,Object? state = null,Object? parserVersion = null,}) {
  return _then(_ImportCheckpoint(
offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,signature: null == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CheckpointState,parserVersion: null == parserVersion ? _self.parserVersion : parserVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ImportCheckpoint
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
mixin _$CheckpointState {

 String? get id; String? get model; String? get turn;
/// Create a copy of CheckpointState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckpointStateCopyWith<CheckpointState> get copyWith => _$CheckpointStateCopyWithImpl<CheckpointState>(this as CheckpointState, _$identity);

  /// Serializes this CheckpointState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CheckpointState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckpointState&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.turn, _this.turn) || other.turn == _this.turn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CheckpointState;
  return Object.hash(runtimeType,_this.id,_this.model,_this.turn);
}

@override
String toString() {
  final _this = this as CheckpointState;
  return 'CheckpointState(id: ${_this.id}, model: ${_this.model}, turn: ${_this.turn})';
}


}

/// @nodoc
abstract mixin class $CheckpointStateCopyWith<$Res>  {
  factory $CheckpointStateCopyWith(CheckpointState value, $Res Function(CheckpointState) _then) = _$CheckpointStateCopyWithImpl;
@useResult
$Res call({
 String? id, String? model, String? turn
});




}
/// @nodoc
class _$CheckpointStateCopyWithImpl<$Res>
    implements $CheckpointStateCopyWith<$Res> {
  _$CheckpointStateCopyWithImpl(this._self, this._then);

  final CheckpointState _self;
  final $Res Function(CheckpointState) _then;

/// Create a copy of CheckpointState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? model = freezed,Object? turn = freezed,}) {
  return _then(CheckpointState(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turn: freezed == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckpointState].
extension CheckpointStatePatterns on CheckpointState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckpointState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckpointState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckpointState value)  $default,){
final _that = this;
switch (_that) {
case _CheckpointState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckpointState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckpointState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? model,  String? turn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckpointState() when $default != null:
return $default(_that.id,_that.model,_that.turn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? model,  String? turn)  $default,) {final _that = this;
switch (_that) {
case _CheckpointState():
return $default(_that.id,_that.model,_that.turn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? model,  String? turn)?  $default,) {final _that = this;
switch (_that) {
case _CheckpointState() when $default != null:
return $default(_that.id,_that.model,_that.turn);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _CheckpointState implements CheckpointState {
  const _CheckpointState({this.id, this.model, this.turn});
  factory _CheckpointState.fromJson(Map<String, dynamic> json) => _$CheckpointStateFromJson(json);

@override final  String? id;
@override final  String? model;
@override final  String? turn;

/// Create a copy of CheckpointState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckpointStateCopyWith<_CheckpointState> get copyWith => __$CheckpointStateCopyWithImpl<_CheckpointState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckpointStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckpointState&&(identical(other.id, id) || other.id == id)&&(identical(other.model, model) || other.model == model)&&(identical(other.turn, turn) || other.turn == turn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,model,turn);
}

@override
String toString() {
    return 'CheckpointState(id: $id, model: $model, turn: $turn)';
}


}

/// @nodoc
abstract mixin class _$CheckpointStateCopyWith<$Res> implements $CheckpointStateCopyWith<$Res> {
  factory _$CheckpointStateCopyWith(_CheckpointState value, $Res Function(_CheckpointState) _then) = __$CheckpointStateCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? model, String? turn
});




}
/// @nodoc
class __$CheckpointStateCopyWithImpl<$Res>
    implements _$CheckpointStateCopyWith<$Res> {
  __$CheckpointStateCopyWithImpl(this._self, this._then);

  final _CheckpointState _self;
  final $Res Function(_CheckpointState) _then;

/// Create a copy of CheckpointState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? model = freezed,Object? turn = freezed,}) {
  return _then(_CheckpointState(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,turn: freezed == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ImportResult {

 int get events; int get invalidLines;
/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportResultCopyWith<ImportResult> get copyWith => _$ImportResultCopyWithImpl<ImportResult>(this as ImportResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportResult&&(identical(other.events, _this.events) || other.events == _this.events)&&(identical(other.invalidLines, _this.invalidLines) || other.invalidLines == _this.invalidLines));
}


@override
int get hashCode {
  final _this = this as ImportResult;
  return Object.hash(runtimeType,_this.events,_this.invalidLines);
}

@override
String toString() {
  final _this = this as ImportResult;
  return 'ImportResult(events: ${_this.events}, invalidLines: ${_this.invalidLines})';
}


}

/// @nodoc
abstract mixin class $ImportResultCopyWith<$Res>  {
  factory $ImportResultCopyWith(ImportResult value, $Res Function(ImportResult) _then) = _$ImportResultCopyWithImpl;
@useResult
$Res call({
 int events, int invalidLines
});




}
/// @nodoc
class _$ImportResultCopyWithImpl<$Res>
    implements $ImportResultCopyWith<$Res> {
  _$ImportResultCopyWithImpl(this._self, this._then);

  final ImportResult _self;
  final $Res Function(ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? events = null,Object? invalidLines = null,}) {
  return _then(ImportResult(
null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,null == invalidLines ? _self.invalidLines : invalidLines // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportResult].
extension ImportResultPatterns on ImportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportResult value)  $default,){
final _that = this;
switch (_that) {
case _ImportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int events,  int invalidLines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.events,_that.invalidLines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int events,  int invalidLines)  $default,) {final _that = this;
switch (_that) {
case _ImportResult():
return $default(_that.events,_that.invalidLines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int events,  int invalidLines)?  $default,) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.events,_that.invalidLines);case _:
  return null;

}
}

}

/// @nodoc


class _ImportResult implements ImportResult {
  const _ImportResult(this.events, this.invalidLines);


@override final  int events;
@override final  int invalidLines;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportResultCopyWith<_ImportResult> get copyWith => __$ImportResultCopyWithImpl<_ImportResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportResult&&(identical(other.events, events) || other.events == events)&&(identical(other.invalidLines, invalidLines) || other.invalidLines == invalidLines));
}


@override
int get hashCode {
    return Object.hash(runtimeType,events,invalidLines);
}

@override
String toString() {
    return 'ImportResult(events: $events, invalidLines: $invalidLines)';
}


}

/// @nodoc
abstract mixin class _$ImportResultCopyWith<$Res> implements $ImportResultCopyWith<$Res> {
  factory _$ImportResultCopyWith(_ImportResult value, $Res Function(_ImportResult) _then) = __$ImportResultCopyWithImpl;
@override @useResult
$Res call({
 int events, int invalidLines
});




}
/// @nodoc
class __$ImportResultCopyWithImpl<$Res>
    implements _$ImportResultCopyWith<$Res> {
  __$ImportResultCopyWithImpl(this._self, this._then);

  final _ImportResult _self;
  final $Res Function(_ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? events = null,Object? invalidLines = null,}) {
  return _then(_ImportResult(
null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,null == invalidLines ? _self.invalidLines : invalidLines // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SessionImport {

 Source get source; String get sessionId; Json get metadata;
/// Create a copy of SessionImport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionImportCopyWith<SessionImport> get copyWith => _$SessionImportCopyWithImpl<SessionImport>(this as SessionImport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionImport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionImport&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}


@override
int get hashCode {
  final _this = this as SessionImport;
  return Object.hash(runtimeType,_this.source,_this.sessionId,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as SessionImport;
  return 'SessionImport(source: ${_this.source}, sessionId: ${_this.sessionId}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $SessionImportCopyWith<$Res>  {
  factory $SessionImportCopyWith(SessionImport value, $Res Function(SessionImport) _then) = _$SessionImportCopyWithImpl;
@useResult
$Res call({
 Source source, String sessionId, Json metadata
});




}
/// @nodoc
class _$SessionImportCopyWithImpl<$Res>
    implements $SessionImportCopyWith<$Res> {
  _$SessionImportCopyWithImpl(this._self, this._then);

  final SessionImport _self;
  final $Res Function(SessionImport) _then;

/// Create a copy of SessionImport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? sessionId = null,Object? metadata = null,}) {
  return _then(SessionImport(
null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Source,null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Json,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionImport].
extension SessionImportPatterns on SessionImport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionImport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionImport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionImport value)  $default,){
final _that = this;
switch (_that) {
case _SessionImport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionImport value)?  $default,){
final _that = this;
switch (_that) {
case _SessionImport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Source source,  String sessionId,  Json metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionImport() when $default != null:
return $default(_that.source,_that.sessionId,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Source source,  String sessionId,  Json metadata)  $default,) {final _that = this;
switch (_that) {
case _SessionImport():
return $default(_that.source,_that.sessionId,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Source source,  String sessionId,  Json metadata)?  $default,) {final _that = this;
switch (_that) {
case _SessionImport() when $default != null:
return $default(_that.source,_that.sessionId,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc


class _SessionImport implements SessionImport {
  const _SessionImport(this.source, this.sessionId,  Json metadata): _metadata = metadata;


@override final  Source source;
@override final  String sessionId;
 final  Json _metadata;
@override Json get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of SessionImport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionImportCopyWith<_SessionImport> get copyWith => __$SessionImportCopyWithImpl<_SessionImport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionImport&&(identical(other.source, source) || other.source == source)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,sessionId,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'SessionImport(source: $source, sessionId: $sessionId, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$SessionImportCopyWith<$Res> implements $SessionImportCopyWith<$Res> {
  factory _$SessionImportCopyWith(_SessionImport value, $Res Function(_SessionImport) _then) = __$SessionImportCopyWithImpl;
@override @useResult
$Res call({
 Source source, String sessionId, Json metadata
});




}
/// @nodoc
class __$SessionImportCopyWithImpl<$Res>
    implements _$SessionImportCopyWith<$Res> {
  __$SessionImportCopyWithImpl(this._self, this._then);

  final _SessionImport _self;
  final $Res Function(_SessionImport) _then;

/// Create a copy of SessionImport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? sessionId = null,Object? metadata = null,}) {
  return _then(_SessionImport(
null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Source,null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Json,
  ));
}


}

// dart format on
