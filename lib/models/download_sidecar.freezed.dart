// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_sidecar.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadSidecar {

@JsonKey(name: 'schemaVersion') int get schemaVersion;@JsonKey(name: 'itemId') String get itemId;@JsonKey(name: 'episodeId') String? get episodeId;@JsonKey(name: 'libraryId') String? get libraryId;@JsonKey(name: 'userId') String get userId;@JsonKey(name: 'backendType') String? get backendType;@JsonKey(name: 'serverId') String? get serverId;@JsonKey(name: 'serverUrl') String? get serverUrl;@JsonKey(name: 'serverHost') String? get serverHost;@JsonKey(name: 'serverPort') int? get serverPort;@JsonKey(name: 'serverSsl') bool? get serverSsl;@JsonKey(name: 'title') String? get title;@JsonKey(name: 'fileInode') String? get fileInode;@JsonKey(name: 'fileId') String? get fileId;@JsonKey(name: 'fileIndex') int get fileIndex;@JsonKey(name: 'fileKind') String get fileKind;@JsonKey(name: 'fileName') String? get fileName;@JsonKey(name: 'fileMimeType') String? get fileMimeType;@JsonKey(name: 'coverPath') String? get coverPath;@JsonKey(name: 'createdAt') int get createdAtEpochMs;@JsonKey(name: 'downloadType') String? get downloadType;@JsonKey(name: 'expectedFileCount') int? get expectedFileCount;@JsonKey(name: 'fileSize') int? get fileSize;@JsonKey(name: 'track') InternalTrack? get track;@JsonKey(name: 'itemSnapshot') Map<String, dynamic>? get itemSnapshot;@JsonKey(name: 'mediaItemSnapshot') Map<String, dynamic>? get mediaItemSnapshot;@JsonKey(name: 'episodeSnapshot') Map<String, dynamic>? get episodeSnapshot;
/// Create a copy of DownloadSidecar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadSidecarCopyWith<DownloadSidecar> get copyWith => _$DownloadSidecarCopyWithImpl<DownloadSidecar>(this as DownloadSidecar, _$identity);

  /// Serializes this DownloadSidecar to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadSidecar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadSidecar&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.backendType, _this.backendType) || other.backendType == _this.backendType)&&(identical(other.serverId, _this.serverId) || other.serverId == _this.serverId)&&(identical(other.serverUrl, _this.serverUrl) || other.serverUrl == _this.serverUrl)&&(identical(other.serverHost, _this.serverHost) || other.serverHost == _this.serverHost)&&(identical(other.serverPort, _this.serverPort) || other.serverPort == _this.serverPort)&&(identical(other.serverSsl, _this.serverSsl) || other.serverSsl == _this.serverSsl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.fileInode, _this.fileInode) || other.fileInode == _this.fileInode)&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId)&&(identical(other.fileIndex, _this.fileIndex) || other.fileIndex == _this.fileIndex)&&(identical(other.fileKind, _this.fileKind) || other.fileKind == _this.fileKind)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.fileMimeType, _this.fileMimeType) || other.fileMimeType == _this.fileMimeType)&&(identical(other.coverPath, _this.coverPath) || other.coverPath == _this.coverPath)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.downloadType, _this.downloadType) || other.downloadType == _this.downloadType)&&(identical(other.expectedFileCount, _this.expectedFileCount) || other.expectedFileCount == _this.expectedFileCount)&&(identical(other.fileSize, _this.fileSize) || other.fileSize == _this.fileSize)&&(identical(other.track, _this.track) || other.track == _this.track)&&const DeepCollectionEquality().equals(other.itemSnapshot, _this.itemSnapshot)&&const DeepCollectionEquality().equals(other.mediaItemSnapshot, _this.mediaItemSnapshot)&&const DeepCollectionEquality().equals(other.episodeSnapshot, _this.episodeSnapshot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadSidecar;
  return Object.hashAll([runtimeType,_this.schemaVersion,_this.itemId,_this.episodeId,_this.libraryId,_this.userId,_this.backendType,_this.serverId,_this.serverUrl,_this.serverHost,_this.serverPort,_this.serverSsl,_this.title,_this.fileInode,_this.fileId,_this.fileIndex,_this.fileKind,_this.fileName,_this.fileMimeType,_this.coverPath,_this.createdAtEpochMs,_this.downloadType,_this.expectedFileCount,_this.fileSize,_this.track,const DeepCollectionEquality().hash(_this.itemSnapshot),const DeepCollectionEquality().hash(_this.mediaItemSnapshot),const DeepCollectionEquality().hash(_this.episodeSnapshot)]);
}

