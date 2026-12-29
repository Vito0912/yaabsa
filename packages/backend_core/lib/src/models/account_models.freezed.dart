// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerProbeResult {

 String get backendType; String get displayName; String get baseUrl; String? get serverVersion; String? get serverName; bool get isInitialized; bool get isVersionSupported; String? get minimumSupportedVersion; BackendCapabilities get capabilities; Map<String, Object?> get extras;
/// Create a copy of ServerProbeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerProbeResultCopyWith<ServerProbeResult> get copyWith => _$ServerProbeResultCopyWithImpl<ServerProbeResult>(this as ServerProbeResult, _$identity);

  /// Serializes this ServerProbeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerProbeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerProbeResult&&(identical(other.backendType, _this.backendType) || other.backendType == _this.backendType)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.serverVersion, _this.serverVersion) || other.serverVersion == _this.serverVersion)&&(identical(other.serverName, _this.serverName) || other.serverName == _this.serverName)&&(identical(other.isInitialized, _this.isInitialized) || other.isInitialized == _this.isInitialized)&&(identical(other.isVersionSupported, _this.isVersionSupported) || other.isVersionSupported == _this.isVersionSupported)&&(identical(other.minimumSupportedVersion, _this.minimumSupportedVersion) || other.minimumSupportedVersion == _this.minimumSupportedVersion)&&(identical(other.capabilities, _this.capabilities) || other.capabilities == _this.capabilities)&&const DeepCollectionEquality().equals(other.extras, _this.extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerProbeResult;
  return Object.hash(runtimeType,_this.backendType,_this.displayName,_this.baseUrl,_this.serverVersion,_this.serverName,_this.isInitialized,_this.isVersionSupported,_this.minimumSupportedVersion,_this.capabilities,const DeepCollectionEquality().hash(_this.extras));
}

