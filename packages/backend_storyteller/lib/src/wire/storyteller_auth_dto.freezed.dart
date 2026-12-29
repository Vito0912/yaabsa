// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerAccessTokenDto {

@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString) String? get accessToken;@JsonKey(fromJson: jsonIntFromDynamic) int? get interval;
/// Create a copy of StorytellerAccessTokenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAccessTokenDtoCopyWith<StorytellerAccessTokenDto> get copyWith => _$StorytellerAccessTokenDtoCopyWithImpl<StorytellerAccessTokenDto>(this as StorytellerAccessTokenDto, _$identity);

  /// Serializes this StorytellerAccessTokenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAccessTokenDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAccessTokenDto&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.interval, _this.interval) || other.interval == _this.interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAccessTokenDto;
  return Object.hash(runtimeType,_this.accessToken,_this.interval);
}

@override
String toString() {
  final _this = this as StorytellerAccessTokenDto;
  return 'StorytellerAccessTokenDto(accessToken: ${_this.accessToken}, interval: ${_this.interval})';
}


}

/// @nodoc
abstract mixin class $StorytellerAccessTokenDtoCopyWith<$Res>  {
  factory $StorytellerAccessTokenDtoCopyWith(StorytellerAccessTokenDto value, $Res Function(StorytellerAccessTokenDto) _then) = _$StorytellerAccessTokenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString) String? accessToken,@JsonKey(fromJson: jsonIntFromDynamic) int? interval
});




}
/// @nodoc
class _$StorytellerAccessTokenDtoCopyWithImpl<$Res>
    implements $StorytellerAccessTokenDtoCopyWith<$Res> {
  _$StorytellerAccessTokenDtoCopyWithImpl(this._self, this._then);

  final StorytellerAccessTokenDto _self;
  final $Res Function(StorytellerAccessTokenDto) _then;

/// Create a copy of StorytellerAccessTokenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = freezed,Object? interval = freezed,}) {
  return _then(StorytellerAccessTokenDto(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,interval: freezed == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAccessTokenDto].
extension StorytellerAccessTokenDtoPatterns on StorytellerAccessTokenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAccessTokenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAccessTokenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAccessTokenDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAccessTokenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAccessTokenDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAccessTokenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString)  String? accessToken, @JsonKey(fromJson: jsonIntFromDynamic)  int? interval)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAccessTokenDto() when $default != null:
return $default(_that.accessToken,_that.interval);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString)  String? accessToken, @JsonKey(fromJson: jsonIntFromDynamic)  int? interval)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAccessTokenDto():
return $default(_that.accessToken,_that.interval);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString)  String? accessToken, @JsonKey(fromJson: jsonIntFromDynamic)  int? interval)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAccessTokenDto() when $default != null:
return $default(_that.accessToken,_that.interval);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAccessTokenDto implements StorytellerAccessTokenDto {
  const _StorytellerAccessTokenDto({@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString) this.accessToken, @JsonKey(fromJson: jsonIntFromDynamic) this.interval});
  factory _StorytellerAccessTokenDto.fromJson(Map<String, dynamic> json) => _$StorytellerAccessTokenDtoFromJson(json);

@override@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString) final  String? accessToken;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? interval;

/// Create a copy of StorytellerAccessTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAccessTokenDtoCopyWith<_StorytellerAccessTokenDto> get copyWith => __$StorytellerAccessTokenDtoCopyWithImpl<_StorytellerAccessTokenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAccessTokenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAccessTokenDto&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accessToken,interval);
}

