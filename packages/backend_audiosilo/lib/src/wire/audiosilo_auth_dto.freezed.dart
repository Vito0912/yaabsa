// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloUserDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? get username;@JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic) String? get displayName;@JsonKey(name: 'role', fromJson: jsonStringFromDynamic) String? get role;@JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic) bool get disabled;@JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic) bool? get hasPassword;@JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic) bool get isDemo;
/// Create a copy of AudioSiloUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloUserDtoCopyWith<AudioSiloUserDto> get copyWith => _$AudioSiloUserDtoCopyWithImpl<AudioSiloUserDto>(this as AudioSiloUserDto, _$identity);

  /// Serializes this AudioSiloUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.disabled, _this.disabled) || other.disabled == _this.disabled)&&(identical(other.hasPassword, _this.hasPassword) || other.hasPassword == _this.hasPassword)&&(identical(other.isDemo, _this.isDemo) || other.isDemo == _this.isDemo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloUserDto;
  return Object.hash(runtimeType,_this.id,_this.username,_this.displayName,_this.role,_this.disabled,_this.hasPassword,_this.isDemo);
}

@override
String toString() {
  final _this = this as AudioSiloUserDto;
  return 'AudioSiloUserDto(id: ${_this.id}, username: ${_this.username}, displayName: ${_this.displayName}, role: ${_this.role}, disabled: ${_this.disabled}, hasPassword: ${_this.hasPassword}, isDemo: ${_this.isDemo})';
}


}

/// @nodoc
abstract mixin class $AudioSiloUserDtoCopyWith<$Res>  {
  factory $AudioSiloUserDtoCopyWith(AudioSiloUserDto value, $Res Function(AudioSiloUserDto) _then) = _$AudioSiloUserDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,@JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic) String? displayName,@JsonKey(name: 'role', fromJson: jsonStringFromDynamic) String? role,@JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic) bool disabled,@JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic) bool? hasPassword,@JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic) bool isDemo
});




}
/// @nodoc
class _$AudioSiloUserDtoCopyWithImpl<$Res>
    implements $AudioSiloUserDtoCopyWith<$Res> {
  _$AudioSiloUserDtoCopyWithImpl(this._self, this._then);

  final AudioSiloUserDto _self;
  final $Res Function(AudioSiloUserDto) _then;

/// Create a copy of AudioSiloUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? username = freezed,Object? displayName = freezed,Object? role = freezed,Object? disabled = null,Object? hasPassword = freezed,Object? isDemo = null,}) {
  return _then(AudioSiloUserDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,hasPassword: freezed == hasPassword ? _self.hasPassword : hasPassword // ignore: cast_nullable_to_non_nullable
as bool?,isDemo: null == isDemo ? _self.isDemo : isDemo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloUserDto].
extension AudioSiloUserDtoPatterns on AudioSiloUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloUserDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username, @JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic)  String? displayName, @JsonKey(name: 'role', fromJson: jsonStringFromDynamic)  String? role, @JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic)  bool disabled, @JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic)  bool? hasPassword, @JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic)  bool isDemo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloUserDto() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.role,_that.disabled,_that.hasPassword,_that.isDemo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username, @JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic)  String? displayName, @JsonKey(name: 'role', fromJson: jsonStringFromDynamic)  String? role, @JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic)  bool disabled, @JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic)  bool? hasPassword, @JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic)  bool isDemo)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUserDto():
return $default(_that.id,_that.username,_that.displayName,_that.role,_that.disabled,_that.hasPassword,_that.isDemo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username, @JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic)  String? displayName, @JsonKey(name: 'role', fromJson: jsonStringFromDynamic)  String? role, @JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic)  bool disabled, @JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic)  bool? hasPassword, @JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic)  bool isDemo)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUserDto() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.role,_that.disabled,_that.hasPassword,_that.isDemo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloUserDto implements AudioSiloUserDto {
  const _AudioSiloUserDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic) this.username, @JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic) this.displayName, @JsonKey(name: 'role', fromJson: jsonStringFromDynamic) this.role, @JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic) this.disabled = false, @JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic) this.hasPassword, @JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic) this.isDemo = false});
  factory _AudioSiloUserDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUserDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) final  String? username;
@override@JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic) final  String? displayName;
@override@JsonKey(name: 'role', fromJson: jsonStringFromDynamic) final  String? role;
@override@JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic) final  bool disabled;
@override@JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic) final  bool? hasPassword;
@override@JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic) final  bool isDemo;

/// Create a copy of AudioSiloUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloUserDtoCopyWith<_AudioSiloUserDto> get copyWith => __$AudioSiloUserDtoCopyWithImpl<_AudioSiloUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.role, role) || other.role == role)&&(identical(other.disabled, disabled) || other.disabled == disabled)&&(identical(other.hasPassword, hasPassword) || other.hasPassword == hasPassword)&&(identical(other.isDemo, isDemo) || other.isDemo == isDemo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username,displayName,role,disabled,hasPassword,isDemo);
}

