// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionFilter {

 Provider? get provider; String? get project; String? get model; String? get since; String? get until;
/// Create a copy of SessionFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionFilterCopyWith<SessionFilter> get copyWith => _$SessionFilterCopyWithImpl<SessionFilter>(this as SessionFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionFilter&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.project, _this.project) || other.project == _this.project)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.since, _this.since) || other.since == _this.since)&&(identical(other.until, _this.until) || other.until == _this.until));
}


@override
int get hashCode {
  final _this = this as SessionFilter;
  return Object.hash(runtimeType,_this.provider,_this.project,_this.model,_this.since,_this.until);
}

@override
String toString() {
  final _this = this as SessionFilter;
  return 'SessionFilter(provider: ${_this.provider}, project: ${_this.project}, model: ${_this.model}, since: ${_this.since}, until: ${_this.until})';
}


}

/// @nodoc
abstract mixin class $SessionFilterCopyWith<$Res>  {
  factory $SessionFilterCopyWith(SessionFilter value, $Res Function(SessionFilter) _then) = _$SessionFilterCopyWithImpl;
@useResult
$Res call({
 Provider? provider, String? project, String? model, String? since, String? until
});




}
/// @nodoc
class _$SessionFilterCopyWithImpl<$Res>
    implements $SessionFilterCopyWith<$Res> {
  _$SessionFilterCopyWithImpl(this._self, this._then);

  final SessionFilter _self;
  final $Res Function(SessionFilter) _then;

/// Create a copy of SessionFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = freezed,Object? project = freezed,Object? model = freezed,Object? since = freezed,Object? until = freezed,}) {
  return _then(SessionFilter(
provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as Provider?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionFilter].
extension SessionFilterPatterns on SessionFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionFilter value)  $default,){
final _that = this;
switch (_that) {
case _SessionFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionFilter value)?  $default,){
final _that = this;
switch (_that) {
case _SessionFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Provider? provider,  String? project,  String? model,  String? since,  String? until)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionFilter() when $default != null:
return $default(_that.provider,_that.project,_that.model,_that.since,_that.until);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Provider? provider,  String? project,  String? model,  String? since,  String? until)  $default,) {final _that = this;
switch (_that) {
case _SessionFilter():
return $default(_that.provider,_that.project,_that.model,_that.since,_that.until);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Provider? provider,  String? project,  String? model,  String? since,  String? until)?  $default,) {final _that = this;
switch (_that) {
case _SessionFilter() when $default != null:
return $default(_that.provider,_that.project,_that.model,_that.since,_that.until);case _:
  return null;

}
}

}

/// @nodoc


class _SessionFilter extends SessionFilter {
  const _SessionFilter({this.provider, this.project, this.model, this.since, this.until}): super._();
  

@override final  Provider? provider;
@override final  String? project;
@override final  String? model;
@override final  String? since;
@override final  String? until;

/// Create a copy of SessionFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionFilterCopyWith<_SessionFilter> get copyWith => __$SessionFilterCopyWithImpl<_SessionFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionFilter&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.project, project) || other.project == project)&&(identical(other.model, model) || other.model == model)&&(identical(other.since, since) || other.since == since)&&(identical(other.until, until) || other.until == until));
}


@override
int get hashCode {
    return Object.hash(runtimeType,provider,project,model,since,until);
}

@override
String toString() {
    return 'SessionFilter(provider: $provider, project: $project, model: $model, since: $since, until: $until)';
}


}

/// @nodoc
abstract mixin class _$SessionFilterCopyWith<$Res> implements $SessionFilterCopyWith<$Res> {
  factory _$SessionFilterCopyWith(_SessionFilter value, $Res Function(_SessionFilter) _then) = __$SessionFilterCopyWithImpl;
@override @useResult
$Res call({
 Provider? provider, String? project, String? model, String? since, String? until
});




}
/// @nodoc
class __$SessionFilterCopyWithImpl<$Res>
    implements _$SessionFilterCopyWith<$Res> {
  __$SessionFilterCopyWithImpl(this._self, this._then);

  final _SessionFilter _self;
  final $Res Function(_SessionFilter) _then;

/// Create a copy of SessionFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = freezed,Object? project = freezed,Object? model = freezed,Object? since = freezed,Object? until = freezed,}) {
  return _then(_SessionFilter(
provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as Provider?,project: freezed == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as String?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