@override
String toString() {
  final _this = this as DownloadSidecar;
  return 'DownloadSidecar(schemaVersion: ${_this.schemaVersion}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, libraryId: ${_this.libraryId}, userId: ${_this.userId}, backendType: ${_this.backendType}, serverId: ${_this.serverId}, serverUrl: ${_this.serverUrl}, serverHost: ${_this.serverHost}, serverPort: ${_this.serverPort}, serverSsl: ${_this.serverSsl}, title: ${_this.title}, fileInode: ${_this.fileInode}, fileId: ${_this.fileId}, fileIndex: ${_this.fileIndex}, fileKind: ${_this.fileKind}, fileName: ${_this.fileName}, fileMimeType: ${_this.fileMimeType}, coverPath: ${_this.coverPath}, createdAtEpochMs: ${_this.createdAtEpochMs}, downloadType: ${_this.downloadType}, expectedFileCount: ${_this.expectedFileCount}, fileSize: ${_this.fileSize}, track: ${_this.track}, itemSnapshot: ${_this.itemSnapshot}, mediaItemSnapshot: ${_this.mediaItemSnapshot}, episodeSnapshot: ${_this.episodeSnapshot})';
}


}

/// @nodoc
abstract mixin class $DownloadSidecarCopyWith<$Res>  {
  factory $DownloadSidecarCopyWith(DownloadSidecar value, $Res Function(DownloadSidecar) _then) = _$DownloadSidecarCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'schemaVersion') int schemaVersion,@JsonKey(name: 'itemId') String itemId,@JsonKey(name: 'episodeId') String? episodeId,@JsonKey(name: 'libraryId') String? libraryId,@JsonKey(name: 'userId') String userId,@JsonKey(name: 'backendType') String? backendType,@JsonKey(name: 'serverId') String? serverId,@JsonKey(name: 'serverUrl') String? serverUrl,@JsonKey(name: 'serverHost') String? serverHost,@JsonKey(name: 'serverPort') int? serverPort,@JsonKey(name: 'serverSsl') bool? serverSsl,@JsonKey(name: 'title') String? title,@JsonKey(name: 'fileInode') String? fileInode,@JsonKey(name: 'fileId') String? fileId,@JsonKey(name: 'fileIndex') int fileIndex,@JsonKey(name: 'fileKind') String fileKind,@JsonKey(name: 'fileName') String? fileName,@JsonKey(name: 'fileMimeType') String? fileMimeType,@JsonKey(name: 'coverPath') String? coverPath,@JsonKey(name: 'createdAt') int createdAtEpochMs,@JsonKey(name: 'downloadType') String? downloadType,@JsonKey(name: 'expectedFileCount') int? expectedFileCount,@JsonKey(name: 'fileSize') int? fileSize,@JsonKey(name: 'track') InternalTrack? track,@JsonKey(name: 'itemSnapshot') Map<String, dynamic>? itemSnapshot,@JsonKey(name: 'mediaItemSnapshot') Map<String, dynamic>? mediaItemSnapshot,@JsonKey(name: 'episodeSnapshot') Map<String, dynamic>? episodeSnapshot
});


