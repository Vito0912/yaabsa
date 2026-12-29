// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_account_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloRecoveryDto {

@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString) String? get recoveryCode;
/// Create a copy of AudioSiloRecoveryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRecoveryDtoCopyWith<AudioSiloRecoveryDto> get copyWith => _$AudioSiloRecoveryDtoCopyWithImpl<AudioSiloRecoveryDto>(this as AudioSiloRecoveryDto, _$identity);

  /// Serializes this AudioSiloRecoveryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRecoveryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRecoveryDto&&(identical(other.recoveryCode, _this.recoveryCode) || other.recoveryCode == _this.recoveryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRecoveryDto;
  return Object.hash(runtimeType,_this.recoveryCode);
}

@override
String toString() {
  final _this = this as AudioSiloRecoveryDto;
  return 'AudioSiloRecoveryDto(recoveryCode: ${_this.recoveryCode})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRecoveryDtoCopyWith<$Res>  {
  factory $AudioSiloRecoveryDtoCopyWith(AudioSiloRecoveryDto value, $Res Function(AudioSiloRecoveryDto) _then) = _$AudioSiloRecoveryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString) String? recoveryCode
});




}
/// @nodoc
class _$AudioSiloRecoveryDtoCopyWithImpl<$Res>
    implements $AudioSiloRecoveryDtoCopyWith<$Res> {
  _$AudioSiloRecoveryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRecoveryDto _self;
  final $Res Function(AudioSiloRecoveryDto) _then;

/// Create a copy of AudioSiloRecoveryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recoveryCode = freezed,}) {
  return _then(AudioSiloRecoveryDto(
recoveryCode: freezed == recoveryCode ? _self.recoveryCode : recoveryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloRecoveryDto].
extension AudioSiloRecoveryDtoPatterns on AudioSiloRecoveryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRecoveryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRecoveryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRecoveryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRecoveryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRecoveryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRecoveryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString)  String? recoveryCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRecoveryDto() when $default != null:
return $default(_that.recoveryCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString)  String? recoveryCode)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRecoveryDto():
return $default(_that.recoveryCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString)  String? recoveryCode)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRecoveryDto() when $default != null:
return $default(_that.recoveryCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRecoveryDto implements AudioSiloRecoveryDto {
  const _AudioSiloRecoveryDto({@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString) this.recoveryCode});
  factory _AudioSiloRecoveryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRecoveryDtoFromJson(json);

@override@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString) final  String? recoveryCode;

/// Create a copy of AudioSiloRecoveryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRecoveryDtoCopyWith<_AudioSiloRecoveryDto> get copyWith => __$AudioSiloRecoveryDtoCopyWithImpl<_AudioSiloRecoveryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRecoveryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRecoveryDto&&(identical(other.recoveryCode, recoveryCode) || other.recoveryCode == recoveryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recoveryCode);
}

@override
String toString() {
    return 'AudioSiloRecoveryDto(recoveryCode: $recoveryCode)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRecoveryDtoCopyWith<$Res> implements $AudioSiloRecoveryDtoCopyWith<$Res> {
  factory _$AudioSiloRecoveryDtoCopyWith(_AudioSiloRecoveryDto value, $Res Function(_AudioSiloRecoveryDto) _then) = __$AudioSiloRecoveryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'recovery_code', fromJson: jsonNonEmptyString) String? recoveryCode
});




}
/// @nodoc
class __$AudioSiloRecoveryDtoCopyWithImpl<$Res>
    implements _$AudioSiloRecoveryDtoCopyWith<$Res> {
  __$AudioSiloRecoveryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRecoveryDto _self;
  final $Res Function(_AudioSiloRecoveryDto) _then;

/// Create a copy of AudioSiloRecoveryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recoveryCode = freezed,}) {
  return _then(_AudioSiloRecoveryDto(
recoveryCode: freezed == recoveryCode ? _self.recoveryCode : recoveryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAddressesDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get home;@JsonKey(fromJson: jsonNonEmptyString) String? get away;
/// Create a copy of AudioSiloAddressesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAddressesDtoCopyWith<AudioSiloAddressesDto> get copyWith => _$AudioSiloAddressesDtoCopyWithImpl<AudioSiloAddressesDto>(this as AudioSiloAddressesDto, _$identity);

  /// Serializes this AudioSiloAddressesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAddressesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAddressesDto&&(identical(other.home, _this.home) || other.home == _this.home)&&(identical(other.away, _this.away) || other.away == _this.away));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAddressesDto;
  return Object.hash(runtimeType,_this.home,_this.away);
}

@override
String toString() {
  final _this = this as AudioSiloAddressesDto;
  return 'AudioSiloAddressesDto(home: ${_this.home}, away: ${_this.away})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAddressesDtoCopyWith<$Res>  {
  factory $AudioSiloAddressesDtoCopyWith(AudioSiloAddressesDto value, $Res Function(AudioSiloAddressesDto) _then) = _$AudioSiloAddressesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? home,@JsonKey(fromJson: jsonNonEmptyString) String? away
});




}
/// @nodoc
class _$AudioSiloAddressesDtoCopyWithImpl<$Res>
    implements $AudioSiloAddressesDtoCopyWith<$Res> {
  _$AudioSiloAddressesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAddressesDto _self;
  final $Res Function(AudioSiloAddressesDto) _then;

/// Create a copy of AudioSiloAddressesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? home = freezed,Object? away = freezed,}) {
  return _then(AudioSiloAddressesDto(
home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as String?,away: freezed == away ? _self.away : away // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAddressesDto].
extension AudioSiloAddressesDtoPatterns on AudioSiloAddressesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAddressesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAddressesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAddressesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAddressesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAddressesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAddressesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? home, @JsonKey(fromJson: jsonNonEmptyString)  String? away)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAddressesDto() when $default != null:
return $default(_that.home,_that.away);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? home, @JsonKey(fromJson: jsonNonEmptyString)  String? away)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAddressesDto():
return $default(_that.home,_that.away);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? home, @JsonKey(fromJson: jsonNonEmptyString)  String? away)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAddressesDto() when $default != null:
return $default(_that.home,_that.away);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAddressesDto implements AudioSiloAddressesDto {
  const _AudioSiloAddressesDto({@JsonKey(fromJson: jsonNonEmptyString) this.home, @JsonKey(fromJson: jsonNonEmptyString) this.away});
  factory _AudioSiloAddressesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAddressesDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? home;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? away;

/// Create a copy of AudioSiloAddressesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAddressesDtoCopyWith<_AudioSiloAddressesDto> get copyWith => __$AudioSiloAddressesDtoCopyWithImpl<_AudioSiloAddressesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAddressesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAddressesDto&&(identical(other.home, home) || other.home == home)&&(identical(other.away, away) || other.away == away));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,home,away);
}

@override
String toString() {
    return 'AudioSiloAddressesDto(home: $home, away: $away)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAddressesDtoCopyWith<$Res> implements $AudioSiloAddressesDtoCopyWith<$Res> {
  factory _$AudioSiloAddressesDtoCopyWith(_AudioSiloAddressesDto value, $Res Function(_AudioSiloAddressesDto) _then) = __$AudioSiloAddressesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? home,@JsonKey(fromJson: jsonNonEmptyString) String? away
});




}
/// @nodoc
class __$AudioSiloAddressesDtoCopyWithImpl<$Res>
    implements _$AudioSiloAddressesDtoCopyWith<$Res> {
  __$AudioSiloAddressesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAddressesDto _self;
  final $Res Function(_AudioSiloAddressesDto) _then;

/// Create a copy of AudioSiloAddressesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? home = freezed,Object? away = freezed,}) {
  return _then(_AudioSiloAddressesDto(
home: freezed == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as String?,away: freezed == away ? _self.away : away // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloPairingDto {

@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString) String? get pairingToken;@JsonKey(fromJson: jsonNonEmptyString) String? get uri;@JsonKey(name: 'base_url', fromJson: jsonNonEmptyString) String? get baseUrl;@JsonKey(name: 'server_name', fromJson: jsonNonEmptyString) String? get serverName;@JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString) String? get codeExpiresAt;@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? get usesRemaining;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get admin; AudioSiloAddressesDto? get addresses;
/// Create a copy of AudioSiloPairingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPairingDtoCopyWith<AudioSiloPairingDto> get copyWith => _$AudioSiloPairingDtoCopyWithImpl<AudioSiloPairingDto>(this as AudioSiloPairingDto, _$identity);

  /// Serializes this AudioSiloPairingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPairingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPairingDto&&(identical(other.pairingToken, _this.pairingToken) || other.pairingToken == _this.pairingToken)&&(identical(other.uri, _this.uri) || other.uri == _this.uri)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.serverName, _this.serverName) || other.serverName == _this.serverName)&&(identical(other.codeExpiresAt, _this.codeExpiresAt) || other.codeExpiresAt == _this.codeExpiresAt)&&(identical(other.usesRemaining, _this.usesRemaining) || other.usesRemaining == _this.usesRemaining)&&(identical(other.admin, _this.admin) || other.admin == _this.admin)&&(identical(other.addresses, _this.addresses) || other.addresses == _this.addresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPairingDto;
  return Object.hash(runtimeType,_this.pairingToken,_this.uri,_this.baseUrl,_this.serverName,_this.codeExpiresAt,_this.usesRemaining,_this.admin,_this.addresses);
}

