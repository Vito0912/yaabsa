// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backend_capabilities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaCapabilities {

 Set<MediaKind> get supportedKinds; bool get supportsHybridItems; bool get supportsSubtitles; bool get supportsReadAlong;
/// Create a copy of MediaCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaCapabilitiesCopyWith<MediaCapabilities> get copyWith => _$MediaCapabilitiesCopyWithImpl<MediaCapabilities>(this as MediaCapabilities, _$identity);

  /// Serializes this MediaCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaCapabilities&&const DeepCollectionEquality().equals(other.supportedKinds, _this.supportedKinds)&&(identical(other.supportsHybridItems, _this.supportsHybridItems) || other.supportsHybridItems == _this.supportsHybridItems)&&(identical(other.supportsSubtitles, _this.supportsSubtitles) || other.supportsSubtitles == _this.supportsSubtitles)&&(identical(other.supportsReadAlong, _this.supportsReadAlong) || other.supportsReadAlong == _this.supportsReadAlong));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaCapabilities;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.supportedKinds),_this.supportsHybridItems,_this.supportsSubtitles,_this.supportsReadAlong);
}

@override
String toString() {
  final _this = this as MediaCapabilities;
  return 'MediaCapabilities(supportedKinds: ${_this.supportedKinds}, supportsHybridItems: ${_this.supportsHybridItems}, supportsSubtitles: ${_this.supportsSubtitles}, supportsReadAlong: ${_this.supportsReadAlong})';
}


}

/// @nodoc
abstract mixin class $MediaCapabilitiesCopyWith<$Res>  {
  factory $MediaCapabilitiesCopyWith(MediaCapabilities value, $Res Function(MediaCapabilities) _then) = _$MediaCapabilitiesCopyWithImpl;
@useResult
$Res call({
 Set<MediaKind> supportedKinds, bool supportsHybridItems, bool supportsSubtitles, bool supportsReadAlong
});




}
/// @nodoc
class _$MediaCapabilitiesCopyWithImpl<$Res>
    implements $MediaCapabilitiesCopyWith<$Res> {
  _$MediaCapabilitiesCopyWithImpl(this._self, this._then);

  final MediaCapabilities _self;
  final $Res Function(MediaCapabilities) _then;

/// Create a copy of MediaCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? supportedKinds = null,Object? supportsHybridItems = null,Object? supportsSubtitles = null,Object? supportsReadAlong = null,}) {
  return _then(MediaCapabilities(
supportedKinds: null == supportedKinds ? _self.supportedKinds : supportedKinds // ignore: cast_nullable_to_non_nullable
as Set<MediaKind>,supportsHybridItems: null == supportsHybridItems ? _self.supportsHybridItems : supportsHybridItems // ignore: cast_nullable_to_non_nullable
as bool,supportsSubtitles: null == supportsSubtitles ? _self.supportsSubtitles : supportsSubtitles // ignore: cast_nullable_to_non_nullable
as bool,supportsReadAlong: null == supportsReadAlong ? _self.supportsReadAlong : supportsReadAlong // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaCapabilities].
extension MediaCapabilitiesPatterns on MediaCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _MediaCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _MediaCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<MediaKind> supportedKinds,  bool supportsHybridItems,  bool supportsSubtitles,  bool supportsReadAlong)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaCapabilities() when $default != null:
return $default(_that.supportedKinds,_that.supportsHybridItems,_that.supportsSubtitles,_that.supportsReadAlong);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<MediaKind> supportedKinds,  bool supportsHybridItems,  bool supportsSubtitles,  bool supportsReadAlong)  $default,) {final _that = this;
switch (_that) {
case _MediaCapabilities():
return $default(_that.supportedKinds,_that.supportsHybridItems,_that.supportsSubtitles,_that.supportsReadAlong);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<MediaKind> supportedKinds,  bool supportsHybridItems,  bool supportsSubtitles,  bool supportsReadAlong)?  $default,) {final _that = this;
switch (_that) {
case _MediaCapabilities() when $default != null:
return $default(_that.supportedKinds,_that.supportsHybridItems,_that.supportsSubtitles,_that.supportsReadAlong);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaCapabilities extends MediaCapabilities {
  const _MediaCapabilities({ Set<MediaKind> supportedKinds = const <MediaKind>{}, this.supportsHybridItems = false, this.supportsSubtitles = false, this.supportsReadAlong = false}): _supportedKinds = supportedKinds,super._();
  factory _MediaCapabilities.fromJson(Map<String, dynamic> json) => _$MediaCapabilitiesFromJson(json);

 final  Set<MediaKind> _supportedKinds;
@override@JsonKey() Set<MediaKind> get supportedKinds {
  if (_supportedKinds is EqualUnmodifiableSetView) return _supportedKinds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedKinds);
}

@override@JsonKey() final  bool supportsHybridItems;
@override@JsonKey() final  bool supportsSubtitles;
@override@JsonKey() final  bool supportsReadAlong;

/// Create a copy of MediaCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaCapabilitiesCopyWith<_MediaCapabilities> get copyWith => __$MediaCapabilitiesCopyWithImpl<_MediaCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaCapabilities&&const DeepCollectionEquality().equals(other.supportedKinds, _supportedKinds)&&(identical(other.supportsHybridItems, supportsHybridItems) || other.supportsHybridItems == supportsHybridItems)&&(identical(other.supportsSubtitles, supportsSubtitles) || other.supportsSubtitles == supportsSubtitles)&&(identical(other.supportsReadAlong, supportsReadAlong) || other.supportsReadAlong == supportsReadAlong));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_supportedKinds),supportsHybridItems,supportsSubtitles,supportsReadAlong);
}

@override
String toString() {
    return 'MediaCapabilities(supportedKinds: $supportedKinds, supportsHybridItems: $supportsHybridItems, supportsSubtitles: $supportsSubtitles, supportsReadAlong: $supportsReadAlong)';
}


}