$InternalTrackCopyWith<$Res>? get track;

}
/// @nodoc
class _$DownloadSidecarCopyWithImpl<$Res>
    implements $DownloadSidecarCopyWith<$Res> {
  _$DownloadSidecarCopyWithImpl(this._self, this._then);

  final DownloadSidecar _self;
  final $Res Function(DownloadSidecar) _then;

/// Create a copy of DownloadSidecar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? itemId = null,Object? episodeId = freezed,Object? libraryId = freezed,Object? userId = null,Object? backendType = freezed,Object? serverId = freezed,Object? serverUrl = freezed,Object? serverHost = freezed,Object? serverPort = freezed,Object? serverSsl = freezed,Object? title = freezed,Object? fileInode = freezed,Object? fileId = freezed,Object? fileIndex = null,Object? fileKind = null,Object? fileName = freezed,Object? fileMimeType = freezed,Object? coverPath = freezed,Object? createdAtEpochMs = null,Object? downloadType = freezed,Object? expectedFileCount = freezed,Object? fileSize = freezed,Object? track = freezed,Object? itemSnapshot = freezed,Object? mediaItemSnapshot = freezed,Object? episodeSnapshot = freezed,}) {
  return _then(DownloadSidecar(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,backendType: freezed == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,serverUrl: freezed == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String?,serverHost: freezed == serverHost ? _self.serverHost : serverHost // ignore: cast_nullable_to_non_nullable
as String?,serverPort: freezed == serverPort ? _self.serverPort : serverPort // ignore: cast_nullable_to_non_nullable
as int?,serverSsl: freezed == serverSsl ? _self.serverSsl : serverSsl // ignore: cast_nullable_to_non_nullable
as bool?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,fileInode: freezed == fileInode ? _self.fileInode : fileInode // ignore: cast_nullable_to_non_nullable
as String?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,fileIndex: null == fileIndex ? _self.fileIndex : fileIndex // ignore: cast_nullable_to_non_nullable
as int,fileKind: null == fileKind ? _self.fileKind : fileKind // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,fileMimeType: freezed == fileMimeType ? _self.fileMimeType : fileMimeType // ignore: cast_nullable_to_non_nullable
as String?,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: null == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int,downloadType: freezed == downloadType ? _self.downloadType : downloadType // ignore: cast_nullable_to_non_nullable
as String?,expectedFileCount: freezed == expectedFileCount ? _self.expectedFileCount : expectedFileCount // ignore: cast_nullable_to_non_nullable
as int?,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as InternalTrack?,itemSnapshot: freezed == itemSnapshot ? _self.itemSnapshot : itemSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,mediaItemSnapshot: freezed == mediaItemSnapshot ? _self.mediaItemSnapshot : mediaItemSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,episodeSnapshot: freezed == episodeSnapshot ? _self.episodeSnapshot : episodeSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of DownloadSidecar
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternalTrackCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $InternalTrackCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloadSidecar].
extension DownloadSidecarPatterns on DownloadSidecar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadSidecar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadSidecar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadSidecar value)  $default,){
final _that = this;
switch (_that) {
case _DownloadSidecar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadSidecar value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadSidecar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'schemaVersion')  int schemaVersion, @JsonKey(name: 'itemId')  String itemId, @JsonKey(name: 'episodeId')  String? episodeId, @JsonKey(name: 'libraryId')  String? libraryId, @JsonKey(name: 'userId')  String userId, @JsonKey(name: 'backendType')  String? backendType, @JsonKey(name: 'serverId')  String? serverId, @JsonKey(name: 'serverUrl')  String? serverUrl, @JsonKey(name: 'serverHost')  String? serverHost, @JsonKey(name: 'serverPort')  int? serverPort, @JsonKey(name: 'serverSsl')  bool? serverSsl, @JsonKey(name: 'title')  String? title, @JsonKey(name: 'fileInode')  String? fileInode, @JsonKey(name: 'fileId')  String? fileId, @JsonKey(name: 'fileIndex')  int fileIndex, @JsonKey(name: 'fileKind')  String fileKind, @JsonKey(name: 'fileName')  String? fileName, @JsonKey(name: 'fileMimeType')  String? fileMimeType, @JsonKey(name: 'coverPath')  String? coverPath, @JsonKey(name: 'createdAt')  int createdAtEpochMs, @JsonKey(name: 'downloadType')  String? downloadType, @JsonKey(name: 'expectedFileCount')  int? expectedFileCount, @JsonKey(name: 'fileSize')  int? fileSize, @JsonKey(name: 'track')  InternalTrack? track, @JsonKey(name: 'itemSnapshot')  Map<String, dynamic>? itemSnapshot, @JsonKey(name: 'mediaItemSnapshot')  Map<String, dynamic>? mediaItemSnapshot, @JsonKey(name: 'episodeSnapshot')  Map<String, dynamic>? episodeSnapshot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadSidecar() when $default != null:
return $default(_that.schemaVersion,_that.itemId,_that.episodeId,_that.libraryId,_that.userId,_that.backendType,_that.serverId,_that.serverUrl,_that.serverHost,_that.serverPort,_that.serverSsl,_that.title,_that.fileInode,_that.fileId,_that.fileIndex,_that.fileKind,_that.fileName,_that.fileMimeType,_that.coverPath,_that.createdAtEpochMs,_that.downloadType,_that.expectedFileCount,_that.fileSize,_that.track,_that.itemSnapshot,_that.mediaItemSnapshot,_that.episodeSnapshot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'schemaVersion')  int schemaVersion, @JsonKey(name: 'itemId')  String itemId, @JsonKey(name: 'episodeId')  String? episodeId, @JsonKey(name: 'libraryId')  String? libraryId, @JsonKey(name: 'userId')  String userId, @JsonKey(name: 'backendType')  String? backendType, @JsonKey(name: 'serverId')  String? serverId, @JsonKey(name: 'serverUrl')  String? serverUrl, @JsonKey(name: 'serverHost')  String? serverHost, @JsonKey(name: 'serverPort')  int? serverPort, @JsonKey(name: 'serverSsl')  bool? serverSsl, @JsonKey(name: 'title')  String? title, @JsonKey(name: 'fileInode')  String? fileInode, @JsonKey(name: 'fileId')  String? fileId, @JsonKey(name: 'fileIndex')  int fileIndex, @JsonKey(name: 'fileKind')  String fileKind, @JsonKey(name: 'fileName')  String? fileName, @JsonKey(name: 'fileMimeType')  String? fileMimeType, @JsonKey(name: 'coverPath')  String? coverPath, @JsonKey(name: 'createdAt')  int createdAtEpochMs, @JsonKey(name: 'downloadType')  String? downloadType, @JsonKey(name: 'expectedFileCount')  int? expectedFileCount, @JsonKey(name: 'fileSize')  int? fileSize, @JsonKey(name: 'track')  InternalTrack? track, @JsonKey(name: 'itemSnapshot')  Map<String, dynamic>? itemSnapshot, @JsonKey(name: 'mediaItemSnapshot')  Map<String, dynamic>? mediaItemSnapshot, @JsonKey(name: 'episodeSnapshot')  Map<String, dynamic>? episodeSnapshot)  $default,) {final _that = this;
switch (_that) {
case _DownloadSidecar():
return $default(_that.schemaVersion,_that.itemId,_that.episodeId,_that.libraryId,_that.userId,_that.backendType,_that.serverId,_that.serverUrl,_that.serverHost,_that.serverPort,_that.serverSsl,_that.title,_that.fileInode,_that.fileId,_that.fileIndex,_that.fileKind,_that.fileName,_that.fileMimeType,_that.coverPath,_that.createdAtEpochMs,_that.downloadType,_that.expectedFileCount,_that.fileSize,_that.track,_that.itemSnapshot,_that.mediaItemSnapshot,_that.episodeSnapshot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'schemaVersion')  int schemaVersion, @JsonKey(name: 'itemId')  String itemId, @JsonKey(name: 'episodeId')  String? episodeId, @JsonKey(name: 'libraryId')  String? libraryId, @JsonKey(name: 'userId')  String userId, @JsonKey(name: 'backendType')  String? backendType, @JsonKey(name: 'serverId')  String? serverId, @JsonKey(name: 'serverUrl')  String? serverUrl, @JsonKey(name: 'serverHost')  String? serverHost, @JsonKey(name: 'serverPort')  int? serverPort, @JsonKey(name: 'serverSsl')  bool? serverSsl, @JsonKey(name: 'title')  String? title, @JsonKey(name: 'fileInode')  String? fileInode, @JsonKey(name: 'fileId')  String? fileId, @JsonKey(name: 'fileIndex')  int fileIndex, @JsonKey(name: 'fileKind')  String fileKind, @JsonKey(name: 'fileName')  String? fileName, @JsonKey(name: 'fileMimeType')  String? fileMimeType, @JsonKey(name: 'coverPath')  String? coverPath, @JsonKey(name: 'createdAt')  int createdAtEpochMs, @JsonKey(name: 'downloadType')  String? downloadType, @JsonKey(name: 'expectedFileCount')  int? expectedFileCount, @JsonKey(name: 'fileSize')  int? fileSize, @JsonKey(name: 'track')  InternalTrack? track, @JsonKey(name: 'itemSnapshot')  Map<String, dynamic>? itemSnapshot, @JsonKey(name: 'mediaItemSnapshot')  Map<String, dynamic>? mediaItemSnapshot, @JsonKey(name: 'episodeSnapshot')  Map<String, dynamic>? episodeSnapshot)?  $default,) {final _that = this;
switch (_that) {
case _DownloadSidecar() when $default != null:
return $default(_that.schemaVersion,_that.itemId,_that.episodeId,_that.libraryId,_that.userId,_that.backendType,_that.serverId,_that.serverUrl,_that.serverHost,_that.serverPort,_that.serverSsl,_that.title,_that.fileInode,_that.fileId,_that.fileIndex,_that.fileKind,_that.fileName,_that.fileMimeType,_that.coverPath,_that.createdAtEpochMs,_that.downloadType,_that.expectedFileCount,_that.fileSize,_that.track,_that.itemSnapshot,_that.mediaItemSnapshot,_that.episodeSnapshot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadSidecar extends DownloadSidecar {
  const _DownloadSidecar({@JsonKey(name: 'schemaVersion') this.schemaVersion = 1, @JsonKey(name: 'itemId') required this.itemId, @JsonKey(name: 'episodeId') this.episodeId, @JsonKey(name: 'libraryId') this.libraryId, @JsonKey(name: 'userId') required this.userId, @JsonKey(name: 'backendType') this.backendType, @JsonKey(name: 'serverId') this.serverId, @JsonKey(name: 'serverUrl') this.serverUrl, @JsonKey(name: 'serverHost') this.serverHost, @JsonKey(name: 'serverPort') this.serverPort, @JsonKey(name: 'serverSsl') this.serverSsl, @JsonKey(name: 'title') this.title, @JsonKey(name: 'fileInode') this.fileInode, @JsonKey(name: 'fileId') this.fileId, @JsonKey(name: 'fileIndex') required this.fileIndex, @JsonKey(name: 'fileKind') required this.fileKind, @JsonKey(name: 'fileName') this.fileName, @JsonKey(name: 'fileMimeType') this.fileMimeType, @JsonKey(name: 'coverPath') this.coverPath, @JsonKey(name: 'createdAt') required this.createdAtEpochMs, @JsonKey(name: 'downloadType') this.downloadType, @JsonKey(name: 'expectedFileCount') this.expectedFileCount, @JsonKey(name: 'fileSize') this.fileSize, @JsonKey(name: 'track') this.track, @JsonKey(name: 'itemSnapshot')  Map<String, dynamic>? itemSnapshot, @JsonKey(name: 'mediaItemSnapshot')  Map<String, dynamic>? mediaItemSnapshot, @JsonKey(name: 'episodeSnapshot')  Map<String, dynamic>? episodeSnapshot}): _itemSnapshot = itemSnapshot,_mediaItemSnapshot = mediaItemSnapshot,_episodeSnapshot = episodeSnapshot,super._();
  factory _DownloadSidecar.fromJson(Map<String, dynamic> json) => _$DownloadSidecarFromJson(json);

@override@JsonKey(name: 'schemaVersion') final  int schemaVersion;
@override@JsonKey(name: 'itemId') final  String itemId;
@override@JsonKey(name: 'episodeId') final  String? episodeId;
@override@JsonKey(name: 'libraryId') final  String? libraryId;
@override@JsonKey(name: 'userId') final  String userId;
@override@JsonKey(name: 'backendType') final  String? backendType;
@override@JsonKey(name: 'serverId') final  String? serverId;
@override@JsonKey(name: 'serverUrl') final  String? serverUrl;
@override@JsonKey(name: 'serverHost') final  String? serverHost;
@override@JsonKey(name: 'serverPort') final  int? serverPort;
@override@JsonKey(name: 'serverSsl') final  bool? serverSsl;
@override@JsonKey(name: 'title') final  String? title;
@override@JsonKey(name: 'fileInode') final  String? fileInode;
@override@JsonKey(name: 'fileId') final  String? fileId;
@override@JsonKey(name: 'fileIndex') final  int fileIndex;
@override@JsonKey(name: 'fileKind') final  String fileKind;
@override@JsonKey(name: 'fileName') final  String? fileName;
@override@JsonKey(name: 'fileMimeType') final  String? fileMimeType;
@override@JsonKey(name: 'coverPath') final  String? coverPath;
@override@JsonKey(name: 'createdAt') final  int createdAtEpochMs;
@override@JsonKey(name: 'downloadType') final  String? downloadType;
@override@JsonKey(name: 'expectedFileCount') final  int? expectedFileCount;
@override@JsonKey(name: 'fileSize') final  int? fileSize;
@override@JsonKey(name: 'track') final  InternalTrack? track;
 final  Map<String, dynamic>? _itemSnapshot;
@override@JsonKey(name: 'itemSnapshot') Map<String, dynamic>? get itemSnapshot {
  final value = _itemSnapshot;
  if (value == null) return null;
  if (_itemSnapshot is EqualUnmodifiableMapView) return _itemSnapshot;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _mediaItemSnapshot;
@override@JsonKey(name: 'mediaItemSnapshot') Map<String, dynamic>? get mediaItemSnapshot {
  final value = _mediaItemSnapshot;
  if (value == null) return null;
  if (_mediaItemSnapshot is EqualUnmodifiableMapView) return _mediaItemSnapshot;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _episodeSnapshot;
@override@JsonKey(name: 'episodeSnapshot') Map<String, dynamic>? get episodeSnapshot {
  final value = _episodeSnapshot;
  if (value == null) return null;
  if (_episodeSnapshot is EqualUnmodifiableMapView) return _episodeSnapshot;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of DownloadSidecar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadSidecarCopyWith<_DownloadSidecar> get copyWith => __$DownloadSidecarCopyWithImpl<_DownloadSidecar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadSidecarToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadSidecar&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.backendType, backendType) || other.backendType == backendType)&&(identical(other.serverId, serverId) || other.serverId == serverId)&&(identical(other.serverUrl, serverUrl) || other.serverUrl == serverUrl)&&(identical(other.serverHost, serverHost) || other.serverHost == serverHost)&&(identical(other.serverPort, serverPort) || other.serverPort == serverPort)&&(identical(other.serverSsl, serverSsl) || other.serverSsl == serverSsl)&&(identical(other.title, title) || other.title == title)&&(identical(other.fileInode, fileInode) || other.fileInode == fileInode)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileIndex, fileIndex) || other.fileIndex == fileIndex)&&(identical(other.fileKind, fileKind) || other.fileKind == fileKind)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileMimeType, fileMimeType) || other.fileMimeType == fileMimeType)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.downloadType, downloadType) || other.downloadType == downloadType)&&(identical(other.expectedFileCount, expectedFileCount) || other.expectedFileCount == expectedFileCount)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.track, track) || other.track == track)&&const DeepCollectionEquality().equals(other.itemSnapshot, _itemSnapshot)&&const DeepCollectionEquality().equals(other.mediaItemSnapshot, _mediaItemSnapshot)&&const DeepCollectionEquality().equals(other.episodeSnapshot, _episodeSnapshot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,schemaVersion,itemId,episodeId,libraryId,userId,backendType,serverId,serverUrl,serverHost,serverPort,serverSsl,title,fileInode,fileId,fileIndex,fileKind,fileName,fileMimeType,coverPath,createdAtEpochMs,downloadType,expectedFileCount,fileSize,track,const DeepCollectionEquality().hash(_itemSnapshot),const DeepCollectionEquality().hash(_mediaItemSnapshot),const DeepCollectionEquality().hash(_episodeSnapshot)]);
}