@override
String toString() {
    return 'StorytellerAccessTokenDto(accessToken: $accessToken, interval: $interval)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAccessTokenDtoCopyWith<$Res> implements $StorytellerAccessTokenDtoCopyWith<$Res> {
  factory _$StorytellerAccessTokenDtoCopyWith(_StorytellerAccessTokenDto value, $Res Function(_StorytellerAccessTokenDto) _then) = __$StorytellerAccessTokenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'access_token', fromJson: jsonNonEmptyString) String? accessToken,@JsonKey(fromJson: jsonIntFromDynamic) int? interval
});




}
/// @nodoc
class __$StorytellerAccessTokenDtoCopyWithImpl<$Res>
    implements _$StorytellerAccessTokenDtoCopyWith<$Res> {
  __$StorytellerAccessTokenDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAccessTokenDto _self;
  final $Res Function(_StorytellerAccessTokenDto) _then;

/// Create a copy of StorytellerAccessTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = freezed,Object? interval = freezed,}) {
  return _then(_StorytellerAccessTokenDto(
accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,interval: freezed == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerDeviceStartDto {

@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString) String? get deviceCode;@JsonKey(name: 'user_code', fromJson: jsonNonEmptyString) String? get userCode;@JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString) String? get verificationUri;@JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString) String? get verificationUriComplete;@JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString) String? get qrCodeUri;@JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic) int? get expiresIn;@JsonKey(fromJson: jsonIntFromDynamic) int? get interval;
/// Create a copy of StorytellerDeviceStartDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerDeviceStartDtoCopyWith<StorytellerDeviceStartDto> get copyWith => _$StorytellerDeviceStartDtoCopyWithImpl<StorytellerDeviceStartDto>(this as StorytellerDeviceStartDto, _$identity);

  /// Serializes this StorytellerDeviceStartDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerDeviceStartDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerDeviceStartDto&&(identical(other.deviceCode, _this.deviceCode) || other.deviceCode == _this.deviceCode)&&(identical(other.userCode, _this.userCode) || other.userCode == _this.userCode)&&(identical(other.verificationUri, _this.verificationUri) || other.verificationUri == _this.verificationUri)&&(identical(other.verificationUriComplete, _this.verificationUriComplete) || other.verificationUriComplete == _this.verificationUriComplete)&&(identical(other.qrCodeUri, _this.qrCodeUri) || other.qrCodeUri == _this.qrCodeUri)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn)&&(identical(other.interval, _this.interval) || other.interval == _this.interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerDeviceStartDto;
  return Object.hash(runtimeType,_this.deviceCode,_this.userCode,_this.verificationUri,_this.verificationUriComplete,_this.qrCodeUri,_this.expiresIn,_this.interval);
}

@override
String toString() {
  final _this = this as StorytellerDeviceStartDto;
  return 'StorytellerDeviceStartDto(deviceCode: ${_this.deviceCode}, userCode: ${_this.userCode}, verificationUri: ${_this.verificationUri}, verificationUriComplete: ${_this.verificationUriComplete}, qrCodeUri: ${_this.qrCodeUri}, expiresIn: ${_this.expiresIn}, interval: ${_this.interval})';
}


}

/// @nodoc
abstract mixin class $StorytellerDeviceStartDtoCopyWith<$Res>  {
  factory $StorytellerDeviceStartDtoCopyWith(StorytellerDeviceStartDto value, $Res Function(StorytellerDeviceStartDto) _then) = _$StorytellerDeviceStartDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString) String? deviceCode,@JsonKey(name: 'user_code', fromJson: jsonNonEmptyString) String? userCode,@JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString) String? verificationUri,@JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString) String? verificationUriComplete,@JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString) String? qrCodeUri,@JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic) int? expiresIn,@JsonKey(fromJson: jsonIntFromDynamic) int? interval
});




}
/// @nodoc
class _$StorytellerDeviceStartDtoCopyWithImpl<$Res>
    implements $StorytellerDeviceStartDtoCopyWith<$Res> {
  _$StorytellerDeviceStartDtoCopyWithImpl(this._self, this._then);

  final StorytellerDeviceStartDto _self;
  final $Res Function(StorytellerDeviceStartDto) _then;

/// Create a copy of StorytellerDeviceStartDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceCode = freezed,Object? userCode = freezed,Object? verificationUri = freezed,Object? verificationUriComplete = freezed,Object? qrCodeUri = freezed,Object? expiresIn = freezed,Object? interval = freezed,}) {
  return _then(StorytellerDeviceStartDto(
deviceCode: freezed == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String?,userCode: freezed == userCode ? _self.userCode : userCode // ignore: cast_nullable_to_non_nullable
as String?,verificationUri: freezed == verificationUri ? _self.verificationUri : verificationUri // ignore: cast_nullable_to_non_nullable
as String?,verificationUriComplete: freezed == verificationUriComplete ? _self.verificationUriComplete : verificationUriComplete // ignore: cast_nullable_to_non_nullable
as String?,qrCodeUri: freezed == qrCodeUri ? _self.qrCodeUri : qrCodeUri // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,interval: freezed == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerDeviceStartDto].
extension StorytellerDeviceStartDtoPatterns on StorytellerDeviceStartDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerDeviceStartDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerDeviceStartDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerDeviceStartDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerDeviceStartDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerDeviceStartDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerDeviceStartDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString)  String? deviceCode, @JsonKey(name: 'user_code', fromJson: jsonNonEmptyString)  String? userCode, @JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString)  String? verificationUri, @JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString)  String? verificationUriComplete, @JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString)  String? qrCodeUri, @JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic)  int? expiresIn, @JsonKey(fromJson: jsonIntFromDynamic)  int? interval)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerDeviceStartDto() when $default != null:
return $default(_that.deviceCode,_that.userCode,_that.verificationUri,_that.verificationUriComplete,_that.qrCodeUri,_that.expiresIn,_that.interval);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString)  String? deviceCode, @JsonKey(name: 'user_code', fromJson: jsonNonEmptyString)  String? userCode, @JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString)  String? verificationUri, @JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString)  String? verificationUriComplete, @JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString)  String? qrCodeUri, @JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic)  int? expiresIn, @JsonKey(fromJson: jsonIntFromDynamic)  int? interval)  $default,) {final _that = this;
switch (_that) {
case _StorytellerDeviceStartDto():
return $default(_that.deviceCode,_that.userCode,_that.verificationUri,_that.verificationUriComplete,_that.qrCodeUri,_that.expiresIn,_that.interval);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString)  String? deviceCode, @JsonKey(name: 'user_code', fromJson: jsonNonEmptyString)  String? userCode, @JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString)  String? verificationUri, @JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString)  String? verificationUriComplete, @JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString)  String? qrCodeUri, @JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic)  int? expiresIn, @JsonKey(fromJson: jsonIntFromDynamic)  int? interval)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerDeviceStartDto() when $default != null:
return $default(_that.deviceCode,_that.userCode,_that.verificationUri,_that.verificationUriComplete,_that.qrCodeUri,_that.expiresIn,_that.interval);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerDeviceStartDto implements StorytellerDeviceStartDto {
  const _StorytellerDeviceStartDto({@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString) this.deviceCode, @JsonKey(name: 'user_code', fromJson: jsonNonEmptyString) this.userCode, @JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString) this.verificationUri, @JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString) this.verificationUriComplete, @JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString) this.qrCodeUri, @JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic) this.expiresIn, @JsonKey(fromJson: jsonIntFromDynamic) this.interval});
  factory _StorytellerDeviceStartDto.fromJson(Map<String, dynamic> json) => _$StorytellerDeviceStartDtoFromJson(json);