@override
String toString() {
  final _this = this as AudioSiloPairingDto;
  return 'AudioSiloPairingDto(pairingToken: ${_this.pairingToken}, uri: ${_this.uri}, baseUrl: ${_this.baseUrl}, serverName: ${_this.serverName}, codeExpiresAt: ${_this.codeExpiresAt}, usesRemaining: ${_this.usesRemaining}, admin: ${_this.admin}, addresses: ${_this.addresses})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPairingDtoCopyWith<$Res>  {
  factory $AudioSiloPairingDtoCopyWith(AudioSiloPairingDto value, $Res Function(AudioSiloPairingDto) _then) = _$AudioSiloPairingDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString) String? pairingToken,@JsonKey(fromJson: jsonNonEmptyString) String? uri,@JsonKey(name: 'base_url', fromJson: jsonNonEmptyString) String? baseUrl,@JsonKey(name: 'server_name', fromJson: jsonNonEmptyString) String? serverName,@JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString) String? codeExpiresAt,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(fromJson: jsonBoolFromDynamic) bool? admin, AudioSiloAddressesDto? addresses
});


$AudioSiloAddressesDtoCopyWith<$Res>? get addresses;

}
/// @nodoc
class _$AudioSiloPairingDtoCopyWithImpl<$Res>
    implements $AudioSiloPairingDtoCopyWith<$Res> {
  _$AudioSiloPairingDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPairingDto _self;
  final $Res Function(AudioSiloPairingDto) _then;

/// Create a copy of AudioSiloPairingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pairingToken = freezed,Object? uri = freezed,Object? baseUrl = freezed,Object? serverName = freezed,Object? codeExpiresAt = freezed,Object? usesRemaining = freezed,Object? admin = freezed,Object? addresses = freezed,}) {
  return _then(AudioSiloPairingDto(
pairingToken: freezed == pairingToken ? _self.pairingToken : pairingToken // ignore: cast_nullable_to_non_nullable
as String?,uri: freezed == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,codeExpiresAt: freezed == codeExpiresAt ? _self.codeExpiresAt : codeExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,admin: freezed == admin ? _self.admin : admin // ignore: cast_nullable_to_non_nullable
as bool?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as AudioSiloAddressesDto?,
  ));
}
/// Create a copy of AudioSiloPairingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAddressesDtoCopyWith<$Res>? get addresses {
    if (_self.addresses == null) {
    return null;
  }

  return $AudioSiloAddressesDtoCopyWith<$Res>(_self.addresses!, (value) {
    return _then(_self.copyWith(addresses: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloPairingDto].
extension AudioSiloPairingDtoPatterns on AudioSiloPairingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPairingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPairingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPairingDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPairingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPairingDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPairingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString)  String? pairingToken, @JsonKey(fromJson: jsonNonEmptyString)  String? uri, @JsonKey(name: 'base_url', fromJson: jsonNonEmptyString)  String? baseUrl, @JsonKey(name: 'server_name', fromJson: jsonNonEmptyString)  String? serverName, @JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString)  String? codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? admin,  AudioSiloAddressesDto? addresses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPairingDto() when $default != null:
return $default(_that.pairingToken,_that.uri,_that.baseUrl,_that.serverName,_that.codeExpiresAt,_that.usesRemaining,_that.admin,_that.addresses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString)  String? pairingToken, @JsonKey(fromJson: jsonNonEmptyString)  String? uri, @JsonKey(name: 'base_url', fromJson: jsonNonEmptyString)  String? baseUrl, @JsonKey(name: 'server_name', fromJson: jsonNonEmptyString)  String? serverName, @JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString)  String? codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? admin,  AudioSiloAddressesDto? addresses)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPairingDto():
return $default(_that.pairingToken,_that.uri,_that.baseUrl,_that.serverName,_that.codeExpiresAt,_that.usesRemaining,_that.admin,_that.addresses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString)  String? pairingToken, @JsonKey(fromJson: jsonNonEmptyString)  String? uri, @JsonKey(name: 'base_url', fromJson: jsonNonEmptyString)  String? baseUrl, @JsonKey(name: 'server_name', fromJson: jsonNonEmptyString)  String? serverName, @JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString)  String? codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? admin,  AudioSiloAddressesDto? addresses)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPairingDto() when $default != null:
return $default(_that.pairingToken,_that.uri,_that.baseUrl,_that.serverName,_that.codeExpiresAt,_that.usesRemaining,_that.admin,_that.addresses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPairingDto implements AudioSiloPairingDto {
  const _AudioSiloPairingDto({@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString) this.pairingToken, @JsonKey(fromJson: jsonNonEmptyString) this.uri, @JsonKey(name: 'base_url', fromJson: jsonNonEmptyString) this.baseUrl, @JsonKey(name: 'server_name', fromJson: jsonNonEmptyString) this.serverName, @JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString) this.codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) this.usesRemaining, @JsonKey(fromJson: jsonBoolFromDynamic) this.admin, this.addresses});
  factory _AudioSiloPairingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPairingDtoFromJson(json);

@override@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString) final  String? pairingToken;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? uri;
@override@JsonKey(name: 'base_url', fromJson: jsonNonEmptyString) final  String? baseUrl;
@override@JsonKey(name: 'server_name', fromJson: jsonNonEmptyString) final  String? serverName;
@override@JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString) final  String? codeExpiresAt;
@override@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) final  int? usesRemaining;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? admin;
@override final  AudioSiloAddressesDto? addresses;

/// Create a copy of AudioSiloPairingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPairingDtoCopyWith<_AudioSiloPairingDto> get copyWith => __$AudioSiloPairingDtoCopyWithImpl<_AudioSiloPairingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPairingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPairingDto&&(identical(other.pairingToken, pairingToken) || other.pairingToken == pairingToken)&&(identical(other.uri, uri) || other.uri == uri)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.serverName, serverName) || other.serverName == serverName)&&(identical(other.codeExpiresAt, codeExpiresAt) || other.codeExpiresAt == codeExpiresAt)&&(identical(other.usesRemaining, usesRemaining) || other.usesRemaining == usesRemaining)&&(identical(other.admin, admin) || other.admin == admin)&&(identical(other.addresses, addresses) || other.addresses == addresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pairingToken,uri,baseUrl,serverName,codeExpiresAt,usesRemaining,admin,addresses);
}

@override
String toString() {
    return 'AudioSiloPairingDto(pairingToken: $pairingToken, uri: $uri, baseUrl: $baseUrl, serverName: $serverName, codeExpiresAt: $codeExpiresAt, usesRemaining: $usesRemaining, admin: $admin, addresses: $addresses)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPairingDtoCopyWith<$Res> implements $AudioSiloPairingDtoCopyWith<$Res> {
  factory _$AudioSiloPairingDtoCopyWith(_AudioSiloPairingDto value, $Res Function(_AudioSiloPairingDto) _then) = __$AudioSiloPairingDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pairing_token', fromJson: jsonNonEmptyString) String? pairingToken,@JsonKey(fromJson: jsonNonEmptyString) String? uri,@JsonKey(name: 'base_url', fromJson: jsonNonEmptyString) String? baseUrl,@JsonKey(name: 'server_name', fromJson: jsonNonEmptyString) String? serverName,@JsonKey(name: 'code_expires_at', fromJson: jsonNonEmptyString) String? codeExpiresAt,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(fromJson: jsonBoolFromDynamic) bool? admin, AudioSiloAddressesDto? addresses
});


@override $AudioSiloAddressesDtoCopyWith<$Res>? get addresses;

}
/// @nodoc
class __$AudioSiloPairingDtoCopyWithImpl<$Res>
    implements _$AudioSiloPairingDtoCopyWith<$Res> {
  __$AudioSiloPairingDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPairingDto _self;
  final $Res Function(_AudioSiloPairingDto) _then;

/// Create a copy of AudioSiloPairingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pairingToken = freezed,Object? uri = freezed,Object? baseUrl = freezed,Object? serverName = freezed,Object? codeExpiresAt = freezed,Object? usesRemaining = freezed,Object? admin = freezed,Object? addresses = freezed,}) {
  return _then(_AudioSiloPairingDto(
pairingToken: freezed == pairingToken ? _self.pairingToken : pairingToken // ignore: cast_nullable_to_non_nullable
as String?,uri: freezed == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,codeExpiresAt: freezed == codeExpiresAt ? _self.codeExpiresAt : codeExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,admin: freezed == admin ? _self.admin : admin // ignore: cast_nullable_to_non_nullable
as bool?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as AudioSiloAddressesDto?,
  ));
}