@override
String toString() {
    return 'DownloadSidecar(schemaVersion: $schemaVersion, itemId: $itemId, episodeId: $episodeId, libraryId: $libraryId, userId: $userId, backendType: $backendType, serverId: $serverId, serverUrl: $serverUrl, serverHost: $serverHost, serverPort: $serverPort, serverSsl: $serverSsl, title: $title, fileInode: $fileInode, fileId: $fileId, fileIndex: $fileIndex, fileKind: $fileKind, fileName: $fileName, fileMimeType: $fileMimeType, coverPath: $coverPath, createdAtEpochMs: $createdAtEpochMs, downloadType: $downloadType, expectedFileCount: $expectedFileCount, fileSize: $fileSize, track: $track, itemSnapshot: $itemSnapshot, mediaItemSnapshot: $mediaItemSnapshot, episodeSnapshot: $episodeSnapshot)';
}


}

/// @nodoc
abstract mixin class _$DownloadSidecarCopyWith<$Res> implements $DownloadSidecarCopyWith<$Res> {
  factory _$DownloadSidecarCopyWith(_DownloadSidecar value, $Res Function(_DownloadSidecar) _then) = __$DownloadSidecarCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'schemaVersion') int schemaVersion,@JsonKey(name: 'itemId') String itemId,@JsonKey(name: 'episodeId') String? episodeId,@JsonKey(name: 'libraryId') String? libraryId,@JsonKey(name: 'userId') String userId,@JsonKey(name: 'backendType') String? backendType,@JsonKey(name: 'serverId') String? serverId,@JsonKey(name: 'serverUrl') String? serverUrl,@JsonKey(name: 'serverHost') String? serverHost,@JsonKey(name: 'serverPort') int? serverPort,@JsonKey(name: 'serverSsl') bool? serverSsl,@JsonKey(name: 'title') String? title,@JsonKey(name: 'fileInode') String? fileInode,@JsonKey(name: 'fileId') String? fileId,@JsonKey(name: 'fileIndex') int fileIndex,@JsonKey(name: 'fileKind') String fileKind,@JsonKey(name: 'fileName') String? fileName,@JsonKey(name: 'fileMimeType') String? fileMimeType,@JsonKey(name: 'coverPath') String? coverPath,@JsonKey(name: 'createdAt') int createdAtEpochMs,@JsonKey(name: 'downloadType') String? downloadType,@JsonKey(name: 'expectedFileCount') int? expectedFileCount,@JsonKey(name: 'fileSize') int? fileSize,@JsonKey(name: 'track') InternalTrack? track,@JsonKey(name: 'itemSnapshot') Map<String, dynamic>? itemSnapshot,@JsonKey(name: 'mediaItemSnapshot') Map<String, dynamic>? mediaItemSnapshot,@JsonKey(name: 'episodeSnapshot') Map<String, dynamic>? episodeSnapshot
});


