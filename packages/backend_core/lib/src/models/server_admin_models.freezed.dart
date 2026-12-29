// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_admin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerBackup {

 String get id; String? get filename; String? get path; int? get sizeBytes; int? get createdAtEpochMs; String? get serverVersion; bool get canRestore;
/// Create a copy of ServerBackup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerBackupCopyWith<ServerBackup> get copyWith => _$ServerBackupCopyWithImpl<ServerBackup>(this as ServerBackup, _$identity);

  /// Serializes this ServerBackup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerBackup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerBackup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.serverVersion, _this.serverVersion) || other.serverVersion == _this.serverVersion)&&(identical(other.canRestore, _this.canRestore) || other.canRestore == _this.canRestore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerBackup;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.path,_this.sizeBytes,_this.createdAtEpochMs,_this.serverVersion,_this.canRestore);
}

@override
String toString() {
  final _this = this as ServerBackup;
  return 'ServerBackup(id: ${_this.id}, filename: ${_this.filename}, path: ${_this.path}, sizeBytes: ${_this.sizeBytes}, createdAtEpochMs: ${_this.createdAtEpochMs}, serverVersion: ${_this.serverVersion}, canRestore: ${_this.canRestore})';
}


}

/// @nodoc
abstract mixin class $ServerBackupCopyWith<$Res>  {
  factory $ServerBackupCopyWith(ServerBackup value, $Res Function(ServerBackup) _then) = _$ServerBackupCopyWithImpl;
@useResult
$Res call({
 String id, String? filename, String? path, int? sizeBytes, int? createdAtEpochMs, String? serverVersion, bool canRestore
});




}
/// @nodoc
class _$ServerBackupCopyWithImpl<$Res>
    implements $ServerBackupCopyWith<$Res> {
  _$ServerBackupCopyWithImpl(this._self, this._then);

  final ServerBackup _self;
  final $Res Function(ServerBackup) _then;

/// Create a copy of ServerBackup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = freezed,Object? path = freezed,Object? sizeBytes = freezed,Object? createdAtEpochMs = freezed,Object? serverVersion = freezed,Object? canRestore = null,}) {
  return _then(ServerBackup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: freezed == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,canRestore: null == canRestore ? _self.canRestore : canRestore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerBackup].
extension ServerBackupPatterns on ServerBackup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerBackup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerBackup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerBackup value)  $default,){
final _that = this;
switch (_that) {
case _ServerBackup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerBackup value)?  $default,){
final _that = this;
switch (_that) {
case _ServerBackup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? filename,  String? path,  int? sizeBytes,  int? createdAtEpochMs,  String? serverVersion,  bool canRestore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerBackup() when $default != null:
return $default(_that.id,_that.filename,_that.path,_that.sizeBytes,_that.createdAtEpochMs,_that.serverVersion,_that.canRestore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? filename,  String? path,  int? sizeBytes,  int? createdAtEpochMs,  String? serverVersion,  bool canRestore)  $default,) {final _that = this;
switch (_that) {
case _ServerBackup():
return $default(_that.id,_that.filename,_that.path,_that.sizeBytes,_that.createdAtEpochMs,_that.serverVersion,_that.canRestore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? filename,  String? path,  int? sizeBytes,  int? createdAtEpochMs,  String? serverVersion,  bool canRestore)?  $default,) {final _that = this;
switch (_that) {
case _ServerBackup() when $default != null:
return $default(_that.id,_that.filename,_that.path,_that.sizeBytes,_that.createdAtEpochMs,_that.serverVersion,_that.canRestore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerBackup implements ServerBackup {
  const _ServerBackup({required this.id, this.filename, this.path, this.sizeBytes, this.createdAtEpochMs, this.serverVersion, this.canRestore = false});
  factory _ServerBackup.fromJson(Map<String, dynamic> json) => _$ServerBackupFromJson(json);

@override final  String id;
@override final  String? filename;
@override final  String? path;
@override final  int? sizeBytes;
@override final  int? createdAtEpochMs;
@override final  String? serverVersion;
@override@JsonKey() final  bool canRestore;

/// Create a copy of ServerBackup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerBackupCopyWith<_ServerBackup> get copyWith => __$ServerBackupCopyWithImpl<_ServerBackup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerBackupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerBackup&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.path, path) || other.path == path)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.serverVersion, serverVersion) || other.serverVersion == serverVersion)&&(identical(other.canRestore, canRestore) || other.canRestore == canRestore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,path,sizeBytes,createdAtEpochMs,serverVersion,canRestore);
}

@override
String toString() {
    return 'ServerBackup(id: $id, filename: $filename, path: $path, sizeBytes: $sizeBytes, createdAtEpochMs: $createdAtEpochMs, serverVersion: $serverVersion, canRestore: $canRestore)';
}


}

/// @nodoc
abstract mixin class _$ServerBackupCopyWith<$Res> implements $ServerBackupCopyWith<$Res> {
  factory _$ServerBackupCopyWith(_ServerBackup value, $Res Function(_ServerBackup) _then) = __$ServerBackupCopyWithImpl;
@override @useResult
$Res call({
 String id, String? filename, String? path, int? sizeBytes, int? createdAtEpochMs, String? serverVersion, bool canRestore
});




}
/// @nodoc
class __$ServerBackupCopyWithImpl<$Res>
    implements _$ServerBackupCopyWith<$Res> {
  __$ServerBackupCopyWithImpl(this._self, this._then);

  final _ServerBackup _self;
  final $Res Function(_ServerBackup) _then;

/// Create a copy of ServerBackup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = freezed,Object? path = freezed,Object? sizeBytes = freezed,Object? createdAtEpochMs = freezed,Object? serverVersion = freezed,Object? canRestore = null,}) {
  return _then(_ServerBackup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: freezed == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,canRestore: null == canRestore ? _self.canRestore : canRestore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ServerInvite {

 String get key; String get email; String? get status; int? get createdAtEpochMs;
/// Create a copy of ServerInvite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerInviteCopyWith<ServerInvite> get copyWith => _$ServerInviteCopyWithImpl<ServerInvite>(this as ServerInvite, _$identity);

  /// Serializes this ServerInvite to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerInvite;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerInvite&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerInvite;
  return Object.hash(runtimeType,_this.key,_this.email,_this.status,_this.createdAtEpochMs);
}

@override
String toString() {
  final _this = this as ServerInvite;
  return 'ServerInvite(key: ${_this.key}, email: ${_this.email}, status: ${_this.status}, createdAtEpochMs: ${_this.createdAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $ServerInviteCopyWith<$Res>  {
  factory $ServerInviteCopyWith(ServerInvite value, $Res Function(ServerInvite) _then) = _$ServerInviteCopyWithImpl;
@useResult
$Res call({
 String key, String email, String? status, int? createdAtEpochMs
});




}
/// @nodoc
class _$ServerInviteCopyWithImpl<$Res>
    implements $ServerInviteCopyWith<$Res> {
  _$ServerInviteCopyWithImpl(this._self, this._then);

  final ServerInvite _self;
  final $Res Function(ServerInvite) _then;

/// Create a copy of ServerInvite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? email = null,Object? status = freezed,Object? createdAtEpochMs = freezed,}) {
  return _then(ServerInvite(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerInvite].
extension ServerInvitePatterns on ServerInvite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerInvite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerInvite() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerInvite value)  $default,){
final _that = this;
switch (_that) {
case _ServerInvite():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerInvite value)?  $default,){
final _that = this;
switch (_that) {
case _ServerInvite() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String email,  String? status,  int? createdAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerInvite() when $default != null:
return $default(_that.key,_that.email,_that.status,_that.createdAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String email,  String? status,  int? createdAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _ServerInvite():
return $default(_that.key,_that.email,_that.status,_that.createdAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String email,  String? status,  int? createdAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _ServerInvite() when $default != null:
return $default(_that.key,_that.email,_that.status,_that.createdAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerInvite implements ServerInvite {
  const _ServerInvite({required this.key, required this.email, this.status, this.createdAtEpochMs});
  factory _ServerInvite.fromJson(Map<String, dynamic> json) => _$ServerInviteFromJson(json);

@override final  String key;
@override final  String email;
@override final  String? status;
@override final  int? createdAtEpochMs;

/// Create a copy of ServerInvite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerInviteCopyWith<_ServerInvite> get copyWith => __$ServerInviteCopyWithImpl<_ServerInvite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerInviteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerInvite&&(identical(other.key, key) || other.key == key)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,email,status,createdAtEpochMs);
}

@override
String toString() {
    return 'ServerInvite(key: $key, email: $email, status: $status, createdAtEpochMs: $createdAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$ServerInviteCopyWith<$Res> implements $ServerInviteCopyWith<$Res> {
  factory _$ServerInviteCopyWith(_ServerInvite value, $Res Function(_ServerInvite) _then) = __$ServerInviteCopyWithImpl;
@override @useResult
$Res call({
 String key, String email, String? status, int? createdAtEpochMs
});




}
/// @nodoc
class __$ServerInviteCopyWithImpl<$Res>
    implements _$ServerInviteCopyWith<$Res> {
  __$ServerInviteCopyWithImpl(this._self, this._then);

  final _ServerInvite _self;
  final $Res Function(_ServerInvite) _then;

/// Create a copy of ServerInvite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? email = null,Object? status = freezed,Object? createdAtEpochMs = freezed,}) {
  return _then(_ServerInvite(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ServerStorageUsage {

 int get imageCacheBytes; int get staleUploadsBytes; int get logsBytes;
/// Create a copy of ServerStorageUsage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerStorageUsageCopyWith<ServerStorageUsage> get copyWith => _$ServerStorageUsageCopyWithImpl<ServerStorageUsage>(this as ServerStorageUsage, _$identity);

  /// Serializes this ServerStorageUsage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerStorageUsage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerStorageUsage&&(identical(other.imageCacheBytes, _this.imageCacheBytes) || other.imageCacheBytes == _this.imageCacheBytes)&&(identical(other.staleUploadsBytes, _this.staleUploadsBytes) || other.staleUploadsBytes == _this.staleUploadsBytes)&&(identical(other.logsBytes, _this.logsBytes) || other.logsBytes == _this.logsBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerStorageUsage;
  return Object.hash(runtimeType,_this.imageCacheBytes,_this.staleUploadsBytes,_this.logsBytes);
}

@override
String toString() {
  final _this = this as ServerStorageUsage;
  return 'ServerStorageUsage(imageCacheBytes: ${_this.imageCacheBytes}, staleUploadsBytes: ${_this.staleUploadsBytes}, logsBytes: ${_this.logsBytes})';
}


}

/// @nodoc
abstract mixin class $ServerStorageUsageCopyWith<$Res>  {
  factory $ServerStorageUsageCopyWith(ServerStorageUsage value, $Res Function(ServerStorageUsage) _then) = _$ServerStorageUsageCopyWithImpl;
@useResult
$Res call({
 int imageCacheBytes, int staleUploadsBytes, int logsBytes
});




}
/// @nodoc
class _$ServerStorageUsageCopyWithImpl<$Res>
    implements $ServerStorageUsageCopyWith<$Res> {
  _$ServerStorageUsageCopyWithImpl(this._self, this._then);

  final ServerStorageUsage _self;
  final $Res Function(ServerStorageUsage) _then;

/// Create a copy of ServerStorageUsage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageCacheBytes = null,Object? staleUploadsBytes = null,Object? logsBytes = null,}) {
  return _then(ServerStorageUsage(
imageCacheBytes: null == imageCacheBytes ? _self.imageCacheBytes : imageCacheBytes // ignore: cast_nullable_to_non_nullable
as int,staleUploadsBytes: null == staleUploadsBytes ? _self.staleUploadsBytes : staleUploadsBytes // ignore: cast_nullable_to_non_nullable
as int,logsBytes: null == logsBytes ? _self.logsBytes : logsBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerStorageUsage].
extension ServerStorageUsagePatterns on ServerStorageUsage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerStorageUsage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerStorageUsage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerStorageUsage value)  $default,){
final _that = this;
switch (_that) {
case _ServerStorageUsage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerStorageUsage value)?  $default,){
final _that = this;
switch (_that) {
case _ServerStorageUsage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int imageCacheBytes,  int staleUploadsBytes,  int logsBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerStorageUsage() when $default != null:
return $default(_that.imageCacheBytes,_that.staleUploadsBytes,_that.logsBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int imageCacheBytes,  int staleUploadsBytes,  int logsBytes)  $default,) {final _that = this;
switch (_that) {
case _ServerStorageUsage():
return $default(_that.imageCacheBytes,_that.staleUploadsBytes,_that.logsBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int imageCacheBytes,  int staleUploadsBytes,  int logsBytes)?  $default,) {final _that = this;
switch (_that) {
case _ServerStorageUsage() when $default != null:
return $default(_that.imageCacheBytes,_that.staleUploadsBytes,_that.logsBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerStorageUsage implements ServerStorageUsage {
  const _ServerStorageUsage({this.imageCacheBytes = 0, this.staleUploadsBytes = 0, this.logsBytes = 0});
  factory _ServerStorageUsage.fromJson(Map<String, dynamic> json) => _$ServerStorageUsageFromJson(json);

@override@JsonKey() final  int imageCacheBytes;
@override@JsonKey() final  int staleUploadsBytes;
@override@JsonKey() final  int logsBytes;

/// Create a copy of ServerStorageUsage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerStorageUsageCopyWith<_ServerStorageUsage> get copyWith => __$ServerStorageUsageCopyWithImpl<_ServerStorageUsage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerStorageUsageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerStorageUsage&&(identical(other.imageCacheBytes, imageCacheBytes) || other.imageCacheBytes == imageCacheBytes)&&(identical(other.staleUploadsBytes, staleUploadsBytes) || other.staleUploadsBytes == staleUploadsBytes)&&(identical(other.logsBytes, logsBytes) || other.logsBytes == logsBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageCacheBytes,staleUploadsBytes,logsBytes);
}

@override
String toString() {
    return 'ServerStorageUsage(imageCacheBytes: $imageCacheBytes, staleUploadsBytes: $staleUploadsBytes, logsBytes: $logsBytes)';
}


}

/// @nodoc
abstract mixin class _$ServerStorageUsageCopyWith<$Res> implements $ServerStorageUsageCopyWith<$Res> {
  factory _$ServerStorageUsageCopyWith(_ServerStorageUsage value, $Res Function(_ServerStorageUsage) _then) = __$ServerStorageUsageCopyWithImpl;
@override @useResult
$Res call({
 int imageCacheBytes, int staleUploadsBytes, int logsBytes
});




}
/// @nodoc
class __$ServerStorageUsageCopyWithImpl<$Res>
    implements _$ServerStorageUsageCopyWith<$Res> {
  __$ServerStorageUsageCopyWithImpl(this._self, this._then);

  final _ServerStorageUsage _self;
  final $Res Function(_ServerStorageUsage) _then;

/// Create a copy of ServerStorageUsage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageCacheBytes = null,Object? staleUploadsBytes = null,Object? logsBytes = null,}) {
  return _then(_ServerStorageUsage(
imageCacheBytes: null == imageCacheBytes ? _self.imageCacheBytes : imageCacheBytes // ignore: cast_nullable_to_non_nullable
as int,staleUploadsBytes: null == staleUploadsBytes ? _self.staleUploadsBytes : staleUploadsBytes // ignore: cast_nullable_to_non_nullable
as int,logsBytes: null == logsBytes ? _self.logsBytes : logsBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ServerPathInfo {

 String? get anchor; String? get currentDataDir;
/// Create a copy of ServerPathInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerPathInfoCopyWith<ServerPathInfo> get copyWith => _$ServerPathInfoCopyWithImpl<ServerPathInfo>(this as ServerPathInfo, _$identity);

  /// Serializes this ServerPathInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerPathInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerPathInfo&&(identical(other.anchor, _this.anchor) || other.anchor == _this.anchor)&&(identical(other.currentDataDir, _this.currentDataDir) || other.currentDataDir == _this.currentDataDir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerPathInfo;
  return Object.hash(runtimeType,_this.anchor,_this.currentDataDir);
}

@override
String toString() {
  final _this = this as ServerPathInfo;
  return 'ServerPathInfo(anchor: ${_this.anchor}, currentDataDir: ${_this.currentDataDir})';
}


}

/// @nodoc
abstract mixin class $ServerPathInfoCopyWith<$Res>  {
  factory $ServerPathInfoCopyWith(ServerPathInfo value, $Res Function(ServerPathInfo) _then) = _$ServerPathInfoCopyWithImpl;
@useResult
$Res call({
 String? anchor, String? currentDataDir
});




}
/// @nodoc
class _$ServerPathInfoCopyWithImpl<$Res>
    implements $ServerPathInfoCopyWith<$Res> {
  _$ServerPathInfoCopyWithImpl(this._self, this._then);

  final ServerPathInfo _self;
  final $Res Function(ServerPathInfo) _then;

/// Create a copy of ServerPathInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? anchor = freezed,Object? currentDataDir = freezed,}) {
  return _then(ServerPathInfo(
anchor: freezed == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String?,currentDataDir: freezed == currentDataDir ? _self.currentDataDir : currentDataDir // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerPathInfo].
extension ServerPathInfoPatterns on ServerPathInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerPathInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerPathInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerPathInfo value)  $default,){
final _that = this;
switch (_that) {
case _ServerPathInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerPathInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ServerPathInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? anchor,  String? currentDataDir)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerPathInfo() when $default != null:
return $default(_that.anchor,_that.currentDataDir);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? anchor,  String? currentDataDir)  $default,) {final _that = this;
switch (_that) {
case _ServerPathInfo():
return $default(_that.anchor,_that.currentDataDir);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? anchor,  String? currentDataDir)?  $default,) {final _that = this;
switch (_that) {
case _ServerPathInfo() when $default != null:
return $default(_that.anchor,_that.currentDataDir);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerPathInfo implements ServerPathInfo {
  const _ServerPathInfo({this.anchor, this.currentDataDir});
  factory _ServerPathInfo.fromJson(Map<String, dynamic> json) => _$ServerPathInfoFromJson(json);

@override final  String? anchor;
@override final  String? currentDataDir;

/// Create a copy of ServerPathInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerPathInfoCopyWith<_ServerPathInfo> get copyWith => __$ServerPathInfoCopyWithImpl<_ServerPathInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerPathInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerPathInfo&&(identical(other.anchor, anchor) || other.anchor == anchor)&&(identical(other.currentDataDir, currentDataDir) || other.currentDataDir == currentDataDir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,anchor,currentDataDir);
}

@override
String toString() {
    return 'ServerPathInfo(anchor: $anchor, currentDataDir: $currentDataDir)';
}


}

/// @nodoc
abstract mixin class _$ServerPathInfoCopyWith<$Res> implements $ServerPathInfoCopyWith<$Res> {
  factory _$ServerPathInfoCopyWith(_ServerPathInfo value, $Res Function(_ServerPathInfo) _then) = __$ServerPathInfoCopyWithImpl;
@override @useResult
$Res call({
 String? anchor, String? currentDataDir
});




}
/// @nodoc
class __$ServerPathInfoCopyWithImpl<$Res>
    implements _$ServerPathInfoCopyWith<$Res> {
  __$ServerPathInfoCopyWithImpl(this._self, this._then);

  final _ServerPathInfo _self;
  final $Res Function(_ServerPathInfo) _then;

/// Create a copy of ServerPathInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? anchor = freezed,Object? currentDataDir = freezed,}) {
  return _then(_ServerPathInfo(
anchor: freezed == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String?,currentDataDir: freezed == currentDataDir ? _self.currentDataDir : currentDataDir // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PathRewriteResult {

 bool get dryRun; Map<String, Object?> get details;
/// Create a copy of PathRewriteResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PathRewriteResultCopyWith<PathRewriteResult> get copyWith => _$PathRewriteResultCopyWithImpl<PathRewriteResult>(this as PathRewriteResult, _$identity);

  /// Serializes this PathRewriteResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PathRewriteResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PathRewriteResult&&(identical(other.dryRun, _this.dryRun) || other.dryRun == _this.dryRun)&&const DeepCollectionEquality().equals(other.details, _this.details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PathRewriteResult;
  return Object.hash(runtimeType,_this.dryRun,const DeepCollectionEquality().hash(_this.details));
}

@override
String toString() {
  final _this = this as PathRewriteResult;
  return 'PathRewriteResult(dryRun: ${_this.dryRun}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $PathRewriteResultCopyWith<$Res>  {
  factory $PathRewriteResultCopyWith(PathRewriteResult value, $Res Function(PathRewriteResult) _then) = _$PathRewriteResultCopyWithImpl;
@useResult
$Res call({
 bool dryRun, Map<String, Object?> details
});




}
/// @nodoc
class _$PathRewriteResultCopyWithImpl<$Res>
    implements $PathRewriteResultCopyWith<$Res> {
  _$PathRewriteResultCopyWithImpl(this._self, this._then);

  final PathRewriteResult _self;
  final $Res Function(PathRewriteResult) _then;

/// Create a copy of PathRewriteResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dryRun = null,Object? details = null,}) {
  return _then(PathRewriteResult(
dryRun: null == dryRun ? _self.dryRun : dryRun // ignore: cast_nullable_to_non_nullable
as bool,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [PathRewriteResult].
extension PathRewriteResultPatterns on PathRewriteResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PathRewriteResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PathRewriteResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PathRewriteResult value)  $default,){
final _that = this;
switch (_that) {
case _PathRewriteResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PathRewriteResult value)?  $default,){
final _that = this;
switch (_that) {
case _PathRewriteResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool dryRun,  Map<String, Object?> details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PathRewriteResult() when $default != null:
return $default(_that.dryRun,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool dryRun,  Map<String, Object?> details)  $default,) {final _that = this;
switch (_that) {
case _PathRewriteResult():
return $default(_that.dryRun,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool dryRun,  Map<String, Object?> details)?  $default,) {final _that = this;
switch (_that) {
case _PathRewriteResult() when $default != null:
return $default(_that.dryRun,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PathRewriteResult implements PathRewriteResult {
  const _PathRewriteResult({this.dryRun = true,  Map<String, Object?> details = const <String, Object?>{}}): _details = details;
  factory _PathRewriteResult.fromJson(Map<String, dynamic> json) => _$PathRewriteResultFromJson(json);

@override@JsonKey() final  bool dryRun;
 final  Map<String, Object?> _details;
@override@JsonKey() Map<String, Object?> get details {
  if (_details is EqualUnmodifiableMapView) return _details;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_details);
}


/// Create a copy of PathRewriteResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PathRewriteResultCopyWith<_PathRewriteResult> get copyWith => __$PathRewriteResultCopyWithImpl<_PathRewriteResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PathRewriteResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PathRewriteResult&&(identical(other.dryRun, dryRun) || other.dryRun == dryRun)&&const DeepCollectionEquality().equals(other.details, _details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dryRun,const DeepCollectionEquality().hash(_details));
}

@override
String toString() {
    return 'PathRewriteResult(dryRun: $dryRun, details: $details)';
}


}

/// @nodoc
abstract mixin class _$PathRewriteResultCopyWith<$Res> implements $PathRewriteResultCopyWith<$Res> {
  factory _$PathRewriteResultCopyWith(_PathRewriteResult value, $Res Function(_PathRewriteResult) _then) = __$PathRewriteResultCopyWithImpl;
@override @useResult
$Res call({
 bool dryRun, Map<String, Object?> details
});




}
/// @nodoc
class __$PathRewriteResultCopyWithImpl<$Res>
    implements _$PathRewriteResultCopyWith<$Res> {
  __$PathRewriteResultCopyWithImpl(this._self, this._then);

  final _PathRewriteResult _self;
  final $Res Function(_PathRewriteResult) _then;

/// Create a copy of PathRewriteResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dryRun = null,Object? details = null,}) {
  return _then(_PathRewriteResult(
dryRun: null == dryRun ? _self.dryRun : dryRun // ignore: cast_nullable_to_non_nullable
as bool,details: null == details ? _self._details : details // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}


/// @nodoc
mixin _$ItemStatus {

 String get id; String get name; String? get label; bool get isBuiltIn;
/// Create a copy of ItemStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemStatusCopyWith<ItemStatus> get copyWith => _$ItemStatusCopyWithImpl<ItemStatus>(this as ItemStatus, _$identity);

  /// Serializes this ItemStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemStatus&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.isBuiltIn, _this.isBuiltIn) || other.isBuiltIn == _this.isBuiltIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemStatus;
  return Object.hash(runtimeType,_this.id,_this.name,_this.label,_this.isBuiltIn);
}

@override
String toString() {
  final _this = this as ItemStatus;
  return 'ItemStatus(id: ${_this.id}, name: ${_this.name}, label: ${_this.label}, isBuiltIn: ${_this.isBuiltIn})';
}


}

/// @nodoc
abstract mixin class $ItemStatusCopyWith<$Res>  {
  factory $ItemStatusCopyWith(ItemStatus value, $Res Function(ItemStatus) _then) = _$ItemStatusCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? label, bool isBuiltIn
});




}
/// @nodoc
class _$ItemStatusCopyWithImpl<$Res>
    implements $ItemStatusCopyWith<$Res> {
  _$ItemStatusCopyWithImpl(this._self, this._then);

  final ItemStatus _self;
  final $Res Function(ItemStatus) _then;

/// Create a copy of ItemStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? label = freezed,Object? isBuiltIn = null,}) {
  return _then(ItemStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,isBuiltIn: null == isBuiltIn ? _self.isBuiltIn : isBuiltIn // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemStatus].
extension ItemStatusPatterns on ItemStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemStatus value)  $default,){
final _that = this;
switch (_that) {
case _ItemStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemStatus value)?  $default,){
final _that = this;
switch (_that) {
case _ItemStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? label,  bool isBuiltIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemStatus() when $default != null:
return $default(_that.id,_that.name,_that.label,_that.isBuiltIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? label,  bool isBuiltIn)  $default,) {final _that = this;
switch (_that) {
case _ItemStatus():
return $default(_that.id,_that.name,_that.label,_that.isBuiltIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? label,  bool isBuiltIn)?  $default,) {final _that = this;
switch (_that) {
case _ItemStatus() when $default != null:
return $default(_that.id,_that.name,_that.label,_that.isBuiltIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemStatus implements ItemStatus {
  const _ItemStatus({required this.id, required this.name, this.label, this.isBuiltIn = false});
  factory _ItemStatus.fromJson(Map<String, dynamic> json) => _$ItemStatusFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? label;
@override@JsonKey() final  bool isBuiltIn;

/// Create a copy of ItemStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemStatusCopyWith<_ItemStatus> get copyWith => __$ItemStatusCopyWithImpl<_ItemStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.label, label) || other.label == label)&&(identical(other.isBuiltIn, isBuiltIn) || other.isBuiltIn == isBuiltIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,label,isBuiltIn);
}

@override
String toString() {
    return 'ItemStatus(id: $id, name: $name, label: $label, isBuiltIn: $isBuiltIn)';
}


}

/// @nodoc
abstract mixin class _$ItemStatusCopyWith<$Res> implements $ItemStatusCopyWith<$Res> {
  factory _$ItemStatusCopyWith(_ItemStatus value, $Res Function(_ItemStatus) _then) = __$ItemStatusCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? label, bool isBuiltIn
});




}
/// @nodoc
class __$ItemStatusCopyWithImpl<$Res>
    implements _$ItemStatusCopyWith<$Res> {
  __$ItemStatusCopyWithImpl(this._self, this._then);

  final _ItemStatus _self;
  final $Res Function(_ItemStatus) _then;

/// Create a copy of ItemStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? label = freezed,Object? isBuiltIn = null,}) {
  return _then(_ItemStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,isBuiltIn: null == isBuiltIn ? _self.isBuiltIn : isBuiltIn // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LibraryStatsSummary {

 int? get totalItems; int? get totalAuthors; int? get totalGenres; int? get totalTags; double? get totalDurationSeconds; int? get totalSizeBytes; int? get numAudioTracks; int? get numAudioFiles; int? get inProgressCount; int? get finishedThisYearCount;
/// Create a copy of LibraryStatsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryStatsSummaryCopyWith<LibraryStatsSummary> get copyWith => _$LibraryStatsSummaryCopyWithImpl<LibraryStatsSummary>(this as LibraryStatsSummary, _$identity);

  /// Serializes this LibraryStatsSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryStatsSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryStatsSummary&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.totalAuthors, _this.totalAuthors) || other.totalAuthors == _this.totalAuthors)&&(identical(other.totalGenres, _this.totalGenres) || other.totalGenres == _this.totalGenres)&&(identical(other.totalTags, _this.totalTags) || other.totalTags == _this.totalTags)&&(identical(other.totalDurationSeconds, _this.totalDurationSeconds) || other.totalDurationSeconds == _this.totalDurationSeconds)&&(identical(other.totalSizeBytes, _this.totalSizeBytes) || other.totalSizeBytes == _this.totalSizeBytes)&&(identical(other.numAudioTracks, _this.numAudioTracks) || other.numAudioTracks == _this.numAudioTracks)&&(identical(other.numAudioFiles, _this.numAudioFiles) || other.numAudioFiles == _this.numAudioFiles)&&(identical(other.inProgressCount, _this.inProgressCount) || other.inProgressCount == _this.inProgressCount)&&(identical(other.finishedThisYearCount, _this.finishedThisYearCount) || other.finishedThisYearCount == _this.finishedThisYearCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryStatsSummary;
  return Object.hash(runtimeType,_this.totalItems,_this.totalAuthors,_this.totalGenres,_this.totalTags,_this.totalDurationSeconds,_this.totalSizeBytes,_this.numAudioTracks,_this.numAudioFiles,_this.inProgressCount,_this.finishedThisYearCount);
}

@override
String toString() {
  final _this = this as LibraryStatsSummary;
  return 'LibraryStatsSummary(totalItems: ${_this.totalItems}, totalAuthors: ${_this.totalAuthors}, totalGenres: ${_this.totalGenres}, totalTags: ${_this.totalTags}, totalDurationSeconds: ${_this.totalDurationSeconds}, totalSizeBytes: ${_this.totalSizeBytes}, numAudioTracks: ${_this.numAudioTracks}, numAudioFiles: ${_this.numAudioFiles}, inProgressCount: ${_this.inProgressCount}, finishedThisYearCount: ${_this.finishedThisYearCount})';
}


}

/// @nodoc
abstract mixin class $LibraryStatsSummaryCopyWith<$Res>  {
  factory $LibraryStatsSummaryCopyWith(LibraryStatsSummary value, $Res Function(LibraryStatsSummary) _then) = _$LibraryStatsSummaryCopyWithImpl;
@useResult
$Res call({
 int? totalItems, int? totalAuthors, int? totalGenres, int? totalTags, double? totalDurationSeconds, int? totalSizeBytes, int? numAudioTracks, int? numAudioFiles, int? inProgressCount, int? finishedThisYearCount
});




}
/// @nodoc
class _$LibraryStatsSummaryCopyWithImpl<$Res>
    implements $LibraryStatsSummaryCopyWith<$Res> {
  _$LibraryStatsSummaryCopyWithImpl(this._self, this._then);

  final LibraryStatsSummary _self;
  final $Res Function(LibraryStatsSummary) _then;

/// Create a copy of LibraryStatsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalItems = freezed,Object? totalAuthors = freezed,Object? totalGenres = freezed,Object? totalTags = freezed,Object? totalDurationSeconds = freezed,Object? totalSizeBytes = freezed,Object? numAudioTracks = freezed,Object? numAudioFiles = freezed,Object? inProgressCount = freezed,Object? finishedThisYearCount = freezed,}) {
  return _then(LibraryStatsSummary(
totalItems: freezed == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int?,totalAuthors: freezed == totalAuthors ? _self.totalAuthors : totalAuthors // ignore: cast_nullable_to_non_nullable
as int?,totalGenres: freezed == totalGenres ? _self.totalGenres : totalGenres // ignore: cast_nullable_to_non_nullable
as int?,totalTags: freezed == totalTags ? _self.totalTags : totalTags // ignore: cast_nullable_to_non_nullable
as int?,totalDurationSeconds: freezed == totalDurationSeconds ? _self.totalDurationSeconds : totalDurationSeconds // ignore: cast_nullable_to_non_nullable
as double?,totalSizeBytes: freezed == totalSizeBytes ? _self.totalSizeBytes : totalSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,numAudioTracks: freezed == numAudioTracks ? _self.numAudioTracks : numAudioTracks // ignore: cast_nullable_to_non_nullable
as int?,numAudioFiles: freezed == numAudioFiles ? _self.numAudioFiles : numAudioFiles // ignore: cast_nullable_to_non_nullable
as int?,inProgressCount: freezed == inProgressCount ? _self.inProgressCount : inProgressCount // ignore: cast_nullable_to_non_nullable
as int?,finishedThisYearCount: freezed == finishedThisYearCount ? _self.finishedThisYearCount : finishedThisYearCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryStatsSummary].
extension LibraryStatsSummaryPatterns on LibraryStatsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryStatsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryStatsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryStatsSummary value)  $default,){
final _that = this;
switch (_that) {
case _LibraryStatsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryStatsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryStatsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? totalItems,  int? totalAuthors,  int? totalGenres,  int? totalTags,  double? totalDurationSeconds,  int? totalSizeBytes,  int? numAudioTracks,  int? numAudioFiles,  int? inProgressCount,  int? finishedThisYearCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryStatsSummary() when $default != null:
return $default(_that.totalItems,_that.totalAuthors,_that.totalGenres,_that.totalTags,_that.totalDurationSeconds,_that.totalSizeBytes,_that.numAudioTracks,_that.numAudioFiles,_that.inProgressCount,_that.finishedThisYearCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? totalItems,  int? totalAuthors,  int? totalGenres,  int? totalTags,  double? totalDurationSeconds,  int? totalSizeBytes,  int? numAudioTracks,  int? numAudioFiles,  int? inProgressCount,  int? finishedThisYearCount)  $default,) {final _that = this;
switch (_that) {
case _LibraryStatsSummary():
return $default(_that.totalItems,_that.totalAuthors,_that.totalGenres,_that.totalTags,_that.totalDurationSeconds,_that.totalSizeBytes,_that.numAudioTracks,_that.numAudioFiles,_that.inProgressCount,_that.finishedThisYearCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? totalItems,  int? totalAuthors,  int? totalGenres,  int? totalTags,  double? totalDurationSeconds,  int? totalSizeBytes,  int? numAudioTracks,  int? numAudioFiles,  int? inProgressCount,  int? finishedThisYearCount)?  $default,) {final _that = this;
switch (_that) {
case _LibraryStatsSummary() when $default != null:
return $default(_that.totalItems,_that.totalAuthors,_that.totalGenres,_that.totalTags,_that.totalDurationSeconds,_that.totalSizeBytes,_that.numAudioTracks,_that.numAudioFiles,_that.inProgressCount,_that.finishedThisYearCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryStatsSummary implements LibraryStatsSummary {
  const _LibraryStatsSummary({this.totalItems, this.totalAuthors, this.totalGenres, this.totalTags, this.totalDurationSeconds, this.totalSizeBytes, this.numAudioTracks, this.numAudioFiles, this.inProgressCount, this.finishedThisYearCount});
  factory _LibraryStatsSummary.fromJson(Map<String, dynamic> json) => _$LibraryStatsSummaryFromJson(json);

@override final  int? totalItems;
@override final  int? totalAuthors;
@override final  int? totalGenres;
@override final  int? totalTags;
@override final  double? totalDurationSeconds;
@override final  int? totalSizeBytes;
@override final  int? numAudioTracks;
@override final  int? numAudioFiles;
@override final  int? inProgressCount;
@override final  int? finishedThisYearCount;

/// Create a copy of LibraryStatsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryStatsSummaryCopyWith<_LibraryStatsSummary> get copyWith => __$LibraryStatsSummaryCopyWithImpl<_LibraryStatsSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryStatsSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryStatsSummary&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalAuthors, totalAuthors) || other.totalAuthors == totalAuthors)&&(identical(other.totalGenres, totalGenres) || other.totalGenres == totalGenres)&&(identical(other.totalTags, totalTags) || other.totalTags == totalTags)&&(identical(other.totalDurationSeconds, totalDurationSeconds) || other.totalDurationSeconds == totalDurationSeconds)&&(identical(other.totalSizeBytes, totalSizeBytes) || other.totalSizeBytes == totalSizeBytes)&&(identical(other.numAudioTracks, numAudioTracks) || other.numAudioTracks == numAudioTracks)&&(identical(other.numAudioFiles, numAudioFiles) || other.numAudioFiles == numAudioFiles)&&(identical(other.inProgressCount, inProgressCount) || other.inProgressCount == inProgressCount)&&(identical(other.finishedThisYearCount, finishedThisYearCount) || other.finishedThisYearCount == finishedThisYearCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalItems,totalAuthors,totalGenres,totalTags,totalDurationSeconds,totalSizeBytes,numAudioTracks,numAudioFiles,inProgressCount,finishedThisYearCount);
}

@override
String toString() {
    return 'LibraryStatsSummary(totalItems: $totalItems, totalAuthors: $totalAuthors, totalGenres: $totalGenres, totalTags: $totalTags, totalDurationSeconds: $totalDurationSeconds, totalSizeBytes: $totalSizeBytes, numAudioTracks: $numAudioTracks, numAudioFiles: $numAudioFiles, inProgressCount: $inProgressCount, finishedThisYearCount: $finishedThisYearCount)';
}


}

/// @nodoc
abstract mixin class _$LibraryStatsSummaryCopyWith<$Res> implements $LibraryStatsSummaryCopyWith<$Res> {
  factory _$LibraryStatsSummaryCopyWith(_LibraryStatsSummary value, $Res Function(_LibraryStatsSummary) _then) = __$LibraryStatsSummaryCopyWithImpl;
@override @useResult
$Res call({
 int? totalItems, int? totalAuthors, int? totalGenres, int? totalTags, double? totalDurationSeconds, int? totalSizeBytes, int? numAudioTracks, int? numAudioFiles, int? inProgressCount, int? finishedThisYearCount
});




}
/// @nodoc
class __$LibraryStatsSummaryCopyWithImpl<$Res>
    implements _$LibraryStatsSummaryCopyWith<$Res> {
  __$LibraryStatsSummaryCopyWithImpl(this._self, this._then);

  final _LibraryStatsSummary _self;
  final $Res Function(_LibraryStatsSummary) _then;

/// Create a copy of LibraryStatsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalItems = freezed,Object? totalAuthors = freezed,Object? totalGenres = freezed,Object? totalTags = freezed,Object? totalDurationSeconds = freezed,Object? totalSizeBytes = freezed,Object? numAudioTracks = freezed,Object? numAudioFiles = freezed,Object? inProgressCount = freezed,Object? finishedThisYearCount = freezed,}) {
  return _then(_LibraryStatsSummary(
totalItems: freezed == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int?,totalAuthors: freezed == totalAuthors ? _self.totalAuthors : totalAuthors // ignore: cast_nullable_to_non_nullable
as int?,totalGenres: freezed == totalGenres ? _self.totalGenres : totalGenres // ignore: cast_nullable_to_non_nullable
as int?,totalTags: freezed == totalTags ? _self.totalTags : totalTags // ignore: cast_nullable_to_non_nullable
as int?,totalDurationSeconds: freezed == totalDurationSeconds ? _self.totalDurationSeconds : totalDurationSeconds // ignore: cast_nullable_to_non_nullable
as double?,totalSizeBytes: freezed == totalSizeBytes ? _self.totalSizeBytes : totalSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,numAudioTracks: freezed == numAudioTracks ? _self.numAudioTracks : numAudioTracks // ignore: cast_nullable_to_non_nullable
as int?,numAudioFiles: freezed == numAudioFiles ? _self.numAudioFiles : numAudioFiles // ignore: cast_nullable_to_non_nullable
as int?,inProgressCount: freezed == inProgressCount ? _self.inProgressCount : inProgressCount // ignore: cast_nullable_to_non_nullable
as int?,finishedThisYearCount: freezed == finishedThisYearCount ? _self.finishedThisYearCount : finishedThisYearCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$BatchTranscodeResult {

 int get enqueuedCount; int get skippedCount;
/// Create a copy of BatchTranscodeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchTranscodeResultCopyWith<BatchTranscodeResult> get copyWith => _$BatchTranscodeResultCopyWithImpl<BatchTranscodeResult>(this as BatchTranscodeResult, _$identity);

  /// Serializes this BatchTranscodeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BatchTranscodeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchTranscodeResult&&(identical(other.enqueuedCount, _this.enqueuedCount) || other.enqueuedCount == _this.enqueuedCount)&&(identical(other.skippedCount, _this.skippedCount) || other.skippedCount == _this.skippedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatchTranscodeResult;
  return Object.hash(runtimeType,_this.enqueuedCount,_this.skippedCount);
}

@override
String toString() {
  final _this = this as BatchTranscodeResult;
  return 'BatchTranscodeResult(enqueuedCount: ${_this.enqueuedCount}, skippedCount: ${_this.skippedCount})';
}


}

/// @nodoc
abstract mixin class $BatchTranscodeResultCopyWith<$Res>  {
  factory $BatchTranscodeResultCopyWith(BatchTranscodeResult value, $Res Function(BatchTranscodeResult) _then) = _$BatchTranscodeResultCopyWithImpl;
@useResult
$Res call({
 int enqueuedCount, int skippedCount
});




}
/// @nodoc
class _$BatchTranscodeResultCopyWithImpl<$Res>
    implements $BatchTranscodeResultCopyWith<$Res> {
  _$BatchTranscodeResultCopyWithImpl(this._self, this._then);

  final BatchTranscodeResult _self;
  final $Res Function(BatchTranscodeResult) _then;

/// Create a copy of BatchTranscodeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enqueuedCount = null,Object? skippedCount = null,}) {
  return _then(BatchTranscodeResult(
enqueuedCount: null == enqueuedCount ? _self.enqueuedCount : enqueuedCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchTranscodeResult].
extension BatchTranscodeResultPatterns on BatchTranscodeResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchTranscodeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchTranscodeResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchTranscodeResult value)  $default,){
final _that = this;
switch (_that) {
case _BatchTranscodeResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchTranscodeResult value)?  $default,){
final _that = this;
switch (_that) {
case _BatchTranscodeResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int enqueuedCount,  int skippedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchTranscodeResult() when $default != null:
return $default(_that.enqueuedCount,_that.skippedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int enqueuedCount,  int skippedCount)  $default,) {final _that = this;
switch (_that) {
case _BatchTranscodeResult():
return $default(_that.enqueuedCount,_that.skippedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int enqueuedCount,  int skippedCount)?  $default,) {final _that = this;
switch (_that) {
case _BatchTranscodeResult() when $default != null:
return $default(_that.enqueuedCount,_that.skippedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchTranscodeResult implements BatchTranscodeResult {
  const _BatchTranscodeResult({this.enqueuedCount = 0, this.skippedCount = 0});
  factory _BatchTranscodeResult.fromJson(Map<String, dynamic> json) => _$BatchTranscodeResultFromJson(json);

@override@JsonKey() final  int enqueuedCount;
@override@JsonKey() final  int skippedCount;

/// Create a copy of BatchTranscodeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchTranscodeResultCopyWith<_BatchTranscodeResult> get copyWith => __$BatchTranscodeResultCopyWithImpl<_BatchTranscodeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchTranscodeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchTranscodeResult&&(identical(other.enqueuedCount, enqueuedCount) || other.enqueuedCount == enqueuedCount)&&(identical(other.skippedCount, skippedCount) || other.skippedCount == skippedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enqueuedCount,skippedCount);
}

@override
String toString() {
    return 'BatchTranscodeResult(enqueuedCount: $enqueuedCount, skippedCount: $skippedCount)';
}


}

/// @nodoc
abstract mixin class _$BatchTranscodeResultCopyWith<$Res> implements $BatchTranscodeResultCopyWith<$Res> {
  factory _$BatchTranscodeResultCopyWith(_BatchTranscodeResult value, $Res Function(_BatchTranscodeResult) _then) = __$BatchTranscodeResultCopyWithImpl;
@override @useResult
$Res call({
 int enqueuedCount, int skippedCount
});




}
/// @nodoc
class __$BatchTranscodeResultCopyWithImpl<$Res>
    implements _$BatchTranscodeResultCopyWith<$Res> {
  __$BatchTranscodeResultCopyWithImpl(this._self, this._then);

  final _BatchTranscodeResult _self;
  final $Res Function(_BatchTranscodeResult) _then;

/// Create a copy of BatchTranscodeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enqueuedCount = null,Object? skippedCount = null,}) {
  return _then(_BatchTranscodeResult(
enqueuedCount: null == enqueuedCount ? _self.enqueuedCount : enqueuedCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

ShelfRuleNode _$ShelfRuleNodeFromJson(
  Map<String, dynamic> json
) {
        switch (json['nodeType']) {
                  case 'group':
          return ShelfRuleGroup.fromJson(
            json
          );
                case 'condition':
          return ShelfRuleCondition.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'nodeType',
  'ShelfRuleNode',
  'Invalid union type "${json['nodeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$ShelfRuleNode {



  /// Serializes this ShelfRuleNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShelfRuleNode);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShelfRuleNode()';
}


}

/// @nodoc
class $ShelfRuleNodeCopyWith<$Res>  {
$ShelfRuleNodeCopyWith(ShelfRuleNode _, $Res Function(ShelfRuleNode) __);
}


/// Adds pattern-matching-related methods to [ShelfRuleNode].
extension ShelfRuleNodePatterns on ShelfRuleNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ShelfRuleGroup value)?  group,TResult Function( ShelfRuleCondition value)?  condition,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ShelfRuleGroup() when group != null:
return group(_that);case ShelfRuleCondition() when condition != null:
return condition(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ShelfRuleGroup value)  group,required TResult Function( ShelfRuleCondition value)  condition,}){
final _that = this;
switch (_that) {
case ShelfRuleGroup():
return group(_that);case ShelfRuleCondition():
return condition(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ShelfRuleGroup value)?  group,TResult? Function( ShelfRuleCondition value)?  condition,}){
final _that = this;
switch (_that) {
case ShelfRuleGroup() when group != null:
return group(_that);case ShelfRuleCondition() when condition != null:
return condition(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ShelfRuleCombinator combinator,  List<ShelfRuleNode> children)?  group,TResult Function( RuleField field,  RuleOperator operator,  Object? value,  String? qualifier,  String? format)?  condition,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ShelfRuleGroup() when group != null:
return group(_that.combinator,_that.children);case ShelfRuleCondition() when condition != null:
return condition(_that.field,_that.operator,_that.value,_that.qualifier,_that.format);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ShelfRuleCombinator combinator,  List<ShelfRuleNode> children)  group,required TResult Function( RuleField field,  RuleOperator operator,  Object? value,  String? qualifier,  String? format)  condition,}) {final _that = this;
switch (_that) {
case ShelfRuleGroup():
return group(_that.combinator,_that.children);case ShelfRuleCondition():
return condition(_that.field,_that.operator,_that.value,_that.qualifier,_that.format);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ShelfRuleCombinator combinator,  List<ShelfRuleNode> children)?  group,TResult? Function( RuleField field,  RuleOperator operator,  Object? value,  String? qualifier,  String? format)?  condition,}) {final _that = this;
switch (_that) {
case ShelfRuleGroup() when group != null:
return group(_that.combinator,_that.children);case ShelfRuleCondition() when condition != null:
return condition(_that.field,_that.operator,_that.value,_that.qualifier,_that.format);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ShelfRuleGroup implements ShelfRuleNode {
  const ShelfRuleGroup({required this.combinator,  List<ShelfRuleNode> children = const <ShelfRuleNode>[],  String? $type}): _children = children,$type = $type ?? 'group';
  factory ShelfRuleGroup.fromJson(Map<String, dynamic> json) => _$ShelfRuleGroupFromJson(json);

 final  ShelfRuleCombinator combinator;
 final  List<ShelfRuleNode> _children;
@JsonKey() List<ShelfRuleNode> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


@JsonKey(name: 'nodeType')
final String $type;


/// Create a copy of ShelfRuleNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShelfRuleGroupCopyWith<ShelfRuleGroup> get copyWith => _$ShelfRuleGroupCopyWithImpl<ShelfRuleGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShelfRuleGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShelfRuleGroup&&(identical(other.combinator, combinator) || other.combinator == combinator)&&const DeepCollectionEquality().equals(other.children, _children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,combinator,const DeepCollectionEquality().hash(_children));
}

@override
String toString() {
    return 'ShelfRuleNode.group(combinator: $combinator, children: $children)';
}


}

/// @nodoc
abstract mixin class $ShelfRuleGroupCopyWith<$Res> implements $ShelfRuleNodeCopyWith<$Res> {
  factory $ShelfRuleGroupCopyWith(ShelfRuleGroup value, $Res Function(ShelfRuleGroup) _then) = _$ShelfRuleGroupCopyWithImpl;
@useResult
$Res call({
 ShelfRuleCombinator combinator, List<ShelfRuleNode> children
});




}
/// @nodoc
class _$ShelfRuleGroupCopyWithImpl<$Res>
    implements $ShelfRuleGroupCopyWith<$Res> {
  _$ShelfRuleGroupCopyWithImpl(this._self, this._then);

  final ShelfRuleGroup _self;
  final $Res Function(ShelfRuleGroup) _then;

/// Create a copy of ShelfRuleNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? combinator = null,Object? children = null,}) {
  return _then(ShelfRuleGroup(
combinator: null == combinator ? _self.combinator : combinator // ignore: cast_nullable_to_non_nullable
as ShelfRuleCombinator,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<ShelfRuleNode>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ShelfRuleCondition implements ShelfRuleNode {
  const ShelfRuleCondition({required this.field, required this.operator, this.value, this.qualifier, this.format,  String? $type}): $type = $type ?? 'condition';
  factory ShelfRuleCondition.fromJson(Map<String, dynamic> json) => _$ShelfRuleConditionFromJson(json);

 final  RuleField field;
 final  RuleOperator operator;
 final  Object? value;
 final  String? qualifier;
 final  String? format;

@JsonKey(name: 'nodeType')
final String $type;


/// Create a copy of ShelfRuleNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShelfRuleConditionCopyWith<ShelfRuleCondition> get copyWith => _$ShelfRuleConditionCopyWithImpl<ShelfRuleCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShelfRuleConditionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShelfRuleCondition&&(identical(other.field, field) || other.field == field)&&(identical(other.operator, operator) || other.operator == operator)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.qualifier, qualifier) || other.qualifier == qualifier)&&(identical(other.format, format) || other.format == format));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,field,operator,const DeepCollectionEquality().hash(value),qualifier,format);
}

@override
String toString() {
    return 'ShelfRuleNode.condition(field: $field, operator: $operator, value: $value, qualifier: $qualifier, format: $format)';
}


}

/// @nodoc
abstract mixin class $ShelfRuleConditionCopyWith<$Res> implements $ShelfRuleNodeCopyWith<$Res> {
  factory $ShelfRuleConditionCopyWith(ShelfRuleCondition value, $Res Function(ShelfRuleCondition) _then) = _$ShelfRuleConditionCopyWithImpl;
@useResult
$Res call({
 RuleField field, RuleOperator operator, Object? value, String? qualifier, String? format
});




}
/// @nodoc
class _$ShelfRuleConditionCopyWithImpl<$Res>
    implements $ShelfRuleConditionCopyWith<$Res> {
  _$ShelfRuleConditionCopyWithImpl(this._self, this._then);

  final ShelfRuleCondition _self;
  final $Res Function(ShelfRuleCondition) _then;

/// Create a copy of ShelfRuleNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,Object? operator = null,Object? value = freezed,Object? qualifier = freezed,Object? format = freezed,}) {
  return _then(ShelfRuleCondition(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as RuleField,operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as RuleOperator,value: freezed == value ? _self.value : value ,qualifier: freezed == qualifier ? _self.qualifier : qualifier // ignore: cast_nullable_to_non_nullable
as String?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DynamicShelf {

 String get id; String get name; String? get description; ShelfRuleNode? get filter; bool get editableRules; String? get orderBy; bool get descending; int? get limitCount; String? get icon; String? get color; List<String> get itemIds;
/// Create a copy of DynamicShelf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DynamicShelfCopyWith<DynamicShelf> get copyWith => _$DynamicShelfCopyWithImpl<DynamicShelf>(this as DynamicShelf, _$identity);

  /// Serializes this DynamicShelf to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DynamicShelf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DynamicShelf&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.editableRules, _this.editableRules) || other.editableRules == _this.editableRules)&&(identical(other.orderBy, _this.orderBy) || other.orderBy == _this.orderBy)&&(identical(other.descending, _this.descending) || other.descending == _this.descending)&&(identical(other.limitCount, _this.limitCount) || other.limitCount == _this.limitCount)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DynamicShelf;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.filter,_this.editableRules,_this.orderBy,_this.descending,_this.limitCount,_this.icon,_this.color,const DeepCollectionEquality().hash(_this.itemIds));
}

@override
String toString() {
  final _this = this as DynamicShelf;
  return 'DynamicShelf(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, filter: ${_this.filter}, editableRules: ${_this.editableRules}, orderBy: ${_this.orderBy}, descending: ${_this.descending}, limitCount: ${_this.limitCount}, icon: ${_this.icon}, color: ${_this.color}, itemIds: ${_this.itemIds})';
}


}

/// @nodoc
abstract mixin class $DynamicShelfCopyWith<$Res>  {
  factory $DynamicShelfCopyWith(DynamicShelf value, $Res Function(DynamicShelf) _then) = _$DynamicShelfCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, ShelfRuleNode? filter, bool editableRules, String? orderBy, bool descending, int? limitCount, String? icon, String? color, List<String> itemIds
});


$ShelfRuleNodeCopyWith<$Res>? get filter;

}
/// @nodoc
class _$DynamicShelfCopyWithImpl<$Res>
    implements $DynamicShelfCopyWith<$Res> {
  _$DynamicShelfCopyWithImpl(this._self, this._then);

  final DynamicShelf _self;
  final $Res Function(DynamicShelf) _then;

/// Create a copy of DynamicShelf
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? filter = freezed,Object? editableRules = null,Object? orderBy = freezed,Object? descending = null,Object? limitCount = freezed,Object? icon = freezed,Object? color = freezed,Object? itemIds = null,}) {
  return _then(DynamicShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ShelfRuleNode?,editableRules: null == editableRules ? _self.editableRules : editableRules // ignore: cast_nullable_to_non_nullable
as bool,orderBy: freezed == orderBy ? _self.orderBy : orderBy // ignore: cast_nullable_to_non_nullable
as String?,descending: null == descending ? _self.descending : descending // ignore: cast_nullable_to_non_nullable
as bool,limitCount: freezed == limitCount ? _self.limitCount : limitCount // ignore: cast_nullable_to_non_nullable
as int?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of DynamicShelf
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfRuleNodeCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $ShelfRuleNodeCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [DynamicShelf].
extension DynamicShelfPatterns on DynamicShelf {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DynamicShelf value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DynamicShelf() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DynamicShelf value)  $default,){
final _that = this;
switch (_that) {
case _DynamicShelf():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DynamicShelf value)?  $default,){
final _that = this;
switch (_that) {
case _DynamicShelf() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  ShelfRuleNode? filter,  bool editableRules,  String? orderBy,  bool descending,  int? limitCount,  String? icon,  String? color,  List<String> itemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DynamicShelf() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.filter,_that.editableRules,_that.orderBy,_that.descending,_that.limitCount,_that.icon,_that.color,_that.itemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  ShelfRuleNode? filter,  bool editableRules,  String? orderBy,  bool descending,  int? limitCount,  String? icon,  String? color,  List<String> itemIds)  $default,) {final _that = this;
switch (_that) {
case _DynamicShelf():
return $default(_that.id,_that.name,_that.description,_that.filter,_that.editableRules,_that.orderBy,_that.descending,_that.limitCount,_that.icon,_that.color,_that.itemIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  ShelfRuleNode? filter,  bool editableRules,  String? orderBy,  bool descending,  int? limitCount,  String? icon,  String? color,  List<String> itemIds)?  $default,) {final _that = this;
switch (_that) {
case _DynamicShelf() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.filter,_that.editableRules,_that.orderBy,_that.descending,_that.limitCount,_that.icon,_that.color,_that.itemIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DynamicShelf implements DynamicShelf {
  const _DynamicShelf({required this.id, required this.name, this.description, this.filter, this.editableRules = true, this.orderBy, this.descending = true, this.limitCount, this.icon, this.color,  List<String> itemIds = const <String>[]}): _itemIds = itemIds;
  factory _DynamicShelf.fromJson(Map<String, dynamic> json) => _$DynamicShelfFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  ShelfRuleNode? filter;
@override@JsonKey() final  bool editableRules;
@override final  String? orderBy;
@override@JsonKey() final  bool descending;
@override final  int? limitCount;
@override final  String? icon;
@override final  String? color;
 final  List<String> _itemIds;
@override@JsonKey() List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}


/// Create a copy of DynamicShelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DynamicShelfCopyWith<_DynamicShelf> get copyWith => __$DynamicShelfCopyWithImpl<_DynamicShelf>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DynamicShelfToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DynamicShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.editableRules, editableRules) || other.editableRules == editableRules)&&(identical(other.orderBy, orderBy) || other.orderBy == orderBy)&&(identical(other.descending, descending) || other.descending == descending)&&(identical(other.limitCount, limitCount) || other.limitCount == limitCount)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&const DeepCollectionEquality().equals(other.itemIds, _itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,filter,editableRules,orderBy,descending,limitCount,icon,color,const DeepCollectionEquality().hash(_itemIds));
}

@override
String toString() {
    return 'DynamicShelf(id: $id, name: $name, description: $description, filter: $filter, editableRules: $editableRules, orderBy: $orderBy, descending: $descending, limitCount: $limitCount, icon: $icon, color: $color, itemIds: $itemIds)';
}


}

/// @nodoc
abstract mixin class _$DynamicShelfCopyWith<$Res> implements $DynamicShelfCopyWith<$Res> {
  factory _$DynamicShelfCopyWith(_DynamicShelf value, $Res Function(_DynamicShelf) _then) = __$DynamicShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, ShelfRuleNode? filter, bool editableRules, String? orderBy, bool descending, int? limitCount, String? icon, String? color, List<String> itemIds
});


@override $ShelfRuleNodeCopyWith<$Res>? get filter;

}
/// @nodoc
class __$DynamicShelfCopyWithImpl<$Res>
    implements _$DynamicShelfCopyWith<$Res> {
  __$DynamicShelfCopyWithImpl(this._self, this._then);

  final _DynamicShelf _self;
  final $Res Function(_DynamicShelf) _then;

/// Create a copy of DynamicShelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? filter = freezed,Object? editableRules = null,Object? orderBy = freezed,Object? descending = null,Object? limitCount = freezed,Object? icon = freezed,Object? color = freezed,Object? itemIds = null,}) {
  return _then(_DynamicShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ShelfRuleNode?,editableRules: null == editableRules ? _self.editableRules : editableRules // ignore: cast_nullable_to_non_nullable
as bool,orderBy: freezed == orderBy ? _self.orderBy : orderBy // ignore: cast_nullable_to_non_nullable
as String?,descending: null == descending ? _self.descending : descending // ignore: cast_nullable_to_non_nullable
as bool,limitCount: freezed == limitCount ? _self.limitCount : limitCount // ignore: cast_nullable_to_non_nullable
as int?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of DynamicShelf
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfRuleNodeCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $ShelfRuleNodeCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// @nodoc
mixin _$MergeItemsRequest {

 List<String> get sourceItemIds; String get title; String? get subtitle; String? get language; String? get description; String? get publicationDate;
/// Create a copy of MergeItemsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MergeItemsRequestCopyWith<MergeItemsRequest> get copyWith => _$MergeItemsRequestCopyWithImpl<MergeItemsRequest>(this as MergeItemsRequest, _$identity);

  /// Serializes this MergeItemsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MergeItemsRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MergeItemsRequest&&const DeepCollectionEquality().equals(other.sourceItemIds, _this.sourceItemIds)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.publicationDate, _this.publicationDate) || other.publicationDate == _this.publicationDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MergeItemsRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sourceItemIds),_this.title,_this.subtitle,_this.language,_this.description,_this.publicationDate);
}

@override
String toString() {
  final _this = this as MergeItemsRequest;
  return 'MergeItemsRequest(sourceItemIds: ${_this.sourceItemIds}, title: ${_this.title}, subtitle: ${_this.subtitle}, language: ${_this.language}, description: ${_this.description}, publicationDate: ${_this.publicationDate})';
}


}

/// @nodoc
abstract mixin class $MergeItemsRequestCopyWith<$Res>  {
  factory $MergeItemsRequestCopyWith(MergeItemsRequest value, $Res Function(MergeItemsRequest) _then) = _$MergeItemsRequestCopyWithImpl;
@useResult
$Res call({
 List<String> sourceItemIds, String title, String? subtitle, String? language, String? description, String? publicationDate
});




}
/// @nodoc
class _$MergeItemsRequestCopyWithImpl<$Res>
    implements $MergeItemsRequestCopyWith<$Res> {
  _$MergeItemsRequestCopyWithImpl(this._self, this._then);

  final MergeItemsRequest _self;
  final $Res Function(MergeItemsRequest) _then;

/// Create a copy of MergeItemsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceItemIds = null,Object? title = null,Object? subtitle = freezed,Object? language = freezed,Object? description = freezed,Object? publicationDate = freezed,}) {
  return _then(MergeItemsRequest(
sourceItemIds: null == sourceItemIds ? _self.sourceItemIds : sourceItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MergeItemsRequest].
extension MergeItemsRequestPatterns on MergeItemsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MergeItemsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MergeItemsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MergeItemsRequest value)  $default,){
final _that = this;
switch (_that) {
case _MergeItemsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MergeItemsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MergeItemsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> sourceItemIds,  String title,  String? subtitle,  String? language,  String? description,  String? publicationDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MergeItemsRequest() when $default != null:
return $default(_that.sourceItemIds,_that.title,_that.subtitle,_that.language,_that.description,_that.publicationDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> sourceItemIds,  String title,  String? subtitle,  String? language,  String? description,  String? publicationDate)  $default,) {final _that = this;
switch (_that) {
case _MergeItemsRequest():
return $default(_that.sourceItemIds,_that.title,_that.subtitle,_that.language,_that.description,_that.publicationDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> sourceItemIds,  String title,  String? subtitle,  String? language,  String? description,  String? publicationDate)?  $default,) {final _that = this;
switch (_that) {
case _MergeItemsRequest() when $default != null:
return $default(_that.sourceItemIds,_that.title,_that.subtitle,_that.language,_that.description,_that.publicationDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MergeItemsRequest implements MergeItemsRequest {
  const _MergeItemsRequest({required  List<String> sourceItemIds, required this.title, this.subtitle, this.language, this.description, this.publicationDate}): _sourceItemIds = sourceItemIds;
  factory _MergeItemsRequest.fromJson(Map<String, dynamic> json) => _$MergeItemsRequestFromJson(json);

 final  List<String> _sourceItemIds;
@override List<String> get sourceItemIds {
  if (_sourceItemIds is EqualUnmodifiableListView) return _sourceItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sourceItemIds);
}

@override final  String title;
@override final  String? subtitle;
@override final  String? language;
@override final  String? description;
@override final  String? publicationDate;

/// Create a copy of MergeItemsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MergeItemsRequestCopyWith<_MergeItemsRequest> get copyWith => __$MergeItemsRequestCopyWithImpl<_MergeItemsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MergeItemsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MergeItemsRequest&&const DeepCollectionEquality().equals(other.sourceItemIds, _sourceItemIds)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.language, language) || other.language == language)&&(identical(other.description, description) || other.description == description)&&(identical(other.publicationDate, publicationDate) || other.publicationDate == publicationDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sourceItemIds),title,subtitle,language,description,publicationDate);
}

@override
String toString() {
    return 'MergeItemsRequest(sourceItemIds: $sourceItemIds, title: $title, subtitle: $subtitle, language: $language, description: $description, publicationDate: $publicationDate)';
}


}

/// @nodoc
abstract mixin class _$MergeItemsRequestCopyWith<$Res> implements $MergeItemsRequestCopyWith<$Res> {
  factory _$MergeItemsRequestCopyWith(_MergeItemsRequest value, $Res Function(_MergeItemsRequest) _then) = __$MergeItemsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> sourceItemIds, String title, String? subtitle, String? language, String? description, String? publicationDate
});




}
/// @nodoc
class __$MergeItemsRequestCopyWithImpl<$Res>
    implements _$MergeItemsRequestCopyWith<$Res> {
  __$MergeItemsRequestCopyWithImpl(this._self, this._then);

  final _MergeItemsRequest _self;
  final $Res Function(_MergeItemsRequest) _then;

/// Create a copy of MergeItemsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceItemIds = null,Object? title = null,Object? subtitle = freezed,Object? language = freezed,Object? description = freezed,Object? publicationDate = freezed,}) {
  return _then(_MergeItemsRequest(
sourceItemIds: null == sourceItemIds ? _self._sourceItemIds : sourceItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