/// Create a copy of AudioSiloPairingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAddressesDtoCopyWith<$Res>? get addresses {
    if (_self.addresses == null) {
    return null;
  }

  return $AudioSiloAddressesDtoCopyWith<$Res>(_self.addresses!, (value) {
    return _then(_self.copyWith(addresses: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloCastTokenDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get token;@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? get expiresAt;
/// Create a copy of AudioSiloCastTokenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCastTokenDtoCopyWith<AudioSiloCastTokenDto> get copyWith => _$AudioSiloCastTokenDtoCopyWithImpl<AudioSiloCastTokenDto>(this as AudioSiloCastTokenDto, _$identity);

  /// Serializes this AudioSiloCastTokenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCastTokenDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCastTokenDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCastTokenDto;
  return Object.hash(runtimeType,_this.token,_this.expiresAt);
}

@override
String toString() {
  final _this = this as AudioSiloCastTokenDto;
  return 'AudioSiloCastTokenDto(token: ${_this.token}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCastTokenDtoCopyWith<$Res>  {
  factory $AudioSiloCastTokenDtoCopyWith(AudioSiloCastTokenDto value, $Res Function(AudioSiloCastTokenDto) _then) = _$AudioSiloCastTokenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt
});




}
/// @nodoc
class _$AudioSiloCastTokenDtoCopyWithImpl<$Res>
    implements $AudioSiloCastTokenDtoCopyWith<$Res> {
  _$AudioSiloCastTokenDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCastTokenDto _self;
  final $Res Function(AudioSiloCastTokenDto) _then;

/// Create a copy of AudioSiloCastTokenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? expiresAt = freezed,}) {
  return _then(AudioSiloCastTokenDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloCastTokenDto].
extension AudioSiloCastTokenDtoPatterns on AudioSiloCastTokenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCastTokenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCastTokenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCastTokenDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCastTokenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCastTokenDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCastTokenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCastTokenDto() when $default != null:
return $default(_that.token,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCastTokenDto():
return $default(_that.token,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCastTokenDto() when $default != null:
return $default(_that.token,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCastTokenDto implements AudioSiloCastTokenDto {
  const _AudioSiloCastTokenDto({@JsonKey(fromJson: jsonNonEmptyString) this.token, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) this.expiresAt});
  factory _AudioSiloCastTokenDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCastTokenDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? token;
@override@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) final  String? expiresAt;

/// Create a copy of AudioSiloCastTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCastTokenDtoCopyWith<_AudioSiloCastTokenDto> get copyWith => __$AudioSiloCastTokenDtoCopyWithImpl<_AudioSiloCastTokenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCastTokenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCastTokenDto&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,expiresAt);
}

@override
String toString() {
    return 'AudioSiloCastTokenDto(token: $token, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCastTokenDtoCopyWith<$Res> implements $AudioSiloCastTokenDtoCopyWith<$Res> {
  factory _$AudioSiloCastTokenDtoCopyWith(_AudioSiloCastTokenDto value, $Res Function(_AudioSiloCastTokenDto) _then) = __$AudioSiloCastTokenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt
});




}
/// @nodoc
class __$AudioSiloCastTokenDtoCopyWithImpl<$Res>
    implements _$AudioSiloCastTokenDtoCopyWith<$Res> {
  __$AudioSiloCastTokenDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCastTokenDto _self;
  final $Res Function(_AudioSiloCastTokenDto) _then;

/// Create a copy of AudioSiloCastTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? expiresAt = freezed,}) {
  return _then(_AudioSiloCastTokenDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloDevicesDto {

 List<AudioSiloDeviceDto> get devices;
/// Create a copy of AudioSiloDevicesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloDevicesDtoCopyWith<AudioSiloDevicesDto> get copyWith => _$AudioSiloDevicesDtoCopyWithImpl<AudioSiloDevicesDto>(this as AudioSiloDevicesDto, _$identity);

  /// Serializes this AudioSiloDevicesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloDevicesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloDevicesDto&&const DeepCollectionEquality().equals(other.devices, _this.devices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloDevicesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.devices));
}

@override
String toString() {
  final _this = this as AudioSiloDevicesDto;
  return 'AudioSiloDevicesDto(devices: ${_this.devices})';
}


}

/// @nodoc
abstract mixin class $AudioSiloDevicesDtoCopyWith<$Res>  {
  factory $AudioSiloDevicesDtoCopyWith(AudioSiloDevicesDto value, $Res Function(AudioSiloDevicesDto) _then) = _$AudioSiloDevicesDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloDeviceDto> devices
});




}
/// @nodoc
class _$AudioSiloDevicesDtoCopyWithImpl<$Res>
    implements $AudioSiloDevicesDtoCopyWith<$Res> {
  _$AudioSiloDevicesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloDevicesDto _self;
  final $Res Function(AudioSiloDevicesDto) _then;

/// Create a copy of AudioSiloDevicesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? devices = null,}) {
  return _then(AudioSiloDevicesDto(
devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<AudioSiloDeviceDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloDevicesDto].
extension AudioSiloDevicesDtoPatterns on AudioSiloDevicesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloDevicesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloDevicesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloDevicesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDevicesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloDevicesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDevicesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloDeviceDto> devices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloDevicesDto() when $default != null:
return $default(_that.devices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloDeviceDto> devices)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDevicesDto():
return $default(_that.devices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloDeviceDto> devices)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDevicesDto() when $default != null:
return $default(_that.devices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloDevicesDto implements AudioSiloDevicesDto {
  const _AudioSiloDevicesDto({ List<AudioSiloDeviceDto> devices = const <AudioSiloDeviceDto>[]}): _devices = devices;
  factory _AudioSiloDevicesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDevicesDtoFromJson(json);

 final  List<AudioSiloDeviceDto> _devices;
@override@JsonKey() List<AudioSiloDeviceDto> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}


/// Create a copy of AudioSiloDevicesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloDevicesDtoCopyWith<_AudioSiloDevicesDto> get copyWith => __$AudioSiloDevicesDtoCopyWithImpl<_AudioSiloDevicesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloDevicesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloDevicesDto&&const DeepCollectionEquality().equals(other.devices, _devices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_devices));
}

@override
String toString() {
    return 'AudioSiloDevicesDto(devices: $devices)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloDevicesDtoCopyWith<$Res> implements $AudioSiloDevicesDtoCopyWith<$Res> {
  factory _$AudioSiloDevicesDtoCopyWith(_AudioSiloDevicesDto value, $Res Function(_AudioSiloDevicesDto) _then) = __$AudioSiloDevicesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloDeviceDto> devices
});




}
/// @nodoc
class __$AudioSiloDevicesDtoCopyWithImpl<$Res>
    implements _$AudioSiloDevicesDtoCopyWith<$Res> {
  __$AudioSiloDevicesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloDevicesDto _self;
  final $Res Function(_AudioSiloDevicesDto) _then;

/// Create a copy of AudioSiloDevicesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? devices = null,}) {
  return _then(_AudioSiloDevicesDto(
devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<AudioSiloDeviceDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloDeviceDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get kind;@JsonKey(fromJson: jsonNonEmptyString) String? get name; AudioSiloDeviceClientDto? get client;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? get lastSeen;@JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString) String? get lastIp;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get current;@JsonKey(name: 'member_sign_ins') List<AudioSiloMemberSignInDto> get memberSignIns;
/// Create a copy of AudioSiloDeviceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloDeviceDtoCopyWith<AudioSiloDeviceDto> get copyWith => _$AudioSiloDeviceDtoCopyWithImpl<AudioSiloDeviceDto>(this as AudioSiloDeviceDto, _$identity);

  /// Serializes this AudioSiloDeviceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloDeviceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloDeviceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastSeen, _this.lastSeen) || other.lastSeen == _this.lastSeen)&&(identical(other.lastIp, _this.lastIp) || other.lastIp == _this.lastIp)&&(identical(other.current, _this.current) || other.current == _this.current)&&const DeepCollectionEquality().equals(other.memberSignIns, _this.memberSignIns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloDeviceDto;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.name,_this.client,_this.createdAt,_this.lastSeen,_this.lastIp,_this.current,const DeepCollectionEquality().hash(_this.memberSignIns));
}

@override
String toString() {
  final _this = this as AudioSiloDeviceDto;
  return 'AudioSiloDeviceDto(id: ${_this.id}, kind: ${_this.kind}, name: ${_this.name}, client: ${_this.client}, createdAt: ${_this.createdAt}, lastSeen: ${_this.lastSeen}, lastIp: ${_this.lastIp}, current: ${_this.current}, memberSignIns: ${_this.memberSignIns})';
}


}

