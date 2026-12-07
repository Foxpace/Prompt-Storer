// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'archive_sync.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncReport {

 int get files; int get events; int get invalid; List<String> get failedPaths;
/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncReportCopyWith<SyncReport> get copyWith => _$SyncReportCopyWithImpl<SyncReport>(this as SyncReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncReport&&(identical(other.files, _this.files) || other.files == _this.files)&&(identical(other.events, _this.events) || other.events == _this.events)&&(identical(other.invalid, _this.invalid) || other.invalid == _this.invalid)&&const DeepCollectionEquality().equals(other.failedPaths, _this.failedPaths));
}


@override
int get hashCode {
  final _this = this as SyncReport;
  return Object.hash(runtimeType,_this.files,_this.events,_this.invalid,const DeepCollectionEquality().hash(_this.failedPaths));
}

@override
String toString() {
  final _this = this as SyncReport;
  return 'SyncReport(files: ${_this.files}, events: ${_this.events}, invalid: ${_this.invalid}, failedPaths: ${_this.failedPaths})';
}


}

/// @nodoc
abstract mixin class $SyncReportCopyWith<$Res>  {
  factory $SyncReportCopyWith(SyncReport value, $Res Function(SyncReport) _then) = _$SyncReportCopyWithImpl;
@useResult
$Res call({
 int files, int events, int invalid, List<String> failedPaths
});




}
/// @nodoc
class _$SyncReportCopyWithImpl<$Res>
    implements $SyncReportCopyWith<$Res> {
  _$SyncReportCopyWithImpl(this._self, this._then);

  final SyncReport _self;
  final $Res Function(SyncReport) _then;

/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? files = null,Object? events = null,Object? invalid = null,Object? failedPaths = null,}) {
  return _then(SyncReport(
files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,invalid: null == invalid ? _self.invalid : invalid // ignore: cast_nullable_to_non_nullable
as int,failedPaths: null == failedPaths ? _self.failedPaths : failedPaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncReport].
extension SyncReportPatterns on SyncReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncReport value)  $default,){
final _that = this;
switch (_that) {
case _SyncReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncReport value)?  $default,){
final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int files,  int events,  int invalid,  List<String> failedPaths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
return $default(_that.files,_that.events,_that.invalid,_that.failedPaths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int files,  int events,  int invalid,  List<String> failedPaths)  $default,) {final _that = this;
switch (_that) {
case _SyncReport():
return $default(_that.files,_that.events,_that.invalid,_that.failedPaths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int files,  int events,  int invalid,  List<String> failedPaths)?  $default,) {final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
return $default(_that.files,_that.events,_that.invalid,_that.failedPaths);case _:
  return null;

}
}

}

/// @nodoc


class _SyncReport implements SyncReport {
  const _SyncReport({required this.files, required this.events, this.invalid = 0,  List<String> failedPaths = const []}): _failedPaths = failedPaths;


@override final  int files;
@override final  int events;
@override@JsonKey() final  int invalid;
 final  List<String> _failedPaths;
@override@JsonKey() List<String> get failedPaths {
  if (_failedPaths is EqualUnmodifiableListView) return _failedPaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failedPaths);
}


/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncReportCopyWith<_SyncReport> get copyWith => __$SyncReportCopyWithImpl<_SyncReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncReport&&(identical(other.files, files) || other.files == files)&&(identical(other.events, events) || other.events == events)&&(identical(other.invalid, invalid) || other.invalid == invalid)&&const DeepCollectionEquality().equals(other.failedPaths, _failedPaths));
}


@override
int get hashCode {
    return Object.hash(runtimeType,files,events,invalid,const DeepCollectionEquality().hash(_failedPaths));
}

@override
String toString() {
    return 'SyncReport(files: $files, events: $events, invalid: $invalid, failedPaths: $failedPaths)';
}


}

/// @nodoc
abstract mixin class _$SyncReportCopyWith<$Res> implements $SyncReportCopyWith<$Res> {
  factory _$SyncReportCopyWith(_SyncReport value, $Res Function(_SyncReport) _then) = __$SyncReportCopyWithImpl;
@override @useResult
$Res call({
 int files, int events, int invalid, List<String> failedPaths
});




}
/// @nodoc
class __$SyncReportCopyWithImpl<$Res>
    implements _$SyncReportCopyWith<$Res> {
  __$SyncReportCopyWithImpl(this._self, this._then);

  final _SyncReport _self;
  final $Res Function(_SyncReport) _then;

/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? files = null,Object? events = null,Object? invalid = null,Object? failedPaths = null,}) {
  return _then(_SyncReport(
files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,invalid: null == invalid ? _self.invalid : invalid // ignore: cast_nullable_to_non_nullable
as int,failedPaths: null == failedPaths ? _self._failedPaths : failedPaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