@override $InternalTrackCopyWith<$Res>? get track;

}
/// @nodoc
class __$DownloadSidecarCopyWithImpl<$Res>
    implements _$DownloadSidecarCopyWith<$Res> {
  __$DownloadSidecarCopyWithImpl(this._self, this._then);

  final _DownloadSidecar _self;
  final $Res Function(_DownloadSidecar) _then;

/// Create a copy of DownloadSidecar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? itemId = null,Object? episodeId = freezed,Object? libraryId = freezed,Object? userId = null,Object? backendType = freezed,Object? serverId = freezed,Object? serverUrl = freezed,Object? serverHost = freezed,Object? serverPort = freezed,Object? serverSsl = freezed,Object? title = freezed,Object? fileInode = freezed,Object? fileId = freezed,Object? fileIndex = null,Object? fileKind = null,Object? fileName = freezed,Object? fileMimeType = freezed,Object? coverPath = freezed,Object? createdAtEpochMs = null,Object? downloadType = freezed,Object? expectedFileCount = freezed,Object? fileSize = freezed,Object? track = freezed,Object? itemSnapshot = freezed,Object? mediaItemSnapshot = freezed,Object? episodeSnapshot = freezed,}) {
  return _then(_DownloadSidecar(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,backendType: freezed == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,serverUrl: freezed == serverUrl ? _self.serverUrl : serverUrl // ignore: cast_nullable_to_non_nullable
as String?,serverHost: freezed == serverHost ? _self.serverHost : serverHost // ignore: cast_nullable_to_non_nullable
as String?,serverPort: freezed == serverPort ? _self.serverPort : serverPort // ignore: cast_nullable_to_non_nullable
as int?,serverSsl: freezed == serverSsl ? _self.serverSsl : serverSsl // ignore: cast_nullable_to_non_nullable
as bool?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,fileInode: freezed == fileInode ? _self.fileInode : fileInode // ignore: cast_nullable_to_non_nullable
as String?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,fileIndex: null == fileIndex ? _self.fileIndex : fileIndex // ignore: cast_nullable_to_non_nullable
as int,fileKind: null == fileKind ? _self.fileKind : fileKind // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,fileMimeType: freezed == fileMimeType ? _self.fileMimeType : fileMimeType // ignore: cast_nullable_to_non_nullable
as String?,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: null == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int,downloadType: freezed == downloadType ? _self.downloadType : downloadType // ignore: cast_nullable_to_non_nullable
as String?,expectedFileCount: freezed == expectedFileCount ? _self.expectedFileCount : expectedFileCount // ignore: cast_nullable_to_non_nullable
as int?,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as InternalTrack?,itemSnapshot: freezed == itemSnapshot ? _self._itemSnapshot : itemSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,mediaItemSnapshot: freezed == mediaItemSnapshot ? _self._mediaItemSnapshot : mediaItemSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,episodeSnapshot: freezed == episodeSnapshot ? _self._episodeSnapshot : episodeSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of DownloadSidecar
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InternalTrackCopyWith<$Res>? get track {
    if (_self.track == null) {
    return null;
  }

  return $InternalTrackCopyWith<$Res>(_self.track!, (value) {
    return _then(_self.copyWith(track: value));
  });
}
}

// dart format on