/// @nodoc
abstract mixin class $AudioSiloDeviceDtoCopyWith<$Res>  {
  factory $AudioSiloDeviceDtoCopyWith(AudioSiloDeviceDto value, $Res Function(AudioSiloDeviceDto) _then) = _$AudioSiloDeviceDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? kind,@JsonKey(fromJson: jsonNonEmptyString) String? name, AudioSiloDeviceClientDto? client,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen,@JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString) String? lastIp,@JsonKey(fromJson: jsonBoolFromDynamic) bool? current,@JsonKey(name: 'member_sign_ins') List<AudioSiloMemberSignInDto> memberSignIns
});


$AudioSiloDeviceClientDtoCopyWith<$Res>? get client;

}
/// @nodoc
class _$AudioSiloDeviceDtoCopyWithImpl<$Res>
    implements $AudioSiloDeviceDtoCopyWith<$Res> {
  _$AudioSiloDeviceDtoCopyWithImpl(this._self, this._then);

  final AudioSiloDeviceDto _self;
  final $Res Function(AudioSiloDeviceDto) _then;

/// Create a copy of AudioSiloDeviceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? kind = freezed,Object? name = freezed,Object? client = freezed,Object? createdAt = freezed,Object? lastSeen = freezed,Object? lastIp = freezed,Object? current = freezed,Object? memberSignIns = null,}) {
  return _then(AudioSiloDeviceDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as AudioSiloDeviceClientDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as String?,lastIp: freezed == lastIp ? _self.lastIp : lastIp // ignore: cast_nullable_to_non_nullable
as String?,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool?,memberSignIns: null == memberSignIns ? _self.memberSignIns : memberSignIns // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMemberSignInDto>,
  ));
}
/// Create a copy of AudioSiloDeviceDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloDeviceClientDtoCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $AudioSiloDeviceClientDtoCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloDeviceDto].
extension AudioSiloDeviceDtoPatterns on AudioSiloDeviceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloDeviceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloDeviceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloDeviceDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDeviceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloDeviceDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDeviceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(fromJson: jsonNonEmptyString)  String? name,  AudioSiloDeviceClientDto? client, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen, @JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString)  String? lastIp, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? current, @JsonKey(name: 'member_sign_ins')  List<AudioSiloMemberSignInDto> memberSignIns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloDeviceDto() when $default != null:
return $default(_that.id,_that.kind,_that.name,_that.client,_that.createdAt,_that.lastSeen,_that.lastIp,_that.current,_that.memberSignIns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(fromJson: jsonNonEmptyString)  String? name,  AudioSiloDeviceClientDto? client, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen, @JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString)  String? lastIp, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? current, @JsonKey(name: 'member_sign_ins')  List<AudioSiloMemberSignInDto> memberSignIns)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDeviceDto():
return $default(_that.id,_that.kind,_that.name,_that.client,_that.createdAt,_that.lastSeen,_that.lastIp,_that.current,_that.memberSignIns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(fromJson: jsonNonEmptyString)  String? name,  AudioSiloDeviceClientDto? client, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen, @JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString)  String? lastIp, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? current, @JsonKey(name: 'member_sign_ins')  List<AudioSiloMemberSignInDto> memberSignIns)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDeviceDto() when $default != null:
return $default(_that.id,_that.kind,_that.name,_that.client,_that.createdAt,_that.lastSeen,_that.lastIp,_that.current,_that.memberSignIns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloDeviceDto implements AudioSiloDeviceDto {
  const _AudioSiloDeviceDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.kind, @JsonKey(fromJson: jsonNonEmptyString) this.name, this.client, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) this.lastSeen, @JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString) this.lastIp, @JsonKey(fromJson: jsonBoolFromDynamic) this.current, @JsonKey(name: 'member_sign_ins')  List<AudioSiloMemberSignInDto> memberSignIns = const <AudioSiloMemberSignInDto>[]}): _memberSignIns = memberSignIns;
  factory _AudioSiloDeviceDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDeviceDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? kind;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override final  AudioSiloDeviceClientDto? client;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) final  String? lastSeen;
@override@JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString) final  String? lastIp;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? current;
 final  List<AudioSiloMemberSignInDto> _memberSignIns;
@override@JsonKey(name: 'member_sign_ins') List<AudioSiloMemberSignInDto> get memberSignIns {
  if (_memberSignIns is EqualUnmodifiableListView) return _memberSignIns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberSignIns);
}


/// Create a copy of AudioSiloDeviceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloDeviceDtoCopyWith<_AudioSiloDeviceDto> get copyWith => __$AudioSiloDeviceDtoCopyWithImpl<_AudioSiloDeviceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloDeviceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloDeviceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.name, name) || other.name == name)&&(identical(other.client, client) || other.client == client)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen)&&(identical(other.lastIp, lastIp) || other.lastIp == lastIp)&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other.memberSignIns, _memberSignIns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,name,client,createdAt,lastSeen,lastIp,current,const DeepCollectionEquality().hash(_memberSignIns));
}

@override
String toString() {
    return 'AudioSiloDeviceDto(id: $id, kind: $kind, name: $name, client: $client, createdAt: $createdAt, lastSeen: $lastSeen, lastIp: $lastIp, current: $current, memberSignIns: $memberSignIns)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloDeviceDtoCopyWith<$Res> implements $AudioSiloDeviceDtoCopyWith<$Res> {
  factory _$AudioSiloDeviceDtoCopyWith(_AudioSiloDeviceDto value, $Res Function(_AudioSiloDeviceDto) _then) = __$AudioSiloDeviceDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? kind,@JsonKey(fromJson: jsonNonEmptyString) String? name, AudioSiloDeviceClientDto? client,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen,@JsonKey(name: 'last_ip', fromJson: jsonNonEmptyString) String? lastIp,@JsonKey(fromJson: jsonBoolFromDynamic) bool? current,@JsonKey(name: 'member_sign_ins') List<AudioSiloMemberSignInDto> memberSignIns
});


@override $AudioSiloDeviceClientDtoCopyWith<$Res>? get client;

}
/// @nodoc
class __$AudioSiloDeviceDtoCopyWithImpl<$Res>
    implements _$AudioSiloDeviceDtoCopyWith<$Res> {
  __$AudioSiloDeviceDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloDeviceDto _self;
  final $Res Function(_AudioSiloDeviceDto) _then;

/// Create a copy of AudioSiloDeviceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? kind = freezed,Object? name = freezed,Object? client = freezed,Object? createdAt = freezed,Object? lastSeen = freezed,Object? lastIp = freezed,Object? current = freezed,Object? memberSignIns = null,}) {
  return _then(_AudioSiloDeviceDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as AudioSiloDeviceClientDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as String?,lastIp: freezed == lastIp ? _self.lastIp : lastIp // ignore: cast_nullable_to_non_nullable
as String?,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool?,memberSignIns: null == memberSignIns ? _self._memberSignIns : memberSignIns // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMemberSignInDto>,
  ));
}

/// Create a copy of AudioSiloDeviceDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloDeviceClientDtoCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $AudioSiloDeviceClientDtoCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloDeviceClientDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get app;@JsonKey(fromJson: jsonNonEmptyString) String? get version;
/// Create a copy of AudioSiloDeviceClientDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloDeviceClientDtoCopyWith<AudioSiloDeviceClientDto> get copyWith => _$AudioSiloDeviceClientDtoCopyWithImpl<AudioSiloDeviceClientDto>(this as AudioSiloDeviceClientDto, _$identity);

  /// Serializes this AudioSiloDeviceClientDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloDeviceClientDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloDeviceClientDto&&(identical(other.app, _this.app) || other.app == _this.app)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloDeviceClientDto;
  return Object.hash(runtimeType,_this.app,_this.version);
}