@override@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString) final  String? deviceCode;
@override@JsonKey(name: 'user_code', fromJson: jsonNonEmptyString) final  String? userCode;
@override@JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString) final  String? verificationUri;
@override@JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString) final  String? verificationUriComplete;
@override@JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString) final  String? qrCodeUri;
@override@JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic) final  int? expiresIn;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? interval;

/// Create a copy of StorytellerDeviceStartDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerDeviceStartDtoCopyWith<_StorytellerDeviceStartDto> get copyWith => __$StorytellerDeviceStartDtoCopyWithImpl<_StorytellerDeviceStartDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerDeviceStartDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerDeviceStartDto&&(identical(other.deviceCode, deviceCode) || other.deviceCode == deviceCode)&&(identical(other.userCode, userCode) || other.userCode == userCode)&&(identical(other.verificationUri, verificationUri) || other.verificationUri == verificationUri)&&(identical(other.verificationUriComplete, verificationUriComplete) || other.verificationUriComplete == verificationUriComplete)&&(identical(other.qrCodeUri, qrCodeUri) || other.qrCodeUri == qrCodeUri)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceCode,userCode,verificationUri,verificationUriComplete,qrCodeUri,expiresIn,interval);
}

@override
String toString() {
    return 'StorytellerDeviceStartDto(deviceCode: $deviceCode, userCode: $userCode, verificationUri: $verificationUri, verificationUriComplete: $verificationUriComplete, qrCodeUri: $qrCodeUri, expiresIn: $expiresIn, interval: $interval)';
}


}

