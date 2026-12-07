// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'archive_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArchiveSession {

 String get key; Provider get provider; String get sessionId; List<String> get models; String? get cwd; String? get gitRoot; String? get branch; String? get commit; String? get repository; String? get title; String? get startedAt; String? get lastActivityAt; String? get endedAt; String? get endReason; String? get cliVersion; String? get modelProvider; String? get parentSessionId; String? get producer; String? get mode; int? get contextWindow; String? get contextTier; int? get linesAdded; int? get linesRemoved; int? get filesModifiedCount; String? get transcriptPath; String? get lastSyncedAt;
/// Create a copy of ArchiveSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArchiveSessionCopyWith<ArchiveSession> get copyWith => _$ArchiveSessionCopyWithImpl<ArchiveSession>(this as ArchiveSession, _$identity);

  /// Serializes this ArchiveSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArchiveSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArchiveSession&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&const DeepCollectionEquality().equals(other.models, _this.models)&&(identical(other.cwd, _this.cwd) || other.cwd == _this.cwd)&&(identical(other.gitRoot, _this.gitRoot) || other.gitRoot == _this.gitRoot)&&(identical(other.branch, _this.branch) || other.branch == _this.branch)&&(identical(other.commit, _this.commit) || other.commit == _this.commit)&&(identical(other.repository, _this.repository) || other.repository == _this.repository)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.lastActivityAt, _this.lastActivityAt) || other.lastActivityAt == _this.lastActivityAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.endReason, _this.endReason) || other.endReason == _this.endReason)&&(identical(other.cliVersion, _this.cliVersion) || other.cliVersion == _this.cliVersion)&&(identical(other.modelProvider, _this.modelProvider) || other.modelProvider == _this.modelProvider)&&(identical(other.parentSessionId, _this.parentSessionId) || other.parentSessionId == _this.parentSessionId)&&(identical(other.producer, _this.producer) || other.producer == _this.producer)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.contextWindow, _this.contextWindow) || other.contextWindow == _this.contextWindow)&&(identical(other.contextTier, _this.contextTier) || other.contextTier == _this.contextTier)&&(identical(other.linesAdded, _this.linesAdded) || other.linesAdded == _this.linesAdded)&&(identical(other.linesRemoved, _this.linesRemoved) || other.linesRemoved == _this.linesRemoved)&&(identical(other.filesModifiedCount, _this.filesModifiedCount) || other.filesModifiedCount == _this.filesModifiedCount)&&(identical(other.transcriptPath, _this.transcriptPath) || other.transcriptPath == _this.transcriptPath)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArchiveSession;
  return Object.hashAll([runtimeType,_this.key,_this.provider,_this.sessionId,const DeepCollectionEquality().hash(_this.models),_this.cwd,_this.gitRoot,_this.branch,_this.commit,_this.repository,_this.title,_this.startedAt,_this.lastActivityAt,_this.endedAt,_this.endReason,_this.cliVersion,_this.modelProvider,_this.parentSessionId,_this.producer,_this.mode,_this.contextWindow,_this.contextTier,_this.linesAdded,_this.linesRemoved,_this.filesModifiedCount,_this.transcriptPath,_this.lastSyncedAt]);
}

@override
String toString() {
  final _this = this as ArchiveSession;
  return 'ArchiveSession(key: ${_this.key}, provider: ${_this.provider}, sessionId: ${_this.sessionId}, models: ${_this.models}, cwd: ${_this.cwd}, gitRoot: ${_this.gitRoot}, branch: ${_this.branch}, commit: ${_this.commit}, repository: ${_this.repository}, title: ${_this.title}, startedAt: ${_this.startedAt}, lastActivityAt: ${_this.lastActivityAt}, endedAt: ${_this.endedAt}, endReason: ${_this.endReason}, cliVersion: ${_this.cliVersion}, modelProvider: ${_this.modelProvider}, parentSessionId: ${_this.parentSessionId}, producer: ${_this.producer}, mode: ${_this.mode}, contextWindow: ${_this.contextWindow}, contextTier: ${_this.contextTier}, linesAdded: ${_this.linesAdded}, linesRemoved: ${_this.linesRemoved}, filesModifiedCount: ${_this.filesModifiedCount}, transcriptPath: ${_this.transcriptPath}, lastSyncedAt: ${_this.lastSyncedAt})';
}


}