@override
String toString() {
  final _this = this as AudioSiloDeviceClientDto;
  return 'AudioSiloDeviceClientDto(app: ${_this.app}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $AudioSiloDeviceClientDtoCopyWith<$Res>  {
  factory $AudioSiloDeviceClientDtoCopyWith(AudioSiloDeviceClientDto value, $Res Function(AudioSiloDeviceClientDto) _then) = _$AudioSiloDeviceClientDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? app,@JsonKey(fromJson: jsonNonEmptyString) String? version
});




}
/// @nodoc
class _$AudioSiloDeviceClientDtoCopyWithImpl<$Res>
    implements $AudioSiloDeviceClientDtoCopyWith<$Res> {
  _$AudioSiloDeviceClientDtoCopyWithImpl(this._self, this._then);

  final AudioSiloDeviceClientDto _self;
  final $Res Function(AudioSiloDeviceClientDto) _then;

/// Create a copy of AudioSiloDeviceClientDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? app = freezed,Object? version = freezed,}) {
  return _then(AudioSiloDeviceClientDto(
app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloDeviceClientDto].
extension AudioSiloDeviceClientDtoPatterns on AudioSiloDeviceClientDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloDeviceClientDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloDeviceClientDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloDeviceClientDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDeviceClientDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloDeviceClientDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDeviceClientDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? app, @JsonKey(fromJson: jsonNonEmptyString)  String? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloDeviceClientDto() when $default != null:
return $default(_that.app,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? app, @JsonKey(fromJson: jsonNonEmptyString)  String? version)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDeviceClientDto():
return $default(_that.app,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? app, @JsonKey(fromJson: jsonNonEmptyString)  String? version)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDeviceClientDto() when $default != null:
return $default(_that.app,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloDeviceClientDto implements AudioSiloDeviceClientDto {
  const _AudioSiloDeviceClientDto({@JsonKey(fromJson: jsonNonEmptyString) this.app, @JsonKey(fromJson: jsonNonEmptyString) this.version});
  factory _AudioSiloDeviceClientDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDeviceClientDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? app;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? version;

/// Create a copy of AudioSiloDeviceClientDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloDeviceClientDtoCopyWith<_AudioSiloDeviceClientDto> get copyWith => __$AudioSiloDeviceClientDtoCopyWithImpl<_AudioSiloDeviceClientDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloDeviceClientDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloDeviceClientDto&&(identical(other.app, app) || other.app == app)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,app,version);
}

@override
String toString() {
    return 'AudioSiloDeviceClientDto(app: $app, version: $version)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloDeviceClientDtoCopyWith<$Res> implements $AudioSiloDeviceClientDtoCopyWith<$Res> {
  factory _$AudioSiloDeviceClientDtoCopyWith(_AudioSiloDeviceClientDto value, $Res Function(_AudioSiloDeviceClientDto) _then) = __$AudioSiloDeviceClientDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? app,@JsonKey(fromJson: jsonNonEmptyString) String? version
});




}
/// @nodoc
class __$AudioSiloDeviceClientDtoCopyWithImpl<$Res>
    implements _$AudioSiloDeviceClientDtoCopyWith<$Res> {
  __$AudioSiloDeviceClientDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloDeviceClientDto _self;
  final $Res Function(_AudioSiloDeviceClientDto) _then;

/// Create a copy of AudioSiloDeviceClientDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? app = freezed,Object? version = freezed,}) {
  return _then(_AudioSiloDeviceClientDto(
app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMemberSignInDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get name;
/// Create a copy of AudioSiloMemberSignInDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMemberSignInDtoCopyWith<AudioSiloMemberSignInDto> get copyWith => _$AudioSiloMemberSignInDtoCopyWithImpl<AudioSiloMemberSignInDto>(this as AudioSiloMemberSignInDto, _$identity);

  /// Serializes this AudioSiloMemberSignInDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMemberSignInDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMemberSignInDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMemberSignInDto;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as AudioSiloMemberSignInDto;
  return 'AudioSiloMemberSignInDto(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMemberSignInDtoCopyWith<$Res>  {
  factory $AudioSiloMemberSignInDtoCopyWith(AudioSiloMemberSignInDto value, $Res Function(AudioSiloMemberSignInDto) _then) = _$AudioSiloMemberSignInDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name
});




}
/// @nodoc
class _$AudioSiloMemberSignInDtoCopyWithImpl<$Res>
    implements $AudioSiloMemberSignInDtoCopyWith<$Res> {
  _$AudioSiloMemberSignInDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMemberSignInDto _self;
  final $Res Function(AudioSiloMemberSignInDto) _then;

/// Create a copy of AudioSiloMemberSignInDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(AudioSiloMemberSignInDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMemberSignInDto].
extension AudioSiloMemberSignInDtoPatterns on AudioSiloMemberSignInDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMemberSignInDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMemberSignInDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMemberSignInDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberSignInDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMemberSignInDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberSignInDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMemberSignInDto() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberSignInDto():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberSignInDto() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMemberSignInDto implements AudioSiloMemberSignInDto {
  const _AudioSiloMemberSignInDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.name});
  factory _AudioSiloMemberSignInDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberSignInDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;

/// Create a copy of AudioSiloMemberSignInDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMemberSignInDtoCopyWith<_AudioSiloMemberSignInDto> get copyWith => __$AudioSiloMemberSignInDtoCopyWithImpl<_AudioSiloMemberSignInDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMemberSignInDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMemberSignInDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'AudioSiloMemberSignInDto(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMemberSignInDtoCopyWith<$Res> implements $AudioSiloMemberSignInDtoCopyWith<$Res> {
  factory _$AudioSiloMemberSignInDtoCopyWith(_AudioSiloMemberSignInDto value, $Res Function(_AudioSiloMemberSignInDto) _then) = __$AudioSiloMemberSignInDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name
});




}
/// @nodoc
class __$AudioSiloMemberSignInDtoCopyWithImpl<$Res>
    implements _$AudioSiloMemberSignInDtoCopyWith<$Res> {
  __$AudioSiloMemberSignInDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMemberSignInDto _self;
  final $Res Function(_AudioSiloMemberSignInDto) _then;

/// Create a copy of AudioSiloMemberSignInDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_AudioSiloMemberSignInDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloApiKeyDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get label;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? get lastSeen;
/// Create a copy of AudioSiloApiKeyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloApiKeyDtoCopyWith<AudioSiloApiKeyDto> get copyWith => _$AudioSiloApiKeyDtoCopyWithImpl<AudioSiloApiKeyDto>(this as AudioSiloApiKeyDto, _$identity);

  /// Serializes this AudioSiloApiKeyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloApiKeyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloApiKeyDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastSeen, _this.lastSeen) || other.lastSeen == _this.lastSeen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloApiKeyDto;
  return Object.hash(runtimeType,_this.id,_this.label,_this.createdAt,_this.lastSeen);
}

@override
String toString() {
  final _this = this as AudioSiloApiKeyDto;
  return 'AudioSiloApiKeyDto(id: ${_this.id}, label: ${_this.label}, createdAt: ${_this.createdAt}, lastSeen: ${_this.lastSeen})';
}


}

/// @nodoc
abstract mixin class $AudioSiloApiKeyDtoCopyWith<$Res>  {
  factory $AudioSiloApiKeyDtoCopyWith(AudioSiloApiKeyDto value, $Res Function(AudioSiloApiKeyDto) _then) = _$AudioSiloApiKeyDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? label,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen
});




}
/// @nodoc
class _$AudioSiloApiKeyDtoCopyWithImpl<$Res>
    implements $AudioSiloApiKeyDtoCopyWith<$Res> {
  _$AudioSiloApiKeyDtoCopyWithImpl(this._self, this._then);

  final AudioSiloApiKeyDto _self;
  final $Res Function(AudioSiloApiKeyDto) _then;

/// Create a copy of AudioSiloApiKeyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? label = freezed,Object? createdAt = freezed,Object? lastSeen = freezed,}) {
  return _then(AudioSiloApiKeyDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloApiKeyDto].
extension AudioSiloApiKeyDtoPatterns on AudioSiloApiKeyDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloApiKeyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloApiKeyDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloApiKeyDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloApiKeyDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloApiKeyDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloApiKeyDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloApiKeyDto() when $default != null:
return $default(_that.id,_that.label,_that.createdAt,_that.lastSeen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloApiKeyDto():
return $default(_that.id,_that.label,_that.createdAt,_that.lastSeen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloApiKeyDto() when $default != null:
return $default(_that.id,_that.label,_that.createdAt,_that.lastSeen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloApiKeyDto implements AudioSiloApiKeyDto {
  const _AudioSiloApiKeyDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.label, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) this.lastSeen});
  factory _AudioSiloApiKeyDto.fromJson(Map<String, dynamic> json) => _$AudioSiloApiKeyDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? label;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) final  String? lastSeen;

/// Create a copy of AudioSiloApiKeyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloApiKeyDtoCopyWith<_AudioSiloApiKeyDto> get copyWith => __$AudioSiloApiKeyDtoCopyWithImpl<_AudioSiloApiKeyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloApiKeyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloApiKeyDto&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,createdAt,lastSeen);
}