@override
String toString() {
    return 'AudioSiloUserDto(id: $id, username: $username, displayName: $displayName, role: $role, disabled: $disabled, hasPassword: $hasPassword, isDemo: $isDemo)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloUserDtoCopyWith<$Res> implements $AudioSiloUserDtoCopyWith<$Res> {
  factory _$AudioSiloUserDtoCopyWith(_AudioSiloUserDto value, $Res Function(_AudioSiloUserDto) _then) = __$AudioSiloUserDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,@JsonKey(name: 'display_name', fromJson: jsonStringFromDynamic) String? displayName,@JsonKey(name: 'role', fromJson: jsonStringFromDynamic) String? role,@JsonKey(name: 'disabled', fromJson: jsonBoolRequiredFromDynamic) bool disabled,@JsonKey(name: 'has_password', fromJson: jsonBoolFromDynamic) bool? hasPassword,@JsonKey(name: 'is_demo', fromJson: jsonBoolRequiredFromDynamic) bool isDemo
});




}
/// @nodoc
class __$AudioSiloUserDtoCopyWithImpl<$Res>
    implements _$AudioSiloUserDtoCopyWith<$Res> {
  __$AudioSiloUserDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloUserDto _self;
  final $Res Function(_AudioSiloUserDto) _then;

/// Create a copy of AudioSiloUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? username = freezed,Object? displayName = freezed,Object? role = freezed,Object? disabled = null,Object? hasPassword = freezed,Object? isDemo = null,}) {
  return _then(_AudioSiloUserDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,hasPassword: freezed == hasPassword ? _self.hasPassword : hasPassword // ignore: cast_nullable_to_non_nullable
as bool?,isDemo: null == isDemo ? _self.isDemo : isDemo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AudioSiloLoginResponseDto {

@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? get token;@JsonKey(name: 'user') AudioSiloUserDto? get user;@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? get serverId;
/// Create a copy of AudioSiloLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloLoginResponseDtoCopyWith<AudioSiloLoginResponseDto> get copyWith => _$AudioSiloLoginResponseDtoCopyWithImpl<AudioSiloLoginResponseDto>(this as AudioSiloLoginResponseDto, _$identity);

  /// Serializes this AudioSiloLoginResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloLoginResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloLoginResponseDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.serverId, _this.serverId) || other.serverId == _this.serverId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloLoginResponseDto;
  return Object.hash(runtimeType,_this.token,_this.user,_this.serverId);
}

@override
String toString() {
  final _this = this as AudioSiloLoginResponseDto;
  return 'AudioSiloLoginResponseDto(token: ${_this.token}, user: ${_this.user}, serverId: ${_this.serverId})';
}


}

/// @nodoc
abstract mixin class $AudioSiloLoginResponseDtoCopyWith<$Res>  {
  factory $AudioSiloLoginResponseDtoCopyWith(AudioSiloLoginResponseDto value, $Res Function(AudioSiloLoginResponseDto) _then) = _$AudioSiloLoginResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,@JsonKey(name: 'user') AudioSiloUserDto? user,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId
});


$AudioSiloUserDtoCopyWith<$Res>? get user;

}
/// @nodoc
class _$AudioSiloLoginResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloLoginResponseDtoCopyWith<$Res> {
  _$AudioSiloLoginResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloLoginResponseDto _self;
  final $Res Function(AudioSiloLoginResponseDto) _then;

/// Create a copy of AudioSiloLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? user = freezed,Object? serverId = freezed,}) {
  return _then(AudioSiloLoginResponseDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AudioSiloUserDto?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloUserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AudioSiloUserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloLoginResponseDto].
extension AudioSiloLoginResponseDtoPatterns on AudioSiloLoginResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloLoginResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloLoginResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloLoginResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLoginResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloLoginResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLoginResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'user')  AudioSiloUserDto? user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloLoginResponseDto() when $default != null:
return $default(_that.token,_that.user,_that.serverId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'user')  AudioSiloUserDto? user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLoginResponseDto():
return $default(_that.token,_that.user,_that.serverId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'user')  AudioSiloUserDto? user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLoginResponseDto() when $default != null:
return $default(_that.token,_that.user,_that.serverId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloLoginResponseDto implements AudioSiloLoginResponseDto {
  const _AudioSiloLoginResponseDto({@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) this.token, @JsonKey(name: 'user') this.user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) this.serverId});
  factory _AudioSiloLoginResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLoginResponseDtoFromJson(json);

@override@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) final  String? token;
@override@JsonKey(name: 'user') final  AudioSiloUserDto? user;
@override@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) final  String? serverId;