@override
String toString() {
  final _this = this as ServerProbeResult;
  return 'ServerProbeResult(backendType: ${_this.backendType}, displayName: ${_this.displayName}, baseUrl: ${_this.baseUrl}, serverVersion: ${_this.serverVersion}, serverName: ${_this.serverName}, isInitialized: ${_this.isInitialized}, isVersionSupported: ${_this.isVersionSupported}, minimumSupportedVersion: ${_this.minimumSupportedVersion}, capabilities: ${_this.capabilities}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $ServerProbeResultCopyWith<$Res>  {
  factory $ServerProbeResultCopyWith(ServerProbeResult value, $Res Function(ServerProbeResult) _then) = _$ServerProbeResultCopyWithImpl;
@useResult
$Res call({
 String backendType, String displayName, String baseUrl, String? serverVersion, String? serverName, bool isInitialized, bool isVersionSupported, String? minimumSupportedVersion, BackendCapabilities capabilities, Map<String, Object?> extras
});


$BackendCapabilitiesCopyWith<$Res> get capabilities;

}
/// @nodoc
class _$ServerProbeResultCopyWithImpl<$Res>
    implements $ServerProbeResultCopyWith<$Res> {
  _$ServerProbeResultCopyWithImpl(this._self, this._then);

  final ServerProbeResult _self;
  final $Res Function(ServerProbeResult) _then;

/// Create a copy of ServerProbeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backendType = null,Object? displayName = null,Object? baseUrl = null,Object? serverVersion = freezed,Object? serverName = freezed,Object? isInitialized = null,Object? isVersionSupported = null,Object? minimumSupportedVersion = freezed,Object? capabilities = null,Object? extras = null,}) {
  return _then(ServerProbeResult(
backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,isInitialized: null == isInitialized ? _self.isInitialized : isInitialized // ignore: cast_nullable_to_non_nullable
as bool,isVersionSupported: null == isVersionSupported ? _self.isVersionSupported : isVersionSupported // ignore: cast_nullable_to_non_nullable
as bool,minimumSupportedVersion: freezed == minimumSupportedVersion ? _self.minimumSupportedVersion : minimumSupportedVersion // ignore: cast_nullable_to_non_nullable
as String?,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as BackendCapabilities,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}
/// Create a copy of ServerProbeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackendCapabilitiesCopyWith<$Res> get capabilities {
  
  return $BackendCapabilitiesCopyWith<$Res>(_self.capabilities, (value) {
    return _then(_self.copyWith(capabilities: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServerProbeResult].
extension ServerProbeResultPatterns on ServerProbeResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerProbeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerProbeResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerProbeResult value)  $default,){
final _that = this;
switch (_that) {
case _ServerProbeResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerProbeResult value)?  $default,){
final _that = this;
switch (_that) {
case _ServerProbeResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String backendType,  String displayName,  String baseUrl,  String? serverVersion,  String? serverName,  bool isInitialized,  bool isVersionSupported,  String? minimumSupportedVersion,  BackendCapabilities capabilities,  Map<String, Object?> extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerProbeResult() when $default != null:
return $default(_that.backendType,_that.displayName,_that.baseUrl,_that.serverVersion,_that.serverName,_that.isInitialized,_that.isVersionSupported,_that.minimumSupportedVersion,_that.capabilities,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String backendType,  String displayName,  String baseUrl,  String? serverVersion,  String? serverName,  bool isInitialized,  bool isVersionSupported,  String? minimumSupportedVersion,  BackendCapabilities capabilities,  Map<String, Object?> extras)  $default,) {final _that = this;
switch (_that) {
case _ServerProbeResult():
return $default(_that.backendType,_that.displayName,_that.baseUrl,_that.serverVersion,_that.serverName,_that.isInitialized,_that.isVersionSupported,_that.minimumSupportedVersion,_that.capabilities,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String backendType,  String displayName,  String baseUrl,  String? serverVersion,  String? serverName,  bool isInitialized,  bool isVersionSupported,  String? minimumSupportedVersion,  BackendCapabilities capabilities,  Map<String, Object?> extras)?  $default,) {final _that = this;
switch (_that) {
case _ServerProbeResult() when $default != null:
return $default(_that.backendType,_that.displayName,_that.baseUrl,_that.serverVersion,_that.serverName,_that.isInitialized,_that.isVersionSupported,_that.minimumSupportedVersion,_that.capabilities,_that.extras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerProbeResult extends ServerProbeResult {
  const _ServerProbeResult({required this.backendType, required this.displayName, required this.baseUrl, this.serverVersion, this.serverName, this.isInitialized = true, this.isVersionSupported = true, this.minimumSupportedVersion, this.capabilities = const BackendCapabilities(),  Map<String, Object?> extras = const <String, Object?>{}}): _extras = extras,super._();
  factory _ServerProbeResult.fromJson(Map<String, dynamic> json) => _$ServerProbeResultFromJson(json);

@override final  String backendType;
@override final  String displayName;
@override final  String baseUrl;
@override final  String? serverVersion;
@override final  String? serverName;
@override@JsonKey() final  bool isInitialized;
@override@JsonKey() final  bool isVersionSupported;
@override final  String? minimumSupportedVersion;
@override@JsonKey() final  BackendCapabilities capabilities;
 final  Map<String, Object?> _extras;
@override@JsonKey() Map<String, Object?> get extras {
  if (_extras is EqualUnmodifiableMapView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extras);
}


/// Create a copy of ServerProbeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerProbeResultCopyWith<_ServerProbeResult> get copyWith => __$ServerProbeResultCopyWithImpl<_ServerProbeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerProbeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerProbeResult&&(identical(other.backendType, backendType) || other.backendType == backendType)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.serverVersion, serverVersion) || other.serverVersion == serverVersion)&&(identical(other.serverName, serverName) || other.serverName == serverName)&&(identical(other.isInitialized, isInitialized) || other.isInitialized == isInitialized)&&(identical(other.isVersionSupported, isVersionSupported) || other.isVersionSupported == isVersionSupported)&&(identical(other.minimumSupportedVersion, minimumSupportedVersion) || other.minimumSupportedVersion == minimumSupportedVersion)&&(identical(other.capabilities, capabilities) || other.capabilities == capabilities)&&const DeepCollectionEquality().equals(other.extras, _extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,backendType,displayName,baseUrl,serverVersion,serverName,isInitialized,isVersionSupported,minimumSupportedVersion,capabilities,const DeepCollectionEquality().hash(_extras));
}

@override
String toString() {
    return 'ServerProbeResult(backendType: $backendType, displayName: $displayName, baseUrl: $baseUrl, serverVersion: $serverVersion, serverName: $serverName, isInitialized: $isInitialized, isVersionSupported: $isVersionSupported, minimumSupportedVersion: $minimumSupportedVersion, capabilities: $capabilities, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$ServerProbeResultCopyWith<$Res> implements $ServerProbeResultCopyWith<$Res> {
  factory _$ServerProbeResultCopyWith(_ServerProbeResult value, $Res Function(_ServerProbeResult) _then) = __$ServerProbeResultCopyWithImpl;
@override @useResult
$Res call({
 String backendType, String displayName, String baseUrl, String? serverVersion, String? serverName, bool isInitialized, bool isVersionSupported, String? minimumSupportedVersion, BackendCapabilities capabilities, Map<String, Object?> extras
});


@override $BackendCapabilitiesCopyWith<$Res> get capabilities;

}
/// @nodoc
class __$ServerProbeResultCopyWithImpl<$Res>
    implements _$ServerProbeResultCopyWith<$Res> {
  __$ServerProbeResultCopyWithImpl(this._self, this._then);

  final _ServerProbeResult _self;
  final $Res Function(_ServerProbeResult) _then;

/// Create a copy of ServerProbeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backendType = null,Object? displayName = null,Object? baseUrl = null,Object? serverVersion = freezed,Object? serverName = freezed,Object? isInitialized = null,Object? isVersionSupported = null,Object? minimumSupportedVersion = freezed,Object? capabilities = null,Object? extras = null,}) {
  return _then(_ServerProbeResult(
backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,isInitialized: null == isInitialized ? _self.isInitialized : isInitialized // ignore: cast_nullable_to_non_nullable
as bool,isVersionSupported: null == isVersionSupported ? _self.isVersionSupported : isVersionSupported // ignore: cast_nullable_to_non_nullable
as bool,minimumSupportedVersion: freezed == minimumSupportedVersion ? _self.minimumSupportedVersion : minimumSupportedVersion // ignore: cast_nullable_to_non_nullable
as String?,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as BackendCapabilities,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

/// Create a copy of ServerProbeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackendCapabilitiesCopyWith<$Res> get capabilities {
  
  return $BackendCapabilitiesCopyWith<$Res>(_self.capabilities, (value) {
    return _then(_self.copyWith(capabilities: value));
  });
}
}


/// @nodoc
mixin _$AccountPermissions {

 bool get isAdmin; bool get canDownload; bool get canUpdate; bool get canDelete; bool get canUpload; bool get canAccessAllLibraries; bool get canAccessExplicitContent; List<String> get accessibleLibraryIds;
/// Create a copy of AccountPermissions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountPermissionsCopyWith<AccountPermissions> get copyWith => _$AccountPermissionsCopyWithImpl<AccountPermissions>(this as AccountPermissions, _$identity);

  /// Serializes this AccountPermissions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountPermissions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountPermissions&&(identical(other.isAdmin, _this.isAdmin) || other.isAdmin == _this.isAdmin)&&(identical(other.canDownload, _this.canDownload) || other.canDownload == _this.canDownload)&&(identical(other.canUpdate, _this.canUpdate) || other.canUpdate == _this.canUpdate)&&(identical(other.canDelete, _this.canDelete) || other.canDelete == _this.canDelete)&&(identical(other.canUpload, _this.canUpload) || other.canUpload == _this.canUpload)&&(identical(other.canAccessAllLibraries, _this.canAccessAllLibraries) || other.canAccessAllLibraries == _this.canAccessAllLibraries)&&(identical(other.canAccessExplicitContent, _this.canAccessExplicitContent) || other.canAccessExplicitContent == _this.canAccessExplicitContent)&&const DeepCollectionEquality().equals(other.accessibleLibraryIds, _this.accessibleLibraryIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountPermissions;
  return Object.hash(runtimeType,_this.isAdmin,_this.canDownload,_this.canUpdate,_this.canDelete,_this.canUpload,_this.canAccessAllLibraries,_this.canAccessExplicitContent,const DeepCollectionEquality().hash(_this.accessibleLibraryIds));
}

@override
String toString() {
  final _this = this as AccountPermissions;
  return 'AccountPermissions(isAdmin: ${_this.isAdmin}, canDownload: ${_this.canDownload}, canUpdate: ${_this.canUpdate}, canDelete: ${_this.canDelete}, canUpload: ${_this.canUpload}, canAccessAllLibraries: ${_this.canAccessAllLibraries}, canAccessExplicitContent: ${_this.canAccessExplicitContent}, accessibleLibraryIds: ${_this.accessibleLibraryIds})';
}


}

/// @nodoc
abstract mixin class $AccountPermissionsCopyWith<$Res>  {
  factory $AccountPermissionsCopyWith(AccountPermissions value, $Res Function(AccountPermissions) _then) = _$AccountPermissionsCopyWithImpl;
@useResult
$Res call({
 bool isAdmin, bool canDownload, bool canUpdate, bool canDelete, bool canUpload, bool canAccessAllLibraries, bool canAccessExplicitContent, List<String> accessibleLibraryIds
});




}
/// @nodoc
class _$AccountPermissionsCopyWithImpl<$Res>
    implements $AccountPermissionsCopyWith<$Res> {
  _$AccountPermissionsCopyWithImpl(this._self, this._then);

  final AccountPermissions _self;
  final $Res Function(AccountPermissions) _then;

/// Create a copy of AccountPermissions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isAdmin = null,Object? canDownload = null,Object? canUpdate = null,Object? canDelete = null,Object? canUpload = null,Object? canAccessAllLibraries = null,Object? canAccessExplicitContent = null,Object? accessibleLibraryIds = null,}) {
  return _then(AccountPermissions(
isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,canDownload: null == canDownload ? _self.canDownload : canDownload // ignore: cast_nullable_to_non_nullable
as bool,canUpdate: null == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool,canDelete: null == canDelete ? _self.canDelete : canDelete // ignore: cast_nullable_to_non_nullable
as bool,canUpload: null == canUpload ? _self.canUpload : canUpload // ignore: cast_nullable_to_non_nullable
as bool,canAccessAllLibraries: null == canAccessAllLibraries ? _self.canAccessAllLibraries : canAccessAllLibraries // ignore: cast_nullable_to_non_nullable
as bool,canAccessExplicitContent: null == canAccessExplicitContent ? _self.canAccessExplicitContent : canAccessExplicitContent // ignore: cast_nullable_to_non_nullable
as bool,accessibleLibraryIds: null == accessibleLibraryIds ? _self.accessibleLibraryIds : accessibleLibraryIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountPermissions].
extension AccountPermissionsPatterns on AccountPermissions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountPermissions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountPermissions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountPermissions value)  $default,){
final _that = this;
switch (_that) {
case _AccountPermissions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountPermissions value)?  $default,){
final _that = this;
switch (_that) {
case _AccountPermissions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isAdmin,  bool canDownload,  bool canUpdate,  bool canDelete,  bool canUpload,  bool canAccessAllLibraries,  bool canAccessExplicitContent,  List<String> accessibleLibraryIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountPermissions() when $default != null:
return $default(_that.isAdmin,_that.canDownload,_that.canUpdate,_that.canDelete,_that.canUpload,_that.canAccessAllLibraries,_that.canAccessExplicitContent,_that.accessibleLibraryIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isAdmin,  bool canDownload,  bool canUpdate,  bool canDelete,  bool canUpload,  bool canAccessAllLibraries,  bool canAccessExplicitContent,  List<String> accessibleLibraryIds)  $default,) {final _that = this;
switch (_that) {
case _AccountPermissions():
return $default(_that.isAdmin,_that.canDownload,_that.canUpdate,_that.canDelete,_that.canUpload,_that.canAccessAllLibraries,_that.canAccessExplicitContent,_that.accessibleLibraryIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isAdmin,  bool canDownload,  bool canUpdate,  bool canDelete,  bool canUpload,  bool canAccessAllLibraries,  bool canAccessExplicitContent,  List<String> accessibleLibraryIds)?  $default,) {final _that = this;
switch (_that) {
case _AccountPermissions() when $default != null:
return $default(_that.isAdmin,_that.canDownload,_that.canUpdate,_that.canDelete,_that.canUpload,_that.canAccessAllLibraries,_that.canAccessExplicitContent,_that.accessibleLibraryIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountPermissions implements AccountPermissions {
  const _AccountPermissions({this.isAdmin = false, this.canDownload = false, this.canUpdate = false, this.canDelete = false, this.canUpload = false, this.canAccessAllLibraries = true, this.canAccessExplicitContent = false,  List<String> accessibleLibraryIds = const <String>[]}): _accessibleLibraryIds = accessibleLibraryIds;
  factory _AccountPermissions.fromJson(Map<String, dynamic> json) => _$AccountPermissionsFromJson(json);

@override@JsonKey() final  bool isAdmin;
@override@JsonKey() final  bool canDownload;
@override@JsonKey() final  bool canUpdate;
@override@JsonKey() final  bool canDelete;
@override@JsonKey() final  bool canUpload;
@override@JsonKey() final  bool canAccessAllLibraries;
@override@JsonKey() final  bool canAccessExplicitContent;
 final  List<String> _accessibleLibraryIds;
@override@JsonKey() List<String> get accessibleLibraryIds {
  if (_accessibleLibraryIds is EqualUnmodifiableListView) return _accessibleLibraryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accessibleLibraryIds);
}


/// Create a copy of AccountPermissions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountPermissionsCopyWith<_AccountPermissions> get copyWith => __$AccountPermissionsCopyWithImpl<_AccountPermissions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountPermissionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountPermissions&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin)&&(identical(other.canDownload, canDownload) || other.canDownload == canDownload)&&(identical(other.canUpdate, canUpdate) || other.canUpdate == canUpdate)&&(identical(other.canDelete, canDelete) || other.canDelete == canDelete)&&(identical(other.canUpload, canUpload) || other.canUpload == canUpload)&&(identical(other.canAccessAllLibraries, canAccessAllLibraries) || other.canAccessAllLibraries == canAccessAllLibraries)&&(identical(other.canAccessExplicitContent, canAccessExplicitContent) || other.canAccessExplicitContent == canAccessExplicitContent)&&const DeepCollectionEquality().equals(other.accessibleLibraryIds, _accessibleLibraryIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isAdmin,canDownload,canUpdate,canDelete,canUpload,canAccessAllLibraries,canAccessExplicitContent,const DeepCollectionEquality().hash(_accessibleLibraryIds));
}

@override
String toString() {
    return 'AccountPermissions(isAdmin: $isAdmin, canDownload: $canDownload, canUpdate: $canUpdate, canDelete: $canDelete, canUpload: $canUpload, canAccessAllLibraries: $canAccessAllLibraries, canAccessExplicitContent: $canAccessExplicitContent, accessibleLibraryIds: $accessibleLibraryIds)';
}


}

/// @nodoc
abstract mixin class _$AccountPermissionsCopyWith<$Res> implements $AccountPermissionsCopyWith<$Res> {
  factory _$AccountPermissionsCopyWith(_AccountPermissions value, $Res Function(_AccountPermissions) _then) = __$AccountPermissionsCopyWithImpl;
@override @useResult
$Res call({
 bool isAdmin, bool canDownload, bool canUpdate, bool canDelete, bool canUpload, bool canAccessAllLibraries, bool canAccessExplicitContent, List<String> accessibleLibraryIds
});




}
/// @nodoc
class __$AccountPermissionsCopyWithImpl<$Res>
    implements _$AccountPermissionsCopyWith<$Res> {
  __$AccountPermissionsCopyWithImpl(this._self, this._then);

  final _AccountPermissions _self;
  final $Res Function(_AccountPermissions) _then;

/// Create a copy of AccountPermissions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isAdmin = null,Object? canDownload = null,Object? canUpdate = null,Object? canDelete = null,Object? canUpload = null,Object? canAccessAllLibraries = null,Object? canAccessExplicitContent = null,Object? accessibleLibraryIds = null,}) {
  return _then(_AccountPermissions(
isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,canDownload: null == canDownload ? _self.canDownload : canDownload // ignore: cast_nullable_to_non_nullable
as bool,canUpdate: null == canUpdate ? _self.canUpdate : canUpdate // ignore: cast_nullable_to_non_nullable
as bool,canDelete: null == canDelete ? _self.canDelete : canDelete // ignore: cast_nullable_to_non_nullable
as bool,canUpload: null == canUpload ? _self.canUpload : canUpload // ignore: cast_nullable_to_non_nullable
as bool,canAccessAllLibraries: null == canAccessAllLibraries ? _self.canAccessAllLibraries : canAccessAllLibraries // ignore: cast_nullable_to_non_nullable
as bool,canAccessExplicitContent: null == canAccessExplicitContent ? _self.canAccessExplicitContent : canAccessExplicitContent // ignore: cast_nullable_to_non_nullable
as bool,accessibleLibraryIds: null == accessibleLibraryIds ? _self._accessibleLibraryIds : accessibleLibraryIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BackendAccountProfile {

 String get remoteUserId; String get backendType; String get username; String? get email; String? get role; bool get isActive; AccountPermissions get permissions;
/// Create a copy of BackendAccountProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackendAccountProfileCopyWith<BackendAccountProfile> get copyWith => _$BackendAccountProfileCopyWithImpl<BackendAccountProfile>(this as BackendAccountProfile, _$identity);

  /// Serializes this BackendAccountProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackendAccountProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackendAccountProfile&&(identical(other.remoteUserId, _this.remoteUserId) || other.remoteUserId == _this.remoteUserId)&&(identical(other.backendType, _this.backendType) || other.backendType == _this.backendType)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.permissions, _this.permissions) || other.permissions == _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackendAccountProfile;
  return Object.hash(runtimeType,_this.remoteUserId,_this.backendType,_this.username,_this.email,_this.role,_this.isActive,_this.permissions);
}

@override
String toString() {
  final _this = this as BackendAccountProfile;
  return 'BackendAccountProfile(remoteUserId: ${_this.remoteUserId}, backendType: ${_this.backendType}, username: ${_this.username}, email: ${_this.email}, role: ${_this.role}, isActive: ${_this.isActive}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $BackendAccountProfileCopyWith<$Res>  {
  factory $BackendAccountProfileCopyWith(BackendAccountProfile value, $Res Function(BackendAccountProfile) _then) = _$BackendAccountProfileCopyWithImpl;
@useResult
$Res call({
 String remoteUserId, String backendType, String username, String? email, String? role, bool isActive, AccountPermissions permissions
});


$AccountPermissionsCopyWith<$Res> get permissions;

}
/// @nodoc
class _$BackendAccountProfileCopyWithImpl<$Res>
    implements $BackendAccountProfileCopyWith<$Res> {
  _$BackendAccountProfileCopyWithImpl(this._self, this._then);

  final BackendAccountProfile _self;
  final $Res Function(BackendAccountProfile) _then;

/// Create a copy of BackendAccountProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? remoteUserId = null,Object? backendType = null,Object? username = null,Object? email = freezed,Object? role = freezed,Object? isActive = null,Object? permissions = null,}) {
  return _then(BackendAccountProfile(
remoteUserId: null == remoteUserId ? _self.remoteUserId : remoteUserId // ignore: cast_nullable_to_non_nullable
as String,backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as AccountPermissions,
  ));
}
/// Create a copy of BackendAccountProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountPermissionsCopyWith<$Res> get permissions {
  
  return $AccountPermissionsCopyWith<$Res>(_self.permissions, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackendAccountProfile].
extension BackendAccountProfilePatterns on BackendAccountProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackendAccountProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackendAccountProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackendAccountProfile value)  $default,){
final _that = this;
switch (_that) {
case _BackendAccountProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackendAccountProfile value)?  $default,){
final _that = this;
switch (_that) {
case _BackendAccountProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String remoteUserId,  String backendType,  String username,  String? email,  String? role,  bool isActive,  AccountPermissions permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackendAccountProfile() when $default != null:
return $default(_that.remoteUserId,_that.backendType,_that.username,_that.email,_that.role,_that.isActive,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String remoteUserId,  String backendType,  String username,  String? email,  String? role,  bool isActive,  AccountPermissions permissions)  $default,) {final _that = this;
switch (_that) {
case _BackendAccountProfile():
return $default(_that.remoteUserId,_that.backendType,_that.username,_that.email,_that.role,_that.isActive,_that.permissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String remoteUserId,  String backendType,  String username,  String? email,  String? role,  bool isActive,  AccountPermissions permissions)?  $default,) {final _that = this;
switch (_that) {
case _BackendAccountProfile() when $default != null:
return $default(_that.remoteUserId,_that.backendType,_that.username,_that.email,_that.role,_that.isActive,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackendAccountProfile extends BackendAccountProfile {
  const _BackendAccountProfile({required this.remoteUserId, required this.backendType, required this.username, this.email, this.role, this.isActive = true, this.permissions = const AccountPermissions()}): super._();
  factory _BackendAccountProfile.fromJson(Map<String, dynamic> json) => _$BackendAccountProfileFromJson(json);

@override final  String remoteUserId;
@override final  String backendType;
@override final  String username;
@override final  String? email;
@override final  String? role;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  AccountPermissions permissions;

/// Create a copy of BackendAccountProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackendAccountProfileCopyWith<_BackendAccountProfile> get copyWith => __$BackendAccountProfileCopyWithImpl<_BackendAccountProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackendAccountProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackendAccountProfile&&(identical(other.remoteUserId, remoteUserId) || other.remoteUserId == remoteUserId)&&(identical(other.backendType, backendType) || other.backendType == backendType)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,remoteUserId,backendType,username,email,role,isActive,permissions);
}

@override
String toString() {
    return 'BackendAccountProfile(remoteUserId: $remoteUserId, backendType: $backendType, username: $username, email: $email, role: $role, isActive: $isActive, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$BackendAccountProfileCopyWith<$Res> implements $BackendAccountProfileCopyWith<$Res> {
  factory _$BackendAccountProfileCopyWith(_BackendAccountProfile value, $Res Function(_BackendAccountProfile) _then) = __$BackendAccountProfileCopyWithImpl;
@override @useResult
$Res call({
 String remoteUserId, String backendType, String username, String? email, String? role, bool isActive, AccountPermissions permissions
});


@override $AccountPermissionsCopyWith<$Res> get permissions;

}
/// @nodoc
class __$BackendAccountProfileCopyWithImpl<$Res>
    implements _$BackendAccountProfileCopyWith<$Res> {
  __$BackendAccountProfileCopyWithImpl(this._self, this._then);

  final _BackendAccountProfile _self;
  final $Res Function(_BackendAccountProfile) _then;

/// Create a copy of BackendAccountProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? remoteUserId = null,Object? backendType = null,Object? username = null,Object? email = freezed,Object? role = freezed,Object? isActive = null,Object? permissions = null,}) {
  return _then(_BackendAccountProfile(
remoteUserId: null == remoteUserId ? _self.remoteUserId : remoteUserId // ignore: cast_nullable_to_non_nullable
as String,backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as AccountPermissions,
  ));
}

/// Create a copy of BackendAccountProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountPermissionsCopyWith<$Res> get permissions {
  
  return $AccountPermissionsCopyWith<$Res>(_self.permissions, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}

// dart format on