@override
String toString() {
    return 'AudioSiloApiKeyDto(id: $id, label: $label, createdAt: $createdAt, lastSeen: $lastSeen)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloApiKeyDtoCopyWith<$Res> implements $AudioSiloApiKeyDtoCopyWith<$Res> {
  factory _$AudioSiloApiKeyDtoCopyWith(_AudioSiloApiKeyDto value, $Res Function(_AudioSiloApiKeyDto) _then) = __$AudioSiloApiKeyDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? label,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen
});




}
/// @nodoc
class __$AudioSiloApiKeyDtoCopyWithImpl<$Res>
    implements _$AudioSiloApiKeyDtoCopyWith<$Res> {
  __$AudioSiloApiKeyDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloApiKeyDto _self;
  final $Res Function(_AudioSiloApiKeyDto) _then;

/// Create a copy of AudioSiloApiKeyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? label = freezed,Object? createdAt = freezed,Object? lastSeen = freezed,}) {
  return _then(_AudioSiloApiKeyDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloApiKeysDto {

@JsonKey(name: 'api_keys') List<AudioSiloApiKeyDto> get apiKeys;
/// Create a copy of AudioSiloApiKeysDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloApiKeysDtoCopyWith<AudioSiloApiKeysDto> get copyWith => _$AudioSiloApiKeysDtoCopyWithImpl<AudioSiloApiKeysDto>(this as AudioSiloApiKeysDto, _$identity);

  /// Serializes this AudioSiloApiKeysDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloApiKeysDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloApiKeysDto&&const DeepCollectionEquality().equals(other.apiKeys, _this.apiKeys));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloApiKeysDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.apiKeys));
}

@override
String toString() {
  final _this = this as AudioSiloApiKeysDto;
  return 'AudioSiloApiKeysDto(apiKeys: ${_this.apiKeys})';
}


}

/// @nodoc
abstract mixin class $AudioSiloApiKeysDtoCopyWith<$Res>  {
  factory $AudioSiloApiKeysDtoCopyWith(AudioSiloApiKeysDto value, $Res Function(AudioSiloApiKeysDto) _then) = _$AudioSiloApiKeysDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'api_keys') List<AudioSiloApiKeyDto> apiKeys
});




}
/// @nodoc
class _$AudioSiloApiKeysDtoCopyWithImpl<$Res>
    implements $AudioSiloApiKeysDtoCopyWith<$Res> {
  _$AudioSiloApiKeysDtoCopyWithImpl(this._self, this._then);

  final AudioSiloApiKeysDto _self;
  final $Res Function(AudioSiloApiKeysDto) _then;

/// Create a copy of AudioSiloApiKeysDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiKeys = null,}) {
  return _then(AudioSiloApiKeysDto(
apiKeys: null == apiKeys ? _self.apiKeys : apiKeys // ignore: cast_nullable_to_non_nullable
as List<AudioSiloApiKeyDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloApiKeysDto].
extension AudioSiloApiKeysDtoPatterns on AudioSiloApiKeysDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloApiKeysDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloApiKeysDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloApiKeysDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloApiKeysDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloApiKeysDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloApiKeysDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'api_keys')  List<AudioSiloApiKeyDto> apiKeys)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloApiKeysDto() when $default != null:
return $default(_that.apiKeys);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'api_keys')  List<AudioSiloApiKeyDto> apiKeys)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloApiKeysDto():
return $default(_that.apiKeys);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'api_keys')  List<AudioSiloApiKeyDto> apiKeys)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloApiKeysDto() when $default != null:
return $default(_that.apiKeys);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloApiKeysDto implements AudioSiloApiKeysDto {
  const _AudioSiloApiKeysDto({@JsonKey(name: 'api_keys')  List<AudioSiloApiKeyDto> apiKeys = const <AudioSiloApiKeyDto>[]}): _apiKeys = apiKeys;
  factory _AudioSiloApiKeysDto.fromJson(Map<String, dynamic> json) => _$AudioSiloApiKeysDtoFromJson(json);

 final  List<AudioSiloApiKeyDto> _apiKeys;
@override@JsonKey(name: 'api_keys') List<AudioSiloApiKeyDto> get apiKeys {
  if (_apiKeys is EqualUnmodifiableListView) return _apiKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apiKeys);
}


/// Create a copy of AudioSiloApiKeysDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloApiKeysDtoCopyWith<_AudioSiloApiKeysDto> get copyWith => __$AudioSiloApiKeysDtoCopyWithImpl<_AudioSiloApiKeysDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloApiKeysDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloApiKeysDto&&const DeepCollectionEquality().equals(other.apiKeys, _apiKeys));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_apiKeys));
}

@override
String toString() {
    return 'AudioSiloApiKeysDto(apiKeys: $apiKeys)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloApiKeysDtoCopyWith<$Res> implements $AudioSiloApiKeysDtoCopyWith<$Res> {
  factory _$AudioSiloApiKeysDtoCopyWith(_AudioSiloApiKeysDto value, $Res Function(_AudioSiloApiKeysDto) _then) = __$AudioSiloApiKeysDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'api_keys') List<AudioSiloApiKeyDto> apiKeys
});




}
/// @nodoc
class __$AudioSiloApiKeysDtoCopyWithImpl<$Res>
    implements _$AudioSiloApiKeysDtoCopyWith<$Res> {
  __$AudioSiloApiKeysDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloApiKeysDto _self;
  final $Res Function(_AudioSiloApiKeysDto) _then;

/// Create a copy of AudioSiloApiKeysDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiKeys = null,}) {
  return _then(_AudioSiloApiKeysDto(
apiKeys: null == apiKeys ? _self._apiKeys : apiKeys // ignore: cast_nullable_to_non_nullable
as List<AudioSiloApiKeyDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloIssuedKeyDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get token;@JsonKey(name: 'api_key') AudioSiloApiKeyDto get apiKey;
/// Create a copy of AudioSiloIssuedKeyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloIssuedKeyDtoCopyWith<AudioSiloIssuedKeyDto> get copyWith => _$AudioSiloIssuedKeyDtoCopyWithImpl<AudioSiloIssuedKeyDto>(this as AudioSiloIssuedKeyDto, _$identity);

  /// Serializes this AudioSiloIssuedKeyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloIssuedKeyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloIssuedKeyDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloIssuedKeyDto;
  return Object.hash(runtimeType,_this.token,_this.apiKey);
}

@override
String toString() {
  final _this = this as AudioSiloIssuedKeyDto;
  return 'AudioSiloIssuedKeyDto(token: ${_this.token}, apiKey: ${_this.apiKey})';
}


}

/// @nodoc
abstract mixin class $AudioSiloIssuedKeyDtoCopyWith<$Res>  {
  factory $AudioSiloIssuedKeyDtoCopyWith(AudioSiloIssuedKeyDto value, $Res Function(AudioSiloIssuedKeyDto) _then) = _$AudioSiloIssuedKeyDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'api_key') AudioSiloApiKeyDto apiKey
});


$AudioSiloApiKeyDtoCopyWith<$Res> get apiKey;

}
/// @nodoc
class _$AudioSiloIssuedKeyDtoCopyWithImpl<$Res>
    implements $AudioSiloIssuedKeyDtoCopyWith<$Res> {
  _$AudioSiloIssuedKeyDtoCopyWithImpl(this._self, this._then);

  final AudioSiloIssuedKeyDto _self;
  final $Res Function(AudioSiloIssuedKeyDto) _then;

/// Create a copy of AudioSiloIssuedKeyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? apiKey = null,}) {
  return _then(AudioSiloIssuedKeyDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as AudioSiloApiKeyDto,
  ));
}
/// Create a copy of AudioSiloIssuedKeyDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloApiKeyDtoCopyWith<$Res> get apiKey {
  
  return $AudioSiloApiKeyDtoCopyWith<$Res>(_self.apiKey, (value) {
    return _then(_self.copyWith(apiKey: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloIssuedKeyDto].
extension AudioSiloIssuedKeyDtoPatterns on AudioSiloIssuedKeyDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloIssuedKeyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloIssuedKeyDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloIssuedKeyDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloIssuedKeyDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloIssuedKeyDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloIssuedKeyDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'api_key')  AudioSiloApiKeyDto apiKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloIssuedKeyDto() when $default != null:
return $default(_that.token,_that.apiKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'api_key')  AudioSiloApiKeyDto apiKey)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloIssuedKeyDto():
return $default(_that.token,_that.apiKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'api_key')  AudioSiloApiKeyDto apiKey)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloIssuedKeyDto() when $default != null:
return $default(_that.token,_that.apiKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloIssuedKeyDto implements AudioSiloIssuedKeyDto {
  const _AudioSiloIssuedKeyDto({@JsonKey(fromJson: jsonNonEmptyString) this.token, @JsonKey(name: 'api_key') required this.apiKey});
  factory _AudioSiloIssuedKeyDto.fromJson(Map<String, dynamic> json) => _$AudioSiloIssuedKeyDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? token;
@override@JsonKey(name: 'api_key') final  AudioSiloApiKeyDto apiKey;

/// Create a copy of AudioSiloIssuedKeyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloIssuedKeyDtoCopyWith<_AudioSiloIssuedKeyDto> get copyWith => __$AudioSiloIssuedKeyDtoCopyWithImpl<_AudioSiloIssuedKeyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloIssuedKeyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloIssuedKeyDto&&(identical(other.token, token) || other.token == token)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,apiKey);
}

@override
String toString() {
    return 'AudioSiloIssuedKeyDto(token: $token, apiKey: $apiKey)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloIssuedKeyDtoCopyWith<$Res> implements $AudioSiloIssuedKeyDtoCopyWith<$Res> {
  factory _$AudioSiloIssuedKeyDtoCopyWith(_AudioSiloIssuedKeyDto value, $Res Function(_AudioSiloIssuedKeyDto) _then) = __$AudioSiloIssuedKeyDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'api_key') AudioSiloApiKeyDto apiKey
});