/// Create a copy of AudioSiloLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloLoginResponseDtoCopyWith<_AudioSiloLoginResponseDto> get copyWith => __$AudioSiloLoginResponseDtoCopyWithImpl<_AudioSiloLoginResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloLoginResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloLoginResponseDto&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user)&&(identical(other.serverId, serverId) || other.serverId == serverId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,user,serverId);
}

@override
String toString() {
    return 'AudioSiloLoginResponseDto(token: $token, user: $user, serverId: $serverId)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloLoginResponseDtoCopyWith<$Res> implements $AudioSiloLoginResponseDtoCopyWith<$Res> {
  factory _$AudioSiloLoginResponseDtoCopyWith(_AudioSiloLoginResponseDto value, $Res Function(_AudioSiloLoginResponseDto) _then) = __$AudioSiloLoginResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,@JsonKey(name: 'user') AudioSiloUserDto? user,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId
});


@override $AudioSiloUserDtoCopyWith<$Res>? get user;

}
/// @nodoc
class __$AudioSiloLoginResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloLoginResponseDtoCopyWith<$Res> {
  __$AudioSiloLoginResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloLoginResponseDto _self;
  final $Res Function(_AudioSiloLoginResponseDto) _then;

/// Create a copy of AudioSiloLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? user = freezed,Object? serverId = freezed,}) {
  return _then(_AudioSiloLoginResponseDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AudioSiloUserDto?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloUserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AudioSiloUserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloRedeemResponseDto {

@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic) String? get serverName;@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? get serverId;@JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic) String? get baseUrl;@JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic) String? get pairingToken;@JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic) String? get codeExpiresAt;@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? get usesRemaining;@JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic) bool? get admin;
/// Create a copy of AudioSiloRedeemResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRedeemResponseDtoCopyWith<AudioSiloRedeemResponseDto> get copyWith => _$AudioSiloRedeemResponseDtoCopyWithImpl<AudioSiloRedeemResponseDto>(this as AudioSiloRedeemResponseDto, _$identity);

  /// Serializes this AudioSiloRedeemResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRedeemResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRedeemResponseDto&&(identical(other.serverName, _this.serverName) || other.serverName == _this.serverName)&&(identical(other.serverId, _this.serverId) || other.serverId == _this.serverId)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.pairingToken, _this.pairingToken) || other.pairingToken == _this.pairingToken)&&(identical(other.codeExpiresAt, _this.codeExpiresAt) || other.codeExpiresAt == _this.codeExpiresAt)&&(identical(other.usesRemaining, _this.usesRemaining) || other.usesRemaining == _this.usesRemaining)&&(identical(other.admin, _this.admin) || other.admin == _this.admin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRedeemResponseDto;
  return Object.hash(runtimeType,_this.serverName,_this.serverId,_this.baseUrl,_this.pairingToken,_this.codeExpiresAt,_this.usesRemaining,_this.admin);
}

@override
String toString() {
  final _this = this as AudioSiloRedeemResponseDto;
  return 'AudioSiloRedeemResponseDto(serverName: ${_this.serverName}, serverId: ${_this.serverId}, baseUrl: ${_this.baseUrl}, pairingToken: ${_this.pairingToken}, codeExpiresAt: ${_this.codeExpiresAt}, usesRemaining: ${_this.usesRemaining}, admin: ${_this.admin})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRedeemResponseDtoCopyWith<$Res>  {
  factory $AudioSiloRedeemResponseDtoCopyWith(AudioSiloRedeemResponseDto value, $Res Function(AudioSiloRedeemResponseDto) _then) = _$AudioSiloRedeemResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic) String? serverName,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,@JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic) String? baseUrl,@JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic) String? pairingToken,@JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic) String? codeExpiresAt,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic) bool? admin
});




}
/// @nodoc
class _$AudioSiloRedeemResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloRedeemResponseDtoCopyWith<$Res> {
  _$AudioSiloRedeemResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRedeemResponseDto _self;
  final $Res Function(AudioSiloRedeemResponseDto) _then;

/// Create a copy of AudioSiloRedeemResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverName = freezed,Object? serverId = freezed,Object? baseUrl = freezed,Object? pairingToken = freezed,Object? codeExpiresAt = freezed,Object? usesRemaining = freezed,Object? admin = freezed,}) {
  return _then(AudioSiloRedeemResponseDto(
serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,pairingToken: freezed == pairingToken ? _self.pairingToken : pairingToken // ignore: cast_nullable_to_non_nullable
as String?,codeExpiresAt: freezed == codeExpiresAt ? _self.codeExpiresAt : codeExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,admin: freezed == admin ? _self.admin : admin // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloRedeemResponseDto].
extension AudioSiloRedeemResponseDtoPatterns on AudioSiloRedeemResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRedeemResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRedeemResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRedeemResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRedeemResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRedeemResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRedeemResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic)  String? serverName, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic)  String? baseUrl, @JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic)  String? pairingToken, @JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic)  String? codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic)  bool? admin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRedeemResponseDto() when $default != null:
return $default(_that.serverName,_that.serverId,_that.baseUrl,_that.pairingToken,_that.codeExpiresAt,_that.usesRemaining,_that.admin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic)  String? serverName, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic)  String? baseUrl, @JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic)  String? pairingToken, @JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic)  String? codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic)  bool? admin)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRedeemResponseDto():
return $default(_that.serverName,_that.serverId,_that.baseUrl,_that.pairingToken,_that.codeExpiresAt,_that.usesRemaining,_that.admin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic)  String? serverName, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic)  String? baseUrl, @JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic)  String? pairingToken, @JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic)  String? codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic)  bool? admin)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRedeemResponseDto() when $default != null:
return $default(_that.serverName,_that.serverId,_that.baseUrl,_that.pairingToken,_that.codeExpiresAt,_that.usesRemaining,_that.admin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRedeemResponseDto implements AudioSiloRedeemResponseDto {
  const _AudioSiloRedeemResponseDto({@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic) this.serverName, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) this.serverId, @JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic) this.baseUrl, @JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic) this.pairingToken, @JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic) this.codeExpiresAt, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) this.usesRemaining, @JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic) this.admin});
  factory _AudioSiloRedeemResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRedeemResponseDtoFromJson(json);

@override@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic) final  String? serverName;
@override@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) final  String? serverId;
@override@JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic) final  String? baseUrl;
@override@JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic) final  String? pairingToken;
@override@JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic) final  String? codeExpiresAt;
@override@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) final  int? usesRemaining;
@override@JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic) final  bool? admin;

/// Create a copy of AudioSiloRedeemResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRedeemResponseDtoCopyWith<_AudioSiloRedeemResponseDto> get copyWith => __$AudioSiloRedeemResponseDtoCopyWithImpl<_AudioSiloRedeemResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRedeemResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRedeemResponseDto&&(identical(other.serverName, serverName) || other.serverName == serverName)&&(identical(other.serverId, serverId) || other.serverId == serverId)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.pairingToken, pairingToken) || other.pairingToken == pairingToken)&&(identical(other.codeExpiresAt, codeExpiresAt) || other.codeExpiresAt == codeExpiresAt)&&(identical(other.usesRemaining, usesRemaining) || other.usesRemaining == usesRemaining)&&(identical(other.admin, admin) || other.admin == admin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverName,serverId,baseUrl,pairingToken,codeExpiresAt,usesRemaining,admin);
}

@override
String toString() {
    return 'AudioSiloRedeemResponseDto(serverName: $serverName, serverId: $serverId, baseUrl: $baseUrl, pairingToken: $pairingToken, codeExpiresAt: $codeExpiresAt, usesRemaining: $usesRemaining, admin: $admin)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRedeemResponseDtoCopyWith<$Res> implements $AudioSiloRedeemResponseDtoCopyWith<$Res> {
  factory _$AudioSiloRedeemResponseDtoCopyWith(_AudioSiloRedeemResponseDto value, $Res Function(_AudioSiloRedeemResponseDto) _then) = __$AudioSiloRedeemResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_name', fromJson: jsonStringFromDynamic) String? serverName,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,@JsonKey(name: 'base_url', fromJson: jsonStringFromDynamic) String? baseUrl,@JsonKey(name: 'pairing_token', fromJson: jsonStringFromDynamic) String? pairingToken,@JsonKey(name: 'code_expires_at', fromJson: jsonStringFromDynamic) String? codeExpiresAt,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(name: 'admin', fromJson: jsonBoolFromDynamic) bool? admin
});




}
/// @nodoc
class __$AudioSiloRedeemResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloRedeemResponseDtoCopyWith<$Res> {
  __$AudioSiloRedeemResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRedeemResponseDto _self;
  final $Res Function(_AudioSiloRedeemResponseDto) _then;

/// Create a copy of AudioSiloRedeemResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverName = freezed,Object? serverId = freezed,Object? baseUrl = freezed,Object? pairingToken = freezed,Object? codeExpiresAt = freezed,Object? usesRemaining = freezed,Object? admin = freezed,}) {
  return _then(_AudioSiloRedeemResponseDto(
serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,pairingToken: freezed == pairingToken ? _self.pairingToken : pairingToken // ignore: cast_nullable_to_non_nullable
as String?,codeExpiresAt: freezed == codeExpiresAt ? _self.codeExpiresAt : codeExpiresAt // ignore: cast_nullable_to_non_nullable
as String?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,admin: freezed == admin ? _self.admin : admin // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