/// @nodoc
abstract mixin class _$MediaCapabilitiesCopyWith<$Res> implements $MediaCapabilitiesCopyWith<$Res> {
  factory _$MediaCapabilitiesCopyWith(_MediaCapabilities value, $Res Function(_MediaCapabilities) _then) = __$MediaCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 Set<MediaKind> supportedKinds, bool supportsHybridItems, bool supportsSubtitles, bool supportsReadAlong
});




}
/// @nodoc
class __$MediaCapabilitiesCopyWithImpl<$Res>
    implements _$MediaCapabilitiesCopyWith<$Res> {
  __$MediaCapabilitiesCopyWithImpl(this._self, this._then);

  final _MediaCapabilities _self;
  final $Res Function(_MediaCapabilities) _then;

/// Create a copy of MediaCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? supportedKinds = null,Object? supportsHybridItems = null,Object? supportsSubtitles = null,Object? supportsReadAlong = null,}) {
  return _then(_MediaCapabilities(
supportedKinds: null == supportedKinds ? _self._supportedKinds : supportedKinds // ignore: cast_nullable_to_non_nullable
as Set<MediaKind>,supportsHybridItems: null == supportsHybridItems ? _self.supportsHybridItems : supportsHybridItems // ignore: cast_nullable_to_non_nullable
as bool,supportsSubtitles: null == supportsSubtitles ? _self.supportsSubtitles : supportsSubtitles // ignore: cast_nullable_to_non_nullable
as bool,supportsReadAlong: null == supportsReadAlong ? _self.supportsReadAlong : supportsReadAlong // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AuthCapabilities {

 Set<BackendAuthMethod> get methods; bool get supportsSessionRefresh; bool get supportsMagicConfig; bool get supportsPasswordChange; bool get supportsLogoutEndpoint; bool get supportsDemoSession; bool get supportsRecoveryCodes; bool get supportsPersonalApiTokens; bool get supportsReaderSyncTokens; bool get supportsServerAddresses; bool get supportsDevicePairingGeneration;
/// Create a copy of AuthCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthCapabilitiesCopyWith<AuthCapabilities> get copyWith => _$AuthCapabilitiesCopyWithImpl<AuthCapabilities>(this as AuthCapabilities, _$identity);

  /// Serializes this AuthCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthCapabilities&&const DeepCollectionEquality().equals(other.methods, _this.methods)&&(identical(other.supportsSessionRefresh, _this.supportsSessionRefresh) || other.supportsSessionRefresh == _this.supportsSessionRefresh)&&(identical(other.supportsMagicConfig, _this.supportsMagicConfig) || other.supportsMagicConfig == _this.supportsMagicConfig)&&(identical(other.supportsPasswordChange, _this.supportsPasswordChange) || other.supportsPasswordChange == _this.supportsPasswordChange)&&(identical(other.supportsLogoutEndpoint, _this.supportsLogoutEndpoint) || other.supportsLogoutEndpoint == _this.supportsLogoutEndpoint)&&(identical(other.supportsDemoSession, _this.supportsDemoSession) || other.supportsDemoSession == _this.supportsDemoSession)&&(identical(other.supportsRecoveryCodes, _this.supportsRecoveryCodes) || other.supportsRecoveryCodes == _this.supportsRecoveryCodes)&&(identical(other.supportsPersonalApiTokens, _this.supportsPersonalApiTokens) || other.supportsPersonalApiTokens == _this.supportsPersonalApiTokens)&&(identical(other.supportsReaderSyncTokens, _this.supportsReaderSyncTokens) || other.supportsReaderSyncTokens == _this.supportsReaderSyncTokens)&&(identical(other.supportsServerAddresses, _this.supportsServerAddresses) || other.supportsServerAddresses == _this.supportsServerAddresses)&&(identical(other.supportsDevicePairingGeneration, _this.supportsDevicePairingGeneration) || other.supportsDevicePairingGeneration == _this.supportsDevicePairingGeneration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthCapabilities;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.methods),_this.supportsSessionRefresh,_this.supportsMagicConfig,_this.supportsPasswordChange,_this.supportsLogoutEndpoint,_this.supportsDemoSession,_this.supportsRecoveryCodes,_this.supportsPersonalApiTokens,_this.supportsReaderSyncTokens,_this.supportsServerAddresses,_this.supportsDevicePairingGeneration);
}

@override
String toString() {
  final _this = this as AuthCapabilities;
  return 'AuthCapabilities(methods: ${_this.methods}, supportsSessionRefresh: ${_this.supportsSessionRefresh}, supportsMagicConfig: ${_this.supportsMagicConfig}, supportsPasswordChange: ${_this.supportsPasswordChange}, supportsLogoutEndpoint: ${_this.supportsLogoutEndpoint}, supportsDemoSession: ${_this.supportsDemoSession}, supportsRecoveryCodes: ${_this.supportsRecoveryCodes}, supportsPersonalApiTokens: ${_this.supportsPersonalApiTokens}, supportsReaderSyncTokens: ${_this.supportsReaderSyncTokens}, supportsServerAddresses: ${_this.supportsServerAddresses}, supportsDevicePairingGeneration: ${_this.supportsDevicePairingGeneration})';
}


}

/// @nodoc
abstract mixin class $AuthCapabilitiesCopyWith<$Res>  {
  factory $AuthCapabilitiesCopyWith(AuthCapabilities value, $Res Function(AuthCapabilities) _then) = _$AuthCapabilitiesCopyWithImpl;
@useResult
$Res call({
 Set<BackendAuthMethod> methods, bool supportsSessionRefresh, bool supportsMagicConfig, bool supportsPasswordChange, bool supportsLogoutEndpoint, bool supportsDemoSession, bool supportsRecoveryCodes, bool supportsPersonalApiTokens, bool supportsReaderSyncTokens, bool supportsServerAddresses, bool supportsDevicePairingGeneration
});




}
/// @nodoc
class _$AuthCapabilitiesCopyWithImpl<$Res>
    implements $AuthCapabilitiesCopyWith<$Res> {
  _$AuthCapabilitiesCopyWithImpl(this._self, this._then);

  final AuthCapabilities _self;
  final $Res Function(AuthCapabilities) _then;

/// Create a copy of AuthCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? methods = null,Object? supportsSessionRefresh = null,Object? supportsMagicConfig = null,Object? supportsPasswordChange = null,Object? supportsLogoutEndpoint = null,Object? supportsDemoSession = null,Object? supportsRecoveryCodes = null,Object? supportsPersonalApiTokens = null,Object? supportsReaderSyncTokens = null,Object? supportsServerAddresses = null,Object? supportsDevicePairingGeneration = null,}) {
  return _then(AuthCapabilities(
methods: null == methods ? _self.methods : methods // ignore: cast_nullable_to_non_nullable
as Set<BackendAuthMethod>,supportsSessionRefresh: null == supportsSessionRefresh ? _self.supportsSessionRefresh : supportsSessionRefresh // ignore: cast_nullable_to_non_nullable
as bool,supportsMagicConfig: null == supportsMagicConfig ? _self.supportsMagicConfig : supportsMagicConfig // ignore: cast_nullable_to_non_nullable
as bool,supportsPasswordChange: null == supportsPasswordChange ? _self.supportsPasswordChange : supportsPasswordChange // ignore: cast_nullable_to_non_nullable
as bool,supportsLogoutEndpoint: null == supportsLogoutEndpoint ? _self.supportsLogoutEndpoint : supportsLogoutEndpoint // ignore: cast_nullable_to_non_nullable
as bool,supportsDemoSession: null == supportsDemoSession ? _self.supportsDemoSession : supportsDemoSession // ignore: cast_nullable_to_non_nullable
as bool,supportsRecoveryCodes: null == supportsRecoveryCodes ? _self.supportsRecoveryCodes : supportsRecoveryCodes // ignore: cast_nullable_to_non_nullable
as bool,supportsPersonalApiTokens: null == supportsPersonalApiTokens ? _self.supportsPersonalApiTokens : supportsPersonalApiTokens // ignore: cast_nullable_to_non_nullable
as bool,supportsReaderSyncTokens: null == supportsReaderSyncTokens ? _self.supportsReaderSyncTokens : supportsReaderSyncTokens // ignore: cast_nullable_to_non_nullable
as bool,supportsServerAddresses: null == supportsServerAddresses ? _self.supportsServerAddresses : supportsServerAddresses // ignore: cast_nullable_to_non_nullable
as bool,supportsDevicePairingGeneration: null == supportsDevicePairingGeneration ? _self.supportsDevicePairingGeneration : supportsDevicePairingGeneration // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthCapabilities].
extension AuthCapabilitiesPatterns on AuthCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _AuthCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _AuthCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<BackendAuthMethod> methods,  bool supportsSessionRefresh,  bool supportsMagicConfig,  bool supportsPasswordChange,  bool supportsLogoutEndpoint,  bool supportsDemoSession,  bool supportsRecoveryCodes,  bool supportsPersonalApiTokens,  bool supportsReaderSyncTokens,  bool supportsServerAddresses,  bool supportsDevicePairingGeneration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthCapabilities() when $default != null:
return $default(_that.methods,_that.supportsSessionRefresh,_that.supportsMagicConfig,_that.supportsPasswordChange,_that.supportsLogoutEndpoint,_that.supportsDemoSession,_that.supportsRecoveryCodes,_that.supportsPersonalApiTokens,_that.supportsReaderSyncTokens,_that.supportsServerAddresses,_that.supportsDevicePairingGeneration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<BackendAuthMethod> methods,  bool supportsSessionRefresh,  bool supportsMagicConfig,  bool supportsPasswordChange,  bool supportsLogoutEndpoint,  bool supportsDemoSession,  bool supportsRecoveryCodes,  bool supportsPersonalApiTokens,  bool supportsReaderSyncTokens,  bool supportsServerAddresses,  bool supportsDevicePairingGeneration)  $default,) {final _that = this;
switch (_that) {
case _AuthCapabilities():
return $default(_that.methods,_that.supportsSessionRefresh,_that.supportsMagicConfig,_that.supportsPasswordChange,_that.supportsLogoutEndpoint,_that.supportsDemoSession,_that.supportsRecoveryCodes,_that.supportsPersonalApiTokens,_that.supportsReaderSyncTokens,_that.supportsServerAddresses,_that.supportsDevicePairingGeneration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<BackendAuthMethod> methods,  bool supportsSessionRefresh,  bool supportsMagicConfig,  bool supportsPasswordChange,  bool supportsLogoutEndpoint,  bool supportsDemoSession,  bool supportsRecoveryCodes,  bool supportsPersonalApiTokens,  bool supportsReaderSyncTokens,  bool supportsServerAddresses,  bool supportsDevicePairingGeneration)?  $default,) {final _that = this;
switch (_that) {
case _AuthCapabilities() when $default != null:
return $default(_that.methods,_that.supportsSessionRefresh,_that.supportsMagicConfig,_that.supportsPasswordChange,_that.supportsLogoutEndpoint,_that.supportsDemoSession,_that.supportsRecoveryCodes,_that.supportsPersonalApiTokens,_that.supportsReaderSyncTokens,_that.supportsServerAddresses,_that.supportsDevicePairingGeneration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthCapabilities extends AuthCapabilities {
  const _AuthCapabilities({ Set<BackendAuthMethod> methods = const <BackendAuthMethod>{BackendAuthMethod.password}, this.supportsSessionRefresh = false, this.supportsMagicConfig = false, this.supportsPasswordChange = false, this.supportsLogoutEndpoint = false, this.supportsDemoSession = false, this.supportsRecoveryCodes = false, this.supportsPersonalApiTokens = false, this.supportsReaderSyncTokens = false, this.supportsServerAddresses = false, this.supportsDevicePairingGeneration = false}): _methods = methods,super._();
  factory _AuthCapabilities.fromJson(Map<String, dynamic> json) => _$AuthCapabilitiesFromJson(json);

 final  Set<BackendAuthMethod> _methods;
@override@JsonKey() Set<BackendAuthMethod> get methods {
  if (_methods is EqualUnmodifiableSetView) return _methods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_methods);
}

@override@JsonKey() final  bool supportsSessionRefresh;
@override@JsonKey() final  bool supportsMagicConfig;
@override@JsonKey() final  bool supportsPasswordChange;
@override@JsonKey() final  bool supportsLogoutEndpoint;
@override@JsonKey() final  bool supportsDemoSession;
@override@JsonKey() final  bool supportsRecoveryCodes;
@override@JsonKey() final  bool supportsPersonalApiTokens;
@override@JsonKey() final  bool supportsReaderSyncTokens;
@override@JsonKey() final  bool supportsServerAddresses;
@override@JsonKey() final  bool supportsDevicePairingGeneration;

/// Create a copy of AuthCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthCapabilitiesCopyWith<_AuthCapabilities> get copyWith => __$AuthCapabilitiesCopyWithImpl<_AuthCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthCapabilities&&const DeepCollectionEquality().equals(other.methods, _methods)&&(identical(other.supportsSessionRefresh, supportsSessionRefresh) || other.supportsSessionRefresh == supportsSessionRefresh)&&(identical(other.supportsMagicConfig, supportsMagicConfig) || other.supportsMagicConfig == supportsMagicConfig)&&(identical(other.supportsPasswordChange, supportsPasswordChange) || other.supportsPasswordChange == supportsPasswordChange)&&(identical(other.supportsLogoutEndpoint, supportsLogoutEndpoint) || other.supportsLogoutEndpoint == supportsLogoutEndpoint)&&(identical(other.supportsDemoSession, supportsDemoSession) || other.supportsDemoSession == supportsDemoSession)&&(identical(other.supportsRecoveryCodes, supportsRecoveryCodes) || other.supportsRecoveryCodes == supportsRecoveryCodes)&&(identical(other.supportsPersonalApiTokens, supportsPersonalApiTokens) || other.supportsPersonalApiTokens == supportsPersonalApiTokens)&&(identical(other.supportsReaderSyncTokens, supportsReaderSyncTokens) || other.supportsReaderSyncTokens == supportsReaderSyncTokens)&&(identical(other.supportsServerAddresses, supportsServerAddresses) || other.supportsServerAddresses == supportsServerAddresses)&&(identical(other.supportsDevicePairingGeneration, supportsDevicePairingGeneration) || other.supportsDevicePairingGeneration == supportsDevicePairingGeneration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_methods),supportsSessionRefresh,supportsMagicConfig,supportsPasswordChange,supportsLogoutEndpoint,supportsDemoSession,supportsRecoveryCodes,supportsPersonalApiTokens,supportsReaderSyncTokens,supportsServerAddresses,supportsDevicePairingGeneration);
}

@override
String toString() {
    return 'AuthCapabilities(methods: $methods, supportsSessionRefresh: $supportsSessionRefresh, supportsMagicConfig: $supportsMagicConfig, supportsPasswordChange: $supportsPasswordChange, supportsLogoutEndpoint: $supportsLogoutEndpoint, supportsDemoSession: $supportsDemoSession, supportsRecoveryCodes: $supportsRecoveryCodes, supportsPersonalApiTokens: $supportsPersonalApiTokens, supportsReaderSyncTokens: $supportsReaderSyncTokens, supportsServerAddresses: $supportsServerAddresses, supportsDevicePairingGeneration: $supportsDevicePairingGeneration)';
}


}

/// @nodoc
abstract mixin class _$AuthCapabilitiesCopyWith<$Res> implements $AuthCapabilitiesCopyWith<$Res> {
  factory _$AuthCapabilitiesCopyWith(_AuthCapabilities value, $Res Function(_AuthCapabilities) _then) = __$AuthCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 Set<BackendAuthMethod> methods, bool supportsSessionRefresh, bool supportsMagicConfig, bool supportsPasswordChange, bool supportsLogoutEndpoint, bool supportsDemoSession, bool supportsRecoveryCodes, bool supportsPersonalApiTokens, bool supportsReaderSyncTokens, bool supportsServerAddresses, bool supportsDevicePairingGeneration
});




}
/// @nodoc
class __$AuthCapabilitiesCopyWithImpl<$Res>
    implements _$AuthCapabilitiesCopyWith<$Res> {
  __$AuthCapabilitiesCopyWithImpl(this._self, this._then);

  final _AuthCapabilities _self;
  final $Res Function(_AuthCapabilities) _then;

/// Create a copy of AuthCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? methods = null,Object? supportsSessionRefresh = null,Object? supportsMagicConfig = null,Object? supportsPasswordChange = null,Object? supportsLogoutEndpoint = null,Object? supportsDemoSession = null,Object? supportsRecoveryCodes = null,Object? supportsPersonalApiTokens = null,Object? supportsReaderSyncTokens = null,Object? supportsServerAddresses = null,Object? supportsDevicePairingGeneration = null,}) {
  return _then(_AuthCapabilities(
methods: null == methods ? _self._methods : methods // ignore: cast_nullable_to_non_nullable
as Set<BackendAuthMethod>,supportsSessionRefresh: null == supportsSessionRefresh ? _self.supportsSessionRefresh : supportsSessionRefresh // ignore: cast_nullable_to_non_nullable
as bool,supportsMagicConfig: null == supportsMagicConfig ? _self.supportsMagicConfig : supportsMagicConfig // ignore: cast_nullable_to_non_nullable
as bool,supportsPasswordChange: null == supportsPasswordChange ? _self.supportsPasswordChange : supportsPasswordChange // ignore: cast_nullable_to_non_nullable
as bool,supportsLogoutEndpoint: null == supportsLogoutEndpoint ? _self.supportsLogoutEndpoint : supportsLogoutEndpoint // ignore: cast_nullable_to_non_nullable
as bool,supportsDemoSession: null == supportsDemoSession ? _self.supportsDemoSession : supportsDemoSession // ignore: cast_nullable_to_non_nullable
as bool,supportsRecoveryCodes: null == supportsRecoveryCodes ? _self.supportsRecoveryCodes : supportsRecoveryCodes // ignore: cast_nullable_to_non_nullable
as bool,supportsPersonalApiTokens: null == supportsPersonalApiTokens ? _self.supportsPersonalApiTokens : supportsPersonalApiTokens // ignore: cast_nullable_to_non_nullable
as bool,supportsReaderSyncTokens: null == supportsReaderSyncTokens ? _self.supportsReaderSyncTokens : supportsReaderSyncTokens // ignore: cast_nullable_to_non_nullable
as bool,supportsServerAddresses: null == supportsServerAddresses ? _self.supportsServerAddresses : supportsServerAddresses // ignore: cast_nullable_to_non_nullable
as bool,supportsDevicePairingGeneration: null == supportsDevicePairingGeneration ? _self.supportsDevicePairingGeneration : supportsDevicePairingGeneration // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BrowseCapabilities {

 Set<LibrarySortField> get supportedItemSorts; Set<RuleField> get ruleFields; Set<LibraryFacet> get supportedFacets; Set<LibraryFilterGroup> get supportedFilterGroups; Set<AuthorSortField> get supportedAuthorSorts; Set<SeriesSortField> get supportedSeriesSorts; bool get supportsSortDirectionToggle; bool get supportsIssuesFilter; bool get supportsFeedOpenFilter; bool get supportsCollectionCovers; bool get supportsAuthorImages; bool get supportsCollectionManagement; bool get supportsPlaylistManagement; bool get supportsSeriesRename; bool get supportsAuthorCleanup; bool get supportsPersonalizedShelves; bool get supportsSearch; bool get supportsServerFiltering; bool get supportsServerSorting; bool get supportsCollapseSeries; bool get supportsAuthors; bool get supportsSeries; bool get supportsNarrators; bool get supportsCollections; bool get supportsPlaylists; bool get supportsLatestEpisodes; bool get supportsFilesystemBrowse; bool get supportsFavourites; bool get supportsNextItemRecommendation; bool get supportsUpcomingReleases; bool get supportsWorkCompanionMetadata; bool get supportsAlternateRecordings; bool get supportsMultipleLibraries; bool get supportsDynamicShelves; PaginationMode get paginationMode;
/// Create a copy of BrowseCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrowseCapabilitiesCopyWith<BrowseCapabilities> get copyWith => _$BrowseCapabilitiesCopyWithImpl<BrowseCapabilities>(this as BrowseCapabilities, _$identity);

  /// Serializes this BrowseCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrowseCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrowseCapabilities&&const DeepCollectionEquality().equals(other.supportedItemSorts, _this.supportedItemSorts)&&const DeepCollectionEquality().equals(other.ruleFields, _this.ruleFields)&&const DeepCollectionEquality().equals(other.supportedFacets, _this.supportedFacets)&&const DeepCollectionEquality().equals(other.supportedFilterGroups, _this.supportedFilterGroups)&&const DeepCollectionEquality().equals(other.supportedAuthorSorts, _this.supportedAuthorSorts)&&const DeepCollectionEquality().equals(other.supportedSeriesSorts, _this.supportedSeriesSorts)&&(identical(other.supportsSortDirectionToggle, _this.supportsSortDirectionToggle) || other.supportsSortDirectionToggle == _this.supportsSortDirectionToggle)&&(identical(other.supportsIssuesFilter, _this.supportsIssuesFilter) || other.supportsIssuesFilter == _this.supportsIssuesFilter)&&(identical(other.supportsFeedOpenFilter, _this.supportsFeedOpenFilter) || other.supportsFeedOpenFilter == _this.supportsFeedOpenFilter)&&(identical(other.supportsCollectionCovers, _this.supportsCollectionCovers) || other.supportsCollectionCovers == _this.supportsCollectionCovers)&&(identical(other.supportsAuthorImages, _this.supportsAuthorImages) || other.supportsAuthorImages == _this.supportsAuthorImages)&&(identical(other.supportsCollectionManagement, _this.supportsCollectionManagement) || other.supportsCollectionManagement == _this.supportsCollectionManagement)&&(identical(other.supportsPlaylistManagement, _this.supportsPlaylistManagement) || other.supportsPlaylistManagement == _this.supportsPlaylistManagement)&&(identical(other.supportsSeriesRename, _this.supportsSeriesRename) || other.supportsSeriesRename == _this.supportsSeriesRename)&&(identical(other.supportsAuthorCleanup, _this.supportsAuthorCleanup) || other.supportsAuthorCleanup == _this.supportsAuthorCleanup)&&(identical(other.supportsPersonalizedShelves, _this.supportsPersonalizedShelves) || other.supportsPersonalizedShelves == _this.supportsPersonalizedShelves)&&(identical(other.supportsSearch, _this.supportsSearch) || other.supportsSearch == _this.supportsSearch)&&(identical(other.supportsServerFiltering, _this.supportsServerFiltering) || other.supportsServerFiltering == _this.supportsServerFiltering)&&(identical(other.supportsServerSorting, _this.supportsServerSorting) || other.supportsServerSorting == _this.supportsServerSorting)&&(identical(other.supportsCollapseSeries, _this.supportsCollapseSeries) || other.supportsCollapseSeries == _this.supportsCollapseSeries)&&(identical(other.supportsAuthors, _this.supportsAuthors) || other.supportsAuthors == _this.supportsAuthors)&&(identical(other.supportsSeries, _this.supportsSeries) || other.supportsSeries == _this.supportsSeries)&&(identical(other.supportsNarrators, _this.supportsNarrators) || other.supportsNarrators == _this.supportsNarrators)&&(identical(other.supportsCollections, _this.supportsCollections) || other.supportsCollections == _this.supportsCollections)&&(identical(other.supportsPlaylists, _this.supportsPlaylists) || other.supportsPlaylists == _this.supportsPlaylists)&&(identical(other.supportsLatestEpisodes, _this.supportsLatestEpisodes) || other.supportsLatestEpisodes == _this.supportsLatestEpisodes)&&(identical(other.supportsFilesystemBrowse, _this.supportsFilesystemBrowse) || other.supportsFilesystemBrowse == _this.supportsFilesystemBrowse)&&(identical(other.supportsFavourites, _this.supportsFavourites) || other.supportsFavourites == _this.supportsFavourites)&&(identical(other.supportsNextItemRecommendation, _this.supportsNextItemRecommendation) || other.supportsNextItemRecommendation == _this.supportsNextItemRecommendation)&&(identical(other.supportsUpcomingReleases, _this.supportsUpcomingReleases) || other.supportsUpcomingReleases == _this.supportsUpcomingReleases)&&(identical(other.supportsWorkCompanionMetadata, _this.supportsWorkCompanionMetadata) || other.supportsWorkCompanionMetadata == _this.supportsWorkCompanionMetadata)&&(identical(other.supportsAlternateRecordings, _this.supportsAlternateRecordings) || other.supportsAlternateRecordings == _this.supportsAlternateRecordings)&&(identical(other.supportsMultipleLibraries, _this.supportsMultipleLibraries) || other.supportsMultipleLibraries == _this.supportsMultipleLibraries)&&(identical(other.supportsDynamicShelves, _this.supportsDynamicShelves) || other.supportsDynamicShelves == _this.supportsDynamicShelves)&&(identical(other.paginationMode, _this.paginationMode) || other.paginationMode == _this.paginationMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrowseCapabilities;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.supportedItemSorts),const DeepCollectionEquality().hash(_this.ruleFields),const DeepCollectionEquality().hash(_this.supportedFacets),const DeepCollectionEquality().hash(_this.supportedFilterGroups),const DeepCollectionEquality().hash(_this.supportedAuthorSorts),const DeepCollectionEquality().hash(_this.supportedSeriesSorts),_this.supportsSortDirectionToggle,_this.supportsIssuesFilter,_this.supportsFeedOpenFilter,_this.supportsCollectionCovers,_this.supportsAuthorImages,_this.supportsCollectionManagement,_this.supportsPlaylistManagement,_this.supportsSeriesRename,_this.supportsAuthorCleanup,_this.supportsPersonalizedShelves,_this.supportsSearch,_this.supportsServerFiltering,_this.supportsServerSorting,_this.supportsCollapseSeries,_this.supportsAuthors,_this.supportsSeries,_this.supportsNarrators,_this.supportsCollections,_this.supportsPlaylists,_this.supportsLatestEpisodes,_this.supportsFilesystemBrowse,_this.supportsFavourites,_this.supportsNextItemRecommendation,_this.supportsUpcomingReleases,_this.supportsWorkCompanionMetadata,_this.supportsAlternateRecordings,_this.supportsMultipleLibraries,_this.supportsDynamicShelves,_this.paginationMode]);
}

@override
String toString() {
  final _this = this as BrowseCapabilities;
  return 'BrowseCapabilities(supportedItemSorts: ${_this.supportedItemSorts}, ruleFields: ${_this.ruleFields}, supportedFacets: ${_this.supportedFacets}, supportedFilterGroups: ${_this.supportedFilterGroups}, supportedAuthorSorts: ${_this.supportedAuthorSorts}, supportedSeriesSorts: ${_this.supportedSeriesSorts}, supportsSortDirectionToggle: ${_this.supportsSortDirectionToggle}, supportsIssuesFilter: ${_this.supportsIssuesFilter}, supportsFeedOpenFilter: ${_this.supportsFeedOpenFilter}, supportsCollectionCovers: ${_this.supportsCollectionCovers}, supportsAuthorImages: ${_this.supportsAuthorImages}, supportsCollectionManagement: ${_this.supportsCollectionManagement}, supportsPlaylistManagement: ${_this.supportsPlaylistManagement}, supportsSeriesRename: ${_this.supportsSeriesRename}, supportsAuthorCleanup: ${_this.supportsAuthorCleanup}, supportsPersonalizedShelves: ${_this.supportsPersonalizedShelves}, supportsSearch: ${_this.supportsSearch}, supportsServerFiltering: ${_this.supportsServerFiltering}, supportsServerSorting: ${_this.supportsServerSorting}, supportsCollapseSeries: ${_this.supportsCollapseSeries}, supportsAuthors: ${_this.supportsAuthors}, supportsSeries: ${_this.supportsSeries}, supportsNarrators: ${_this.supportsNarrators}, supportsCollections: ${_this.supportsCollections}, supportsPlaylists: ${_this.supportsPlaylists}, supportsLatestEpisodes: ${_this.supportsLatestEpisodes}, supportsFilesystemBrowse: ${_this.supportsFilesystemBrowse}, supportsFavourites: ${_this.supportsFavourites}, supportsNextItemRecommendation: ${_this.supportsNextItemRecommendation}, supportsUpcomingReleases: ${_this.supportsUpcomingReleases}, supportsWorkCompanionMetadata: ${_this.supportsWorkCompanionMetadata}, supportsAlternateRecordings: ${_this.supportsAlternateRecordings}, supportsMultipleLibraries: ${_this.supportsMultipleLibraries}, supportsDynamicShelves: ${_this.supportsDynamicShelves}, paginationMode: ${_this.paginationMode})';
}


}

/// @nodoc
abstract mixin class $BrowseCapabilitiesCopyWith<$Res>  {
  factory $BrowseCapabilitiesCopyWith(BrowseCapabilities value, $Res Function(BrowseCapabilities) _then) = _$BrowseCapabilitiesCopyWithImpl;
@useResult
$Res call({
 Set<LibrarySortField> supportedItemSorts, Set<RuleField> ruleFields, Set<LibraryFacet> supportedFacets, Set<LibraryFilterGroup> supportedFilterGroups, Set<AuthorSortField> supportedAuthorSorts, Set<SeriesSortField> supportedSeriesSorts, bool supportsSortDirectionToggle, bool supportsIssuesFilter, bool supportsFeedOpenFilter, bool supportsCollectionCovers, bool supportsAuthorImages, bool supportsCollectionManagement, bool supportsPlaylistManagement, bool supportsSeriesRename, bool supportsAuthorCleanup, bool supportsPersonalizedShelves, bool supportsSearch, bool supportsServerFiltering, bool supportsServerSorting, bool supportsCollapseSeries, bool supportsAuthors, bool supportsSeries, bool supportsNarrators, bool supportsCollections, bool supportsPlaylists, bool supportsLatestEpisodes, bool supportsFilesystemBrowse, bool supportsFavourites, bool supportsNextItemRecommendation, bool supportsUpcomingReleases, bool supportsWorkCompanionMetadata, bool supportsAlternateRecordings, bool supportsMultipleLibraries, bool supportsDynamicShelves, PaginationMode paginationMode
});




}
/// @nodoc
class _$BrowseCapabilitiesCopyWithImpl<$Res>
    implements $BrowseCapabilitiesCopyWith<$Res> {
  _$BrowseCapabilitiesCopyWithImpl(this._self, this._then);

  final BrowseCapabilities _self;
  final $Res Function(BrowseCapabilities) _then;

/// Create a copy of BrowseCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? supportedItemSorts = null,Object? ruleFields = null,Object? supportedFacets = null,Object? supportedFilterGroups = null,Object? supportedAuthorSorts = null,Object? supportedSeriesSorts = null,Object? supportsSortDirectionToggle = null,Object? supportsIssuesFilter = null,Object? supportsFeedOpenFilter = null,Object? supportsCollectionCovers = null,Object? supportsAuthorImages = null,Object? supportsCollectionManagement = null,Object? supportsPlaylistManagement = null,Object? supportsSeriesRename = null,Object? supportsAuthorCleanup = null,Object? supportsPersonalizedShelves = null,Object? supportsSearch = null,Object? supportsServerFiltering = null,Object? supportsServerSorting = null,Object? supportsCollapseSeries = null,Object? supportsAuthors = null,Object? supportsSeries = null,Object? supportsNarrators = null,Object? supportsCollections = null,Object? supportsPlaylists = null,Object? supportsLatestEpisodes = null,Object? supportsFilesystemBrowse = null,Object? supportsFavourites = null,Object? supportsNextItemRecommendation = null,Object? supportsUpcomingReleases = null,Object? supportsWorkCompanionMetadata = null,Object? supportsAlternateRecordings = null,Object? supportsMultipleLibraries = null,Object? supportsDynamicShelves = null,Object? paginationMode = null,}) {
  return _then(BrowseCapabilities(
supportedItemSorts: null == supportedItemSorts ? _self.supportedItemSorts : supportedItemSorts // ignore: cast_nullable_to_non_nullable
as Set<LibrarySortField>,ruleFields: null == ruleFields ? _self.ruleFields : ruleFields // ignore: cast_nullable_to_non_nullable
as Set<RuleField>,supportedFacets: null == supportedFacets ? _self.supportedFacets : supportedFacets // ignore: cast_nullable_to_non_nullable
as Set<LibraryFacet>,supportedFilterGroups: null == supportedFilterGroups ? _self.supportedFilterGroups : supportedFilterGroups // ignore: cast_nullable_to_non_nullable
as Set<LibraryFilterGroup>,supportedAuthorSorts: null == supportedAuthorSorts ? _self.supportedAuthorSorts : supportedAuthorSorts // ignore: cast_nullable_to_non_nullable
as Set<AuthorSortField>,supportedSeriesSorts: null == supportedSeriesSorts ? _self.supportedSeriesSorts : supportedSeriesSorts // ignore: cast_nullable_to_non_nullable
as Set<SeriesSortField>,supportsSortDirectionToggle: null == supportsSortDirectionToggle ? _self.supportsSortDirectionToggle : supportsSortDirectionToggle // ignore: cast_nullable_to_non_nullable
as bool,supportsIssuesFilter: null == supportsIssuesFilter ? _self.supportsIssuesFilter : supportsIssuesFilter // ignore: cast_nullable_to_non_nullable
as bool,supportsFeedOpenFilter: null == supportsFeedOpenFilter ? _self.supportsFeedOpenFilter : supportsFeedOpenFilter // ignore: cast_nullable_to_non_nullable
as bool,supportsCollectionCovers: null == supportsCollectionCovers ? _self.supportsCollectionCovers : supportsCollectionCovers // ignore: cast_nullable_to_non_nullable
as bool,supportsAuthorImages: null == supportsAuthorImages ? _self.supportsAuthorImages : supportsAuthorImages // ignore: cast_nullable_to_non_nullable
as bool,supportsCollectionManagement: null == supportsCollectionManagement ? _self.supportsCollectionManagement : supportsCollectionManagement // ignore: cast_nullable_to_non_nullable
as bool,supportsPlaylistManagement: null == supportsPlaylistManagement ? _self.supportsPlaylistManagement : supportsPlaylistManagement // ignore: cast_nullable_to_non_nullable
as bool,supportsSeriesRename: null == supportsSeriesRename ? _self.supportsSeriesRename : supportsSeriesRename // ignore: cast_nullable_to_non_nullable
as bool,supportsAuthorCleanup: null == supportsAuthorCleanup ? _self.supportsAuthorCleanup : supportsAuthorCleanup // ignore: cast_nullable_to_non_nullable
as bool,supportsPersonalizedShelves: null == supportsPersonalizedShelves ? _self.supportsPersonalizedShelves : supportsPersonalizedShelves // ignore: cast_nullable_to_non_nullable
as bool,supportsSearch: null == supportsSearch ? _self.supportsSearch : supportsSearch // ignore: cast_nullable_to_non_nullable
as bool,supportsServerFiltering: null == supportsServerFiltering ? _self.supportsServerFiltering : supportsServerFiltering // ignore: cast_nullable_to_non_nullable
as bool,supportsServerSorting: null == supportsServerSorting ? _self.supportsServerSorting : supportsServerSorting // ignore: cast_nullable_to_non_nullable
as bool,supportsCollapseSeries: null == supportsCollapseSeries ? _self.supportsCollapseSeries : supportsCollapseSeries // ignore: cast_nullable_to_non_nullable
as bool,supportsAuthors: null == supportsAuthors ? _self.supportsAuthors : supportsAuthors // ignore: cast_nullable_to_non_nullable
as bool,supportsSeries: null == supportsSeries ? _self.supportsSeries : supportsSeries // ignore: cast_nullable_to_non_nullable
as bool,supportsNarrators: null == supportsNarrators ? _self.supportsNarrators : supportsNarrators // ignore: cast_nullable_to_non_nullable
as bool,supportsCollections: null == supportsCollections ? _self.supportsCollections : supportsCollections // ignore: cast_nullable_to_non_nullable
as bool,supportsPlaylists: null == supportsPlaylists ? _self.supportsPlaylists : supportsPlaylists // ignore: cast_nullable_to_non_nullable
as bool,supportsLatestEpisodes: null == supportsLatestEpisodes ? _self.supportsLatestEpisodes : supportsLatestEpisodes // ignore: cast_nullable_to_non_nullable
as bool,supportsFilesystemBrowse: null == supportsFilesystemBrowse ? _self.supportsFilesystemBrowse : supportsFilesystemBrowse // ignore: cast_nullable_to_non_nullable
as bool,supportsFavourites: null == supportsFavourites ? _self.supportsFavourites : supportsFavourites // ignore: cast_nullable_to_non_nullable
as bool,supportsNextItemRecommendation: null == supportsNextItemRecommendation ? _self.supportsNextItemRecommendation : supportsNextItemRecommendation // ignore: cast_nullable_to_non_nullable
as bool,supportsUpcomingReleases: null == supportsUpcomingReleases ? _self.supportsUpcomingReleases : supportsUpcomingReleases // ignore: cast_nullable_to_non_nullable
as bool,supportsWorkCompanionMetadata: null == supportsWorkCompanionMetadata ? _self.supportsWorkCompanionMetadata : supportsWorkCompanionMetadata // ignore: cast_nullable_to_non_nullable
as bool,supportsAlternateRecordings: null == supportsAlternateRecordings ? _self.supportsAlternateRecordings : supportsAlternateRecordings // ignore: cast_nullable_to_non_nullable
as bool,supportsMultipleLibraries: null == supportsMultipleLibraries ? _self.supportsMultipleLibraries : supportsMultipleLibraries // ignore: cast_nullable_to_non_nullable
as bool,supportsDynamicShelves: null == supportsDynamicShelves ? _self.supportsDynamicShelves : supportsDynamicShelves // ignore: cast_nullable_to_non_nullable
as bool,paginationMode: null == paginationMode ? _self.paginationMode : paginationMode // ignore: cast_nullable_to_non_nullable
as PaginationMode,
  ));
}

}


/// Adds pattern-matching-related methods to [BrowseCapabilities].
extension BrowseCapabilitiesPatterns on BrowseCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrowseCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrowseCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrowseCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _BrowseCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrowseCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _BrowseCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<LibrarySortField> supportedItemSorts,  Set<RuleField> ruleFields,  Set<LibraryFacet> supportedFacets,  Set<LibraryFilterGroup> supportedFilterGroups,  Set<AuthorSortField> supportedAuthorSorts,  Set<SeriesSortField> supportedSeriesSorts,  bool supportsSortDirectionToggle,  bool supportsIssuesFilter,  bool supportsFeedOpenFilter,  bool supportsCollectionCovers,  bool supportsAuthorImages,  bool supportsCollectionManagement,  bool supportsPlaylistManagement,  bool supportsSeriesRename,  bool supportsAuthorCleanup,  bool supportsPersonalizedShelves,  bool supportsSearch,  bool supportsServerFiltering,  bool supportsServerSorting,  bool supportsCollapseSeries,  bool supportsAuthors,  bool supportsSeries,  bool supportsNarrators,  bool supportsCollections,  bool supportsPlaylists,  bool supportsLatestEpisodes,  bool supportsFilesystemBrowse,  bool supportsFavourites,  bool supportsNextItemRecommendation,  bool supportsUpcomingReleases,  bool supportsWorkCompanionMetadata,  bool supportsAlternateRecordings,  bool supportsMultipleLibraries,  bool supportsDynamicShelves,  PaginationMode paginationMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrowseCapabilities() when $default != null:
return $default(_that.supportedItemSorts,_that.ruleFields,_that.supportedFacets,_that.supportedFilterGroups,_that.supportedAuthorSorts,_that.supportedSeriesSorts,_that.supportsSortDirectionToggle,_that.supportsIssuesFilter,_that.supportsFeedOpenFilter,_that.supportsCollectionCovers,_that.supportsAuthorImages,_that.supportsCollectionManagement,_that.supportsPlaylistManagement,_that.supportsSeriesRename,_that.supportsAuthorCleanup,_that.supportsPersonalizedShelves,_that.supportsSearch,_that.supportsServerFiltering,_that.supportsServerSorting,_that.supportsCollapseSeries,_that.supportsAuthors,_that.supportsSeries,_that.supportsNarrators,_that.supportsCollections,_that.supportsPlaylists,_that.supportsLatestEpisodes,_that.supportsFilesystemBrowse,_that.supportsFavourites,_that.supportsNextItemRecommendation,_that.supportsUpcomingReleases,_that.supportsWorkCompanionMetadata,_that.supportsAlternateRecordings,_that.supportsMultipleLibraries,_that.supportsDynamicShelves,_that.paginationMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<LibrarySortField> supportedItemSorts,  Set<RuleField> ruleFields,  Set<LibraryFacet> supportedFacets,  Set<LibraryFilterGroup> supportedFilterGroups,  Set<AuthorSortField> supportedAuthorSorts,  Set<SeriesSortField> supportedSeriesSorts,  bool supportsSortDirectionToggle,  bool supportsIssuesFilter,  bool supportsFeedOpenFilter,  bool supportsCollectionCovers,  bool supportsAuthorImages,  bool supportsCollectionManagement,  bool supportsPlaylistManagement,  bool supportsSeriesRename,  bool supportsAuthorCleanup,  bool supportsPersonalizedShelves,  bool supportsSearch,  bool supportsServerFiltering,  bool supportsServerSorting,  bool supportsCollapseSeries,  bool supportsAuthors,  bool supportsSeries,  bool supportsNarrators,  bool supportsCollections,  bool supportsPlaylists,  bool supportsLatestEpisodes,  bool supportsFilesystemBrowse,  bool supportsFavourites,  bool supportsNextItemRecommendation,  bool supportsUpcomingReleases,  bool supportsWorkCompanionMetadata,  bool supportsAlternateRecordings,  bool supportsMultipleLibraries,  bool supportsDynamicShelves,  PaginationMode paginationMode)  $default,) {final _that = this;
switch (_that) {
case _BrowseCapabilities():
return $default(_that.supportedItemSorts,_that.ruleFields,_that.supportedFacets,_that.supportedFilterGroups,_that.supportedAuthorSorts,_that.supportedSeriesSorts,_that.supportsSortDirectionToggle,_that.supportsIssuesFilter,_that.supportsFeedOpenFilter,_that.supportsCollectionCovers,_that.supportsAuthorImages,_that.supportsCollectionManagement,_that.supportsPlaylistManagement,_that.supportsSeriesRename,_that.supportsAuthorCleanup,_that.supportsPersonalizedShelves,_that.supportsSearch,_that.supportsServerFiltering,_that.supportsServerSorting,_that.supportsCollapseSeries,_that.supportsAuthors,_that.supportsSeries,_that.supportsNarrators,_that.supportsCollections,_that.supportsPlaylists,_that.supportsLatestEpisodes,_that.supportsFilesystemBrowse,_that.supportsFavourites,_that.supportsNextItemRecommendation,_that.supportsUpcomingReleases,_that.supportsWorkCompanionMetadata,_that.supportsAlternateRecordings,_that.supportsMultipleLibraries,_that.supportsDynamicShelves,_that.paginationMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<LibrarySortField> supportedItemSorts,  Set<RuleField> ruleFields,  Set<LibraryFacet> supportedFacets,  Set<LibraryFilterGroup> supportedFilterGroups,  Set<AuthorSortField> supportedAuthorSorts,  Set<SeriesSortField> supportedSeriesSorts,  bool supportsSortDirectionToggle,  bool supportsIssuesFilter,  bool supportsFeedOpenFilter,  bool supportsCollectionCovers,  bool supportsAuthorImages,  bool supportsCollectionManagement,  bool supportsPlaylistManagement,  bool supportsSeriesRename,  bool supportsAuthorCleanup,  bool supportsPersonalizedShelves,  bool supportsSearch,  bool supportsServerFiltering,  bool supportsServerSorting,  bool supportsCollapseSeries,  bool supportsAuthors,  bool supportsSeries,  bool supportsNarrators,  bool supportsCollections,  bool supportsPlaylists,  bool supportsLatestEpisodes,  bool supportsFilesystemBrowse,  bool supportsFavourites,  bool supportsNextItemRecommendation,  bool supportsUpcomingReleases,  bool supportsWorkCompanionMetadata,  bool supportsAlternateRecordings,  bool supportsMultipleLibraries,  bool supportsDynamicShelves,  PaginationMode paginationMode)?  $default,) {final _that = this;
switch (_that) {
case _BrowseCapabilities() when $default != null:
return $default(_that.supportedItemSorts,_that.ruleFields,_that.supportedFacets,_that.supportedFilterGroups,_that.supportedAuthorSorts,_that.supportedSeriesSorts,_that.supportsSortDirectionToggle,_that.supportsIssuesFilter,_that.supportsFeedOpenFilter,_that.supportsCollectionCovers,_that.supportsAuthorImages,_that.supportsCollectionManagement,_that.supportsPlaylistManagement,_that.supportsSeriesRename,_that.supportsAuthorCleanup,_that.supportsPersonalizedShelves,_that.supportsSearch,_that.supportsServerFiltering,_that.supportsServerSorting,_that.supportsCollapseSeries,_that.supportsAuthors,_that.supportsSeries,_that.supportsNarrators,_that.supportsCollections,_that.supportsPlaylists,_that.supportsLatestEpisodes,_that.supportsFilesystemBrowse,_that.supportsFavourites,_that.supportsNextItemRecommendation,_that.supportsUpcomingReleases,_that.supportsWorkCompanionMetadata,_that.supportsAlternateRecordings,_that.supportsMultipleLibraries,_that.supportsDynamicShelves,_that.paginationMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrowseCapabilities implements BrowseCapabilities {
  const _BrowseCapabilities({ Set<LibrarySortField> supportedItemSorts = const <LibrarySortField>{},  Set<RuleField> ruleFields = const <RuleField>{},  Set<LibraryFacet> supportedFacets = const <LibraryFacet>{},  Set<LibraryFilterGroup> supportedFilterGroups = const <LibraryFilterGroup>{},  Set<AuthorSortField> supportedAuthorSorts = const <AuthorSortField>{},  Set<SeriesSortField> supportedSeriesSorts = const <SeriesSortField>{}, this.supportsSortDirectionToggle = true, this.supportsIssuesFilter = false, this.supportsFeedOpenFilter = false, this.supportsCollectionCovers = false, this.supportsAuthorImages = false, this.supportsCollectionManagement = false, this.supportsPlaylistManagement = false, this.supportsSeriesRename = false, this.supportsAuthorCleanup = false, this.supportsPersonalizedShelves = false, this.supportsSearch = false, this.supportsServerFiltering = false, this.supportsServerSorting = false, this.supportsCollapseSeries = false, this.supportsAuthors = false, this.supportsSeries = false, this.supportsNarrators = false, this.supportsCollections = false, this.supportsPlaylists = false, this.supportsLatestEpisodes = false, this.supportsFilesystemBrowse = false, this.supportsFavourites = false, this.supportsNextItemRecommendation = false, this.supportsUpcomingReleases = false, this.supportsWorkCompanionMetadata = false, this.supportsAlternateRecordings = false, this.supportsMultipleLibraries = true, this.supportsDynamicShelves = false, this.paginationMode = PaginationMode.offsetPage}): _supportedItemSorts = supportedItemSorts,_ruleFields = ruleFields,_supportedFacets = supportedFacets,_supportedFilterGroups = supportedFilterGroups,_supportedAuthorSorts = supportedAuthorSorts,_supportedSeriesSorts = supportedSeriesSorts;
  factory _BrowseCapabilities.fromJson(Map<String, dynamic> json) => _$BrowseCapabilitiesFromJson(json);

 final  Set<LibrarySortField> _supportedItemSorts;
@override@JsonKey() Set<LibrarySortField> get supportedItemSorts {
  if (_supportedItemSorts is EqualUnmodifiableSetView) return _supportedItemSorts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedItemSorts);
}

 final  Set<RuleField> _ruleFields;
@override@JsonKey() Set<RuleField> get ruleFields {
  if (_ruleFields is EqualUnmodifiableSetView) return _ruleFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ruleFields);
}

 final  Set<LibraryFacet> _supportedFacets;
@override@JsonKey() Set<LibraryFacet> get supportedFacets {
  if (_supportedFacets is EqualUnmodifiableSetView) return _supportedFacets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedFacets);
}

 final  Set<LibraryFilterGroup> _supportedFilterGroups;
@override@JsonKey() Set<LibraryFilterGroup> get supportedFilterGroups {
  if (_supportedFilterGroups is EqualUnmodifiableSetView) return _supportedFilterGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedFilterGroups);
}

 final  Set<AuthorSortField> _supportedAuthorSorts;
@override@JsonKey() Set<AuthorSortField> get supportedAuthorSorts {
  if (_supportedAuthorSorts is EqualUnmodifiableSetView) return _supportedAuthorSorts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedAuthorSorts);
}

 final  Set<SeriesSortField> _supportedSeriesSorts;
@override@JsonKey() Set<SeriesSortField> get supportedSeriesSorts {
  if (_supportedSeriesSorts is EqualUnmodifiableSetView) return _supportedSeriesSorts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedSeriesSorts);
}

@override@JsonKey() final  bool supportsSortDirectionToggle;
@override@JsonKey() final  bool supportsIssuesFilter;
@override@JsonKey() final  bool supportsFeedOpenFilter;
@override@JsonKey() final  bool supportsCollectionCovers;
@override@JsonKey() final  bool supportsAuthorImages;
@override@JsonKey() final  bool supportsCollectionManagement;
@override@JsonKey() final  bool supportsPlaylistManagement;
@override@JsonKey() final  bool supportsSeriesRename;
@override@JsonKey() final  bool supportsAuthorCleanup;
@override@JsonKey() final  bool supportsPersonalizedShelves;
@override@JsonKey() final  bool supportsSearch;
@override@JsonKey() final  bool supportsServerFiltering;
@override@JsonKey() final  bool supportsServerSorting;
@override@JsonKey() final  bool supportsCollapseSeries;
@override@JsonKey() final  bool supportsAuthors;
@override@JsonKey() final  bool supportsSeries;
@override@JsonKey() final  bool supportsNarrators;
@override@JsonKey() final  bool supportsCollections;
@override@JsonKey() final  bool supportsPlaylists;
@override@JsonKey() final  bool supportsLatestEpisodes;
@override@JsonKey() final  bool supportsFilesystemBrowse;
@override@JsonKey() final  bool supportsFavourites;
@override@JsonKey() final  bool supportsNextItemRecommendation;
@override@JsonKey() final  bool supportsUpcomingReleases;
@override@JsonKey() final  bool supportsWorkCompanionMetadata;
@override@JsonKey() final  bool supportsAlternateRecordings;
@override@JsonKey() final  bool supportsMultipleLibraries;
@override@JsonKey() final  bool supportsDynamicShelves;
@override@JsonKey() final  PaginationMode paginationMode;

/// Create a copy of BrowseCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrowseCapabilitiesCopyWith<_BrowseCapabilities> get copyWith => __$BrowseCapabilitiesCopyWithImpl<_BrowseCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrowseCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrowseCapabilities&&const DeepCollectionEquality().equals(other.supportedItemSorts, _supportedItemSorts)&&const DeepCollectionEquality().equals(other.ruleFields, _ruleFields)&&const DeepCollectionEquality().equals(other.supportedFacets, _supportedFacets)&&const DeepCollectionEquality().equals(other.supportedFilterGroups, _supportedFilterGroups)&&const DeepCollectionEquality().equals(other.supportedAuthorSorts, _supportedAuthorSorts)&&const DeepCollectionEquality().equals(other.supportedSeriesSorts, _supportedSeriesSorts)&&(identical(other.supportsSortDirectionToggle, supportsSortDirectionToggle) || other.supportsSortDirectionToggle == supportsSortDirectionToggle)&&(identical(other.supportsIssuesFilter, supportsIssuesFilter) || other.supportsIssuesFilter == supportsIssuesFilter)&&(identical(other.supportsFeedOpenFilter, supportsFeedOpenFilter) || other.supportsFeedOpenFilter == supportsFeedOpenFilter)&&(identical(other.supportsCollectionCovers, supportsCollectionCovers) || other.supportsCollectionCovers == supportsCollectionCovers)&&(identical(other.supportsAuthorImages, supportsAuthorImages) || other.supportsAuthorImages == supportsAuthorImages)&&(identical(other.supportsCollectionManagement, supportsCollectionManagement) || other.supportsCollectionManagement == supportsCollectionManagement)&&(identical(other.supportsPlaylistManagement, supportsPlaylistManagement) || other.supportsPlaylistManagement == supportsPlaylistManagement)&&(identical(other.supportsSeriesRename, supportsSeriesRename) || other.supportsSeriesRename == supportsSeriesRename)&&(identical(other.supportsAuthorCleanup, supportsAuthorCleanup) || other.supportsAuthorCleanup == supportsAuthorCleanup)&&(identical(other.supportsPersonalizedShelves, supportsPersonalizedShelves) || other.supportsPersonalizedShelves == supportsPersonalizedShelves)&&(identical(other.supportsSearch, supportsSearch) || other.supportsSearch == supportsSearch)&&(identical(other.supportsServerFiltering, supportsServerFiltering) || other.supportsServerFiltering == supportsServerFiltering)&&(identical(other.supportsServerSorting, supportsServerSorting) || other.supportsServerSorting == supportsServerSorting)&&(identical(other.supportsCollapseSeries, supportsCollapseSeries) || other.supportsCollapseSeries == supportsCollapseSeries)&&(identical(other.supportsAuthors, supportsAuthors) || other.supportsAuthors == supportsAuthors)&&(identical(other.supportsSeries, supportsSeries) || other.supportsSeries == supportsSeries)&&(identical(other.supportsNarrators, supportsNarrators) || other.supportsNarrators == supportsNarrators)&&(identical(other.supportsCollections, supportsCollections) || other.supportsCollections == supportsCollections)&&(identical(other.supportsPlaylists, supportsPlaylists) || other.supportsPlaylists == supportsPlaylists)&&(identical(other.supportsLatestEpisodes, supportsLatestEpisodes) || other.supportsLatestEpisodes == supportsLatestEpisodes)&&(identical(other.supportsFilesystemBrowse, supportsFilesystemBrowse) || other.supportsFilesystemBrowse == supportsFilesystemBrowse)&&(identical(other.supportsFavourites, supportsFavourites) || other.supportsFavourites == supportsFavourites)&&(identical(other.supportsNextItemRecommendation, supportsNextItemRecommendation) || other.supportsNextItemRecommendation == supportsNextItemRecommendation)&&(identical(other.supportsUpcomingReleases, supportsUpcomingReleases) || other.supportsUpcomingReleases == supportsUpcomingReleases)&&(identical(other.supportsWorkCompanionMetadata, supportsWorkCompanionMetadata) || other.supportsWorkCompanionMetadata == supportsWorkCompanionMetadata)&&(identical(other.supportsAlternateRecordings, supportsAlternateRecordings) || other.supportsAlternateRecordings == supportsAlternateRecordings)&&(identical(other.supportsMultipleLibraries, supportsMultipleLibraries) || other.supportsMultipleLibraries == supportsMultipleLibraries)&&(identical(other.supportsDynamicShelves, supportsDynamicShelves) || other.supportsDynamicShelves == supportsDynamicShelves)&&(identical(other.paginationMode, paginationMode) || other.paginationMode == paginationMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_supportedItemSorts),const DeepCollectionEquality().hash(_ruleFields),const DeepCollectionEquality().hash(_supportedFacets),const DeepCollectionEquality().hash(_supportedFilterGroups),const DeepCollectionEquality().hash(_supportedAuthorSorts),const DeepCollectionEquality().hash(_supportedSeriesSorts),supportsSortDirectionToggle,supportsIssuesFilter,supportsFeedOpenFilter,supportsCollectionCovers,supportsAuthorImages,supportsCollectionManagement,supportsPlaylistManagement,supportsSeriesRename,supportsAuthorCleanup,supportsPersonalizedShelves,supportsSearch,supportsServerFiltering,supportsServerSorting,supportsCollapseSeries,supportsAuthors,supportsSeries,supportsNarrators,supportsCollections,supportsPlaylists,supportsLatestEpisodes,supportsFilesystemBrowse,supportsFavourites,supportsNextItemRecommendation,supportsUpcomingReleases,supportsWorkCompanionMetadata,supportsAlternateRecordings,supportsMultipleLibraries,supportsDynamicShelves,paginationMode]);
}