@override $AudioSiloApiKeyDtoCopyWith<$Res> get apiKey;

}
/// @nodoc
class __$AudioSiloIssuedKeyDtoCopyWithImpl<$Res>
    implements _$AudioSiloIssuedKeyDtoCopyWith<$Res> {
  __$AudioSiloIssuedKeyDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloIssuedKeyDto _self;
  final $Res Function(_AudioSiloIssuedKeyDto) _then;

/// Create a copy of AudioSiloIssuedKeyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? apiKey = null,}) {
  return _then(_AudioSiloIssuedKeyDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as AudioSiloApiKeyDto,
  ));
}

/// Create a copy of AudioSiloIssuedKeyDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloApiKeyDtoCopyWith<$Res> get apiKey {
  
  return $AudioSiloApiKeyDtoCopyWith<$Res>(_self.apiKey, (value) {
    return _then(_self.copyWith(apiKey: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloReaderDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? get lastSeen;
/// Create a copy of AudioSiloReaderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloReaderDtoCopyWith<AudioSiloReaderDto> get copyWith => _$AudioSiloReaderDtoCopyWithImpl<AudioSiloReaderDto>(this as AudioSiloReaderDto, _$identity);

  /// Serializes this AudioSiloReaderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloReaderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloReaderDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastSeen, _this.lastSeen) || other.lastSeen == _this.lastSeen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloReaderDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.lastSeen);
}

@override
String toString() {
  final _this = this as AudioSiloReaderDto;
  return 'AudioSiloReaderDto(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, lastSeen: ${_this.lastSeen})';
}


}

/// @nodoc
abstract mixin class $AudioSiloReaderDtoCopyWith<$Res>  {
  factory $AudioSiloReaderDtoCopyWith(AudioSiloReaderDto value, $Res Function(AudioSiloReaderDto) _then) = _$AudioSiloReaderDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen
});




}
/// @nodoc
class _$AudioSiloReaderDtoCopyWithImpl<$Res>
    implements $AudioSiloReaderDtoCopyWith<$Res> {
  _$AudioSiloReaderDtoCopyWithImpl(this._self, this._then);

  final AudioSiloReaderDto _self;
  final $Res Function(AudioSiloReaderDto) _then;

/// Create a copy of AudioSiloReaderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? createdAt = freezed,Object? lastSeen = freezed,}) {
  return _then(AudioSiloReaderDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloReaderDto].
extension AudioSiloReaderDtoPatterns on AudioSiloReaderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloReaderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloReaderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloReaderDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReaderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloReaderDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReaderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloReaderDto() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.lastSeen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReaderDto():
return $default(_that.id,_that.name,_that.createdAt,_that.lastSeen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString)  String? lastSeen)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReaderDto() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.lastSeen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloReaderDto implements AudioSiloReaderDto {
  const _AudioSiloReaderDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) this.lastSeen});
  factory _AudioSiloReaderDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReaderDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) final  String? lastSeen;

/// Create a copy of AudioSiloReaderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloReaderDtoCopyWith<_AudioSiloReaderDto> get copyWith => __$AudioSiloReaderDtoCopyWithImpl<_AudioSiloReaderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloReaderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloReaderDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,lastSeen);
}

@override
String toString() {
    return 'AudioSiloReaderDto(id: $id, name: $name, createdAt: $createdAt, lastSeen: $lastSeen)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloReaderDtoCopyWith<$Res> implements $AudioSiloReaderDtoCopyWith<$Res> {
  factory _$AudioSiloReaderDtoCopyWith(_AudioSiloReaderDto value, $Res Function(_AudioSiloReaderDto) _then) = __$AudioSiloReaderDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'last_seen', fromJson: jsonNonEmptyString) String? lastSeen
});




}
/// @nodoc
class __$AudioSiloReaderDtoCopyWithImpl<$Res>
    implements _$AudioSiloReaderDtoCopyWith<$Res> {
  __$AudioSiloReaderDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloReaderDto _self;
  final $Res Function(_AudioSiloReaderDto) _then;

/// Create a copy of AudioSiloReaderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? createdAt = freezed,Object? lastSeen = freezed,}) {
  return _then(_AudioSiloReaderDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloReadersDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get username;@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? get kosyncPath;@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? get opdsPath; List<AudioSiloReaderDto> get readers;
/// Create a copy of AudioSiloReadersDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloReadersDtoCopyWith<AudioSiloReadersDto> get copyWith => _$AudioSiloReadersDtoCopyWithImpl<AudioSiloReadersDto>(this as AudioSiloReadersDto, _$identity);

  /// Serializes this AudioSiloReadersDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloReadersDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloReadersDto&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.kosyncPath, _this.kosyncPath) || other.kosyncPath == _this.kosyncPath)&&(identical(other.opdsPath, _this.opdsPath) || other.opdsPath == _this.opdsPath)&&const DeepCollectionEquality().equals(other.readers, _this.readers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloReadersDto;
  return Object.hash(runtimeType,_this.username,_this.kosyncPath,_this.opdsPath,const DeepCollectionEquality().hash(_this.readers));
}

@override
String toString() {
  final _this = this as AudioSiloReadersDto;
  return 'AudioSiloReadersDto(username: ${_this.username}, kosyncPath: ${_this.kosyncPath}, opdsPath: ${_this.opdsPath}, readers: ${_this.readers})';
}


}

/// @nodoc
abstract mixin class $AudioSiloReadersDtoCopyWith<$Res>  {
  factory $AudioSiloReadersDtoCopyWith(AudioSiloReadersDto value, $Res Function(AudioSiloReadersDto) _then) = _$AudioSiloReadersDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? kosyncPath,@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? opdsPath, List<AudioSiloReaderDto> readers
});




}
/// @nodoc
class _$AudioSiloReadersDtoCopyWithImpl<$Res>
    implements $AudioSiloReadersDtoCopyWith<$Res> {
  _$AudioSiloReadersDtoCopyWithImpl(this._self, this._then);

  final AudioSiloReadersDto _self;
  final $Res Function(AudioSiloReadersDto) _then;

/// Create a copy of AudioSiloReadersDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = freezed,Object? kosyncPath = freezed,Object? opdsPath = freezed,Object? readers = null,}) {
  return _then(AudioSiloReadersDto(
username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,kosyncPath: freezed == kosyncPath ? _self.kosyncPath : kosyncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,readers: null == readers ? _self.readers : readers // ignore: cast_nullable_to_non_nullable
as List<AudioSiloReaderDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloReadersDto].
extension AudioSiloReadersDtoPatterns on AudioSiloReadersDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloReadersDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloReadersDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloReadersDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadersDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloReadersDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadersDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString)  String? kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString)  String? opdsPath,  List<AudioSiloReaderDto> readers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloReadersDto() when $default != null:
return $default(_that.username,_that.kosyncPath,_that.opdsPath,_that.readers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString)  String? kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString)  String? opdsPath,  List<AudioSiloReaderDto> readers)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadersDto():
return $default(_that.username,_that.kosyncPath,_that.opdsPath,_that.readers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString)  String? kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString)  String? opdsPath,  List<AudioSiloReaderDto> readers)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadersDto() when $default != null:
return $default(_that.username,_that.kosyncPath,_that.opdsPath,_that.readers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloReadersDto implements AudioSiloReadersDto {
  const _AudioSiloReadersDto({@JsonKey(fromJson: jsonNonEmptyString) this.username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) this.kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) this.opdsPath,  List<AudioSiloReaderDto> readers = const <AudioSiloReaderDto>[]}): _readers = readers;
  factory _AudioSiloReadersDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadersDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? username;
@override@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) final  String? kosyncPath;
@override@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) final  String? opdsPath;
 final  List<AudioSiloReaderDto> _readers;
@override@JsonKey() List<AudioSiloReaderDto> get readers {
  if (_readers is EqualUnmodifiableListView) return _readers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_readers);
}


/// Create a copy of AudioSiloReadersDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloReadersDtoCopyWith<_AudioSiloReadersDto> get copyWith => __$AudioSiloReadersDtoCopyWithImpl<_AudioSiloReadersDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloReadersDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloReadersDto&&(identical(other.username, username) || other.username == username)&&(identical(other.kosyncPath, kosyncPath) || other.kosyncPath == kosyncPath)&&(identical(other.opdsPath, opdsPath) || other.opdsPath == opdsPath)&&const DeepCollectionEquality().equals(other.readers, _readers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,username,kosyncPath,opdsPath,const DeepCollectionEquality().hash(_readers));
}