/// @nodoc
abstract mixin class _$StorytellerDeviceStartDtoCopyWith<$Res> implements $StorytellerDeviceStartDtoCopyWith<$Res> {
  factory _$StorytellerDeviceStartDtoCopyWith(_StorytellerDeviceStartDto value, $Res Function(_StorytellerDeviceStartDto) _then) = __$StorytellerDeviceStartDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'device_code', fromJson: jsonNonEmptyString) String? deviceCode,@JsonKey(name: 'user_code', fromJson: jsonNonEmptyString) String? userCode,@JsonKey(name: 'verification_uri', fromJson: jsonNonEmptyString) String? verificationUri,@JsonKey(name: 'verification_uri_complete', fromJson: jsonNonEmptyString) String? verificationUriComplete,@JsonKey(name: 'qr_svg_url', fromJson: jsonNonEmptyString) String? qrCodeUri,@JsonKey(name: 'expires_in', fromJson: jsonIntFromDynamic) int? expiresIn,@JsonKey(fromJson: jsonIntFromDynamic) int? interval
});




}
/// @nodoc
class __$StorytellerDeviceStartDtoCopyWithImpl<$Res>
    implements _$StorytellerDeviceStartDtoCopyWith<$Res> {
  __$StorytellerDeviceStartDtoCopyWithImpl(this._self, this._then);

  final _StorytellerDeviceStartDto _self;
  final $Res Function(_StorytellerDeviceStartDto) _then;

/// Create a copy of StorytellerDeviceStartDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceCode = freezed,Object? userCode = freezed,Object? verificationUri = freezed,Object? verificationUriComplete = freezed,Object? qrCodeUri = freezed,Object? expiresIn = freezed,Object? interval = freezed,}) {
  return _then(_StorytellerDeviceStartDto(
deviceCode: freezed == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String?,userCode: freezed == userCode ? _self.userCode : userCode // ignore: cast_nullable_to_non_nullable
as String?,verificationUri: freezed == verificationUri ? _self.verificationUri : verificationUri // ignore: cast_nullable_to_non_nullable
as String?,verificationUriComplete: freezed == verificationUriComplete ? _self.verificationUriComplete : verificationUriComplete // ignore: cast_nullable_to_non_nullable
as String?,qrCodeUri: freezed == qrCodeUri ? _self.qrCodeUri : qrCodeUri // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,interval: freezed == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerDeviceStatusDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get status;
/// Create a copy of StorytellerDeviceStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerDeviceStatusDtoCopyWith<StorytellerDeviceStatusDto> get copyWith => _$StorytellerDeviceStatusDtoCopyWithImpl<StorytellerDeviceStatusDto>(this as StorytellerDeviceStatusDto, _$identity);

  /// Serializes this StorytellerDeviceStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerDeviceStatusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerDeviceStatusDto&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerDeviceStatusDto;
  return Object.hash(runtimeType,_this.status);
}

@override
String toString() {
  final _this = this as StorytellerDeviceStatusDto;
  return 'StorytellerDeviceStatusDto(status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $StorytellerDeviceStatusDtoCopyWith<$Res>  {
  factory $StorytellerDeviceStatusDtoCopyWith(StorytellerDeviceStatusDto value, $Res Function(StorytellerDeviceStatusDto) _then) = _$StorytellerDeviceStatusDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? status
});




}
/// @nodoc
class _$StorytellerDeviceStatusDtoCopyWithImpl<$Res>
    implements $StorytellerDeviceStatusDtoCopyWith<$Res> {
  _$StorytellerDeviceStatusDtoCopyWithImpl(this._self, this._then);

  final StorytellerDeviceStatusDto _self;
  final $Res Function(StorytellerDeviceStatusDto) _then;

/// Create a copy of StorytellerDeviceStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,}) {
  return _then(StorytellerDeviceStatusDto(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerDeviceStatusDto].
extension StorytellerDeviceStatusDtoPatterns on StorytellerDeviceStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerDeviceStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerDeviceStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerDeviceStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerDeviceStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerDeviceStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerDeviceStatusDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerDeviceStatusDto() when $default != null:
return $default(_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? status)  $default,) {final _that = this;
switch (_that) {
case _StorytellerDeviceStatusDto():
return $default(_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? status)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerDeviceStatusDto() when $default != null:
return $default(_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerDeviceStatusDto implements StorytellerDeviceStatusDto {
  const _StorytellerDeviceStatusDto({@JsonKey(fromJson: jsonNonEmptyString) this.status});
  factory _StorytellerDeviceStatusDto.fromJson(Map<String, dynamic> json) => _$StorytellerDeviceStatusDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? status;

/// Create a copy of StorytellerDeviceStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerDeviceStatusDtoCopyWith<_StorytellerDeviceStatusDto> get copyWith => __$StorytellerDeviceStatusDtoCopyWithImpl<_StorytellerDeviceStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerDeviceStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerDeviceStatusDto&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'StorytellerDeviceStatusDto(status: $status)';
}


}

/// @nodoc
abstract mixin class _$StorytellerDeviceStatusDtoCopyWith<$Res> implements $StorytellerDeviceStatusDtoCopyWith<$Res> {
  factory _$StorytellerDeviceStatusDtoCopyWith(_StorytellerDeviceStatusDto value, $Res Function(_StorytellerDeviceStatusDto) _then) = __$StorytellerDeviceStatusDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? status
});




}
/// @nodoc
class __$StorytellerDeviceStatusDtoCopyWithImpl<$Res>
    implements _$StorytellerDeviceStatusDtoCopyWith<$Res> {
  __$StorytellerDeviceStatusDtoCopyWithImpl(this._self, this._then);

  final _StorytellerDeviceStatusDto _self;
  final $Res Function(_StorytellerDeviceStatusDto) _then;

/// Create a copy of StorytellerDeviceStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(_StorytellerDeviceStatusDto(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