@override
String toString() {
    return 'BrowseCapabilities(supportedItemSorts: $supportedItemSorts, ruleFields: $ruleFields, supportedFacets: $supportedFacets, supportedFilterGroups: $supportedFilterGroups, supportedAuthorSorts: $supportedAuthorSorts, supportedSeriesSorts: $supportedSeriesSorts, supportsSortDirectionToggle: $supportsSortDirectionToggle, supportsIssuesFilter: $supportsIssuesFilter, supportsFeedOpenFilter: $supportsFeedOpenFilter, supportsCollectionCovers: $supportsCollectionCovers, supportsAuthorImages: $supportsAuthorImages, supportsCollectionManagement: $supportsCollectionManagement, supportsPlaylistManagement: $supportsPlaylistManagement, supportsSeriesRename: $supportsSeriesRename, supportsAuthorCleanup: $supportsAuthorCleanup, supportsPersonalizedShelves: $supportsPersonalizedShelves, supportsSearch: $supportsSearch, supportsServerFiltering: $supportsServerFiltering, supportsServerSorting: $supportsServerSorting, supportsCollapseSeries: $supportsCollapseSeries, supportsAuthors: $supportsAuthors, supportsSeries: $supportsSeries, supportsNarrators: $supportsNarrators, supportsCollections: $supportsCollections, supportsPlaylists: $supportsPlaylists, supportsLatestEpisodes: $supportsLatestEpisodes, supportsFilesystemBrowse: $supportsFilesystemBrowse, supportsFavourites: $supportsFavourites, supportsNextItemRecommendation: $supportsNextItemRecommendation, supportsUpcomingReleases: $supportsUpcomingReleases, supportsWorkCompanionMetadata: $supportsWorkCompanionMetadata, supportsAlternateRecordings: $supportsAlternateRecordings, supportsMultipleLibraries: $supportsMultipleLibraries, supportsDynamicShelves: $supportsDynamicShelves, paginationMode: $paginationMode)';
}


}