@override
String toString() {
    return 'AudioSiloReadersDto(username: $username, kosyncPath: $kosyncPath, opdsPath: $opdsPath, readers: $readers)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloReadersDtoCopyWith<$Res> implements $AudioSiloReadersDtoCopyWith<$Res> {
  factory _$AudioSiloReadersDtoCopyWith(_AudioSiloReadersDto value, $Res Function(_AudioSiloReadersDto) _then) = __$AudioSiloReadersDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? kosyncPath,@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? opdsPath, List<AudioSiloReaderDto> readers
});




}
/// @nodoc
class __$AudioSiloReadersDtoCopyWithImpl<$Res>
    implements _$AudioSiloReadersDtoCopyWith<$Res> {
  __$AudioSiloReadersDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloReadersDto _self;
  final $Res Function(_AudioSiloReadersDto) _then;

/// Create a copy of AudioSiloReadersDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = freezed,Object? kosyncPath = freezed,Object? opdsPath = freezed,Object? readers = null,}) {
  return _then(_AudioSiloReadersDto(
username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,kosyncPath: freezed == kosyncPath ? _self.kosyncPath : kosyncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,readers: null == readers ? _self._readers : readers // ignore: cast_nullable_to_non_nullable
as List<AudioSiloReaderDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloIssuedReaderDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get secret;@JsonKey(fromJson: jsonNonEmptyString) String? get username;@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? get kosyncPath;@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? get opdsPath; AudioSiloReaderDto get reader;
/// Create a copy of AudioSiloIssuedReaderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloIssuedReaderDtoCopyWith<AudioSiloIssuedReaderDto> get copyWith => _$AudioSiloIssuedReaderDtoCopyWithImpl<AudioSiloIssuedReaderDto>(this as AudioSiloIssuedReaderDto, _$identity);

  /// Serializes this AudioSiloIssuedReaderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloIssuedReaderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloIssuedReaderDto&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.kosyncPath, _this.kosyncPath) || other.kosyncPath == _this.kosyncPath)&&(identical(other.opdsPath, _this.opdsPath) || other.opdsPath == _this.opdsPath)&&(identical(other.reader, _this.reader) || other.reader == _this.reader));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloIssuedReaderDto;
  return Object.hash(runtimeType,_this.secret,_this.username,_this.kosyncPath,_this.opdsPath,_this.reader);
}

@override
String toString() {
  final _this = this as AudioSiloIssuedReaderDto;
  return 'AudioSiloIssuedReaderDto(secret: ${_this.secret}, username: ${_this.username}, kosyncPath: ${_this.kosyncPath}, opdsPath: ${_this.opdsPath}, reader: ${_this.reader})';
}


}

/// @nodoc
abstract mixin class $AudioSiloIssuedReaderDtoCopyWith<$Res>  {
  factory $AudioSiloIssuedReaderDtoCopyWith(AudioSiloIssuedReaderDto value, $Res Function(AudioSiloIssuedReaderDto) _then) = _$AudioSiloIssuedReaderDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? secret,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? kosyncPath,@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? opdsPath, AudioSiloReaderDto reader
});


$AudioSiloReaderDtoCopyWith<$Res> get reader;

}
/// @nodoc
class _$AudioSiloIssuedReaderDtoCopyWithImpl<$Res>
    implements $AudioSiloIssuedReaderDtoCopyWith<$Res> {
  _$AudioSiloIssuedReaderDtoCopyWithImpl(this._self, this._then);

  final AudioSiloIssuedReaderDto _self;
  final $Res Function(AudioSiloIssuedReaderDto) _then;

/// Create a copy of AudioSiloIssuedReaderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = freezed,Object? username = freezed,Object? kosyncPath = freezed,Object? opdsPath = freezed,Object? reader = null,}) {
  return _then(AudioSiloIssuedReaderDto(
secret: freezed == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,kosyncPath: freezed == kosyncPath ? _self.kosyncPath : kosyncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,reader: null == reader ? _self.reader : reader // ignore: cast_nullable_to_non_nullable
as AudioSiloReaderDto,
  ));
}
/// Create a copy of AudioSiloIssuedReaderDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloReaderDtoCopyWith<$Res> get reader {
  
  return $AudioSiloReaderDtoCopyWith<$Res>(_self.reader, (value) {
    return _then(_self.copyWith(reader: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloIssuedReaderDto].
extension AudioSiloIssuedReaderDtoPatterns on AudioSiloIssuedReaderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloIssuedReaderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloIssuedReaderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloIssuedReaderDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloIssuedReaderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloIssuedReaderDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloIssuedReaderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? secret, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString)  String? kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString)  String? opdsPath,  AudioSiloReaderDto reader)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloIssuedReaderDto() when $default != null:
return $default(_that.secret,_that.username,_that.kosyncPath,_that.opdsPath,_that.reader);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? secret, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString)  String? kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString)  String? opdsPath,  AudioSiloReaderDto reader)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloIssuedReaderDto():
return $default(_that.secret,_that.username,_that.kosyncPath,_that.opdsPath,_that.reader);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? secret, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString)  String? kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString)  String? opdsPath,  AudioSiloReaderDto reader)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloIssuedReaderDto() when $default != null:
return $default(_that.secret,_that.username,_that.kosyncPath,_that.opdsPath,_that.reader);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloIssuedReaderDto implements AudioSiloIssuedReaderDto {
  const _AudioSiloIssuedReaderDto({@JsonKey(fromJson: jsonNonEmptyString) this.secret, @JsonKey(fromJson: jsonNonEmptyString) this.username, @JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) this.kosyncPath, @JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) this.opdsPath, required this.reader});
  factory _AudioSiloIssuedReaderDto.fromJson(Map<String, dynamic> json) => _$AudioSiloIssuedReaderDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? secret;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? username;
@override@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) final  String? kosyncPath;
@override@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) final  String? opdsPath;
@override final  AudioSiloReaderDto reader;

/// Create a copy of AudioSiloIssuedReaderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloIssuedReaderDtoCopyWith<_AudioSiloIssuedReaderDto> get copyWith => __$AudioSiloIssuedReaderDtoCopyWithImpl<_AudioSiloIssuedReaderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloIssuedReaderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloIssuedReaderDto&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.username, username) || other.username == username)&&(identical(other.kosyncPath, kosyncPath) || other.kosyncPath == kosyncPath)&&(identical(other.opdsPath, opdsPath) || other.opdsPath == opdsPath)&&(identical(other.reader, reader) || other.reader == reader));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,secret,username,kosyncPath,opdsPath,reader);
}

@override
String toString() {
    return 'AudioSiloIssuedReaderDto(secret: $secret, username: $username, kosyncPath: $kosyncPath, opdsPath: $opdsPath, reader: $reader)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloIssuedReaderDtoCopyWith<$Res> implements $AudioSiloIssuedReaderDtoCopyWith<$Res> {
  factory _$AudioSiloIssuedReaderDtoCopyWith(_AudioSiloIssuedReaderDto value, $Res Function(_AudioSiloIssuedReaderDto) _then) = __$AudioSiloIssuedReaderDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? secret,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(name: 'kosync_path', fromJson: jsonNonEmptyString) String? kosyncPath,@JsonKey(name: 'opds_path', fromJson: jsonNonEmptyString) String? opdsPath, AudioSiloReaderDto reader
});


@override $AudioSiloReaderDtoCopyWith<$Res> get reader;

}
/// @nodoc
class __$AudioSiloIssuedReaderDtoCopyWithImpl<$Res>
    implements _$AudioSiloIssuedReaderDtoCopyWith<$Res> {
  __$AudioSiloIssuedReaderDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloIssuedReaderDto _self;
  final $Res Function(_AudioSiloIssuedReaderDto) _then;

/// Create a copy of AudioSiloIssuedReaderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = freezed,Object? username = freezed,Object? kosyncPath = freezed,Object? opdsPath = freezed,Object? reader = null,}) {
  return _then(_AudioSiloIssuedReaderDto(
secret: freezed == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,kosyncPath: freezed == kosyncPath ? _self.kosyncPath : kosyncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,reader: null == reader ? _self.reader : reader // ignore: cast_nullable_to_non_nullable
as AudioSiloReaderDto,
  ));
}

/// Create a copy of AudioSiloIssuedReaderDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloReaderDtoCopyWith<$Res> get reader {
  
  return $AudioSiloReaderDtoCopyWith<$Res>(_self.reader, (value) {
    return _then(_self.copyWith(reader: value));
  });
}
}

// dart format on
