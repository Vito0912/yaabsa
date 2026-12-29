// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playback_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RemotePlaybackSession {

 String get sessionId;
/// Create a copy of RemotePlaybackSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemotePlaybackSessionCopyWith<RemotePlaybackSession> get copyWith => _$RemotePlaybackSessionCopyWithImpl<RemotePlaybackSession>(this as RemotePlaybackSession, _$identity);

  /// Serializes this RemotePlaybackSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RemotePlaybackSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemotePlaybackSession&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RemotePlaybackSession;
  return Object.hash(runtimeType,_this.sessionId);
}

@override
String toString() {
  final _this = this as RemotePlaybackSession;
  return 'RemotePlaybackSession(sessionId: ${_this.sessionId})';
}


}

/// @nodoc
abstract mixin class $RemotePlaybackSessionCopyWith<$Res>  {
  factory $RemotePlaybackSessionCopyWith(RemotePlaybackSession value, $Res Function(RemotePlaybackSession) _then) = _$RemotePlaybackSessionCopyWithImpl;
@useResult
$Res call({
 String sessionId
});




}
/// @nodoc
class _$RemotePlaybackSessionCopyWithImpl<$Res>
    implements $RemotePlaybackSessionCopyWith<$Res> {
  _$RemotePlaybackSessionCopyWithImpl(this._self, this._then);

  final RemotePlaybackSession _self;
  final $Res Function(RemotePlaybackSession) _then;

/// Create a copy of RemotePlaybackSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,}) {
  return _then(RemotePlaybackSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RemotePlaybackSession].
extension RemotePlaybackSessionPatterns on RemotePlaybackSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemotePlaybackSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemotePlaybackSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemotePlaybackSession value)  $default,){
final _that = this;
switch (_that) {
case _RemotePlaybackSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemotePlaybackSession value)?  $default,){
final _that = this;
switch (_that) {
case _RemotePlaybackSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemotePlaybackSession() when $default != null:
return $default(_that.sessionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId)  $default,) {final _that = this;
switch (_that) {
case _RemotePlaybackSession():
return $default(_that.sessionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId)?  $default,) {final _that = this;
switch (_that) {
case _RemotePlaybackSession() when $default != null:
return $default(_that.sessionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RemotePlaybackSession implements RemotePlaybackSession {
  const _RemotePlaybackSession({required this.sessionId});
  factory _RemotePlaybackSession.fromJson(Map<String, dynamic> json) => _$RemotePlaybackSessionFromJson(json);

@override final  String sessionId;

/// Create a copy of RemotePlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemotePlaybackSessionCopyWith<_RemotePlaybackSession> get copyWith => __$RemotePlaybackSessionCopyWithImpl<_RemotePlaybackSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemotePlaybackSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemotePlaybackSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId);
}

@override
String toString() {
    return 'RemotePlaybackSession(sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$RemotePlaybackSessionCopyWith<$Res> implements $RemotePlaybackSessionCopyWith<$Res> {
  factory _$RemotePlaybackSessionCopyWith(_RemotePlaybackSession value, $Res Function(_RemotePlaybackSession) _then) = __$RemotePlaybackSessionCopyWithImpl;
@override @useResult
$Res call({
 String sessionId
});




}
/// @nodoc
class __$RemotePlaybackSessionCopyWithImpl<$Res>
    implements _$RemotePlaybackSessionCopyWith<$Res> {
  __$RemotePlaybackSessionCopyWithImpl(this._self, this._then);

  final _RemotePlaybackSession _self;
  final $Res Function(_RemotePlaybackSession) _then;

/// Create a copy of RemotePlaybackSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,}) {
  return _then(_RemotePlaybackSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PlaybackStartRequest {

 String get itemId; String? get episodeId; PreferredPlayMode get preferredPlayMode; List<String> get supportedMimeTypes; String? get deviceDisplayName; String? get deviceId; String? get clientName; String? get clientVersion; String? get manufacturer; String? get deviceModel; String? get sdkVersion; String? get mediaPlayer;
/// Create a copy of PlaybackStartRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackStartRequestCopyWith<PlaybackStartRequest> get copyWith => _$PlaybackStartRequestCopyWithImpl<PlaybackStartRequest>(this as PlaybackStartRequest, _$identity);

  /// Serializes this PlaybackStartRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaybackStartRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackStartRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.preferredPlayMode, _this.preferredPlayMode) || other.preferredPlayMode == _this.preferredPlayMode)&&const DeepCollectionEquality().equals(other.supportedMimeTypes, _this.supportedMimeTypes)&&(identical(other.deviceDisplayName, _this.deviceDisplayName) || other.deviceDisplayName == _this.deviceDisplayName)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.clientName, _this.clientName) || other.clientName == _this.clientName)&&(identical(other.clientVersion, _this.clientVersion) || other.clientVersion == _this.clientVersion)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.deviceModel, _this.deviceModel) || other.deviceModel == _this.deviceModel)&&(identical(other.sdkVersion, _this.sdkVersion) || other.sdkVersion == _this.sdkVersion)&&(identical(other.mediaPlayer, _this.mediaPlayer) || other.mediaPlayer == _this.mediaPlayer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaybackStartRequest;
  return Object.hash(runtimeType,_this.itemId,_this.episodeId,_this.preferredPlayMode,const DeepCollectionEquality().hash(_this.supportedMimeTypes),_this.deviceDisplayName,_this.deviceId,_this.clientName,_this.clientVersion,_this.manufacturer,_this.deviceModel,_this.sdkVersion,_this.mediaPlayer);
}

@override
String toString() {
  final _this = this as PlaybackStartRequest;
  return 'PlaybackStartRequest(itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, preferredPlayMode: ${_this.preferredPlayMode}, supportedMimeTypes: ${_this.supportedMimeTypes}, deviceDisplayName: ${_this.deviceDisplayName}, deviceId: ${_this.deviceId}, clientName: ${_this.clientName}, clientVersion: ${_this.clientVersion}, manufacturer: ${_this.manufacturer}, deviceModel: ${_this.deviceModel}, sdkVersion: ${_this.sdkVersion}, mediaPlayer: ${_this.mediaPlayer})';
}


}

/// @nodoc
abstract mixin class $PlaybackStartRequestCopyWith<$Res>  {
  factory $PlaybackStartRequestCopyWith(PlaybackStartRequest value, $Res Function(PlaybackStartRequest) _then) = _$PlaybackStartRequestCopyWithImpl;
@useResult
$Res call({
 String itemId, String? episodeId, PreferredPlayMode preferredPlayMode, List<String> supportedMimeTypes, String? deviceDisplayName, String? deviceId, String? clientName, String? clientVersion, String? manufacturer, String? deviceModel, String? sdkVersion, String? mediaPlayer
});




}
/// @nodoc
class _$PlaybackStartRequestCopyWithImpl<$Res>
    implements $PlaybackStartRequestCopyWith<$Res> {
  _$PlaybackStartRequestCopyWithImpl(this._self, this._then);

  final PlaybackStartRequest _self;
  final $Res Function(PlaybackStartRequest) _then;

/// Create a copy of PlaybackStartRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? episodeId = freezed,Object? preferredPlayMode = null,Object? supportedMimeTypes = null,Object? deviceDisplayName = freezed,Object? deviceId = freezed,Object? clientName = freezed,Object? clientVersion = freezed,Object? manufacturer = freezed,Object? deviceModel = freezed,Object? sdkVersion = freezed,Object? mediaPlayer = freezed,}) {
  return _then(PlaybackStartRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,preferredPlayMode: null == preferredPlayMode ? _self.preferredPlayMode : preferredPlayMode // ignore: cast_nullable_to_non_nullable
as PreferredPlayMode,supportedMimeTypes: null == supportedMimeTypes ? _self.supportedMimeTypes : supportedMimeTypes // ignore: cast_nullable_to_non_nullable
as List<String>,deviceDisplayName: freezed == deviceDisplayName ? _self.deviceDisplayName : deviceDisplayName // ignore: cast_nullable_to_non_nullable
as String?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,clientVersion: freezed == clientVersion ? _self.clientVersion : clientVersion // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,deviceModel: freezed == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String?,sdkVersion: freezed == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as String?,mediaPlayer: freezed == mediaPlayer ? _self.mediaPlayer : mediaPlayer // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaybackStartRequest].
extension PlaybackStartRequestPatterns on PlaybackStartRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackStartRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackStartRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackStartRequest value)  $default,){
final _that = this;
switch (_that) {
case _PlaybackStartRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackStartRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PlaybackStartRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String? episodeId,  PreferredPlayMode preferredPlayMode,  List<String> supportedMimeTypes,  String? deviceDisplayName,  String? deviceId,  String? clientName,  String? clientVersion,  String? manufacturer,  String? deviceModel,  String? sdkVersion,  String? mediaPlayer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackStartRequest() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.preferredPlayMode,_that.supportedMimeTypes,_that.deviceDisplayName,_that.deviceId,_that.clientName,_that.clientVersion,_that.manufacturer,_that.deviceModel,_that.sdkVersion,_that.mediaPlayer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String? episodeId,  PreferredPlayMode preferredPlayMode,  List<String> supportedMimeTypes,  String? deviceDisplayName,  String? deviceId,  String? clientName,  String? clientVersion,  String? manufacturer,  String? deviceModel,  String? sdkVersion,  String? mediaPlayer)  $default,) {final _that = this;
switch (_that) {
case _PlaybackStartRequest():
return $default(_that.itemId,_that.episodeId,_that.preferredPlayMode,_that.supportedMimeTypes,_that.deviceDisplayName,_that.deviceId,_that.clientName,_that.clientVersion,_that.manufacturer,_that.deviceModel,_that.sdkVersion,_that.mediaPlayer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String? episodeId,  PreferredPlayMode preferredPlayMode,  List<String> supportedMimeTypes,  String? deviceDisplayName,  String? deviceId,  String? clientName,  String? clientVersion,  String? manufacturer,  String? deviceModel,  String? sdkVersion,  String? mediaPlayer)?  $default,) {final _that = this;
switch (_that) {
case _PlaybackStartRequest() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.preferredPlayMode,_that.supportedMimeTypes,_that.deviceDisplayName,_that.deviceId,_that.clientName,_that.clientVersion,_that.manufacturer,_that.deviceModel,_that.sdkVersion,_that.mediaPlayer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaybackStartRequest implements PlaybackStartRequest {
  const _PlaybackStartRequest({required this.itemId, this.episodeId, this.preferredPlayMode = PreferredPlayMode.auto,  List<String> supportedMimeTypes = const <String>[], this.deviceDisplayName, this.deviceId, this.clientName, this.clientVersion, this.manufacturer, this.deviceModel, this.sdkVersion, this.mediaPlayer}): _supportedMimeTypes = supportedMimeTypes;
  factory _PlaybackStartRequest.fromJson(Map<String, dynamic> json) => _$PlaybackStartRequestFromJson(json);

@override final  String itemId;
@override final  String? episodeId;
@override@JsonKey() final  PreferredPlayMode preferredPlayMode;
 final  List<String> _supportedMimeTypes;
@override@JsonKey() List<String> get supportedMimeTypes {
  if (_supportedMimeTypes is EqualUnmodifiableListView) return _supportedMimeTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportedMimeTypes);
}

@override final  String? deviceDisplayName;
@override final  String? deviceId;
@override final  String? clientName;
@override final  String? clientVersion;
@override final  String? manufacturer;
@override final  String? deviceModel;
@override final  String? sdkVersion;
@override final  String? mediaPlayer;

/// Create a copy of PlaybackStartRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackStartRequestCopyWith<_PlaybackStartRequest> get copyWith => __$PlaybackStartRequestCopyWithImpl<_PlaybackStartRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackStartRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackStartRequest&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.preferredPlayMode, preferredPlayMode) || other.preferredPlayMode == preferredPlayMode)&&const DeepCollectionEquality().equals(other.supportedMimeTypes, _supportedMimeTypes)&&(identical(other.deviceDisplayName, deviceDisplayName) || other.deviceDisplayName == deviceDisplayName)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.clientVersion, clientVersion) || other.clientVersion == clientVersion)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&(identical(other.sdkVersion, sdkVersion) || other.sdkVersion == sdkVersion)&&(identical(other.mediaPlayer, mediaPlayer) || other.mediaPlayer == mediaPlayer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,episodeId,preferredPlayMode,const DeepCollectionEquality().hash(_supportedMimeTypes),deviceDisplayName,deviceId,clientName,clientVersion,manufacturer,deviceModel,sdkVersion,mediaPlayer);
}

@override
String toString() {
    return 'PlaybackStartRequest(itemId: $itemId, episodeId: $episodeId, preferredPlayMode: $preferredPlayMode, supportedMimeTypes: $supportedMimeTypes, deviceDisplayName: $deviceDisplayName, deviceId: $deviceId, clientName: $clientName, clientVersion: $clientVersion, manufacturer: $manufacturer, deviceModel: $deviceModel, sdkVersion: $sdkVersion, mediaPlayer: $mediaPlayer)';
}


}

/// @nodoc
abstract mixin class _$PlaybackStartRequestCopyWith<$Res> implements $PlaybackStartRequestCopyWith<$Res> {
  factory _$PlaybackStartRequestCopyWith(_PlaybackStartRequest value, $Res Function(_PlaybackStartRequest) _then) = __$PlaybackStartRequestCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String? episodeId, PreferredPlayMode preferredPlayMode, List<String> supportedMimeTypes, String? deviceDisplayName, String? deviceId, String? clientName, String? clientVersion, String? manufacturer, String? deviceModel, String? sdkVersion, String? mediaPlayer
});




}
/// @nodoc
class __$PlaybackStartRequestCopyWithImpl<$Res>
    implements _$PlaybackStartRequestCopyWith<$Res> {
  __$PlaybackStartRequestCopyWithImpl(this._self, this._then);

  final _PlaybackStartRequest _self;
  final $Res Function(_PlaybackStartRequest) _then;

/// Create a copy of PlaybackStartRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? episodeId = freezed,Object? preferredPlayMode = null,Object? supportedMimeTypes = null,Object? deviceDisplayName = freezed,Object? deviceId = freezed,Object? clientName = freezed,Object? clientVersion = freezed,Object? manufacturer = freezed,Object? deviceModel = freezed,Object? sdkVersion = freezed,Object? mediaPlayer = freezed,}) {
  return _then(_PlaybackStartRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,preferredPlayMode: null == preferredPlayMode ? _self.preferredPlayMode : preferredPlayMode // ignore: cast_nullable_to_non_nullable
as PreferredPlayMode,supportedMimeTypes: null == supportedMimeTypes ? _self._supportedMimeTypes : supportedMimeTypes // ignore: cast_nullable_to_non_nullable
as List<String>,deviceDisplayName: freezed == deviceDisplayName ? _self.deviceDisplayName : deviceDisplayName // ignore: cast_nullable_to_non_nullable
as String?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,clientVersion: freezed == clientVersion ? _self.clientVersion : clientVersion // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,deviceModel: freezed == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String?,sdkVersion: freezed == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as String?,mediaPlayer: freezed == mediaPlayer ? _self.mediaPlayer : mediaPlayer // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ResolvedPlayback {

 String get itemId; String? get libraryId; String? get episodeId; PlayMethod get playMethod; List<MediaTrack> get tracks; List<MediaChapter> get chapters; double get durationSeconds; double get startPositionSeconds; CoverAsset? get cover; String? get title; String? get author;
/// Create a copy of ResolvedPlayback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResolvedPlaybackCopyWith<ResolvedPlayback> get copyWith => _$ResolvedPlaybackCopyWithImpl<ResolvedPlayback>(this as ResolvedPlayback, _$identity);

  /// Serializes this ResolvedPlayback to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResolvedPlayback;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResolvedPlayback&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.playMethod, _this.playMethod) || other.playMethod == _this.playMethod)&&const DeepCollectionEquality().equals(other.tracks, _this.tracks)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.startPositionSeconds, _this.startPositionSeconds) || other.startPositionSeconds == _this.startPositionSeconds)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResolvedPlayback;
  return Object.hash(runtimeType,_this.itemId,_this.libraryId,_this.episodeId,_this.playMethod,const DeepCollectionEquality().hash(_this.tracks),const DeepCollectionEquality().hash(_this.chapters),_this.durationSeconds,_this.startPositionSeconds,_this.cover,_this.title,_this.author);
}

@override
String toString() {
  final _this = this as ResolvedPlayback;
  return 'ResolvedPlayback(itemId: ${_this.itemId}, libraryId: ${_this.libraryId}, episodeId: ${_this.episodeId}, playMethod: ${_this.playMethod}, tracks: ${_this.tracks}, chapters: ${_this.chapters}, durationSeconds: ${_this.durationSeconds}, startPositionSeconds: ${_this.startPositionSeconds}, cover: ${_this.cover}, title: ${_this.title}, author: ${_this.author})';
}


}

/// @nodoc
abstract mixin class $ResolvedPlaybackCopyWith<$Res>  {
  factory $ResolvedPlaybackCopyWith(ResolvedPlayback value, $Res Function(ResolvedPlayback) _then) = _$ResolvedPlaybackCopyWithImpl;
@useResult
$Res call({
 String itemId, String? libraryId, String? episodeId, PlayMethod playMethod, List<MediaTrack> tracks, List<MediaChapter> chapters, double durationSeconds, double startPositionSeconds, CoverAsset? cover, String? title, String? author
});


$CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class _$ResolvedPlaybackCopyWithImpl<$Res>
    implements $ResolvedPlaybackCopyWith<$Res> {
  _$ResolvedPlaybackCopyWithImpl(this._self, this._then);

  final ResolvedPlayback _self;
  final $Res Function(ResolvedPlayback) _then;

/// Create a copy of ResolvedPlayback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? libraryId = freezed,Object? episodeId = freezed,Object? playMethod = null,Object? tracks = null,Object? chapters = null,Object? durationSeconds = null,Object? startPositionSeconds = null,Object? cover = freezed,Object? title = freezed,Object? author = freezed,}) {
  return _then(ResolvedPlayback(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<MediaTrack>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<MediaChapter>,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,startPositionSeconds: null == startPositionSeconds ? _self.startPositionSeconds : startPositionSeconds // ignore: cast_nullable_to_non_nullable
as double,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ResolvedPlayback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResolvedPlayback].
extension ResolvedPlaybackPatterns on ResolvedPlayback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResolvedPlayback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResolvedPlayback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResolvedPlayback value)  $default,){
final _that = this;
switch (_that) {
case _ResolvedPlayback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResolvedPlayback value)?  $default,){
final _that = this;
switch (_that) {
case _ResolvedPlayback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String? libraryId,  String? episodeId,  PlayMethod playMethod,  List<MediaTrack> tracks,  List<MediaChapter> chapters,  double durationSeconds,  double startPositionSeconds,  CoverAsset? cover,  String? title,  String? author)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResolvedPlayback() when $default != null:
return $default(_that.itemId,_that.libraryId,_that.episodeId,_that.playMethod,_that.tracks,_that.chapters,_that.durationSeconds,_that.startPositionSeconds,_that.cover,_that.title,_that.author);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String? libraryId,  String? episodeId,  PlayMethod playMethod,  List<MediaTrack> tracks,  List<MediaChapter> chapters,  double durationSeconds,  double startPositionSeconds,  CoverAsset? cover,  String? title,  String? author)  $default,) {final _that = this;
switch (_that) {
case _ResolvedPlayback():
return $default(_that.itemId,_that.libraryId,_that.episodeId,_that.playMethod,_that.tracks,_that.chapters,_that.durationSeconds,_that.startPositionSeconds,_that.cover,_that.title,_that.author);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String? libraryId,  String? episodeId,  PlayMethod playMethod,  List<MediaTrack> tracks,  List<MediaChapter> chapters,  double durationSeconds,  double startPositionSeconds,  CoverAsset? cover,  String? title,  String? author)?  $default,) {final _that = this;
switch (_that) {
case _ResolvedPlayback() when $default != null:
return $default(_that.itemId,_that.libraryId,_that.episodeId,_that.playMethod,_that.tracks,_that.chapters,_that.durationSeconds,_that.startPositionSeconds,_that.cover,_that.title,_that.author);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResolvedPlayback implements ResolvedPlayback {
  const _ResolvedPlayback({required this.itemId, this.libraryId, this.episodeId, required this.playMethod,  List<MediaTrack> tracks = const <MediaTrack>[],  List<MediaChapter> chapters = const <MediaChapter>[], this.durationSeconds = 0, this.startPositionSeconds = 0, this.cover, this.title, this.author}): _tracks = tracks,_chapters = chapters;
  factory _ResolvedPlayback.fromJson(Map<String, dynamic> json) => _$ResolvedPlaybackFromJson(json);

@override final  String itemId;
@override final  String? libraryId;
@override final  String? episodeId;
@override final  PlayMethod playMethod;
 final  List<MediaTrack> _tracks;
@override@JsonKey() List<MediaTrack> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  List<MediaChapter> _chapters;
@override@JsonKey() List<MediaChapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override@JsonKey() final  double durationSeconds;
@override@JsonKey() final  double startPositionSeconds;
@override final  CoverAsset? cover;
@override final  String? title;
@override final  String? author;

/// Create a copy of ResolvedPlayback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResolvedPlaybackCopyWith<_ResolvedPlayback> get copyWith => __$ResolvedPlaybackCopyWithImpl<_ResolvedPlayback>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResolvedPlaybackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResolvedPlayback&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod)&&const DeepCollectionEquality().equals(other.tracks, _tracks)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.startPositionSeconds, startPositionSeconds) || other.startPositionSeconds == startPositionSeconds)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,libraryId,episodeId,playMethod,const DeepCollectionEquality().hash(_tracks),const DeepCollectionEquality().hash(_chapters),durationSeconds,startPositionSeconds,cover,title,author);
}

@override
String toString() {
    return 'ResolvedPlayback(itemId: $itemId, libraryId: $libraryId, episodeId: $episodeId, playMethod: $playMethod, tracks: $tracks, chapters: $chapters, durationSeconds: $durationSeconds, startPositionSeconds: $startPositionSeconds, cover: $cover, title: $title, author: $author)';
}


}

/// @nodoc
abstract mixin class _$ResolvedPlaybackCopyWith<$Res> implements $ResolvedPlaybackCopyWith<$Res> {
  factory _$ResolvedPlaybackCopyWith(_ResolvedPlayback value, $Res Function(_ResolvedPlayback) _then) = __$ResolvedPlaybackCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String? libraryId, String? episodeId, PlayMethod playMethod, List<MediaTrack> tracks, List<MediaChapter> chapters, double durationSeconds, double startPositionSeconds, CoverAsset? cover, String? title, String? author
});


@override $CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class __$ResolvedPlaybackCopyWithImpl<$Res>
    implements _$ResolvedPlaybackCopyWith<$Res> {
  __$ResolvedPlaybackCopyWithImpl(this._self, this._then);

  final _ResolvedPlayback _self;
  final $Res Function(_ResolvedPlayback) _then;

/// Create a copy of ResolvedPlayback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? libraryId = freezed,Object? episodeId = freezed,Object? playMethod = null,Object? tracks = null,Object? chapters = null,Object? durationSeconds = null,Object? startPositionSeconds = null,Object? cover = freezed,Object? title = freezed,Object? author = freezed,}) {
  return _then(_ResolvedPlayback(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,playMethod: null == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as PlayMethod,tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<MediaTrack>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<MediaChapter>,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,startPositionSeconds: null == startPositionSeconds ? _self.startPositionSeconds : startPositionSeconds // ignore: cast_nullable_to_non_nullable
as double,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ResolvedPlayback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$PlaybackSessionHandle {

 ResolvedPlayback get playback; RemotePlaybackSession? get remoteSession;
/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackSessionHandleCopyWith<PlaybackSessionHandle> get copyWith => _$PlaybackSessionHandleCopyWithImpl<PlaybackSessionHandle>(this as PlaybackSessionHandle, _$identity);

  /// Serializes this PlaybackSessionHandle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaybackSessionHandle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackSessionHandle&&(identical(other.playback, _this.playback) || other.playback == _this.playback)&&(identical(other.remoteSession, _this.remoteSession) || other.remoteSession == _this.remoteSession));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaybackSessionHandle;
  return Object.hash(runtimeType,_this.playback,_this.remoteSession);
}

@override
String toString() {
  final _this = this as PlaybackSessionHandle;
  return 'PlaybackSessionHandle(playback: ${_this.playback}, remoteSession: ${_this.remoteSession})';
}


}

/// @nodoc
abstract mixin class $PlaybackSessionHandleCopyWith<$Res>  {
  factory $PlaybackSessionHandleCopyWith(PlaybackSessionHandle value, $Res Function(PlaybackSessionHandle) _then) = _$PlaybackSessionHandleCopyWithImpl;
@useResult
$Res call({
 ResolvedPlayback playback, RemotePlaybackSession? remoteSession
});


$ResolvedPlaybackCopyWith<$Res> get playback;$RemotePlaybackSessionCopyWith<$Res>? get remoteSession;

}
/// @nodoc
class _$PlaybackSessionHandleCopyWithImpl<$Res>
    implements $PlaybackSessionHandleCopyWith<$Res> {
  _$PlaybackSessionHandleCopyWithImpl(this._self, this._then);

  final PlaybackSessionHandle _self;
  final $Res Function(PlaybackSessionHandle) _then;

/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playback = null,Object? remoteSession = freezed,}) {
  return _then(PlaybackSessionHandle(
playback: null == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as ResolvedPlayback,remoteSession: freezed == remoteSession ? _self.remoteSession : remoteSession // ignore: cast_nullable_to_non_nullable
as RemotePlaybackSession?,
  ));
}
/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResolvedPlaybackCopyWith<$Res> get playback {
  
  return $ResolvedPlaybackCopyWith<$Res>(_self.playback, (value) {
    return _then(_self.copyWith(playback: value));
  });
}/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemotePlaybackSessionCopyWith<$Res>? get remoteSession {
    if (_self.remoteSession == null) {
    return null;
  }

  return $RemotePlaybackSessionCopyWith<$Res>(_self.remoteSession!, (value) {
    return _then(_self.copyWith(remoteSession: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlaybackSessionHandle].
extension PlaybackSessionHandlePatterns on PlaybackSessionHandle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackSessionHandle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackSessionHandle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackSessionHandle value)  $default,){
final _that = this;
switch (_that) {
case _PlaybackSessionHandle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackSessionHandle value)?  $default,){
final _that = this;
switch (_that) {
case _PlaybackSessionHandle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ResolvedPlayback playback,  RemotePlaybackSession? remoteSession)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackSessionHandle() when $default != null:
return $default(_that.playback,_that.remoteSession);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ResolvedPlayback playback,  RemotePlaybackSession? remoteSession)  $default,) {final _that = this;
switch (_that) {
case _PlaybackSessionHandle():
return $default(_that.playback,_that.remoteSession);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ResolvedPlayback playback,  RemotePlaybackSession? remoteSession)?  $default,) {final _that = this;
switch (_that) {
case _PlaybackSessionHandle() when $default != null:
return $default(_that.playback,_that.remoteSession);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaybackSessionHandle extends PlaybackSessionHandle {
  const _PlaybackSessionHandle({required this.playback, this.remoteSession}): super._();
  factory _PlaybackSessionHandle.fromJson(Map<String, dynamic> json) => _$PlaybackSessionHandleFromJson(json);

@override final  ResolvedPlayback playback;
@override final  RemotePlaybackSession? remoteSession;

/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackSessionHandleCopyWith<_PlaybackSessionHandle> get copyWith => __$PlaybackSessionHandleCopyWithImpl<_PlaybackSessionHandle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackSessionHandleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackSessionHandle&&(identical(other.playback, playback) || other.playback == playback)&&(identical(other.remoteSession, remoteSession) || other.remoteSession == remoteSession));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,playback,remoteSession);
}

@override
String toString() {
    return 'PlaybackSessionHandle(playback: $playback, remoteSession: $remoteSession)';
}


}

/// @nodoc
abstract mixin class _$PlaybackSessionHandleCopyWith<$Res> implements $PlaybackSessionHandleCopyWith<$Res> {
  factory _$PlaybackSessionHandleCopyWith(_PlaybackSessionHandle value, $Res Function(_PlaybackSessionHandle) _then) = __$PlaybackSessionHandleCopyWithImpl;
@override @useResult
$Res call({
 ResolvedPlayback playback, RemotePlaybackSession? remoteSession
});


@override $ResolvedPlaybackCopyWith<$Res> get playback;@override $RemotePlaybackSessionCopyWith<$Res>? get remoteSession;

}
/// @nodoc
class __$PlaybackSessionHandleCopyWithImpl<$Res>
    implements _$PlaybackSessionHandleCopyWith<$Res> {
  __$PlaybackSessionHandleCopyWithImpl(this._self, this._then);

  final _PlaybackSessionHandle _self;
  final $Res Function(_PlaybackSessionHandle) _then;

/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playback = null,Object? remoteSession = freezed,}) {
  return _then(_PlaybackSessionHandle(
playback: null == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as ResolvedPlayback,remoteSession: freezed == remoteSession ? _self.remoteSession : remoteSession // ignore: cast_nullable_to_non_nullable
as RemotePlaybackSession?,
  ));
}

/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResolvedPlaybackCopyWith<$Res> get playback {
  
  return $ResolvedPlaybackCopyWith<$Res>(_self.playback, (value) {
    return _then(_self.copyWith(playback: value));
  });
}/// Create a copy of PlaybackSessionHandle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemotePlaybackSessionCopyWith<$Res>? get remoteSession {
    if (_self.remoteSession == null) {
    return null;
  }

  return $RemotePlaybackSessionCopyWith<$Res>(_self.remoteSession!, (value) {
    return _then(_self.copyWith(remoteSession: value));
  });
}
}

// dart format on