/// @nodoc
abstract mixin class _$BrowseCapabilitiesCopyWith<$Res> implements $BrowseCapabilitiesCopyWith<$Res> {
  factory _$BrowseCapabilitiesCopyWith(_BrowseCapabilities value, $Res Function(_BrowseCapabilities) _then) = __$BrowseCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 Set<LibrarySortField> supportedItemSorts, Set<RuleField> ruleFields, Set<LibraryFacet> supportedFacets, Set<LibraryFilterGroup> supportedFilterGroups, Set<AuthorSortField> supportedAuthorSorts, Set<SeriesSortField> supportedSeriesSorts, bool supportsSortDirectionToggle, bool supportsIssuesFilter, bool supportsFeedOpenFilter, bool supportsCollectionCovers, bool supportsAuthorImages, bool supportsCollectionManagement, bool supportsPlaylistManagement, bool supportsSeriesRename, bool supportsAuthorCleanup, bool supportsPersonalizedShelves, bool supportsSearch, bool supportsServerFiltering, bool supportsServerSorting, bool supportsCollapseSeries, bool supportsAuthors, bool supportsSeries, bool supportsNarrators, bool supportsCollections, bool supportsPlaylists, bool supportsLatestEpisodes, bool supportsFilesystemBrowse, bool supportsFavourites, bool supportsNextItemRecommendation, bool supportsUpcomingReleases, bool supportsWorkCompanionMetadata, bool supportsAlternateRecordings, bool supportsMultipleLibraries, bool supportsDynamicShelves, PaginationMode paginationMode
});




}
/// @nodoc
class __$BrowseCapabilitiesCopyWithImpl<$Res>
    implements _$BrowseCapabilitiesCopyWith<$Res> {
  __$BrowseCapabilitiesCopyWithImpl(this._self, this._then);

  final _BrowseCapabilities _self;
  final $Res Function(_BrowseCapabilities) _then;

/// Create a copy of BrowseCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? supportedItemSorts = null,Object? ruleFields = null,Object? supportedFacets = null,Object? supportedFilterGroups = null,Object? supportedAuthorSorts = null,Object? supportedSeriesSorts = null,Object? supportsSortDirectionToggle = null,Object? supportsIssuesFilter = null,Object? supportsFeedOpenFilter = null,Object? supportsCollectionCovers = null,Object? supportsAuthorImages = null,Object? supportsCollectionManagement = null,Object? supportsPlaylistManagement = null,Object? supportsSeriesRename = null,Object? supportsAuthorCleanup = null,Object? supportsPersonalizedShelves = null,Object? supportsSearch = null,Object? supportsServerFiltering = null,Object? supportsServerSorting = null,Object? supportsCollapseSeries = null,Object? supportsAuthors = null,Object? supportsSeries = null,Object? supportsNarrators = null,Object? supportsCollections = null,Object? supportsPlaylists = null,Object? supportsLatestEpisodes = null,Object? supportsFilesystemBrowse = null,Object? supportsFavourites = null,Object? supportsNextItemRecommendation = null,Object? supportsUpcomingReleases = null,Object? supportsWorkCompanionMetadata = null,Object? supportsAlternateRecordings = null,Object? supportsMultipleLibraries = null,Object? supportsDynamicShelves = null,Object? paginationMode = null,}) {
  return _then(_BrowseCapabilities(
supportedItemSorts: null == supportedItemSorts ? _self._supportedItemSorts : supportedItemSorts // ignore: cast_nullable_to_non_nullable
as Set<LibrarySortField>,ruleFields: null == ruleFields ? _self._ruleFields : ruleFields // ignore: cast_nullable_to_non_nullable
as Set<RuleField>,supportedFacets: null == supportedFacets ? _self._supportedFacets : supportedFacets // ignore: cast_nullable_to_non_nullable
as Set<LibraryFacet>,supportedFilterGroups: null == supportedFilterGroups ? _self._supportedFilterGroups : supportedFilterGroups // ignore: cast_nullable_to_non_nullable
as Set<LibraryFilterGroup>,supportedAuthorSorts: null == supportedAuthorSorts ? _self._supportedAuthorSorts : supportedAuthorSorts // ignore: cast_nullable_to_non_nullable
as Set<AuthorSortField>,supportedSeriesSorts: null == supportedSeriesSorts ? _self._supportedSeriesSorts : supportedSeriesSorts // ignore: cast_nullable_to_non_nullable
as Set<SeriesSortField>,supportsSortDirectionToggle: null == supportsSortDirectionToggle ? _self.supportsSortDirectionToggle : supportsSortDirectionToggle // ignore: cast_nullable_to_non_nullable
as bool,supportsIssuesFilter: null == supportsIssuesFilter ? _self.supportsIssuesFilter : supportsIssuesFilter // ignore: cast_nullable_to_non_nullable
as bool,supportsFeedOpenFilter: null == supportsFeedOpenFilter ? _self.supportsFeedOpenFilter : supportsFeedOpenFilter // ignore: cast_nullable_to_non_nullable
as bool,supportsCollectionCovers: null == supportsCollectionCovers ? _self.supportsCollectionCovers : supportsCollectionCovers // ignore: cast_nullable_to_non_nullable
as bool,supportsAuthorImages: null == supportsAuthorImages ? _self.supportsAuthorImages : supportsAuthorImages // ignore: cast_nullable_to_non_nullable
as bool,supportsCollectionManagement: null == supportsCollectionManagement ? _self.supportsCollectionManagement : supportsCollectionManagement // ignore: cast_nullable_to_non_nullable
as bool,supportsPlaylistManagement: null == supportsPlaylistManagement ? _self.supportsPlaylistManagement : supportsPlaylistManagement // ignore: cast_nullable_to_non_nullable
as bool,supportsSeriesRename: null == supportsSeriesRename ? _self.supportsSeriesRename : supportsSeriesRename // ignore: cast_nullable_to_non_nullable
as bool,supportsAuthorCleanup: null == supportsAuthorCleanup ? _self.supportsAuthorCleanup : supportsAuthorCleanup // ignore: cast_nullable_to_non_nullable
as bool,supportsPersonalizedShelves: null == supportsPersonalizedShelves ? _self.supportsPersonalizedShelves : supportsPersonalizedShelves // ignore: cast_nullable_to_non_nullable
as bool,supportsSearch: null == supportsSearch ? _self.supportsSearch : supportsSearch // ignore: cast_nullable_to_non_nullable
as bool,supportsServerFiltering: null == supportsServerFiltering ? _self.supportsServerFiltering : supportsServerFiltering // ignore: cast_nullable_to_non_nullable
as bool,supportsServerSorting: null == supportsServerSorting ? _self.supportsServerSorting : supportsServerSorting // ignore: cast_nullable_to_non_nullable
as bool,supportsCollapseSeries: null == supportsCollapseSeries ? _self.supportsCollapseSeries : supportsCollapseSeries // ignore: cast_nullable_to_non_nullable
as bool,supportsAuthors: null == supportsAuthors ? _self.supportsAuthors : supportsAuthors // ignore: cast_nullable_to_non_nullable
as bool,supportsSeries: null == supportsSeries ? _self.supportsSeries : supportsSeries // ignore: cast_nullable_to_non_nullable
as bool,supportsNarrators: null == supportsNarrators ? _self.supportsNarrators : supportsNarrators // ignore: cast_nullable_to_non_nullable
as bool,supportsCollections: null == supportsCollections ? _self.supportsCollections : supportsCollections // ignore: cast_nullable_to_non_nullable
as bool,supportsPlaylists: null == supportsPlaylists ? _self.supportsPlaylists : supportsPlaylists // ignore: cast_nullable_to_non_nullable
as bool,supportsLatestEpisodes: null == supportsLatestEpisodes ? _self.supportsLatestEpisodes : supportsLatestEpisodes // ignore: cast_nullable_to_non_nullable
as bool,supportsFilesystemBrowse: null == supportsFilesystemBrowse ? _self.supportsFilesystemBrowse : supportsFilesystemBrowse // ignore: cast_nullable_to_non_nullable
as bool,supportsFavourites: null == supportsFavourites ? _self.supportsFavourites : supportsFavourites // ignore: cast_nullable_to_non_nullable
as bool,supportsNextItemRecommendation: null == supportsNextItemRecommendation ? _self.supportsNextItemRecommendation : supportsNextItemRecommendation // ignore: cast_nullable_to_non_nullable
as bool,supportsUpcomingReleases: null == supportsUpcomingReleases ? _self.supportsUpcomingReleases : supportsUpcomingReleases // ignore: cast_nullable_to_non_nullable
as bool,supportsWorkCompanionMetadata: null == supportsWorkCompanionMetadata ? _self.supportsWorkCompanionMetadata : supportsWorkCompanionMetadata // ignore: cast_nullable_to_non_nullable
as bool,supportsAlternateRecordings: null == supportsAlternateRecordings ? _self.supportsAlternateRecordings : supportsAlternateRecordings // ignore: cast_nullable_to_non_nullable
as bool,supportsMultipleLibraries: null == supportsMultipleLibraries ? _self.supportsMultipleLibraries : supportsMultipleLibraries // ignore: cast_nullable_to_non_nullable
as bool,supportsDynamicShelves: null == supportsDynamicShelves ? _self.supportsDynamicShelves : supportsDynamicShelves // ignore: cast_nullable_to_non_nullable
as bool,paginationMode: null == paginationMode ? _self.paginationMode : paginationMode // ignore: cast_nullable_to_non_nullable
as PaginationMode,
  ));
}


}


/// @nodoc
mixin _$PlaybackCapabilities {

 bool get supportsStreaming; bool get supportsDirectPlay; bool get supportsTranscoding; bool get supportsServerPlaybackSessions; bool get supportsChapters; bool get supportsProgressSync; bool get supportsBulkProgressSync; ProgressSyncMode get progressSyncMode; bool get supportsBookmarks; bool get supportsBookmarkLabels; bool get supportsReaderAnnotationsSync; bool get supportsListeningStats; bool get supportsListeningSessionsHistory; bool get supportsDownloads; bool get supportsRatingDimensions; bool get supportsItemRatings; bool get supportsServerPlayQueue; bool get supportsListeningGoals; bool get supportsYearInReview; bool get supportsDeleteListeningSession; bool get supportsProgressEdit; bool get supportsCastTokens; bool get supportsPodcastDiscovery; bool get supportsPodcastSubscription; bool get supportsEreaderDelivery;
/// Create a copy of PlaybackCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackCapabilitiesCopyWith<PlaybackCapabilities> get copyWith => _$PlaybackCapabilitiesCopyWithImpl<PlaybackCapabilities>(this as PlaybackCapabilities, _$identity);

  /// Serializes this PlaybackCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaybackCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackCapabilities&&(identical(other.supportsStreaming, _this.supportsStreaming) || other.supportsStreaming == _this.supportsStreaming)&&(identical(other.supportsDirectPlay, _this.supportsDirectPlay) || other.supportsDirectPlay == _this.supportsDirectPlay)&&(identical(other.supportsTranscoding, _this.supportsTranscoding) || other.supportsTranscoding == _this.supportsTranscoding)&&(identical(other.supportsServerPlaybackSessions, _this.supportsServerPlaybackSessions) || other.supportsServerPlaybackSessions == _this.supportsServerPlaybackSessions)&&(identical(other.supportsChapters, _this.supportsChapters) || other.supportsChapters == _this.supportsChapters)&&(identical(other.supportsProgressSync, _this.supportsProgressSync) || other.supportsProgressSync == _this.supportsProgressSync)&&(identical(other.supportsBulkProgressSync, _this.supportsBulkProgressSync) || other.supportsBulkProgressSync == _this.supportsBulkProgressSync)&&(identical(other.progressSyncMode, _this.progressSyncMode) || other.progressSyncMode == _this.progressSyncMode)&&(identical(other.supportsBookmarks, _this.supportsBookmarks) || other.supportsBookmarks == _this.supportsBookmarks)&&(identical(other.supportsBookmarkLabels, _this.supportsBookmarkLabels) || other.supportsBookmarkLabels == _this.supportsBookmarkLabels)&&(identical(other.supportsReaderAnnotationsSync, _this.supportsReaderAnnotationsSync) || other.supportsReaderAnnotationsSync == _this.supportsReaderAnnotationsSync)&&(identical(other.supportsListeningStats, _this.supportsListeningStats) || other.supportsListeningStats == _this.supportsListeningStats)&&(identical(other.supportsListeningSessionsHistory, _this.supportsListeningSessionsHistory) || other.supportsListeningSessionsHistory == _this.supportsListeningSessionsHistory)&&(identical(other.supportsDownloads, _this.supportsDownloads) || other.supportsDownloads == _this.supportsDownloads)&&(identical(other.supportsRatingDimensions, _this.supportsRatingDimensions) || other.supportsRatingDimensions == _this.supportsRatingDimensions)&&(identical(other.supportsItemRatings, _this.supportsItemRatings) || other.supportsItemRatings == _this.supportsItemRatings)&&(identical(other.supportsServerPlayQueue, _this.supportsServerPlayQueue) || other.supportsServerPlayQueue == _this.supportsServerPlayQueue)&&(identical(other.supportsListeningGoals, _this.supportsListeningGoals) || other.supportsListeningGoals == _this.supportsListeningGoals)&&(identical(other.supportsYearInReview, _this.supportsYearInReview) || other.supportsYearInReview == _this.supportsYearInReview)&&(identical(other.supportsDeleteListeningSession, _this.supportsDeleteListeningSession) || other.supportsDeleteListeningSession == _this.supportsDeleteListeningSession)&&(identical(other.supportsProgressEdit, _this.supportsProgressEdit) || other.supportsProgressEdit == _this.supportsProgressEdit)&&(identical(other.supportsCastTokens, _this.supportsCastTokens) || other.supportsCastTokens == _this.supportsCastTokens)&&(identical(other.supportsPodcastDiscovery, _this.supportsPodcastDiscovery) || other.supportsPodcastDiscovery == _this.supportsPodcastDiscovery)&&(identical(other.supportsPodcastSubscription, _this.supportsPodcastSubscription) || other.supportsPodcastSubscription == _this.supportsPodcastSubscription)&&(identical(other.supportsEreaderDelivery, _this.supportsEreaderDelivery) || other.supportsEreaderDelivery == _this.supportsEreaderDelivery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaybackCapabilities;
  return Object.hashAll([runtimeType,_this.supportsStreaming,_this.supportsDirectPlay,_this.supportsTranscoding,_this.supportsServerPlaybackSessions,_this.supportsChapters,_this.supportsProgressSync,_this.supportsBulkProgressSync,_this.progressSyncMode,_this.supportsBookmarks,_this.supportsBookmarkLabels,_this.supportsReaderAnnotationsSync,_this.supportsListeningStats,_this.supportsListeningSessionsHistory,_this.supportsDownloads,_this.supportsRatingDimensions,_this.supportsItemRatings,_this.supportsServerPlayQueue,_this.supportsListeningGoals,_this.supportsYearInReview,_this.supportsDeleteListeningSession,_this.supportsProgressEdit,_this.supportsCastTokens,_this.supportsPodcastDiscovery,_this.supportsPodcastSubscription,_this.supportsEreaderDelivery]);
}

@override
String toString() {
  final _this = this as PlaybackCapabilities;
  return 'PlaybackCapabilities(supportsStreaming: ${_this.supportsStreaming}, supportsDirectPlay: ${_this.supportsDirectPlay}, supportsTranscoding: ${_this.supportsTranscoding}, supportsServerPlaybackSessions: ${_this.supportsServerPlaybackSessions}, supportsChapters: ${_this.supportsChapters}, supportsProgressSync: ${_this.supportsProgressSync}, supportsBulkProgressSync: ${_this.supportsBulkProgressSync}, progressSyncMode: ${_this.progressSyncMode}, supportsBookmarks: ${_this.supportsBookmarks}, supportsBookmarkLabels: ${_this.supportsBookmarkLabels}, supportsReaderAnnotationsSync: ${_this.supportsReaderAnnotationsSync}, supportsListeningStats: ${_this.supportsListeningStats}, supportsListeningSessionsHistory: ${_this.supportsListeningSessionsHistory}, supportsDownloads: ${_this.supportsDownloads}, supportsRatingDimensions: ${_this.supportsRatingDimensions}, supportsItemRatings: ${_this.supportsItemRatings}, supportsServerPlayQueue: ${_this.supportsServerPlayQueue}, supportsListeningGoals: ${_this.supportsListeningGoals}, supportsYearInReview: ${_this.supportsYearInReview}, supportsDeleteListeningSession: ${_this.supportsDeleteListeningSession}, supportsProgressEdit: ${_this.supportsProgressEdit}, supportsCastTokens: ${_this.supportsCastTokens}, supportsPodcastDiscovery: ${_this.supportsPodcastDiscovery}, supportsPodcastSubscription: ${_this.supportsPodcastSubscription}, supportsEreaderDelivery: ${_this.supportsEreaderDelivery})';
}


}