/// @nodoc
abstract mixin class $ArchiveSessionCopyWith<$Res>  {
  factory $ArchiveSessionCopyWith(ArchiveSession value, $Res Function(ArchiveSession) _then) = _$ArchiveSessionCopyWithImpl;
@useResult
$Res call({
 String key, Provider provider, String sessionId, List<String> models, String? cwd, String? gitRoot, String? branch, String? commit, String? repository, String? title, String? startedAt, String? lastActivityAt, String? endedAt, String? endReason, String? cliVersion, String? modelProvider, String? parentSessionId, String? producer, String? mode, int? contextWindow, String? contextTier, int? linesAdded, int? linesRemoved, int? filesModifiedCount, String? transcriptPath, String? lastSyncedAt
});




}
/// @nodoc
class _$ArchiveSessionCopyWithImpl<$Res>
    implements $ArchiveSessionCopyWith<$Res> {
  _$ArchiveSessionCopyWithImpl(this._self, this._then);

  final ArchiveSession _self;
  final $Res Function(ArchiveSession) _then;

/// Create a copy of ArchiveSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? provider = null,Object? sessionId = null,Object? models = null,Object? cwd = freezed,Object? gitRoot = freezed,Object? branch = freezed,Object? commit = freezed,Object? repository = freezed,Object? title = freezed,Object? startedAt = freezed,Object? lastActivityAt = freezed,Object? endedAt = freezed,Object? endReason = freezed,Object? cliVersion = freezed,Object? modelProvider = freezed,Object? parentSessionId = freezed,Object? producer = freezed,Object? mode = freezed,Object? contextWindow = freezed,Object? contextTier = freezed,Object? linesAdded = freezed,Object? linesRemoved = freezed,Object? filesModifiedCount = freezed,Object? transcriptPath = freezed,Object? lastSyncedAt = freezed,}) {
  return _then(ArchiveSession(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as Provider,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as List<String>,cwd: freezed == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String?,gitRoot: freezed == gitRoot ? _self.gitRoot : gitRoot // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,commit: freezed == commit ? _self.commit : commit // ignore: cast_nullable_to_non_nullable
as String?,repository: freezed == repository ? _self.repository : repository // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as String?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as String?,endReason: freezed == endReason ? _self.endReason : endReason // ignore: cast_nullable_to_non_nullable
as String?,cliVersion: freezed == cliVersion ? _self.cliVersion : cliVersion // ignore: cast_nullable_to_non_nullable
as String?,modelProvider: freezed == modelProvider ? _self.modelProvider : modelProvider // ignore: cast_nullable_to_non_nullable
as String?,parentSessionId: freezed == parentSessionId ? _self.parentSessionId : parentSessionId // ignore: cast_nullable_to_non_nullable
as String?,producer: freezed == producer ? _self.producer : producer // ignore: cast_nullable_to_non_nullable
as String?,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String?,contextWindow: freezed == contextWindow ? _self.contextWindow : contextWindow // ignore: cast_nullable_to_non_nullable
as int?,contextTier: freezed == contextTier ? _self.contextTier : contextTier // ignore: cast_nullable_to_non_nullable
as String?,linesAdded: freezed == linesAdded ? _self.linesAdded : linesAdded // ignore: cast_nullable_to_non_nullable
as int?,linesRemoved: freezed == linesRemoved ? _self.linesRemoved : linesRemoved // ignore: cast_nullable_to_non_nullable
as int?,filesModifiedCount: freezed == filesModifiedCount ? _self.filesModifiedCount : filesModifiedCount // ignore: cast_nullable_to_non_nullable
as int?,transcriptPath: freezed == transcriptPath ? _self.transcriptPath : transcriptPath // ignore: cast_nullable_to_non_nullable
as String?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArchiveSession].
extension ArchiveSessionPatterns on ArchiveSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArchiveSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArchiveSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArchiveSession value)  $default,){
final _that = this;
switch (_that) {
case _ArchiveSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArchiveSession value)?  $default,){
final _that = this;
switch (_that) {
case _ArchiveSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  Provider provider,  String sessionId,  List<String> models,  String? cwd,  String? gitRoot,  String? branch,  String? commit,  String? repository,  String? title,  String? startedAt,  String? lastActivityAt,  String? endedAt,  String? endReason,  String? cliVersion,  String? modelProvider,  String? parentSessionId,  String? producer,  String? mode,  int? contextWindow,  String? contextTier,  int? linesAdded,  int? linesRemoved,  int? filesModifiedCount,  String? transcriptPath,  String? lastSyncedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArchiveSession() when $default != null:
return $default(_that.key,_that.provider,_that.sessionId,_that.models,_that.cwd,_that.gitRoot,_that.branch,_that.commit,_that.repository,_that.title,_that.startedAt,_that.lastActivityAt,_that.endedAt,_that.endReason,_that.cliVersion,_that.modelProvider,_that.parentSessionId,_that.producer,_that.mode,_that.contextWindow,_that.contextTier,_that.linesAdded,_that.linesRemoved,_that.filesModifiedCount,_that.transcriptPath,_that.lastSyncedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  Provider provider,  String sessionId,  List<String> models,  String? cwd,  String? gitRoot,  String? branch,  String? commit,  String? repository,  String? title,  String? startedAt,  String? lastActivityAt,  String? endedAt,  String? endReason,  String? cliVersion,  String? modelProvider,  String? parentSessionId,  String? producer,  String? mode,  int? contextWindow,  String? contextTier,  int? linesAdded,  int? linesRemoved,  int? filesModifiedCount,  String? transcriptPath,  String? lastSyncedAt)  $default,) {final _that = this;
switch (_that) {
case _ArchiveSession():
return $default(_that.key,_that.provider,_that.sessionId,_that.models,_that.cwd,_that.gitRoot,_that.branch,_that.commit,_that.repository,_that.title,_that.startedAt,_that.lastActivityAt,_that.endedAt,_that.endReason,_that.cliVersion,_that.modelProvider,_that.parentSessionId,_that.producer,_that.mode,_that.contextWindow,_that.contextTier,_that.linesAdded,_that.linesRemoved,_that.filesModifiedCount,_that.transcriptPath,_that.lastSyncedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  Provider provider,  String sessionId,  List<String> models,  String? cwd,  String? gitRoot,  String? branch,  String? commit,  String? repository,  String? title,  String? startedAt,  String? lastActivityAt,  String? endedAt,  String? endReason,  String? cliVersion,  String? modelProvider,  String? parentSessionId,  String? producer,  String? mode,  int? contextWindow,  String? contextTier,  int? linesAdded,  int? linesRemoved,  int? filesModifiedCount,  String? transcriptPath,  String? lastSyncedAt)?  $default,) {final _that = this;
switch (_that) {
case _ArchiveSession() when $default != null:
return $default(_that.key,_that.provider,_that.sessionId,_that.models,_that.cwd,_that.gitRoot,_that.branch,_that.commit,_that.repository,_that.title,_that.startedAt,_that.lastActivityAt,_that.endedAt,_that.endReason,_that.cliVersion,_that.modelProvider,_that.parentSessionId,_that.producer,_that.mode,_that.contextWindow,_that.contextTier,_that.linesAdded,_that.linesRemoved,_that.filesModifiedCount,_that.transcriptPath,_that.lastSyncedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _ArchiveSession extends ArchiveSession {
  const _ArchiveSession({required this.key, required this.provider, required this.sessionId,  List<String> models = const <String>[], this.cwd, this.gitRoot, this.branch, this.commit, this.repository, this.title, this.startedAt, this.lastActivityAt, this.endedAt, this.endReason, this.cliVersion, this.modelProvider, this.parentSessionId, this.producer, this.mode, this.contextWindow, this.contextTier, this.linesAdded, this.linesRemoved, this.filesModifiedCount, this.transcriptPath, this.lastSyncedAt}): _models = models,super._();
  factory _ArchiveSession.fromJson(Map<String, dynamic> json) => _$ArchiveSessionFromJson(json);

@override final  String key;
@override final  Provider provider;
@override final  String sessionId;
 final  List<String> _models;
@override@JsonKey() List<String> get models {
  if (_models is EqualUnmodifiableListView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_models);
}

@override final  String? cwd;
@override final  String? gitRoot;
@override final  String? branch;
@override final  String? commit;
@override final  String? repository;
@override final  String? title;
@override final  String? startedAt;
@override final  String? lastActivityAt;
@override final  String? endedAt;
@override final  String? endReason;
@override final  String? cliVersion;
@override final  String? modelProvider;
@override final  String? parentSessionId;
@override final  String? producer;
@override final  String? mode;
@override final  int? contextWindow;
@override final  String? contextTier;
@override final  int? linesAdded;
@override final  int? linesRemoved;
@override final  int? filesModifiedCount;
@override final  String? transcriptPath;
@override final  String? lastSyncedAt;

/// Create a copy of ArchiveSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArchiveSessionCopyWith<_ArchiveSession> get copyWith => __$ArchiveSessionCopyWithImpl<_ArchiveSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArchiveSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArchiveSession&&(identical(other.key, key) || other.key == key)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&const DeepCollectionEquality().equals(other.models, _models)&&(identical(other.cwd, cwd) || other.cwd == cwd)&&(identical(other.gitRoot, gitRoot) || other.gitRoot == gitRoot)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.commit, commit) || other.commit == commit)&&(identical(other.repository, repository) || other.repository == repository)&&(identical(other.title, title) || other.title == title)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.lastActivityAt, lastActivityAt) || other.lastActivityAt == lastActivityAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.endReason, endReason) || other.endReason == endReason)&&(identical(other.cliVersion, cliVersion) || other.cliVersion == cliVersion)&&(identical(other.modelProvider, modelProvider) || other.modelProvider == modelProvider)&&(identical(other.parentSessionId, parentSessionId) || other.parentSessionId == parentSessionId)&&(identical(other.producer, producer) || other.producer == producer)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.contextWindow, contextWindow) || other.contextWindow == contextWindow)&&(identical(other.contextTier, contextTier) || other.contextTier == contextTier)&&(identical(other.linesAdded, linesAdded) || other.linesAdded == linesAdded)&&(identical(other.linesRemoved, linesRemoved) || other.linesRemoved == linesRemoved)&&(identical(other.filesModifiedCount, filesModifiedCount) || other.filesModifiedCount == filesModifiedCount)&&(identical(other.transcriptPath, transcriptPath) || other.transcriptPath == transcriptPath)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,key,provider,sessionId,const DeepCollectionEquality().hash(_models),cwd,gitRoot,branch,commit,repository,title,startedAt,lastActivityAt,endedAt,endReason,cliVersion,modelProvider,parentSessionId,producer,mode,contextWindow,contextTier,linesAdded,linesRemoved,filesModifiedCount,transcriptPath,lastSyncedAt]);
}

@override
String toString() {
    return 'ArchiveSession(key: $key, provider: $provider, sessionId: $sessionId, models: $models, cwd: $cwd, gitRoot: $gitRoot, branch: $branch, commit: $commit, repository: $repository, title: $title, startedAt: $startedAt, lastActivityAt: $lastActivityAt, endedAt: $endedAt, endReason: $endReason, cliVersion: $cliVersion, modelProvider: $modelProvider, parentSessionId: $parentSessionId, producer: $producer, mode: $mode, contextWindow: $contextWindow, contextTier: $contextTier, linesAdded: $linesAdded, linesRemoved: $linesRemoved, filesModifiedCount: $filesModifiedCount, transcriptPath: $transcriptPath, lastSyncedAt: $lastSyncedAt)';
}


}

/// @nodoc
abstract mixin class _$ArchiveSessionCopyWith<$Res> implements $ArchiveSessionCopyWith<$Res> {
  factory _$ArchiveSessionCopyWith(_ArchiveSession value, $Res Function(_ArchiveSession) _then) = __$ArchiveSessionCopyWithImpl;
@override @useResult
$Res call({
 String key, Provider provider, String sessionId, List<String> models, String? cwd, String? gitRoot, String? branch, String? commit, String? repository, String? title, String? startedAt, String? lastActivityAt, String? endedAt, String? endReason, String? cliVersion, String? modelProvider, String? parentSessionId, String? producer, String? mode, int? contextWindow, String? contextTier, int? linesAdded, int? linesRemoved, int? filesModifiedCount, String? transcriptPath, String? lastSyncedAt
});




}
/// @nodoc
class __$ArchiveSessionCopyWithImpl<$Res>
    implements _$ArchiveSessionCopyWith<$Res> {
  __$ArchiveSessionCopyWithImpl(this._self, this._then);

  final _ArchiveSession _self;
  final $Res Function(_ArchiveSession) _then;

/// Create a copy of ArchiveSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? provider = null,Object? sessionId = null,Object? models = null,Object? cwd = freezed,Object? gitRoot = freezed,Object? branch = freezed,Object? commit = freezed,Object? repository = freezed,Object? title = freezed,Object? startedAt = freezed,Object? lastActivityAt = freezed,Object? endedAt = freezed,Object? endReason = freezed,Object? cliVersion = freezed,Object? modelProvider = freezed,Object? parentSessionId = freezed,Object? producer = freezed,Object? mode = freezed,Object? contextWindow = freezed,Object? contextTier = freezed,Object? linesAdded = freezed,Object? linesRemoved = freezed,Object? filesModifiedCount = freezed,Object? transcriptPath = freezed,Object? lastSyncedAt = freezed,}) {
  return _then(_ArchiveSession(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as Provider,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as List<String>,cwd: freezed == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String?,gitRoot: freezed == gitRoot ? _self.gitRoot : gitRoot // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,commit: freezed == commit ? _self.commit : commit // ignore: cast_nullable_to_non_nullable
as String?,repository: freezed == repository ? _self.repository : repository // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as String?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as String?,endReason: freezed == endReason ? _self.endReason : endReason // ignore: cast_nullable_to_non_nullable
as String?,cliVersion: freezed == cliVersion ? _self.cliVersion : cliVersion // ignore: cast_nullable_to_non_nullable
as String?,modelProvider: freezed == modelProvider ? _self.modelProvider : modelProvider // ignore: cast_nullable_to_non_nullable
as String?,parentSessionId: freezed == parentSessionId ? _self.parentSessionId : parentSessionId // ignore: cast_nullable_to_non_nullable
as String?,producer: freezed == producer ? _self.producer : producer // ignore: cast_nullable_to_non_nullable
as String?,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String?,contextWindow: freezed == contextWindow ? _self.contextWindow : contextWindow // ignore: cast_nullable_to_non_nullable
as int?,contextTier: freezed == contextTier ? _self.contextTier : contextTier // ignore: cast_nullable_to_non_nullable
as String?,linesAdded: freezed == linesAdded ? _self.linesAdded : linesAdded // ignore: cast_nullable_to_non_nullable
as int?,linesRemoved: freezed == linesRemoved ? _self.linesRemoved : linesRemoved // ignore: cast_nullable_to_non_nullable
as int?,filesModifiedCount: freezed == filesModifiedCount ? _self.filesModifiedCount : filesModifiedCount // ignore: cast_nullable_to_non_nullable
as int?,transcriptPath: freezed == transcriptPath ? _self.transcriptPath : transcriptPath // ignore: cast_nullable_to_non_nullable
as String?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