/// @nodoc
abstract mixin class $PlaybackCapabilitiesCopyWith<$Res>  {
  factory $PlaybackCapabilitiesCopyWith(PlaybackCapabilities value, $Res Function(PlaybackCapabilities) _then) = _$PlaybackCapabilitiesCopyWithImpl;
@useResult
$Res call({
 bool supportsStreaming, bool supportsDirectPlay, bool supportsTranscoding, bool supportsServerPlaybackSessions, bool supportsChapters, bool supportsProgressSync, bool supportsBulkProgressSync, ProgressSyncMode progressSyncMode, bool supportsBookmarks, bool supportsBookmarkLabels, bool supportsReaderAnnotationsSync, bool supportsListeningStats, bool supportsListeningSessionsHistory, bool supportsDownloads, bool supportsRatingDimensions, bool supportsItemRatings, bool supportsServerPlayQueue, bool supportsListeningGoals, bool supportsYearInReview, bool supportsDeleteListeningSession, bool supportsProgressEdit, bool supportsCastTokens, bool supportsPodcastDiscovery, bool supportsPodcastSubscription, bool supportsEreaderDelivery
});




}
/// @nodoc
class _$PlaybackCapabilitiesCopyWithImpl<$Res>
    implements $PlaybackCapabilitiesCopyWith<$Res> {
  _$PlaybackCapabilitiesCopyWithImpl(this._self, this._then);

  final PlaybackCapabilities _self;
  final $Res Function(PlaybackCapabilities) _then;

/// Create a copy of PlaybackCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? supportsStreaming = null,Object? supportsDirectPlay = null,Object? supportsTranscoding = null,Object? supportsServerPlaybackSessions = null,Object? supportsChapters = null,Object? supportsProgressSync = null,Object? supportsBulkProgressSync = null,Object? progressSyncMode = null,Object? supportsBookmarks = null,Object? supportsBookmarkLabels = null,Object? supportsReaderAnnotationsSync = null,Object? supportsListeningStats = null,Object? supportsListeningSessionsHistory = null,Object? supportsDownloads = null,Object? supportsRatingDimensions = null,Object? supportsItemRatings = null,Object? supportsServerPlayQueue = null,Object? supportsListeningGoals = null,Object? supportsYearInReview = null,Object? supportsDeleteListeningSession = null,Object? supportsProgressEdit = null,Object? supportsCastTokens = null,Object? supportsPodcastDiscovery = null,Object? supportsPodcastSubscription = null,Object? supportsEreaderDelivery = null,}) {
  return _then(PlaybackCapabilities(
supportsStreaming: null == supportsStreaming ? _self.supportsStreaming : supportsStreaming // ignore: cast_nullable_to_non_nullable
as bool,supportsDirectPlay: null == supportsDirectPlay ? _self.supportsDirectPlay : supportsDirectPlay // ignore: cast_nullable_to_non_nullable
as bool,supportsTranscoding: null == supportsTranscoding ? _self.supportsTranscoding : supportsTranscoding // ignore: cast_nullable_to_non_nullable
as bool,supportsServerPlaybackSessions: null == supportsServerPlaybackSessions ? _self.supportsServerPlaybackSessions : supportsServerPlaybackSessions // ignore: cast_nullable_to_non_nullable
as bool,supportsChapters: null == supportsChapters ? _self.supportsChapters : supportsChapters // ignore: cast_nullable_to_non_nullable
as bool,supportsProgressSync: null == supportsProgressSync ? _self.supportsProgressSync : supportsProgressSync // ignore: cast_nullable_to_non_nullable
as bool,supportsBulkProgressSync: null == supportsBulkProgressSync ? _self.supportsBulkProgressSync : supportsBulkProgressSync // ignore: cast_nullable_to_non_nullable
as bool,progressSyncMode: null == progressSyncMode ? _self.progressSyncMode : progressSyncMode // ignore: cast_nullable_to_non_nullable
as ProgressSyncMode,supportsBookmarks: null == supportsBookmarks ? _self.supportsBookmarks : supportsBookmarks // ignore: cast_nullable_to_non_nullable
as bool,supportsBookmarkLabels: null == supportsBookmarkLabels ? _self.supportsBookmarkLabels : supportsBookmarkLabels // ignore: cast_nullable_to_non_nullable
as bool,supportsReaderAnnotationsSync: null == supportsReaderAnnotationsSync ? _self.supportsReaderAnnotationsSync : supportsReaderAnnotationsSync // ignore: cast_nullable_to_non_nullable
as bool,supportsListeningStats: null == supportsListeningStats ? _self.supportsListeningStats : supportsListeningStats // ignore: cast_nullable_to_non_nullable
as bool,supportsListeningSessionsHistory: null == supportsListeningSessionsHistory ? _self.supportsListeningSessionsHistory : supportsListeningSessionsHistory // ignore: cast_nullable_to_non_nullable
as bool,supportsDownloads: null == supportsDownloads ? _self.supportsDownloads : supportsDownloads // ignore: cast_nullable_to_non_nullable
as bool,supportsRatingDimensions: null == supportsRatingDimensions ? _self.supportsRatingDimensions : supportsRatingDimensions // ignore: cast_nullable_to_non_nullable
as bool,supportsItemRatings: null == supportsItemRatings ? _self.supportsItemRatings : supportsItemRatings // ignore: cast_nullable_to_non_nullable
as bool,supportsServerPlayQueue: null == supportsServerPlayQueue ? _self.supportsServerPlayQueue : supportsServerPlayQueue // ignore: cast_nullable_to_non_nullable
as bool,supportsListeningGoals: null == supportsListeningGoals ? _self.supportsListeningGoals : supportsListeningGoals // ignore: cast_nullable_to_non_nullable
as bool,supportsYearInReview: null == supportsYearInReview ? _self.supportsYearInReview : supportsYearInReview // ignore: cast_nullable_to_non_nullable
as bool,supportsDeleteListeningSession: null == supportsDeleteListeningSession ? _self.supportsDeleteListeningSession : supportsDeleteListeningSession // ignore: cast_nullable_to_non_nullable
as bool,supportsProgressEdit: null == supportsProgressEdit ? _self.supportsProgressEdit : supportsProgressEdit // ignore: cast_nullable_to_non_nullable
as bool,supportsCastTokens: null == supportsCastTokens ? _self.supportsCastTokens : supportsCastTokens // ignore: cast_nullable_to_non_nullable
as bool,supportsPodcastDiscovery: null == supportsPodcastDiscovery ? _self.supportsPodcastDiscovery : supportsPodcastDiscovery // ignore: cast_nullable_to_non_nullable
as bool,supportsPodcastSubscription: null == supportsPodcastSubscription ? _self.supportsPodcastSubscription : supportsPodcastSubscription // ignore: cast_nullable_to_non_nullable
as bool,supportsEreaderDelivery: null == supportsEreaderDelivery ? _self.supportsEreaderDelivery : supportsEreaderDelivery // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaybackCapabilities].
extension PlaybackCapabilitiesPatterns on PlaybackCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _PlaybackCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _PlaybackCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool supportsStreaming,  bool supportsDirectPlay,  bool supportsTranscoding,  bool supportsServerPlaybackSessions,  bool supportsChapters,  bool supportsProgressSync,  bool supportsBulkProgressSync,  ProgressSyncMode progressSyncMode,  bool supportsBookmarks,  bool supportsBookmarkLabels,  bool supportsReaderAnnotationsSync,  bool supportsListeningStats,  bool supportsListeningSessionsHistory,  bool supportsDownloads,  bool supportsRatingDimensions,  bool supportsItemRatings,  bool supportsServerPlayQueue,  bool supportsListeningGoals,  bool supportsYearInReview,  bool supportsDeleteListeningSession,  bool supportsProgressEdit,  bool supportsCastTokens,  bool supportsPodcastDiscovery,  bool supportsPodcastSubscription,  bool supportsEreaderDelivery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackCapabilities() when $default != null:
return $default(_that.supportsStreaming,_that.supportsDirectPlay,_that.supportsTranscoding,_that.supportsServerPlaybackSessions,_that.supportsChapters,_that.supportsProgressSync,_that.supportsBulkProgressSync,_that.progressSyncMode,_that.supportsBookmarks,_that.supportsBookmarkLabels,_that.supportsReaderAnnotationsSync,_that.supportsListeningStats,_that.supportsListeningSessionsHistory,_that.supportsDownloads,_that.supportsRatingDimensions,_that.supportsItemRatings,_that.supportsServerPlayQueue,_that.supportsListeningGoals,_that.supportsYearInReview,_that.supportsDeleteListeningSession,_that.supportsProgressEdit,_that.supportsCastTokens,_that.supportsPodcastDiscovery,_that.supportsPodcastSubscription,_that.supportsEreaderDelivery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool supportsStreaming,  bool supportsDirectPlay,  bool supportsTranscoding,  bool supportsServerPlaybackSessions,  bool supportsChapters,  bool supportsProgressSync,  bool supportsBulkProgressSync,  ProgressSyncMode progressSyncMode,  bool supportsBookmarks,  bool supportsBookmarkLabels,  bool supportsReaderAnnotationsSync,  bool supportsListeningStats,  bool supportsListeningSessionsHistory,  bool supportsDownloads,  bool supportsRatingDimensions,  bool supportsItemRatings,  bool supportsServerPlayQueue,  bool supportsListeningGoals,  bool supportsYearInReview,  bool supportsDeleteListeningSession,  bool supportsProgressEdit,  bool supportsCastTokens,  bool supportsPodcastDiscovery,  bool supportsPodcastSubscription,  bool supportsEreaderDelivery)  $default,) {final _that = this;
switch (_that) {
case _PlaybackCapabilities():
return $default(_that.supportsStreaming,_that.supportsDirectPlay,_that.supportsTranscoding,_that.supportsServerPlaybackSessions,_that.supportsChapters,_that.supportsProgressSync,_that.supportsBulkProgressSync,_that.progressSyncMode,_that.supportsBookmarks,_that.supportsBookmarkLabels,_that.supportsReaderAnnotationsSync,_that.supportsListeningStats,_that.supportsListeningSessionsHistory,_that.supportsDownloads,_that.supportsRatingDimensions,_that.supportsItemRatings,_that.supportsServerPlayQueue,_that.supportsListeningGoals,_that.supportsYearInReview,_that.supportsDeleteListeningSession,_that.supportsProgressEdit,_that.supportsCastTokens,_that.supportsPodcastDiscovery,_that.supportsPodcastSubscription,_that.supportsEreaderDelivery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool supportsStreaming,  bool supportsDirectPlay,  bool supportsTranscoding,  bool supportsServerPlaybackSessions,  bool supportsChapters,  bool supportsProgressSync,  bool supportsBulkProgressSync,  ProgressSyncMode progressSyncMode,  bool supportsBookmarks,  bool supportsBookmarkLabels,  bool supportsReaderAnnotationsSync,  bool supportsListeningStats,  bool supportsListeningSessionsHistory,  bool supportsDownloads,  bool supportsRatingDimensions,  bool supportsItemRatings,  bool supportsServerPlayQueue,  bool supportsListeningGoals,  bool supportsYearInReview,  bool supportsDeleteListeningSession,  bool supportsProgressEdit,  bool supportsCastTokens,  bool supportsPodcastDiscovery,  bool supportsPodcastSubscription,  bool supportsEreaderDelivery)?  $default,) {final _that = this;
switch (_that) {
case _PlaybackCapabilities() when $default != null:
return $default(_that.supportsStreaming,_that.supportsDirectPlay,_that.supportsTranscoding,_that.supportsServerPlaybackSessions,_that.supportsChapters,_that.supportsProgressSync,_that.supportsBulkProgressSync,_that.progressSyncMode,_that.supportsBookmarks,_that.supportsBookmarkLabels,_that.supportsReaderAnnotationsSync,_that.supportsListeningStats,_that.supportsListeningSessionsHistory,_that.supportsDownloads,_that.supportsRatingDimensions,_that.supportsItemRatings,_that.supportsServerPlayQueue,_that.supportsListeningGoals,_that.supportsYearInReview,_that.supportsDeleteListeningSession,_that.supportsProgressEdit,_that.supportsCastTokens,_that.supportsPodcastDiscovery,_that.supportsPodcastSubscription,_that.supportsEreaderDelivery);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaybackCapabilities implements PlaybackCapabilities {
  const _PlaybackCapabilities({this.supportsStreaming = true, this.supportsDirectPlay = true, this.supportsTranscoding = false, this.supportsServerPlaybackSessions = false, this.supportsChapters = false, this.supportsProgressSync = false, this.supportsBulkProgressSync = true, this.progressSyncMode = ProgressSyncMode.readOnly, this.supportsBookmarks = false, this.supportsBookmarkLabels = false, this.supportsReaderAnnotationsSync = false, this.supportsListeningStats = false, this.supportsListeningSessionsHistory = false, this.supportsDownloads = false, this.supportsRatingDimensions = false, this.supportsItemRatings = false, this.supportsServerPlayQueue = false, this.supportsListeningGoals = false, this.supportsYearInReview = false, this.supportsDeleteListeningSession = false, this.supportsProgressEdit = false, this.supportsCastTokens = false, this.supportsPodcastDiscovery = false, this.supportsPodcastSubscription = false, this.supportsEreaderDelivery = false});
  factory _PlaybackCapabilities.fromJson(Map<String, dynamic> json) => _$PlaybackCapabilitiesFromJson(json);

@override@JsonKey() final  bool supportsStreaming;
@override@JsonKey() final  bool supportsDirectPlay;
@override@JsonKey() final  bool supportsTranscoding;
@override@JsonKey() final  bool supportsServerPlaybackSessions;
@override@JsonKey() final  bool supportsChapters;
@override@JsonKey() final  bool supportsProgressSync;
@override@JsonKey() final  bool supportsBulkProgressSync;
@override@JsonKey() final  ProgressSyncMode progressSyncMode;
@override@JsonKey() final  bool supportsBookmarks;
@override@JsonKey() final  bool supportsBookmarkLabels;
@override@JsonKey() final  bool supportsReaderAnnotationsSync;
@override@JsonKey() final  bool supportsListeningStats;
@override@JsonKey() final  bool supportsListeningSessionsHistory;
@override@JsonKey() final  bool supportsDownloads;
@override@JsonKey() final  bool supportsRatingDimensions;
@override@JsonKey() final  bool supportsItemRatings;
@override@JsonKey() final  bool supportsServerPlayQueue;
@override@JsonKey() final  bool supportsListeningGoals;
@override@JsonKey() final  bool supportsYearInReview;
@override@JsonKey() final  bool supportsDeleteListeningSession;
@override@JsonKey() final  bool supportsProgressEdit;
@override@JsonKey() final  bool supportsCastTokens;
@override@JsonKey() final  bool supportsPodcastDiscovery;
@override@JsonKey() final  bool supportsPodcastSubscription;
@override@JsonKey() final  bool supportsEreaderDelivery;

/// Create a copy of PlaybackCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackCapabilitiesCopyWith<_PlaybackCapabilities> get copyWith => __$PlaybackCapabilitiesCopyWithImpl<_PlaybackCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackCapabilities&&(identical(other.supportsStreaming, supportsStreaming) || other.supportsStreaming == supportsStreaming)&&(identical(other.supportsDirectPlay, supportsDirectPlay) || other.supportsDirectPlay == supportsDirectPlay)&&(identical(other.supportsTranscoding, supportsTranscoding) || other.supportsTranscoding == supportsTranscoding)&&(identical(other.supportsServerPlaybackSessions, supportsServerPlaybackSessions) || other.supportsServerPlaybackSessions == supportsServerPlaybackSessions)&&(identical(other.supportsChapters, supportsChapters) || other.supportsChapters == supportsChapters)&&(identical(other.supportsProgressSync, supportsProgressSync) || other.supportsProgressSync == supportsProgressSync)&&(identical(other.supportsBulkProgressSync, supportsBulkProgressSync) || other.supportsBulkProgressSync == supportsBulkProgressSync)&&(identical(other.progressSyncMode, progressSyncMode) || other.progressSyncMode == progressSyncMode)&&(identical(other.supportsBookmarks, supportsBookmarks) || other.supportsBookmarks == supportsBookmarks)&&(identical(other.supportsBookmarkLabels, supportsBookmarkLabels) || other.supportsBookmarkLabels == supportsBookmarkLabels)&&(identical(other.supportsReaderAnnotationsSync, supportsReaderAnnotationsSync) || other.supportsReaderAnnotationsSync == supportsReaderAnnotationsSync)&&(identical(other.supportsListeningStats, supportsListeningStats) || other.supportsListeningStats == supportsListeningStats)&&(identical(other.supportsListeningSessionsHistory, supportsListeningSessionsHistory) || other.supportsListeningSessionsHistory == supportsListeningSessionsHistory)&&(identical(other.supportsDownloads, supportsDownloads) || other.supportsDownloads == supportsDownloads)&&(identical(other.supportsRatingDimensions, supportsRatingDimensions) || other.supportsRatingDimensions == supportsRatingDimensions)&&(identical(other.supportsItemRatings, supportsItemRatings) || other.supportsItemRatings == supportsItemRatings)&&(identical(other.supportsServerPlayQueue, supportsServerPlayQueue) || other.supportsServerPlayQueue == supportsServerPlayQueue)&&(identical(other.supportsListeningGoals, supportsListeningGoals) || other.supportsListeningGoals == supportsListeningGoals)&&(identical(other.supportsYearInReview, supportsYearInReview) || other.supportsYearInReview == supportsYearInReview)&&(identical(other.supportsDeleteListeningSession, supportsDeleteListeningSession) || other.supportsDeleteListeningSession == supportsDeleteListeningSession)&&(identical(other.supportsProgressEdit, supportsProgressEdit) || other.supportsProgressEdit == supportsProgressEdit)&&(identical(other.supportsCastTokens, supportsCastTokens) || other.supportsCastTokens == supportsCastTokens)&&(identical(other.supportsPodcastDiscovery, supportsPodcastDiscovery) || other.supportsPodcastDiscovery == supportsPodcastDiscovery)&&(identical(other.supportsPodcastSubscription, supportsPodcastSubscription) || other.supportsPodcastSubscription == supportsPodcastSubscription)&&(identical(other.supportsEreaderDelivery, supportsEreaderDelivery) || other.supportsEreaderDelivery == supportsEreaderDelivery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,supportsStreaming,supportsDirectPlay,supportsTranscoding,supportsServerPlaybackSessions,supportsChapters,supportsProgressSync,supportsBulkProgressSync,progressSyncMode,supportsBookmarks,supportsBookmarkLabels,supportsReaderAnnotationsSync,supportsListeningStats,supportsListeningSessionsHistory,supportsDownloads,supportsRatingDimensions,supportsItemRatings,supportsServerPlayQueue,supportsListeningGoals,supportsYearInReview,supportsDeleteListeningSession,supportsProgressEdit,supportsCastTokens,supportsPodcastDiscovery,supportsPodcastSubscription,supportsEreaderDelivery]);
}

@override
String toString() {
    return 'PlaybackCapabilities(supportsStreaming: $supportsStreaming, supportsDirectPlay: $supportsDirectPlay, supportsTranscoding: $supportsTranscoding, supportsServerPlaybackSessions: $supportsServerPlaybackSessions, supportsChapters: $supportsChapters, supportsProgressSync: $supportsProgressSync, supportsBulkProgressSync: $supportsBulkProgressSync, progressSyncMode: $progressSyncMode, supportsBookmarks: $supportsBookmarks, supportsBookmarkLabels: $supportsBookmarkLabels, supportsReaderAnnotationsSync: $supportsReaderAnnotationsSync, supportsListeningStats: $supportsListeningStats, supportsListeningSessionsHistory: $supportsListeningSessionsHistory, supportsDownloads: $supportsDownloads, supportsRatingDimensions: $supportsRatingDimensions, supportsItemRatings: $supportsItemRatings, supportsServerPlayQueue: $supportsServerPlayQueue, supportsListeningGoals: $supportsListeningGoals, supportsYearInReview: $supportsYearInReview, supportsDeleteListeningSession: $supportsDeleteListeningSession, supportsProgressEdit: $supportsProgressEdit, supportsCastTokens: $supportsCastTokens, supportsPodcastDiscovery: $supportsPodcastDiscovery, supportsPodcastSubscription: $supportsPodcastSubscription, supportsEreaderDelivery: $supportsEreaderDelivery)';
}


}

/// @nodoc
abstract mixin class _$PlaybackCapabilitiesCopyWith<$Res> implements $PlaybackCapabilitiesCopyWith<$Res> {
  factory _$PlaybackCapabilitiesCopyWith(_PlaybackCapabilities value, $Res Function(_PlaybackCapabilities) _then) = __$PlaybackCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 bool supportsStreaming, bool supportsDirectPlay, bool supportsTranscoding, bool supportsServerPlaybackSessions, bool supportsChapters, bool supportsProgressSync, bool supportsBulkProgressSync, ProgressSyncMode progressSyncMode, bool supportsBookmarks, bool supportsBookmarkLabels, bool supportsReaderAnnotationsSync, bool supportsListeningStats, bool supportsListeningSessionsHistory, bool supportsDownloads, bool supportsRatingDimensions, bool supportsItemRatings, bool supportsServerPlayQueue, bool supportsListeningGoals, bool supportsYearInReview, bool supportsDeleteListeningSession, bool supportsProgressEdit, bool supportsCastTokens, bool supportsPodcastDiscovery, bool supportsPodcastSubscription, bool supportsEreaderDelivery
});




}
/// @nodoc
class __$PlaybackCapabilitiesCopyWithImpl<$Res>
    implements _$PlaybackCapabilitiesCopyWith<$Res> {
  __$PlaybackCapabilitiesCopyWithImpl(this._self, this._then);

  final _PlaybackCapabilities _self;
  final $Res Function(_PlaybackCapabilities) _then;

/// Create a copy of PlaybackCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? supportsStreaming = null,Object? supportsDirectPlay = null,Object? supportsTranscoding = null,Object? supportsServerPlaybackSessions = null,Object? supportsChapters = null,Object? supportsProgressSync = null,Object? supportsBulkProgressSync = null,Object? progressSyncMode = null,Object? supportsBookmarks = null,Object? supportsBookmarkLabels = null,Object? supportsReaderAnnotationsSync = null,Object? supportsListeningStats = null,Object? supportsListeningSessionsHistory = null,Object? supportsDownloads = null,Object? supportsRatingDimensions = null,Object? supportsItemRatings = null,Object? supportsServerPlayQueue = null,Object? supportsListeningGoals = null,Object? supportsYearInReview = null,Object? supportsDeleteListeningSession = null,Object? supportsProgressEdit = null,Object? supportsCastTokens = null,Object? supportsPodcastDiscovery = null,Object? supportsPodcastSubscription = null,Object? supportsEreaderDelivery = null,}) {
  return _then(_PlaybackCapabilities(
supportsStreaming: null == supportsStreaming ? _self.supportsStreaming : supportsStreaming // ignore: cast_nullable_to_non_nullable
as bool,supportsDirectPlay: null == supportsDirectPlay ? _self.supportsDirectPlay : supportsDirectPlay // ignore: cast_nullable_to_non_nullable
as bool,supportsTranscoding: null == supportsTranscoding ? _self.supportsTranscoding : supportsTranscoding // ignore: cast_nullable_to_non_nullable
as bool,supportsServerPlaybackSessions: null == supportsServerPlaybackSessions ? _self.supportsServerPlaybackSessions : supportsServerPlaybackSessions // ignore: cast_nullable_to_non_nullable
as bool,supportsChapters: null == supportsChapters ? _self.supportsChapters : supportsChapters // ignore: cast_nullable_to_non_nullable
as bool,supportsProgressSync: null == supportsProgressSync ? _self.supportsProgressSync : supportsProgressSync // ignore: cast_nullable_to_non_nullable
as bool,supportsBulkProgressSync: null == supportsBulkProgressSync ? _self.supportsBulkProgressSync : supportsBulkProgressSync // ignore: cast_nullable_to_non_nullable
as bool,progressSyncMode: null == progressSyncMode ? _self.progressSyncMode : progressSyncMode // ignore: cast_nullable_to_non_nullable
as ProgressSyncMode,supportsBookmarks: null == supportsBookmarks ? _self.supportsBookmarks : supportsBookmarks // ignore: cast_nullable_to_non_nullable
as bool,supportsBookmarkLabels: null == supportsBookmarkLabels ? _self.supportsBookmarkLabels : supportsBookmarkLabels // ignore: cast_nullable_to_non_nullable
as bool,supportsReaderAnnotationsSync: null == supportsReaderAnnotationsSync ? _self.supportsReaderAnnotationsSync : supportsReaderAnnotationsSync // ignore: cast_nullable_to_non_nullable
as bool,supportsListeningStats: null == supportsListeningStats ? _self.supportsListeningStats : supportsListeningStats // ignore: cast_nullable_to_non_nullable
as bool,supportsListeningSessionsHistory: null == supportsListeningSessionsHistory ? _self.supportsListeningSessionsHistory : supportsListeningSessionsHistory // ignore: cast_nullable_to_non_nullable
as bool,supportsDownloads: null == supportsDownloads ? _self.supportsDownloads : supportsDownloads // ignore: cast_nullable_to_non_nullable
as bool,supportsRatingDimensions: null == supportsRatingDimensions ? _self.supportsRatingDimensions : supportsRatingDimensions // ignore: cast_nullable_to_non_nullable
as bool,supportsItemRatings: null == supportsItemRatings ? _self.supportsItemRatings : supportsItemRatings // ignore: cast_nullable_to_non_nullable
as bool,supportsServerPlayQueue: null == supportsServerPlayQueue ? _self.supportsServerPlayQueue : supportsServerPlayQueue // ignore: cast_nullable_to_non_nullable
as bool,supportsListeningGoals: null == supportsListeningGoals ? _self.supportsListeningGoals : supportsListeningGoals // ignore: cast_nullable_to_non_nullable
as bool,supportsYearInReview: null == supportsYearInReview ? _self.supportsYearInReview : supportsYearInReview // ignore: cast_nullable_to_non_nullable
as bool,supportsDeleteListeningSession: null == supportsDeleteListeningSession ? _self.supportsDeleteListeningSession : supportsDeleteListeningSession // ignore: cast_nullable_to_non_nullable
as bool,supportsProgressEdit: null == supportsProgressEdit ? _self.supportsProgressEdit : supportsProgressEdit // ignore: cast_nullable_to_non_nullable
as bool,supportsCastTokens: null == supportsCastTokens ? _self.supportsCastTokens : supportsCastTokens // ignore: cast_nullable_to_non_nullable
as bool,supportsPodcastDiscovery: null == supportsPodcastDiscovery ? _self.supportsPodcastDiscovery : supportsPodcastDiscovery // ignore: cast_nullable_to_non_nullable
as bool,supportsPodcastSubscription: null == supportsPodcastSubscription ? _self.supportsPodcastSubscription : supportsPodcastSubscription // ignore: cast_nullable_to_non_nullable
as bool,supportsEreaderDelivery: null == supportsEreaderDelivery ? _self.supportsEreaderDelivery : supportsEreaderDelivery // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RealtimeCapabilities {

 RealtimeTransport get transport; Set<RealtimeTransport> get supportedTransports; bool get supportsProgressPush; bool get supportsLibraryPush; bool get supportsListPush; bool get supportsTasksPush; bool get supportsLogsPush;
/// Create a copy of RealtimeCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RealtimeCapabilitiesCopyWith<RealtimeCapabilities> get copyWith => _$RealtimeCapabilitiesCopyWithImpl<RealtimeCapabilities>(this as RealtimeCapabilities, _$identity);

  /// Serializes this RealtimeCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RealtimeCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RealtimeCapabilities&&(identical(other.transport, _this.transport) || other.transport == _this.transport)&&const DeepCollectionEquality().equals(other.supportedTransports, _this.supportedTransports)&&(identical(other.supportsProgressPush, _this.supportsProgressPush) || other.supportsProgressPush == _this.supportsProgressPush)&&(identical(other.supportsLibraryPush, _this.supportsLibraryPush) || other.supportsLibraryPush == _this.supportsLibraryPush)&&(identical(other.supportsListPush, _this.supportsListPush) || other.supportsListPush == _this.supportsListPush)&&(identical(other.supportsTasksPush, _this.supportsTasksPush) || other.supportsTasksPush == _this.supportsTasksPush)&&(identical(other.supportsLogsPush, _this.supportsLogsPush) || other.supportsLogsPush == _this.supportsLogsPush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RealtimeCapabilities;
  return Object.hash(runtimeType,_this.transport,const DeepCollectionEquality().hash(_this.supportedTransports),_this.supportsProgressPush,_this.supportsLibraryPush,_this.supportsListPush,_this.supportsTasksPush,_this.supportsLogsPush);
}

@override
String toString() {
  final _this = this as RealtimeCapabilities;
  return 'RealtimeCapabilities(transport: ${_this.transport}, supportedTransports: ${_this.supportedTransports}, supportsProgressPush: ${_this.supportsProgressPush}, supportsLibraryPush: ${_this.supportsLibraryPush}, supportsListPush: ${_this.supportsListPush}, supportsTasksPush: ${_this.supportsTasksPush}, supportsLogsPush: ${_this.supportsLogsPush})';
}


}

/// @nodoc
abstract mixin class $RealtimeCapabilitiesCopyWith<$Res>  {
  factory $RealtimeCapabilitiesCopyWith(RealtimeCapabilities value, $Res Function(RealtimeCapabilities) _then) = _$RealtimeCapabilitiesCopyWithImpl;
@useResult
$Res call({
 RealtimeTransport transport, Set<RealtimeTransport> supportedTransports, bool supportsProgressPush, bool supportsLibraryPush, bool supportsListPush, bool supportsTasksPush, bool supportsLogsPush
});




}
/// @nodoc
class _$RealtimeCapabilitiesCopyWithImpl<$Res>
    implements $RealtimeCapabilitiesCopyWith<$Res> {
  _$RealtimeCapabilitiesCopyWithImpl(this._self, this._then);

  final RealtimeCapabilities _self;
  final $Res Function(RealtimeCapabilities) _then;

/// Create a copy of RealtimeCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transport = null,Object? supportedTransports = null,Object? supportsProgressPush = null,Object? supportsLibraryPush = null,Object? supportsListPush = null,Object? supportsTasksPush = null,Object? supportsLogsPush = null,}) {
  return _then(RealtimeCapabilities(
transport: null == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as RealtimeTransport,supportedTransports: null == supportedTransports ? _self.supportedTransports : supportedTransports // ignore: cast_nullable_to_non_nullable
as Set<RealtimeTransport>,supportsProgressPush: null == supportsProgressPush ? _self.supportsProgressPush : supportsProgressPush // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryPush: null == supportsLibraryPush ? _self.supportsLibraryPush : supportsLibraryPush // ignore: cast_nullable_to_non_nullable
as bool,supportsListPush: null == supportsListPush ? _self.supportsListPush : supportsListPush // ignore: cast_nullable_to_non_nullable
as bool,supportsTasksPush: null == supportsTasksPush ? _self.supportsTasksPush : supportsTasksPush // ignore: cast_nullable_to_non_nullable
as bool,supportsLogsPush: null == supportsLogsPush ? _self.supportsLogsPush : supportsLogsPush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RealtimeCapabilities].
extension RealtimeCapabilitiesPatterns on RealtimeCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RealtimeCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RealtimeCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RealtimeCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _RealtimeCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RealtimeCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _RealtimeCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RealtimeTransport transport,  Set<RealtimeTransport> supportedTransports,  bool supportsProgressPush,  bool supportsLibraryPush,  bool supportsListPush,  bool supportsTasksPush,  bool supportsLogsPush)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RealtimeCapabilities() when $default != null:
return $default(_that.transport,_that.supportedTransports,_that.supportsProgressPush,_that.supportsLibraryPush,_that.supportsListPush,_that.supportsTasksPush,_that.supportsLogsPush);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RealtimeTransport transport,  Set<RealtimeTransport> supportedTransports,  bool supportsProgressPush,  bool supportsLibraryPush,  bool supportsListPush,  bool supportsTasksPush,  bool supportsLogsPush)  $default,) {final _that = this;
switch (_that) {
case _RealtimeCapabilities():
return $default(_that.transport,_that.supportedTransports,_that.supportsProgressPush,_that.supportsLibraryPush,_that.supportsListPush,_that.supportsTasksPush,_that.supportsLogsPush);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RealtimeTransport transport,  Set<RealtimeTransport> supportedTransports,  bool supportsProgressPush,  bool supportsLibraryPush,  bool supportsListPush,  bool supportsTasksPush,  bool supportsLogsPush)?  $default,) {final _that = this;
switch (_that) {
case _RealtimeCapabilities() when $default != null:
return $default(_that.transport,_that.supportedTransports,_that.supportsProgressPush,_that.supportsLibraryPush,_that.supportsListPush,_that.supportsTasksPush,_that.supportsLogsPush);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RealtimeCapabilities extends RealtimeCapabilities {
  const _RealtimeCapabilities({this.transport = RealtimeTransport.none,  Set<RealtimeTransport> supportedTransports = const <RealtimeTransport>{}, this.supportsProgressPush = false, this.supportsLibraryPush = false, this.supportsListPush = false, this.supportsTasksPush = false, this.supportsLogsPush = false}): _supportedTransports = supportedTransports,super._();
  factory _RealtimeCapabilities.fromJson(Map<String, dynamic> json) => _$RealtimeCapabilitiesFromJson(json);

@override@JsonKey() final  RealtimeTransport transport;
 final  Set<RealtimeTransport> _supportedTransports;
@override@JsonKey() Set<RealtimeTransport> get supportedTransports {
  if (_supportedTransports is EqualUnmodifiableSetView) return _supportedTransports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedTransports);
}

@override@JsonKey() final  bool supportsProgressPush;
@override@JsonKey() final  bool supportsLibraryPush;
@override@JsonKey() final  bool supportsListPush;
@override@JsonKey() final  bool supportsTasksPush;
@override@JsonKey() final  bool supportsLogsPush;

/// Create a copy of RealtimeCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RealtimeCapabilitiesCopyWith<_RealtimeCapabilities> get copyWith => __$RealtimeCapabilitiesCopyWithImpl<_RealtimeCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RealtimeCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RealtimeCapabilities&&(identical(other.transport, transport) || other.transport == transport)&&const DeepCollectionEquality().equals(other.supportedTransports, _supportedTransports)&&(identical(other.supportsProgressPush, supportsProgressPush) || other.supportsProgressPush == supportsProgressPush)&&(identical(other.supportsLibraryPush, supportsLibraryPush) || other.supportsLibraryPush == supportsLibraryPush)&&(identical(other.supportsListPush, supportsListPush) || other.supportsListPush == supportsListPush)&&(identical(other.supportsTasksPush, supportsTasksPush) || other.supportsTasksPush == supportsTasksPush)&&(identical(other.supportsLogsPush, supportsLogsPush) || other.supportsLogsPush == supportsLogsPush));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,transport,const DeepCollectionEquality().hash(_supportedTransports),supportsProgressPush,supportsLibraryPush,supportsListPush,supportsTasksPush,supportsLogsPush);
}

@override
String toString() {
    return 'RealtimeCapabilities(transport: $transport, supportedTransports: $supportedTransports, supportsProgressPush: $supportsProgressPush, supportsLibraryPush: $supportsLibraryPush, supportsListPush: $supportsListPush, supportsTasksPush: $supportsTasksPush, supportsLogsPush: $supportsLogsPush)';
}


}

/// @nodoc
abstract mixin class _$RealtimeCapabilitiesCopyWith<$Res> implements $RealtimeCapabilitiesCopyWith<$Res> {
  factory _$RealtimeCapabilitiesCopyWith(_RealtimeCapabilities value, $Res Function(_RealtimeCapabilities) _then) = __$RealtimeCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 RealtimeTransport transport, Set<RealtimeTransport> supportedTransports, bool supportsProgressPush, bool supportsLibraryPush, bool supportsListPush, bool supportsTasksPush, bool supportsLogsPush
});




}
/// @nodoc
class __$RealtimeCapabilitiesCopyWithImpl<$Res>
    implements _$RealtimeCapabilitiesCopyWith<$Res> {
  __$RealtimeCapabilitiesCopyWithImpl(this._self, this._then);

  final _RealtimeCapabilities _self;
  final $Res Function(_RealtimeCapabilities) _then;

/// Create a copy of RealtimeCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transport = null,Object? supportedTransports = null,Object? supportsProgressPush = null,Object? supportsLibraryPush = null,Object? supportsListPush = null,Object? supportsTasksPush = null,Object? supportsLogsPush = null,}) {
  return _then(_RealtimeCapabilities(
transport: null == transport ? _self.transport : transport // ignore: cast_nullable_to_non_nullable
as RealtimeTransport,supportedTransports: null == supportedTransports ? _self._supportedTransports : supportedTransports // ignore: cast_nullable_to_non_nullable
as Set<RealtimeTransport>,supportsProgressPush: null == supportsProgressPush ? _self.supportsProgressPush : supportsProgressPush // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryPush: null == supportsLibraryPush ? _self.supportsLibraryPush : supportsLibraryPush // ignore: cast_nullable_to_non_nullable
as bool,supportsListPush: null == supportsListPush ? _self.supportsListPush : supportsListPush // ignore: cast_nullable_to_non_nullable
as bool,supportsTasksPush: null == supportsTasksPush ? _self.supportsTasksPush : supportsTasksPush // ignore: cast_nullable_to_non_nullable
as bool,supportsLogsPush: null == supportsLogsPush ? _self.supportsLogsPush : supportsLogsPush // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ManagementCapabilities {

 bool get supportsItemMetadataEdit; bool get supportsChapterEdit; bool get supportsMetadataMatch; bool get supportsItemDelete; bool get supportsBookFields; bool get supportsBookFiles; bool get supportsAlignmentDecisions; bool get supportsServerFolderBrowse; bool get supportsServerImports; bool get supportsImportRules; bool get supportsAlignmentReports; bool get supportsProcessingJobs; bool get supportsLibraryScan; bool get supportsServerLogs; bool get supportsLogLevel; bool get supportsUploads; bool get supportsPodcastAdd; bool get supportsLibraryManagement; bool get supportsServerAdmin; bool get supportsServerBackups; bool get supportsCustomItemStatuses; bool get supportsLibraryStats; bool get supportsMediaProcessing; bool get supportsMergeItems; bool get supportsServerInvites; bool get supportsServerMaintenance;
/// Create a copy of ManagementCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagementCapabilitiesCopyWith<ManagementCapabilities> get copyWith => _$ManagementCapabilitiesCopyWithImpl<ManagementCapabilities>(this as ManagementCapabilities, _$identity);

  /// Serializes this ManagementCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagementCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagementCapabilities&&(identical(other.supportsItemMetadataEdit, _this.supportsItemMetadataEdit) || other.supportsItemMetadataEdit == _this.supportsItemMetadataEdit)&&(identical(other.supportsChapterEdit, _this.supportsChapterEdit) || other.supportsChapterEdit == _this.supportsChapterEdit)&&(identical(other.supportsMetadataMatch, _this.supportsMetadataMatch) || other.supportsMetadataMatch == _this.supportsMetadataMatch)&&(identical(other.supportsItemDelete, _this.supportsItemDelete) || other.supportsItemDelete == _this.supportsItemDelete)&&(identical(other.supportsBookFields, _this.supportsBookFields) || other.supportsBookFields == _this.supportsBookFields)&&(identical(other.supportsBookFiles, _this.supportsBookFiles) || other.supportsBookFiles == _this.supportsBookFiles)&&(identical(other.supportsAlignmentDecisions, _this.supportsAlignmentDecisions) || other.supportsAlignmentDecisions == _this.supportsAlignmentDecisions)&&(identical(other.supportsServerFolderBrowse, _this.supportsServerFolderBrowse) || other.supportsServerFolderBrowse == _this.supportsServerFolderBrowse)&&(identical(other.supportsServerImports, _this.supportsServerImports) || other.supportsServerImports == _this.supportsServerImports)&&(identical(other.supportsImportRules, _this.supportsImportRules) || other.supportsImportRules == _this.supportsImportRules)&&(identical(other.supportsAlignmentReports, _this.supportsAlignmentReports) || other.supportsAlignmentReports == _this.supportsAlignmentReports)&&(identical(other.supportsProcessingJobs, _this.supportsProcessingJobs) || other.supportsProcessingJobs == _this.supportsProcessingJobs)&&(identical(other.supportsLibraryScan, _this.supportsLibraryScan) || other.supportsLibraryScan == _this.supportsLibraryScan)&&(identical(other.supportsServerLogs, _this.supportsServerLogs) || other.supportsServerLogs == _this.supportsServerLogs)&&(identical(other.supportsLogLevel, _this.supportsLogLevel) || other.supportsLogLevel == _this.supportsLogLevel)&&(identical(other.supportsUploads, _this.supportsUploads) || other.supportsUploads == _this.supportsUploads)&&(identical(other.supportsPodcastAdd, _this.supportsPodcastAdd) || other.supportsPodcastAdd == _this.supportsPodcastAdd)&&(identical(other.supportsLibraryManagement, _this.supportsLibraryManagement) || other.supportsLibraryManagement == _this.supportsLibraryManagement)&&(identical(other.supportsServerAdmin, _this.supportsServerAdmin) || other.supportsServerAdmin == _this.supportsServerAdmin)&&(identical(other.supportsServerBackups, _this.supportsServerBackups) || other.supportsServerBackups == _this.supportsServerBackups)&&(identical(other.supportsCustomItemStatuses, _this.supportsCustomItemStatuses) || other.supportsCustomItemStatuses == _this.supportsCustomItemStatuses)&&(identical(other.supportsLibraryStats, _this.supportsLibraryStats) || other.supportsLibraryStats == _this.supportsLibraryStats)&&(identical(other.supportsMediaProcessing, _this.supportsMediaProcessing) || other.supportsMediaProcessing == _this.supportsMediaProcessing)&&(identical(other.supportsMergeItems, _this.supportsMergeItems) || other.supportsMergeItems == _this.supportsMergeItems)&&(identical(other.supportsServerInvites, _this.supportsServerInvites) || other.supportsServerInvites == _this.supportsServerInvites)&&(identical(other.supportsServerMaintenance, _this.supportsServerMaintenance) || other.supportsServerMaintenance == _this.supportsServerMaintenance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagementCapabilities;
  return Object.hashAll([runtimeType,_this.supportsItemMetadataEdit,_this.supportsChapterEdit,_this.supportsMetadataMatch,_this.supportsItemDelete,_this.supportsBookFields,_this.supportsBookFiles,_this.supportsAlignmentDecisions,_this.supportsServerFolderBrowse,_this.supportsServerImports,_this.supportsImportRules,_this.supportsAlignmentReports,_this.supportsProcessingJobs,_this.supportsLibraryScan,_this.supportsServerLogs,_this.supportsLogLevel,_this.supportsUploads,_this.supportsPodcastAdd,_this.supportsLibraryManagement,_this.supportsServerAdmin,_this.supportsServerBackups,_this.supportsCustomItemStatuses,_this.supportsLibraryStats,_this.supportsMediaProcessing,_this.supportsMergeItems,_this.supportsServerInvites,_this.supportsServerMaintenance]);
}

@override
String toString() {
  final _this = this as ManagementCapabilities;
  return 'ManagementCapabilities(supportsItemMetadataEdit: ${_this.supportsItemMetadataEdit}, supportsChapterEdit: ${_this.supportsChapterEdit}, supportsMetadataMatch: ${_this.supportsMetadataMatch}, supportsItemDelete: ${_this.supportsItemDelete}, supportsBookFields: ${_this.supportsBookFields}, supportsBookFiles: ${_this.supportsBookFiles}, supportsAlignmentDecisions: ${_this.supportsAlignmentDecisions}, supportsServerFolderBrowse: ${_this.supportsServerFolderBrowse}, supportsServerImports: ${_this.supportsServerImports}, supportsImportRules: ${_this.supportsImportRules}, supportsAlignmentReports: ${_this.supportsAlignmentReports}, supportsProcessingJobs: ${_this.supportsProcessingJobs}, supportsLibraryScan: ${_this.supportsLibraryScan}, supportsServerLogs: ${_this.supportsServerLogs}, supportsLogLevel: ${_this.supportsLogLevel}, supportsUploads: ${_this.supportsUploads}, supportsPodcastAdd: ${_this.supportsPodcastAdd}, supportsLibraryManagement: ${_this.supportsLibraryManagement}, supportsServerAdmin: ${_this.supportsServerAdmin}, supportsServerBackups: ${_this.supportsServerBackups}, supportsCustomItemStatuses: ${_this.supportsCustomItemStatuses}, supportsLibraryStats: ${_this.supportsLibraryStats}, supportsMediaProcessing: ${_this.supportsMediaProcessing}, supportsMergeItems: ${_this.supportsMergeItems}, supportsServerInvites: ${_this.supportsServerInvites}, supportsServerMaintenance: ${_this.supportsServerMaintenance})';
}


}

/// @nodoc
abstract mixin class $ManagementCapabilitiesCopyWith<$Res>  {
  factory $ManagementCapabilitiesCopyWith(ManagementCapabilities value, $Res Function(ManagementCapabilities) _then) = _$ManagementCapabilitiesCopyWithImpl;
@useResult
$Res call({
 bool supportsItemMetadataEdit, bool supportsChapterEdit, bool supportsMetadataMatch, bool supportsItemDelete, bool supportsBookFields, bool supportsBookFiles, bool supportsAlignmentDecisions, bool supportsServerFolderBrowse, bool supportsServerImports, bool supportsImportRules, bool supportsAlignmentReports, bool supportsProcessingJobs, bool supportsLibraryScan, bool supportsServerLogs, bool supportsLogLevel, bool supportsUploads, bool supportsPodcastAdd, bool supportsLibraryManagement, bool supportsServerAdmin, bool supportsServerBackups, bool supportsCustomItemStatuses, bool supportsLibraryStats, bool supportsMediaProcessing, bool supportsMergeItems, bool supportsServerInvites, bool supportsServerMaintenance
});




}
/// @nodoc
class _$ManagementCapabilitiesCopyWithImpl<$Res>
    implements $ManagementCapabilitiesCopyWith<$Res> {
  _$ManagementCapabilitiesCopyWithImpl(this._self, this._then);

  final ManagementCapabilities _self;
  final $Res Function(ManagementCapabilities) _then;

/// Create a copy of ManagementCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? supportsItemMetadataEdit = null,Object? supportsChapterEdit = null,Object? supportsMetadataMatch = null,Object? supportsItemDelete = null,Object? supportsBookFields = null,Object? supportsBookFiles = null,Object? supportsAlignmentDecisions = null,Object? supportsServerFolderBrowse = null,Object? supportsServerImports = null,Object? supportsImportRules = null,Object? supportsAlignmentReports = null,Object? supportsProcessingJobs = null,Object? supportsLibraryScan = null,Object? supportsServerLogs = null,Object? supportsLogLevel = null,Object? supportsUploads = null,Object? supportsPodcastAdd = null,Object? supportsLibraryManagement = null,Object? supportsServerAdmin = null,Object? supportsServerBackups = null,Object? supportsCustomItemStatuses = null,Object? supportsLibraryStats = null,Object? supportsMediaProcessing = null,Object? supportsMergeItems = null,Object? supportsServerInvites = null,Object? supportsServerMaintenance = null,}) {
  return _then(ManagementCapabilities(
supportsItemMetadataEdit: null == supportsItemMetadataEdit ? _self.supportsItemMetadataEdit : supportsItemMetadataEdit // ignore: cast_nullable_to_non_nullable
as bool,supportsChapterEdit: null == supportsChapterEdit ? _self.supportsChapterEdit : supportsChapterEdit // ignore: cast_nullable_to_non_nullable
as bool,supportsMetadataMatch: null == supportsMetadataMatch ? _self.supportsMetadataMatch : supportsMetadataMatch // ignore: cast_nullable_to_non_nullable
as bool,supportsItemDelete: null == supportsItemDelete ? _self.supportsItemDelete : supportsItemDelete // ignore: cast_nullable_to_non_nullable
as bool,supportsBookFields: null == supportsBookFields ? _self.supportsBookFields : supportsBookFields // ignore: cast_nullable_to_non_nullable
as bool,supportsBookFiles: null == supportsBookFiles ? _self.supportsBookFiles : supportsBookFiles // ignore: cast_nullable_to_non_nullable
as bool,supportsAlignmentDecisions: null == supportsAlignmentDecisions ? _self.supportsAlignmentDecisions : supportsAlignmentDecisions // ignore: cast_nullable_to_non_nullable
as bool,supportsServerFolderBrowse: null == supportsServerFolderBrowse ? _self.supportsServerFolderBrowse : supportsServerFolderBrowse // ignore: cast_nullable_to_non_nullable
as bool,supportsServerImports: null == supportsServerImports ? _self.supportsServerImports : supportsServerImports // ignore: cast_nullable_to_non_nullable
as bool,supportsImportRules: null == supportsImportRules ? _self.supportsImportRules : supportsImportRules // ignore: cast_nullable_to_non_nullable
as bool,supportsAlignmentReports: null == supportsAlignmentReports ? _self.supportsAlignmentReports : supportsAlignmentReports // ignore: cast_nullable_to_non_nullable
as bool,supportsProcessingJobs: null == supportsProcessingJobs ? _self.supportsProcessingJobs : supportsProcessingJobs // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryScan: null == supportsLibraryScan ? _self.supportsLibraryScan : supportsLibraryScan // ignore: cast_nullable_to_non_nullable
as bool,supportsServerLogs: null == supportsServerLogs ? _self.supportsServerLogs : supportsServerLogs // ignore: cast_nullable_to_non_nullable
as bool,supportsLogLevel: null == supportsLogLevel ? _self.supportsLogLevel : supportsLogLevel // ignore: cast_nullable_to_non_nullable
as bool,supportsUploads: null == supportsUploads ? _self.supportsUploads : supportsUploads // ignore: cast_nullable_to_non_nullable
as bool,supportsPodcastAdd: null == supportsPodcastAdd ? _self.supportsPodcastAdd : supportsPodcastAdd // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryManagement: null == supportsLibraryManagement ? _self.supportsLibraryManagement : supportsLibraryManagement // ignore: cast_nullable_to_non_nullable
as bool,supportsServerAdmin: null == supportsServerAdmin ? _self.supportsServerAdmin : supportsServerAdmin // ignore: cast_nullable_to_non_nullable
as bool,supportsServerBackups: null == supportsServerBackups ? _self.supportsServerBackups : supportsServerBackups // ignore: cast_nullable_to_non_nullable
as bool,supportsCustomItemStatuses: null == supportsCustomItemStatuses ? _self.supportsCustomItemStatuses : supportsCustomItemStatuses // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryStats: null == supportsLibraryStats ? _self.supportsLibraryStats : supportsLibraryStats // ignore: cast_nullable_to_non_nullable
as bool,supportsMediaProcessing: null == supportsMediaProcessing ? _self.supportsMediaProcessing : supportsMediaProcessing // ignore: cast_nullable_to_non_nullable
as bool,supportsMergeItems: null == supportsMergeItems ? _self.supportsMergeItems : supportsMergeItems // ignore: cast_nullable_to_non_nullable
as bool,supportsServerInvites: null == supportsServerInvites ? _self.supportsServerInvites : supportsServerInvites // ignore: cast_nullable_to_non_nullable
as bool,supportsServerMaintenance: null == supportsServerMaintenance ? _self.supportsServerMaintenance : supportsServerMaintenance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagementCapabilities].
extension ManagementCapabilitiesPatterns on ManagementCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagementCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagementCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagementCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _ManagementCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagementCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _ManagementCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool supportsItemMetadataEdit,  bool supportsChapterEdit,  bool supportsMetadataMatch,  bool supportsItemDelete,  bool supportsBookFields,  bool supportsBookFiles,  bool supportsAlignmentDecisions,  bool supportsServerFolderBrowse,  bool supportsServerImports,  bool supportsImportRules,  bool supportsAlignmentReports,  bool supportsProcessingJobs,  bool supportsLibraryScan,  bool supportsServerLogs,  bool supportsLogLevel,  bool supportsUploads,  bool supportsPodcastAdd,  bool supportsLibraryManagement,  bool supportsServerAdmin,  bool supportsServerBackups,  bool supportsCustomItemStatuses,  bool supportsLibraryStats,  bool supportsMediaProcessing,  bool supportsMergeItems,  bool supportsServerInvites,  bool supportsServerMaintenance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagementCapabilities() when $default != null:
return $default(_that.supportsItemMetadataEdit,_that.supportsChapterEdit,_that.supportsMetadataMatch,_that.supportsItemDelete,_that.supportsBookFields,_that.supportsBookFiles,_that.supportsAlignmentDecisions,_that.supportsServerFolderBrowse,_that.supportsServerImports,_that.supportsImportRules,_that.supportsAlignmentReports,_that.supportsProcessingJobs,_that.supportsLibraryScan,_that.supportsServerLogs,_that.supportsLogLevel,_that.supportsUploads,_that.supportsPodcastAdd,_that.supportsLibraryManagement,_that.supportsServerAdmin,_that.supportsServerBackups,_that.supportsCustomItemStatuses,_that.supportsLibraryStats,_that.supportsMediaProcessing,_that.supportsMergeItems,_that.supportsServerInvites,_that.supportsServerMaintenance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool supportsItemMetadataEdit,  bool supportsChapterEdit,  bool supportsMetadataMatch,  bool supportsItemDelete,  bool supportsBookFields,  bool supportsBookFiles,  bool supportsAlignmentDecisions,  bool supportsServerFolderBrowse,  bool supportsServerImports,  bool supportsImportRules,  bool supportsAlignmentReports,  bool supportsProcessingJobs,  bool supportsLibraryScan,  bool supportsServerLogs,  bool supportsLogLevel,  bool supportsUploads,  bool supportsPodcastAdd,  bool supportsLibraryManagement,  bool supportsServerAdmin,  bool supportsServerBackups,  bool supportsCustomItemStatuses,  bool supportsLibraryStats,  bool supportsMediaProcessing,  bool supportsMergeItems,  bool supportsServerInvites,  bool supportsServerMaintenance)  $default,) {final _that = this;
switch (_that) {
case _ManagementCapabilities():
return $default(_that.supportsItemMetadataEdit,_that.supportsChapterEdit,_that.supportsMetadataMatch,_that.supportsItemDelete,_that.supportsBookFields,_that.supportsBookFiles,_that.supportsAlignmentDecisions,_that.supportsServerFolderBrowse,_that.supportsServerImports,_that.supportsImportRules,_that.supportsAlignmentReports,_that.supportsProcessingJobs,_that.supportsLibraryScan,_that.supportsServerLogs,_that.supportsLogLevel,_that.supportsUploads,_that.supportsPodcastAdd,_that.supportsLibraryManagement,_that.supportsServerAdmin,_that.supportsServerBackups,_that.supportsCustomItemStatuses,_that.supportsLibraryStats,_that.supportsMediaProcessing,_that.supportsMergeItems,_that.supportsServerInvites,_that.supportsServerMaintenance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool supportsItemMetadataEdit,  bool supportsChapterEdit,  bool supportsMetadataMatch,  bool supportsItemDelete,  bool supportsBookFields,  bool supportsBookFiles,  bool supportsAlignmentDecisions,  bool supportsServerFolderBrowse,  bool supportsServerImports,  bool supportsImportRules,  bool supportsAlignmentReports,  bool supportsProcessingJobs,  bool supportsLibraryScan,  bool supportsServerLogs,  bool supportsLogLevel,  bool supportsUploads,  bool supportsPodcastAdd,  bool supportsLibraryManagement,  bool supportsServerAdmin,  bool supportsServerBackups,  bool supportsCustomItemStatuses,  bool supportsLibraryStats,  bool supportsMediaProcessing,  bool supportsMergeItems,  bool supportsServerInvites,  bool supportsServerMaintenance)?  $default,) {final _that = this;
switch (_that) {
case _ManagementCapabilities() when $default != null:
return $default(_that.supportsItemMetadataEdit,_that.supportsChapterEdit,_that.supportsMetadataMatch,_that.supportsItemDelete,_that.supportsBookFields,_that.supportsBookFiles,_that.supportsAlignmentDecisions,_that.supportsServerFolderBrowse,_that.supportsServerImports,_that.supportsImportRules,_that.supportsAlignmentReports,_that.supportsProcessingJobs,_that.supportsLibraryScan,_that.supportsServerLogs,_that.supportsLogLevel,_that.supportsUploads,_that.supportsPodcastAdd,_that.supportsLibraryManagement,_that.supportsServerAdmin,_that.supportsServerBackups,_that.supportsCustomItemStatuses,_that.supportsLibraryStats,_that.supportsMediaProcessing,_that.supportsMergeItems,_that.supportsServerInvites,_that.supportsServerMaintenance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManagementCapabilities implements ManagementCapabilities {
  const _ManagementCapabilities({this.supportsItemMetadataEdit = false, this.supportsChapterEdit = false, this.supportsMetadataMatch = false, this.supportsItemDelete = false, this.supportsBookFields = false, this.supportsBookFiles = false, this.supportsAlignmentDecisions = false, this.supportsServerFolderBrowse = false, this.supportsServerImports = false, this.supportsImportRules = false, this.supportsAlignmentReports = false, this.supportsProcessingJobs = false, this.supportsLibraryScan = false, this.supportsServerLogs = false, this.supportsLogLevel = false, this.supportsUploads = false, this.supportsPodcastAdd = false, this.supportsLibraryManagement = false, this.supportsServerAdmin = false, this.supportsServerBackups = false, this.supportsCustomItemStatuses = false, this.supportsLibraryStats = false, this.supportsMediaProcessing = false, this.supportsMergeItems = false, this.supportsServerInvites = false, this.supportsServerMaintenance = false});
  factory _ManagementCapabilities.fromJson(Map<String, dynamic> json) => _$ManagementCapabilitiesFromJson(json);

@override@JsonKey() final  bool supportsItemMetadataEdit;
@override@JsonKey() final  bool supportsChapterEdit;
@override@JsonKey() final  bool supportsMetadataMatch;
@override@JsonKey() final  bool supportsItemDelete;
@override@JsonKey() final  bool supportsBookFields;
@override@JsonKey() final  bool supportsBookFiles;
@override@JsonKey() final  bool supportsAlignmentDecisions;
@override@JsonKey() final  bool supportsServerFolderBrowse;
@override@JsonKey() final  bool supportsServerImports;
@override@JsonKey() final  bool supportsImportRules;
@override@JsonKey() final  bool supportsAlignmentReports;
@override@JsonKey() final  bool supportsProcessingJobs;
@override@JsonKey() final  bool supportsLibraryScan;
@override@JsonKey() final  bool supportsServerLogs;
@override@JsonKey() final  bool supportsLogLevel;
@override@JsonKey() final  bool supportsUploads;
@override@JsonKey() final  bool supportsPodcastAdd;
@override@JsonKey() final  bool supportsLibraryManagement;
@override@JsonKey() final  bool supportsServerAdmin;
@override@JsonKey() final  bool supportsServerBackups;
@override@JsonKey() final  bool supportsCustomItemStatuses;
@override@JsonKey() final  bool supportsLibraryStats;
@override@JsonKey() final  bool supportsMediaProcessing;
@override@JsonKey() final  bool supportsMergeItems;
@override@JsonKey() final  bool supportsServerInvites;
@override@JsonKey() final  bool supportsServerMaintenance;

/// Create a copy of ManagementCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagementCapabilitiesCopyWith<_ManagementCapabilities> get copyWith => __$ManagementCapabilitiesCopyWithImpl<_ManagementCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagementCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagementCapabilities&&(identical(other.supportsItemMetadataEdit, supportsItemMetadataEdit) || other.supportsItemMetadataEdit == supportsItemMetadataEdit)&&(identical(other.supportsChapterEdit, supportsChapterEdit) || other.supportsChapterEdit == supportsChapterEdit)&&(identical(other.supportsMetadataMatch, supportsMetadataMatch) || other.supportsMetadataMatch == supportsMetadataMatch)&&(identical(other.supportsItemDelete, supportsItemDelete) || other.supportsItemDelete == supportsItemDelete)&&(identical(other.supportsBookFields, supportsBookFields) || other.supportsBookFields == supportsBookFields)&&(identical(other.supportsBookFiles, supportsBookFiles) || other.supportsBookFiles == supportsBookFiles)&&(identical(other.supportsAlignmentDecisions, supportsAlignmentDecisions) || other.supportsAlignmentDecisions == supportsAlignmentDecisions)&&(identical(other.supportsServerFolderBrowse, supportsServerFolderBrowse) || other.supportsServerFolderBrowse == supportsServerFolderBrowse)&&(identical(other.supportsServerImports, supportsServerImports) || other.supportsServerImports == supportsServerImports)&&(identical(other.supportsImportRules, supportsImportRules) || other.supportsImportRules == supportsImportRules)&&(identical(other.supportsAlignmentReports, supportsAlignmentReports) || other.supportsAlignmentReports == supportsAlignmentReports)&&(identical(other.supportsProcessingJobs, supportsProcessingJobs) || other.supportsProcessingJobs == supportsProcessingJobs)&&(identical(other.supportsLibraryScan, supportsLibraryScan) || other.supportsLibraryScan == supportsLibraryScan)&&(identical(other.supportsServerLogs, supportsServerLogs) || other.supportsServerLogs == supportsServerLogs)&&(identical(other.supportsLogLevel, supportsLogLevel) || other.supportsLogLevel == supportsLogLevel)&&(identical(other.supportsUploads, supportsUploads) || other.supportsUploads == supportsUploads)&&(identical(other.supportsPodcastAdd, supportsPodcastAdd) || other.supportsPodcastAdd == supportsPodcastAdd)&&(identical(other.supportsLibraryManagement, supportsLibraryManagement) || other.supportsLibraryManagement == supportsLibraryManagement)&&(identical(other.supportsServerAdmin, supportsServerAdmin) || other.supportsServerAdmin == supportsServerAdmin)&&(identical(other.supportsServerBackups, supportsServerBackups) || other.supportsServerBackups == supportsServerBackups)&&(identical(other.supportsCustomItemStatuses, supportsCustomItemStatuses) || other.supportsCustomItemStatuses == supportsCustomItemStatuses)&&(identical(other.supportsLibraryStats, supportsLibraryStats) || other.supportsLibraryStats == supportsLibraryStats)&&(identical(other.supportsMediaProcessing, supportsMediaProcessing) || other.supportsMediaProcessing == supportsMediaProcessing)&&(identical(other.supportsMergeItems, supportsMergeItems) || other.supportsMergeItems == supportsMergeItems)&&(identical(other.supportsServerInvites, supportsServerInvites) || other.supportsServerInvites == supportsServerInvites)&&(identical(other.supportsServerMaintenance, supportsServerMaintenance) || other.supportsServerMaintenance == supportsServerMaintenance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,supportsItemMetadataEdit,supportsChapterEdit,supportsMetadataMatch,supportsItemDelete,supportsBookFields,supportsBookFiles,supportsAlignmentDecisions,supportsServerFolderBrowse,supportsServerImports,supportsImportRules,supportsAlignmentReports,supportsProcessingJobs,supportsLibraryScan,supportsServerLogs,supportsLogLevel,supportsUploads,supportsPodcastAdd,supportsLibraryManagement,supportsServerAdmin,supportsServerBackups,supportsCustomItemStatuses,supportsLibraryStats,supportsMediaProcessing,supportsMergeItems,supportsServerInvites,supportsServerMaintenance]);
}

@override
String toString() {
    return 'ManagementCapabilities(supportsItemMetadataEdit: $supportsItemMetadataEdit, supportsChapterEdit: $supportsChapterEdit, supportsMetadataMatch: $supportsMetadataMatch, supportsItemDelete: $supportsItemDelete, supportsBookFields: $supportsBookFields, supportsBookFiles: $supportsBookFiles, supportsAlignmentDecisions: $supportsAlignmentDecisions, supportsServerFolderBrowse: $supportsServerFolderBrowse, supportsServerImports: $supportsServerImports, supportsImportRules: $supportsImportRules, supportsAlignmentReports: $supportsAlignmentReports, supportsProcessingJobs: $supportsProcessingJobs, supportsLibraryScan: $supportsLibraryScan, supportsServerLogs: $supportsServerLogs, supportsLogLevel: $supportsLogLevel, supportsUploads: $supportsUploads, supportsPodcastAdd: $supportsPodcastAdd, supportsLibraryManagement: $supportsLibraryManagement, supportsServerAdmin: $supportsServerAdmin, supportsServerBackups: $supportsServerBackups, supportsCustomItemStatuses: $supportsCustomItemStatuses, supportsLibraryStats: $supportsLibraryStats, supportsMediaProcessing: $supportsMediaProcessing, supportsMergeItems: $supportsMergeItems, supportsServerInvites: $supportsServerInvites, supportsServerMaintenance: $supportsServerMaintenance)';
}


}

/// @nodoc
abstract mixin class _$ManagementCapabilitiesCopyWith<$Res> implements $ManagementCapabilitiesCopyWith<$Res> {
  factory _$ManagementCapabilitiesCopyWith(_ManagementCapabilities value, $Res Function(_ManagementCapabilities) _then) = __$ManagementCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 bool supportsItemMetadataEdit, bool supportsChapterEdit, bool supportsMetadataMatch, bool supportsItemDelete, bool supportsBookFields, bool supportsBookFiles, bool supportsAlignmentDecisions, bool supportsServerFolderBrowse, bool supportsServerImports, bool supportsImportRules, bool supportsAlignmentReports, bool supportsProcessingJobs, bool supportsLibraryScan, bool supportsServerLogs, bool supportsLogLevel, bool supportsUploads, bool supportsPodcastAdd, bool supportsLibraryManagement, bool supportsServerAdmin, bool supportsServerBackups, bool supportsCustomItemStatuses, bool supportsLibraryStats, bool supportsMediaProcessing, bool supportsMergeItems, bool supportsServerInvites, bool supportsServerMaintenance
});




}
/// @nodoc
class __$ManagementCapabilitiesCopyWithImpl<$Res>
    implements _$ManagementCapabilitiesCopyWith<$Res> {
  __$ManagementCapabilitiesCopyWithImpl(this._self, this._then);

  final _ManagementCapabilities _self;
  final $Res Function(_ManagementCapabilities) _then;

/// Create a copy of ManagementCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? supportsItemMetadataEdit = null,Object? supportsChapterEdit = null,Object? supportsMetadataMatch = null,Object? supportsItemDelete = null,Object? supportsBookFields = null,Object? supportsBookFiles = null,Object? supportsAlignmentDecisions = null,Object? supportsServerFolderBrowse = null,Object? supportsServerImports = null,Object? supportsImportRules = null,Object? supportsAlignmentReports = null,Object? supportsProcessingJobs = null,Object? supportsLibraryScan = null,Object? supportsServerLogs = null,Object? supportsLogLevel = null,Object? supportsUploads = null,Object? supportsPodcastAdd = null,Object? supportsLibraryManagement = null,Object? supportsServerAdmin = null,Object? supportsServerBackups = null,Object? supportsCustomItemStatuses = null,Object? supportsLibraryStats = null,Object? supportsMediaProcessing = null,Object? supportsMergeItems = null,Object? supportsServerInvites = null,Object? supportsServerMaintenance = null,}) {
  return _then(_ManagementCapabilities(
supportsItemMetadataEdit: null == supportsItemMetadataEdit ? _self.supportsItemMetadataEdit : supportsItemMetadataEdit // ignore: cast_nullable_to_non_nullable
as bool,supportsChapterEdit: null == supportsChapterEdit ? _self.supportsChapterEdit : supportsChapterEdit // ignore: cast_nullable_to_non_nullable
as bool,supportsMetadataMatch: null == supportsMetadataMatch ? _self.supportsMetadataMatch : supportsMetadataMatch // ignore: cast_nullable_to_non_nullable
as bool,supportsItemDelete: null == supportsItemDelete ? _self.supportsItemDelete : supportsItemDelete // ignore: cast_nullable_to_non_nullable
as bool,supportsBookFields: null == supportsBookFields ? _self.supportsBookFields : supportsBookFields // ignore: cast_nullable_to_non_nullable
as bool,supportsBookFiles: null == supportsBookFiles ? _self.supportsBookFiles : supportsBookFiles // ignore: cast_nullable_to_non_nullable
as bool,supportsAlignmentDecisions: null == supportsAlignmentDecisions ? _self.supportsAlignmentDecisions : supportsAlignmentDecisions // ignore: cast_nullable_to_non_nullable
as bool,supportsServerFolderBrowse: null == supportsServerFolderBrowse ? _self.supportsServerFolderBrowse : supportsServerFolderBrowse // ignore: cast_nullable_to_non_nullable
as bool,supportsServerImports: null == supportsServerImports ? _self.supportsServerImports : supportsServerImports // ignore: cast_nullable_to_non_nullable
as bool,supportsImportRules: null == supportsImportRules ? _self.supportsImportRules : supportsImportRules // ignore: cast_nullable_to_non_nullable
as bool,supportsAlignmentReports: null == supportsAlignmentReports ? _self.supportsAlignmentReports : supportsAlignmentReports // ignore: cast_nullable_to_non_nullable
as bool,supportsProcessingJobs: null == supportsProcessingJobs ? _self.supportsProcessingJobs : supportsProcessingJobs // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryScan: null == supportsLibraryScan ? _self.supportsLibraryScan : supportsLibraryScan // ignore: cast_nullable_to_non_nullable
as bool,supportsServerLogs: null == supportsServerLogs ? _self.supportsServerLogs : supportsServerLogs // ignore: cast_nullable_to_non_nullable
as bool,supportsLogLevel: null == supportsLogLevel ? _self.supportsLogLevel : supportsLogLevel // ignore: cast_nullable_to_non_nullable
as bool,supportsUploads: null == supportsUploads ? _self.supportsUploads : supportsUploads // ignore: cast_nullable_to_non_nullable
as bool,supportsPodcastAdd: null == supportsPodcastAdd ? _self.supportsPodcastAdd : supportsPodcastAdd // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryManagement: null == supportsLibraryManagement ? _self.supportsLibraryManagement : supportsLibraryManagement // ignore: cast_nullable_to_non_nullable
as bool,supportsServerAdmin: null == supportsServerAdmin ? _self.supportsServerAdmin : supportsServerAdmin // ignore: cast_nullable_to_non_nullable
as bool,supportsServerBackups: null == supportsServerBackups ? _self.supportsServerBackups : supportsServerBackups // ignore: cast_nullable_to_non_nullable
as bool,supportsCustomItemStatuses: null == supportsCustomItemStatuses ? _self.supportsCustomItemStatuses : supportsCustomItemStatuses // ignore: cast_nullable_to_non_nullable
as bool,supportsLibraryStats: null == supportsLibraryStats ? _self.supportsLibraryStats : supportsLibraryStats // ignore: cast_nullable_to_non_nullable
as bool,supportsMediaProcessing: null == supportsMediaProcessing ? _self.supportsMediaProcessing : supportsMediaProcessing // ignore: cast_nullable_to_non_nullable
as bool,supportsMergeItems: null == supportsMergeItems ? _self.supportsMergeItems : supportsMergeItems // ignore: cast_nullable_to_non_nullable
as bool,supportsServerInvites: null == supportsServerInvites ? _self.supportsServerInvites : supportsServerInvites // ignore: cast_nullable_to_non_nullable
as bool,supportsServerMaintenance: null == supportsServerMaintenance ? _self.supportsServerMaintenance : supportsServerMaintenance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AccountCapabilities {

 bool get supportsConnectedDevices; bool get supportsHouseholdSharing; bool get supportsHouseholdMembers;
/// Create a copy of AccountCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCapabilitiesCopyWith<AccountCapabilities> get copyWith => _$AccountCapabilitiesCopyWithImpl<AccountCapabilities>(this as AccountCapabilities, _$identity);

  /// Serializes this AccountCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountCapabilities&&(identical(other.supportsConnectedDevices, _this.supportsConnectedDevices) || other.supportsConnectedDevices == _this.supportsConnectedDevices)&&(identical(other.supportsHouseholdSharing, _this.supportsHouseholdSharing) || other.supportsHouseholdSharing == _this.supportsHouseholdSharing)&&(identical(other.supportsHouseholdMembers, _this.supportsHouseholdMembers) || other.supportsHouseholdMembers == _this.supportsHouseholdMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountCapabilities;
  return Object.hash(runtimeType,_this.supportsConnectedDevices,_this.supportsHouseholdSharing,_this.supportsHouseholdMembers);
}

@override
String toString() {
  final _this = this as AccountCapabilities;
  return 'AccountCapabilities(supportsConnectedDevices: ${_this.supportsConnectedDevices}, supportsHouseholdSharing: ${_this.supportsHouseholdSharing}, supportsHouseholdMembers: ${_this.supportsHouseholdMembers})';
}


}

/// @nodoc
abstract mixin class $AccountCapabilitiesCopyWith<$Res>  {
  factory $AccountCapabilitiesCopyWith(AccountCapabilities value, $Res Function(AccountCapabilities) _then) = _$AccountCapabilitiesCopyWithImpl;
@useResult
$Res call({
 bool supportsConnectedDevices, bool supportsHouseholdSharing, bool supportsHouseholdMembers
});




}
/// @nodoc
class _$AccountCapabilitiesCopyWithImpl<$Res>
    implements $AccountCapabilitiesCopyWith<$Res> {
  _$AccountCapabilitiesCopyWithImpl(this._self, this._then);

  final AccountCapabilities _self;
  final $Res Function(AccountCapabilities) _then;

/// Create a copy of AccountCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? supportsConnectedDevices = null,Object? supportsHouseholdSharing = null,Object? supportsHouseholdMembers = null,}) {
  return _then(AccountCapabilities(
supportsConnectedDevices: null == supportsConnectedDevices ? _self.supportsConnectedDevices : supportsConnectedDevices // ignore: cast_nullable_to_non_nullable
as bool,supportsHouseholdSharing: null == supportsHouseholdSharing ? _self.supportsHouseholdSharing : supportsHouseholdSharing // ignore: cast_nullable_to_non_nullable
as bool,supportsHouseholdMembers: null == supportsHouseholdMembers ? _self.supportsHouseholdMembers : supportsHouseholdMembers // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountCapabilities].
extension AccountCapabilitiesPatterns on AccountCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _AccountCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _AccountCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool supportsConnectedDevices,  bool supportsHouseholdSharing,  bool supportsHouseholdMembers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountCapabilities() when $default != null:
return $default(_that.supportsConnectedDevices,_that.supportsHouseholdSharing,_that.supportsHouseholdMembers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool supportsConnectedDevices,  bool supportsHouseholdSharing,  bool supportsHouseholdMembers)  $default,) {final _that = this;
switch (_that) {
case _AccountCapabilities():
return $default(_that.supportsConnectedDevices,_that.supportsHouseholdSharing,_that.supportsHouseholdMembers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool supportsConnectedDevices,  bool supportsHouseholdSharing,  bool supportsHouseholdMembers)?  $default,) {final _that = this;
switch (_that) {
case _AccountCapabilities() when $default != null:
return $default(_that.supportsConnectedDevices,_that.supportsHouseholdSharing,_that.supportsHouseholdMembers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountCapabilities implements AccountCapabilities {
  const _AccountCapabilities({this.supportsConnectedDevices = false, this.supportsHouseholdSharing = false, this.supportsHouseholdMembers = false});
  factory _AccountCapabilities.fromJson(Map<String, dynamic> json) => _$AccountCapabilitiesFromJson(json);

@override@JsonKey() final  bool supportsConnectedDevices;
@override@JsonKey() final  bool supportsHouseholdSharing;
@override@JsonKey() final  bool supportsHouseholdMembers;

/// Create a copy of AccountCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCapabilitiesCopyWith<_AccountCapabilities> get copyWith => __$AccountCapabilitiesCopyWithImpl<_AccountCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountCapabilities&&(identical(other.supportsConnectedDevices, supportsConnectedDevices) || other.supportsConnectedDevices == supportsConnectedDevices)&&(identical(other.supportsHouseholdSharing, supportsHouseholdSharing) || other.supportsHouseholdSharing == supportsHouseholdSharing)&&(identical(other.supportsHouseholdMembers, supportsHouseholdMembers) || other.supportsHouseholdMembers == supportsHouseholdMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,supportsConnectedDevices,supportsHouseholdSharing,supportsHouseholdMembers);
}

@override
String toString() {
    return 'AccountCapabilities(supportsConnectedDevices: $supportsConnectedDevices, supportsHouseholdSharing: $supportsHouseholdSharing, supportsHouseholdMembers: $supportsHouseholdMembers)';
}


}

/// @nodoc
abstract mixin class _$AccountCapabilitiesCopyWith<$Res> implements $AccountCapabilitiesCopyWith<$Res> {
  factory _$AccountCapabilitiesCopyWith(_AccountCapabilities value, $Res Function(_AccountCapabilities) _then) = __$AccountCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 bool supportsConnectedDevices, bool supportsHouseholdSharing, bool supportsHouseholdMembers
});




}
/// @nodoc
class __$AccountCapabilitiesCopyWithImpl<$Res>
    implements _$AccountCapabilitiesCopyWith<$Res> {
  __$AccountCapabilitiesCopyWithImpl(this._self, this._then);

  final _AccountCapabilities _self;
  final $Res Function(_AccountCapabilities) _then;

/// Create a copy of AccountCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? supportsConnectedDevices = null,Object? supportsHouseholdSharing = null,Object? supportsHouseholdMembers = null,}) {
  return _then(_AccountCapabilities(
supportsConnectedDevices: null == supportsConnectedDevices ? _self.supportsConnectedDevices : supportsConnectedDevices // ignore: cast_nullable_to_non_nullable
as bool,supportsHouseholdSharing: null == supportsHouseholdSharing ? _self.supportsHouseholdSharing : supportsHouseholdSharing // ignore: cast_nullable_to_non_nullable
as bool,supportsHouseholdMembers: null == supportsHouseholdMembers ? _self.supportsHouseholdMembers : supportsHouseholdMembers // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BackendCapabilities {

 MediaCapabilities get media; AuthCapabilities get auth; BrowseCapabilities get browse; PlaybackCapabilities get playback; RealtimeCapabilities get realtime; ManagementCapabilities get management; AccountCapabilities get account;
/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackendCapabilitiesCopyWith<BackendCapabilities> get copyWith => _$BackendCapabilitiesCopyWithImpl<BackendCapabilities>(this as BackendCapabilities, _$identity);

  /// Serializes this BackendCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackendCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackendCapabilities&&(identical(other.media, _this.media) || other.media == _this.media)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.browse, _this.browse) || other.browse == _this.browse)&&(identical(other.playback, _this.playback) || other.playback == _this.playback)&&(identical(other.realtime, _this.realtime) || other.realtime == _this.realtime)&&(identical(other.management, _this.management) || other.management == _this.management)&&(identical(other.account, _this.account) || other.account == _this.account));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackendCapabilities;
  return Object.hash(runtimeType,_this.media,_this.auth,_this.browse,_this.playback,_this.realtime,_this.management,_this.account);
}

@override
String toString() {
  final _this = this as BackendCapabilities;
  return 'BackendCapabilities(media: ${_this.media}, auth: ${_this.auth}, browse: ${_this.browse}, playback: ${_this.playback}, realtime: ${_this.realtime}, management: ${_this.management}, account: ${_this.account})';
}


}

/// @nodoc
abstract mixin class $BackendCapabilitiesCopyWith<$Res>  {
  factory $BackendCapabilitiesCopyWith(BackendCapabilities value, $Res Function(BackendCapabilities) _then) = _$BackendCapabilitiesCopyWithImpl;
@useResult
$Res call({
 MediaCapabilities media, AuthCapabilities auth, BrowseCapabilities browse, PlaybackCapabilities playback, RealtimeCapabilities realtime, ManagementCapabilities management, AccountCapabilities account
});


$MediaCapabilitiesCopyWith<$Res> get media;$AuthCapabilitiesCopyWith<$Res> get auth;$BrowseCapabilitiesCopyWith<$Res> get browse;$PlaybackCapabilitiesCopyWith<$Res> get playback;$RealtimeCapabilitiesCopyWith<$Res> get realtime;$ManagementCapabilitiesCopyWith<$Res> get management;$AccountCapabilitiesCopyWith<$Res> get account;

}
/// @nodoc
class _$BackendCapabilitiesCopyWithImpl<$Res>
    implements $BackendCapabilitiesCopyWith<$Res> {
  _$BackendCapabilitiesCopyWithImpl(this._self, this._then);

  final BackendCapabilities _self;
  final $Res Function(BackendCapabilities) _then;

/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? media = null,Object? auth = null,Object? browse = null,Object? playback = null,Object? realtime = null,Object? management = null,Object? account = null,}) {
  return _then(BackendCapabilities(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as MediaCapabilities,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthCapabilities,browse: null == browse ? _self.browse : browse // ignore: cast_nullable_to_non_nullable
as BrowseCapabilities,playback: null == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as PlaybackCapabilities,realtime: null == realtime ? _self.realtime : realtime // ignore: cast_nullable_to_non_nullable
as RealtimeCapabilities,management: null == management ? _self.management : management // ignore: cast_nullable_to_non_nullable
as ManagementCapabilities,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as AccountCapabilities,
  ));
}
/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaCapabilitiesCopyWith<$Res> get media {
  
  return $MediaCapabilitiesCopyWith<$Res>(_self.media, (value) {
    return _then(_self.copyWith(media: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthCapabilitiesCopyWith<$Res> get auth {
  
  return $AuthCapabilitiesCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrowseCapabilitiesCopyWith<$Res> get browse {
  
  return $BrowseCapabilitiesCopyWith<$Res>(_self.browse, (value) {
    return _then(_self.copyWith(browse: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaybackCapabilitiesCopyWith<$Res> get playback {
  
  return $PlaybackCapabilitiesCopyWith<$Res>(_self.playback, (value) {
    return _then(_self.copyWith(playback: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RealtimeCapabilitiesCopyWith<$Res> get realtime {
  
  return $RealtimeCapabilitiesCopyWith<$Res>(_self.realtime, (value) {
    return _then(_self.copyWith(realtime: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagementCapabilitiesCopyWith<$Res> get management {
  
  return $ManagementCapabilitiesCopyWith<$Res>(_self.management, (value) {
    return _then(_self.copyWith(management: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCapabilitiesCopyWith<$Res> get account {
  
  return $AccountCapabilitiesCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackendCapabilities].
extension BackendCapabilitiesPatterns on BackendCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackendCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackendCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackendCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _BackendCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackendCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _BackendCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MediaCapabilities media,  AuthCapabilities auth,  BrowseCapabilities browse,  PlaybackCapabilities playback,  RealtimeCapabilities realtime,  ManagementCapabilities management,  AccountCapabilities account)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackendCapabilities() when $default != null:
return $default(_that.media,_that.auth,_that.browse,_that.playback,_that.realtime,_that.management,_that.account);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MediaCapabilities media,  AuthCapabilities auth,  BrowseCapabilities browse,  PlaybackCapabilities playback,  RealtimeCapabilities realtime,  ManagementCapabilities management,  AccountCapabilities account)  $default,) {final _that = this;
switch (_that) {
case _BackendCapabilities():
return $default(_that.media,_that.auth,_that.browse,_that.playback,_that.realtime,_that.management,_that.account);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MediaCapabilities media,  AuthCapabilities auth,  BrowseCapabilities browse,  PlaybackCapabilities playback,  RealtimeCapabilities realtime,  ManagementCapabilities management,  AccountCapabilities account)?  $default,) {final _that = this;
switch (_that) {
case _BackendCapabilities() when $default != null:
return $default(_that.media,_that.auth,_that.browse,_that.playback,_that.realtime,_that.management,_that.account);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackendCapabilities extends BackendCapabilities {
  const _BackendCapabilities({this.media = const MediaCapabilities(), this.auth = const AuthCapabilities(), this.browse = const BrowseCapabilities(), this.playback = const PlaybackCapabilities(), this.realtime = const RealtimeCapabilities(), this.management = const ManagementCapabilities(), this.account = const AccountCapabilities()}): super._();
  factory _BackendCapabilities.fromJson(Map<String, dynamic> json) => _$BackendCapabilitiesFromJson(json);

@override@JsonKey() final  MediaCapabilities media;
@override@JsonKey() final  AuthCapabilities auth;
@override@JsonKey() final  BrowseCapabilities browse;
@override@JsonKey() final  PlaybackCapabilities playback;
@override@JsonKey() final  RealtimeCapabilities realtime;
@override@JsonKey() final  ManagementCapabilities management;
@override@JsonKey() final  AccountCapabilities account;

/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackendCapabilitiesCopyWith<_BackendCapabilities> get copyWith => __$BackendCapabilitiesCopyWithImpl<_BackendCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackendCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackendCapabilities&&(identical(other.media, media) || other.media == media)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.browse, browse) || other.browse == browse)&&(identical(other.playback, playback) || other.playback == playback)&&(identical(other.realtime, realtime) || other.realtime == realtime)&&(identical(other.management, management) || other.management == management)&&(identical(other.account, account) || other.account == account));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,media,auth,browse,playback,realtime,management,account);
}

@override
String toString() {
    return 'BackendCapabilities(media: $media, auth: $auth, browse: $browse, playback: $playback, realtime: $realtime, management: $management, account: $account)';
}


}

/// @nodoc
abstract mixin class _$BackendCapabilitiesCopyWith<$Res> implements $BackendCapabilitiesCopyWith<$Res> {
  factory _$BackendCapabilitiesCopyWith(_BackendCapabilities value, $Res Function(_BackendCapabilities) _then) = __$BackendCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 MediaCapabilities media, AuthCapabilities auth, BrowseCapabilities browse, PlaybackCapabilities playback, RealtimeCapabilities realtime, ManagementCapabilities management, AccountCapabilities account
});


@override $MediaCapabilitiesCopyWith<$Res> get media;@override $AuthCapabilitiesCopyWith<$Res> get auth;@override $BrowseCapabilitiesCopyWith<$Res> get browse;@override $PlaybackCapabilitiesCopyWith<$Res> get playback;@override $RealtimeCapabilitiesCopyWith<$Res> get realtime;@override $ManagementCapabilitiesCopyWith<$Res> get management;@override $AccountCapabilitiesCopyWith<$Res> get account;

}
/// @nodoc
class __$BackendCapabilitiesCopyWithImpl<$Res>
    implements _$BackendCapabilitiesCopyWith<$Res> {
  __$BackendCapabilitiesCopyWithImpl(this._self, this._then);

  final _BackendCapabilities _self;
  final $Res Function(_BackendCapabilities) _then;

/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? media = null,Object? auth = null,Object? browse = null,Object? playback = null,Object? realtime = null,Object? management = null,Object? account = null,}) {
  return _then(_BackendCapabilities(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as MediaCapabilities,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthCapabilities,browse: null == browse ? _self.browse : browse // ignore: cast_nullable_to_non_nullable
as BrowseCapabilities,playback: null == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as PlaybackCapabilities,realtime: null == realtime ? _self.realtime : realtime // ignore: cast_nullable_to_non_nullable
as RealtimeCapabilities,management: null == management ? _self.management : management // ignore: cast_nullable_to_non_nullable
as ManagementCapabilities,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as AccountCapabilities,
  ));
}

/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaCapabilitiesCopyWith<$Res> get media {
  
  return $MediaCapabilitiesCopyWith<$Res>(_self.media, (value) {
    return _then(_self.copyWith(media: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthCapabilitiesCopyWith<$Res> get auth {
  
  return $AuthCapabilitiesCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrowseCapabilitiesCopyWith<$Res> get browse {
  
  return $BrowseCapabilitiesCopyWith<$Res>(_self.browse, (value) {
    return _then(_self.copyWith(browse: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaybackCapabilitiesCopyWith<$Res> get playback {
  
  return $PlaybackCapabilitiesCopyWith<$Res>(_self.playback, (value) {
    return _then(_self.copyWith(playback: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RealtimeCapabilitiesCopyWith<$Res> get realtime {
  
  return $RealtimeCapabilitiesCopyWith<$Res>(_self.realtime, (value) {
    return _then(_self.copyWith(realtime: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManagementCapabilitiesCopyWith<$Res> get management {
  
  return $ManagementCapabilitiesCopyWith<$Res>(_self.management, (value) {
    return _then(_self.copyWith(management: value));
  });
}/// Create a copy of BackendCapabilities
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCapabilitiesCopyWith<$Res> get account {
  
  return $AccountCapabilitiesCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

// dart format on
