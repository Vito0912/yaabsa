// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_server_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloServerOidcDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;
/// Create a copy of AudioSiloServerOidcDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloServerOidcDtoCopyWith<AudioSiloServerOidcDto> get copyWith => _$AudioSiloServerOidcDtoCopyWithImpl<AudioSiloServerOidcDto>(this as AudioSiloServerOidcDto, _$identity);

  /// Serializes this AudioSiloServerOidcDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloServerOidcDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloServerOidcDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloServerOidcDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as AudioSiloServerOidcDto;
  return 'AudioSiloServerOidcDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AudioSiloServerOidcDtoCopyWith<$Res>  {
  factory $AudioSiloServerOidcDtoCopyWith(AudioSiloServerOidcDto value, $Res Function(AudioSiloServerOidcDto) _then) = _$AudioSiloServerOidcDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name
});




}
/// @nodoc
class _$AudioSiloServerOidcDtoCopyWithImpl<$Res>
    implements $AudioSiloServerOidcDtoCopyWith<$Res> {
  _$AudioSiloServerOidcDtoCopyWithImpl(this._self, this._then);

  final AudioSiloServerOidcDto _self;
  final $Res Function(AudioSiloServerOidcDto) _then;

/// Create a copy of AudioSiloServerOidcDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,}) {
  return _then(AudioSiloServerOidcDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloServerOidcDto].
extension AudioSiloServerOidcDtoPatterns on AudioSiloServerOidcDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloServerOidcDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloServerOidcDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloServerOidcDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerOidcDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloServerOidcDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerOidcDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloServerOidcDto() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerOidcDto():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerOidcDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloServerOidcDto implements AudioSiloServerOidcDto {
  const _AudioSiloServerOidcDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name});
  factory _AudioSiloServerOidcDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerOidcDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;

/// Create a copy of AudioSiloServerOidcDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloServerOidcDtoCopyWith<_AudioSiloServerOidcDto> get copyWith => __$AudioSiloServerOidcDtoCopyWithImpl<_AudioSiloServerOidcDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloServerOidcDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloServerOidcDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'AudioSiloServerOidcDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloServerOidcDtoCopyWith<$Res> implements $AudioSiloServerOidcDtoCopyWith<$Res> {
  factory _$AudioSiloServerOidcDtoCopyWith(_AudioSiloServerOidcDto value, $Res Function(_AudioSiloServerOidcDto) _then) = __$AudioSiloServerOidcDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name
});




}
/// @nodoc
class __$AudioSiloServerOidcDtoCopyWithImpl<$Res>
    implements _$AudioSiloServerOidcDtoCopyWith<$Res> {
  __$AudioSiloServerOidcDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloServerOidcDto _self;
  final $Res Function(_AudioSiloServerOidcDto) _then;

/// Create a copy of AudioSiloServerOidcDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,}) {
  return _then(_AudioSiloServerOidcDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloServerAuthDto {

@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic) List<String> get methods;@JsonKey(name: 'oidc') AudioSiloServerOidcDto? get oidc;
/// Create a copy of AudioSiloServerAuthDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloServerAuthDtoCopyWith<AudioSiloServerAuthDto> get copyWith => _$AudioSiloServerAuthDtoCopyWithImpl<AudioSiloServerAuthDto>(this as AudioSiloServerAuthDto, _$identity);

  /// Serializes this AudioSiloServerAuthDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloServerAuthDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloServerAuthDto&&const DeepCollectionEquality().equals(other.methods, _this.methods)&&(identical(other.oidc, _this.oidc) || other.oidc == _this.oidc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloServerAuthDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.methods),_this.oidc);
}

@override
String toString() {
  final _this = this as AudioSiloServerAuthDto;
  return 'AudioSiloServerAuthDto(methods: ${_this.methods}, oidc: ${_this.oidc})';
}


}

/// @nodoc
abstract mixin class $AudioSiloServerAuthDtoCopyWith<$Res>  {
  factory $AudioSiloServerAuthDtoCopyWith(AudioSiloServerAuthDto value, $Res Function(AudioSiloServerAuthDto) _then) = _$AudioSiloServerAuthDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic) List<String> methods,@JsonKey(name: 'oidc') AudioSiloServerOidcDto? oidc
});


$AudioSiloServerOidcDtoCopyWith<$Res>? get oidc;

}
/// @nodoc
class _$AudioSiloServerAuthDtoCopyWithImpl<$Res>
    implements $AudioSiloServerAuthDtoCopyWith<$Res> {
  _$AudioSiloServerAuthDtoCopyWithImpl(this._self, this._then);

  final AudioSiloServerAuthDto _self;
  final $Res Function(AudioSiloServerAuthDto) _then;

/// Create a copy of AudioSiloServerAuthDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? methods = null,Object? oidc = freezed,}) {
  return _then(AudioSiloServerAuthDto(
methods: null == methods ? _self.methods : methods // ignore: cast_nullable_to_non_nullable
as List<String>,oidc: freezed == oidc ? _self.oidc : oidc // ignore: cast_nullable_to_non_nullable
as AudioSiloServerOidcDto?,
  ));
}
/// Create a copy of AudioSiloServerAuthDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerOidcDtoCopyWith<$Res>? get oidc {
    if (_self.oidc == null) {
    return null;
  }

  return $AudioSiloServerOidcDtoCopyWith<$Res>(_self.oidc!, (value) {
    return _then(_self.copyWith(oidc: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloServerAuthDto].
extension AudioSiloServerAuthDtoPatterns on AudioSiloServerAuthDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloServerAuthDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloServerAuthDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloServerAuthDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerAuthDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloServerAuthDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerAuthDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic)  List<String> methods, @JsonKey(name: 'oidc')  AudioSiloServerOidcDto? oidc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloServerAuthDto() when $default != null:
return $default(_that.methods,_that.oidc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic)  List<String> methods, @JsonKey(name: 'oidc')  AudioSiloServerOidcDto? oidc)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerAuthDto():
return $default(_that.methods,_that.oidc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic)  List<String> methods, @JsonKey(name: 'oidc')  AudioSiloServerOidcDto? oidc)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerAuthDto() when $default != null:
return $default(_that.methods,_that.oidc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloServerAuthDto implements AudioSiloServerAuthDto {
  const _AudioSiloServerAuthDto({@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic)  List<String> methods = const <String>[], @JsonKey(name: 'oidc') this.oidc}): _methods = methods;
  factory _AudioSiloServerAuthDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerAuthDtoFromJson(json);

 final  List<String> _methods;
@override@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic) List<String> get methods {
  if (_methods is EqualUnmodifiableListView) return _methods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_methods);
}

@override@JsonKey(name: 'oidc') final  AudioSiloServerOidcDto? oidc;

/// Create a copy of AudioSiloServerAuthDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloServerAuthDtoCopyWith<_AudioSiloServerAuthDto> get copyWith => __$AudioSiloServerAuthDtoCopyWithImpl<_AudioSiloServerAuthDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloServerAuthDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloServerAuthDto&&const DeepCollectionEquality().equals(other.methods, _methods)&&(identical(other.oidc, oidc) || other.oidc == oidc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_methods),oidc);
}

@override
String toString() {
    return 'AudioSiloServerAuthDto(methods: $methods, oidc: $oidc)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloServerAuthDtoCopyWith<$Res> implements $AudioSiloServerAuthDtoCopyWith<$Res> {
  factory _$AudioSiloServerAuthDtoCopyWith(_AudioSiloServerAuthDto value, $Res Function(_AudioSiloServerAuthDto) _then) = __$AudioSiloServerAuthDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'methods', fromJson: jsonStringListFromDynamic) List<String> methods,@JsonKey(name: 'oidc') AudioSiloServerOidcDto? oidc
});


@override $AudioSiloServerOidcDtoCopyWith<$Res>? get oidc;

}
/// @nodoc
class __$AudioSiloServerAuthDtoCopyWithImpl<$Res>
    implements _$AudioSiloServerAuthDtoCopyWith<$Res> {
  __$AudioSiloServerAuthDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloServerAuthDto _self;
  final $Res Function(_AudioSiloServerAuthDto) _then;

/// Create a copy of AudioSiloServerAuthDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? methods = null,Object? oidc = freezed,}) {
  return _then(_AudioSiloServerAuthDto(
methods: null == methods ? _self._methods : methods // ignore: cast_nullable_to_non_nullable
as List<String>,oidc: freezed == oidc ? _self.oidc : oidc // ignore: cast_nullable_to_non_nullable
as AudioSiloServerOidcDto?,
  ));
}

/// Create a copy of AudioSiloServerAuthDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerOidcDtoCopyWith<$Res>? get oidc {
    if (_self.oidc == null) {
    return null;
  }

  return $AudioSiloServerOidcDtoCopyWith<$Res>(_self.oidc!, (value) {
    return _then(_self.copyWith(oidc: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloServerDemoDto {

@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic) bool get enabled;
/// Create a copy of AudioSiloServerDemoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloServerDemoDtoCopyWith<AudioSiloServerDemoDto> get copyWith => _$AudioSiloServerDemoDtoCopyWithImpl<AudioSiloServerDemoDto>(this as AudioSiloServerDemoDto, _$identity);

  /// Serializes this AudioSiloServerDemoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloServerDemoDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloServerDemoDto&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloServerDemoDto;
  return Object.hash(runtimeType,_this.enabled);
}

@override
String toString() {
  final _this = this as AudioSiloServerDemoDto;
  return 'AudioSiloServerDemoDto(enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $AudioSiloServerDemoDtoCopyWith<$Res>  {
  factory $AudioSiloServerDemoDtoCopyWith(AudioSiloServerDemoDto value, $Res Function(AudioSiloServerDemoDto) _then) = _$AudioSiloServerDemoDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic) bool enabled
});




}
/// @nodoc
class _$AudioSiloServerDemoDtoCopyWithImpl<$Res>
    implements $AudioSiloServerDemoDtoCopyWith<$Res> {
  _$AudioSiloServerDemoDtoCopyWithImpl(this._self, this._then);

  final AudioSiloServerDemoDto _self;
  final $Res Function(AudioSiloServerDemoDto) _then;

/// Create a copy of AudioSiloServerDemoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,}) {
  return _then(AudioSiloServerDemoDto(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloServerDemoDto].
extension AudioSiloServerDemoDtoPatterns on AudioSiloServerDemoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloServerDemoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloServerDemoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloServerDemoDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerDemoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloServerDemoDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerDemoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic)  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloServerDemoDto() when $default != null:
return $default(_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic)  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerDemoDto():
return $default(_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic)  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerDemoDto() when $default != null:
return $default(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloServerDemoDto implements AudioSiloServerDemoDto {
  const _AudioSiloServerDemoDto({@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic) this.enabled = false});
  factory _AudioSiloServerDemoDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerDemoDtoFromJson(json);

@override@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic) final  bool enabled;

/// Create a copy of AudioSiloServerDemoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloServerDemoDtoCopyWith<_AudioSiloServerDemoDto> get copyWith => __$AudioSiloServerDemoDtoCopyWithImpl<_AudioSiloServerDemoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloServerDemoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloServerDemoDto&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'AudioSiloServerDemoDto(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloServerDemoDtoCopyWith<$Res> implements $AudioSiloServerDemoDtoCopyWith<$Res> {
  factory _$AudioSiloServerDemoDtoCopyWith(_AudioSiloServerDemoDto value, $Res Function(_AudioSiloServerDemoDto) _then) = __$AudioSiloServerDemoDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'enabled', fromJson: jsonBoolRequiredFromDynamic) bool enabled
});




}
/// @nodoc
class __$AudioSiloServerDemoDtoCopyWithImpl<$Res>
    implements _$AudioSiloServerDemoDtoCopyWith<$Res> {
  __$AudioSiloServerDemoDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloServerDemoDto _self;
  final $Res Function(_AudioSiloServerDemoDto) _then;

/// Create a copy of AudioSiloServerDemoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_AudioSiloServerDemoDto(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AudioSiloServerCapabilitiesDto {

@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic) bool? get apiKeys;@JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic) bool? get coverSizes;@JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic) bool? get transcode;@JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic) bool? get listeningSync;@JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic) bool? get listeningStay;@JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic) bool? get websocket;@JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic) bool? get oidc;@JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic) bool? get browsePeople;@JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic) bool? get seriesMemberships;@JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic) bool? get seriesBooks;@JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic) bool? get collections;@JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic) bool? get userStats;@JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic) bool? get annotations;@JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic) bool? get bookmarkClientId;@JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic) bool? get progressEdit;@JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic) bool? get ebooks;@JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic) bool? get readalong;@JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic) bool? get podcasts;@JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic) bool? get podcastFetch;@JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic) bool? get podcastDiscovery;@JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic) bool? get podcastOpml;@JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic) bool? get podcastRequestDismiss;@JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic) bool? get nextBook;@JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic) bool? get ratings;@JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic) bool? get queue;@JsonKey(name: 'household', fromJson: jsonBoolFromDynamic) bool? get household;@JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic) bool? get householdMembers;@JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic) bool? get cast;@JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic) bool? get metadata;@JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic) bool? get metaBundle;@JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic) bool? get metaCovers;@JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic) bool? get otherRecordings;@JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic) bool? get personPortraits;@JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic) bool? get personDescriptions;@JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic) bool? get addresses;@JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic) bool? get myDevices;@JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic) bool? get upcoming;@JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic) bool? get upcomingCalendar;@JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic) bool? get upcomingCovers;@JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic) bool? get renditions;@JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic) bool? get kosync;@JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic) bool? get opds;@JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic) bool? get bridge;@JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic) bool? get upload;@JsonKey(name: 'export', fromJson: jsonBoolFromDynamic) bool? get export;@JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic) bool? get unauthorizedMark;@JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic) bool? get adminUi;@JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic) bool? get webPlayer;@JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic) bool? get audible;@JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic) bool? get contributions;
/// Create a copy of AudioSiloServerCapabilitiesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloServerCapabilitiesDtoCopyWith<AudioSiloServerCapabilitiesDto> get copyWith => _$AudioSiloServerCapabilitiesDtoCopyWithImpl<AudioSiloServerCapabilitiesDto>(this as AudioSiloServerCapabilitiesDto, _$identity);

  /// Serializes this AudioSiloServerCapabilitiesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloServerCapabilitiesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloServerCapabilitiesDto&&(identical(other.apiKeys, _this.apiKeys) || other.apiKeys == _this.apiKeys)&&(identical(other.coverSizes, _this.coverSizes) || other.coverSizes == _this.coverSizes)&&(identical(other.transcode, _this.transcode) || other.transcode == _this.transcode)&&(identical(other.listeningSync, _this.listeningSync) || other.listeningSync == _this.listeningSync)&&(identical(other.listeningStay, _this.listeningStay) || other.listeningStay == _this.listeningStay)&&(identical(other.websocket, _this.websocket) || other.websocket == _this.websocket)&&(identical(other.oidc, _this.oidc) || other.oidc == _this.oidc)&&(identical(other.browsePeople, _this.browsePeople) || other.browsePeople == _this.browsePeople)&&(identical(other.seriesMemberships, _this.seriesMemberships) || other.seriesMemberships == _this.seriesMemberships)&&(identical(other.seriesBooks, _this.seriesBooks) || other.seriesBooks == _this.seriesBooks)&&(identical(other.collections, _this.collections) || other.collections == _this.collections)&&(identical(other.userStats, _this.userStats) || other.userStats == _this.userStats)&&(identical(other.annotations, _this.annotations) || other.annotations == _this.annotations)&&(identical(other.bookmarkClientId, _this.bookmarkClientId) || other.bookmarkClientId == _this.bookmarkClientId)&&(identical(other.progressEdit, _this.progressEdit) || other.progressEdit == _this.progressEdit)&&(identical(other.ebooks, _this.ebooks) || other.ebooks == _this.ebooks)&&(identical(other.readalong, _this.readalong) || other.readalong == _this.readalong)&&(identical(other.podcasts, _this.podcasts) || other.podcasts == _this.podcasts)&&(identical(other.podcastFetch, _this.podcastFetch) || other.podcastFetch == _this.podcastFetch)&&(identical(other.podcastDiscovery, _this.podcastDiscovery) || other.podcastDiscovery == _this.podcastDiscovery)&&(identical(other.podcastOpml, _this.podcastOpml) || other.podcastOpml == _this.podcastOpml)&&(identical(other.podcastRequestDismiss, _this.podcastRequestDismiss) || other.podcastRequestDismiss == _this.podcastRequestDismiss)&&(identical(other.nextBook, _this.nextBook) || other.nextBook == _this.nextBook)&&(identical(other.ratings, _this.ratings) || other.ratings == _this.ratings)&&(identical(other.queue, _this.queue) || other.queue == _this.queue)&&(identical(other.household, _this.household) || other.household == _this.household)&&(identical(other.householdMembers, _this.householdMembers) || other.householdMembers == _this.householdMembers)&&(identical(other.cast, _this.cast) || other.cast == _this.cast)&&(identical(other.metadata, _this.metadata) || other.metadata == _this.metadata)&&(identical(other.metaBundle, _this.metaBundle) || other.metaBundle == _this.metaBundle)&&(identical(other.metaCovers, _this.metaCovers) || other.metaCovers == _this.metaCovers)&&(identical(other.otherRecordings, _this.otherRecordings) || other.otherRecordings == _this.otherRecordings)&&(identical(other.personPortraits, _this.personPortraits) || other.personPortraits == _this.personPortraits)&&(identical(other.personDescriptions, _this.personDescriptions) || other.personDescriptions == _this.personDescriptions)&&(identical(other.addresses, _this.addresses) || other.addresses == _this.addresses)&&(identical(other.myDevices, _this.myDevices) || other.myDevices == _this.myDevices)&&(identical(other.upcoming, _this.upcoming) || other.upcoming == _this.upcoming)&&(identical(other.upcomingCalendar, _this.upcomingCalendar) || other.upcomingCalendar == _this.upcomingCalendar)&&(identical(other.upcomingCovers, _this.upcomingCovers) || other.upcomingCovers == _this.upcomingCovers)&&(identical(other.renditions, _this.renditions) || other.renditions == _this.renditions)&&(identical(other.kosync, _this.kosync) || other.kosync == _this.kosync)&&(identical(other.opds, _this.opds) || other.opds == _this.opds)&&(identical(other.bridge, _this.bridge) || other.bridge == _this.bridge)&&(identical(other.upload, _this.upload) || other.upload == _this.upload)&&(identical(other.export, _this.export) || other.export == _this.export)&&(identical(other.unauthorizedMark, _this.unauthorizedMark) || other.unauthorizedMark == _this.unauthorizedMark)&&(identical(other.adminUi, _this.adminUi) || other.adminUi == _this.adminUi)&&(identical(other.webPlayer, _this.webPlayer) || other.webPlayer == _this.webPlayer)&&(identical(other.audible, _this.audible) || other.audible == _this.audible)&&(identical(other.contributions, _this.contributions) || other.contributions == _this.contributions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloServerCapabilitiesDto;
  return Object.hashAll([runtimeType,_this.apiKeys,_this.coverSizes,_this.transcode,_this.listeningSync,_this.listeningStay,_this.websocket,_this.oidc,_this.browsePeople,_this.seriesMemberships,_this.seriesBooks,_this.collections,_this.userStats,_this.annotations,_this.bookmarkClientId,_this.progressEdit,_this.ebooks,_this.readalong,_this.podcasts,_this.podcastFetch,_this.podcastDiscovery,_this.podcastOpml,_this.podcastRequestDismiss,_this.nextBook,_this.ratings,_this.queue,_this.household,_this.householdMembers,_this.cast,_this.metadata,_this.metaBundle,_this.metaCovers,_this.otherRecordings,_this.personPortraits,_this.personDescriptions,_this.addresses,_this.myDevices,_this.upcoming,_this.upcomingCalendar,_this.upcomingCovers,_this.renditions,_this.kosync,_this.opds,_this.bridge,_this.upload,_this.export,_this.unauthorizedMark,_this.adminUi,_this.webPlayer,_this.audible,_this.contributions]);
}

@override
String toString() {
  final _this = this as AudioSiloServerCapabilitiesDto;
  return 'AudioSiloServerCapabilitiesDto(apiKeys: ${_this.apiKeys}, coverSizes: ${_this.coverSizes}, transcode: ${_this.transcode}, listeningSync: ${_this.listeningSync}, listeningStay: ${_this.listeningStay}, websocket: ${_this.websocket}, oidc: ${_this.oidc}, browsePeople: ${_this.browsePeople}, seriesMemberships: ${_this.seriesMemberships}, seriesBooks: ${_this.seriesBooks}, collections: ${_this.collections}, userStats: ${_this.userStats}, annotations: ${_this.annotations}, bookmarkClientId: ${_this.bookmarkClientId}, progressEdit: ${_this.progressEdit}, ebooks: ${_this.ebooks}, readalong: ${_this.readalong}, podcasts: ${_this.podcasts}, podcastFetch: ${_this.podcastFetch}, podcastDiscovery: ${_this.podcastDiscovery}, podcastOpml: ${_this.podcastOpml}, podcastRequestDismiss: ${_this.podcastRequestDismiss}, nextBook: ${_this.nextBook}, ratings: ${_this.ratings}, queue: ${_this.queue}, household: ${_this.household}, householdMembers: ${_this.householdMembers}, cast: ${_this.cast}, metadata: ${_this.metadata}, metaBundle: ${_this.metaBundle}, metaCovers: ${_this.metaCovers}, otherRecordings: ${_this.otherRecordings}, personPortraits: ${_this.personPortraits}, personDescriptions: ${_this.personDescriptions}, addresses: ${_this.addresses}, myDevices: ${_this.myDevices}, upcoming: ${_this.upcoming}, upcomingCalendar: ${_this.upcomingCalendar}, upcomingCovers: ${_this.upcomingCovers}, renditions: ${_this.renditions}, kosync: ${_this.kosync}, opds: ${_this.opds}, bridge: ${_this.bridge}, upload: ${_this.upload}, export: ${_this.export}, unauthorizedMark: ${_this.unauthorizedMark}, adminUi: ${_this.adminUi}, webPlayer: ${_this.webPlayer}, audible: ${_this.audible}, contributions: ${_this.contributions})';
}


}

/// @nodoc
abstract mixin class $AudioSiloServerCapabilitiesDtoCopyWith<$Res>  {
  factory $AudioSiloServerCapabilitiesDtoCopyWith(AudioSiloServerCapabilitiesDto value, $Res Function(AudioSiloServerCapabilitiesDto) _then) = _$AudioSiloServerCapabilitiesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic) bool? apiKeys,@JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic) bool? coverSizes,@JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic) bool? transcode,@JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic) bool? listeningSync,@JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic) bool? listeningStay,@JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic) bool? websocket,@JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic) bool? oidc,@JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic) bool? browsePeople,@JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic) bool? seriesMemberships,@JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic) bool? seriesBooks,@JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic) bool? collections,@JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic) bool? userStats,@JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic) bool? annotations,@JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic) bool? bookmarkClientId,@JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic) bool? progressEdit,@JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic) bool? ebooks,@JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic) bool? readalong,@JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic) bool? podcasts,@JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic) bool? podcastFetch,@JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic) bool? podcastDiscovery,@JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic) bool? podcastOpml,@JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic) bool? podcastRequestDismiss,@JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic) bool? nextBook,@JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic) bool? ratings,@JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic) bool? queue,@JsonKey(name: 'household', fromJson: jsonBoolFromDynamic) bool? household,@JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic) bool? householdMembers,@JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic) bool? cast,@JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic) bool? metadata,@JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic) bool? metaBundle,@JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic) bool? metaCovers,@JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic) bool? otherRecordings,@JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic) bool? personPortraits,@JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic) bool? personDescriptions,@JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic) bool? addresses,@JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic) bool? myDevices,@JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic) bool? upcoming,@JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic) bool? upcomingCalendar,@JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic) bool? upcomingCovers,@JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic) bool? renditions,@JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic) bool? kosync,@JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic) bool? opds,@JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic) bool? bridge,@JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic) bool? upload,@JsonKey(name: 'export', fromJson: jsonBoolFromDynamic) bool? export,@JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic) bool? unauthorizedMark,@JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic) bool? adminUi,@JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic) bool? webPlayer,@JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic) bool? audible,@JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic) bool? contributions
});




}
/// @nodoc
class _$AudioSiloServerCapabilitiesDtoCopyWithImpl<$Res>
    implements $AudioSiloServerCapabilitiesDtoCopyWith<$Res> {
  _$AudioSiloServerCapabilitiesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloServerCapabilitiesDto _self;
  final $Res Function(AudioSiloServerCapabilitiesDto) _then;

/// Create a copy of AudioSiloServerCapabilitiesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiKeys = freezed,Object? coverSizes = freezed,Object? transcode = freezed,Object? listeningSync = freezed,Object? listeningStay = freezed,Object? websocket = freezed,Object? oidc = freezed,Object? browsePeople = freezed,Object? seriesMemberships = freezed,Object? seriesBooks = freezed,Object? collections = freezed,Object? userStats = freezed,Object? annotations = freezed,Object? bookmarkClientId = freezed,Object? progressEdit = freezed,Object? ebooks = freezed,Object? readalong = freezed,Object? podcasts = freezed,Object? podcastFetch = freezed,Object? podcastDiscovery = freezed,Object? podcastOpml = freezed,Object? podcastRequestDismiss = freezed,Object? nextBook = freezed,Object? ratings = freezed,Object? queue = freezed,Object? household = freezed,Object? householdMembers = freezed,Object? cast = freezed,Object? metadata = freezed,Object? metaBundle = freezed,Object? metaCovers = freezed,Object? otherRecordings = freezed,Object? personPortraits = freezed,Object? personDescriptions = freezed,Object? addresses = freezed,Object? myDevices = freezed,Object? upcoming = freezed,Object? upcomingCalendar = freezed,Object? upcomingCovers = freezed,Object? renditions = freezed,Object? kosync = freezed,Object? opds = freezed,Object? bridge = freezed,Object? upload = freezed,Object? export = freezed,Object? unauthorizedMark = freezed,Object? adminUi = freezed,Object? webPlayer = freezed,Object? audible = freezed,Object? contributions = freezed,}) {
  return _then(AudioSiloServerCapabilitiesDto(
apiKeys: freezed == apiKeys ? _self.apiKeys : apiKeys // ignore: cast_nullable_to_non_nullable
as bool?,coverSizes: freezed == coverSizes ? _self.coverSizes : coverSizes // ignore: cast_nullable_to_non_nullable
as bool?,transcode: freezed == transcode ? _self.transcode : transcode // ignore: cast_nullable_to_non_nullable
as bool?,listeningSync: freezed == listeningSync ? _self.listeningSync : listeningSync // ignore: cast_nullable_to_non_nullable
as bool?,listeningStay: freezed == listeningStay ? _self.listeningStay : listeningStay // ignore: cast_nullable_to_non_nullable
as bool?,websocket: freezed == websocket ? _self.websocket : websocket // ignore: cast_nullable_to_non_nullable
as bool?,oidc: freezed == oidc ? _self.oidc : oidc // ignore: cast_nullable_to_non_nullable
as bool?,browsePeople: freezed == browsePeople ? _self.browsePeople : browsePeople // ignore: cast_nullable_to_non_nullable
as bool?,seriesMemberships: freezed == seriesMemberships ? _self.seriesMemberships : seriesMemberships // ignore: cast_nullable_to_non_nullable
as bool?,seriesBooks: freezed == seriesBooks ? _self.seriesBooks : seriesBooks // ignore: cast_nullable_to_non_nullable
as bool?,collections: freezed == collections ? _self.collections : collections // ignore: cast_nullable_to_non_nullable
as bool?,userStats: freezed == userStats ? _self.userStats : userStats // ignore: cast_nullable_to_non_nullable
as bool?,annotations: freezed == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as bool?,bookmarkClientId: freezed == bookmarkClientId ? _self.bookmarkClientId : bookmarkClientId // ignore: cast_nullable_to_non_nullable
as bool?,progressEdit: freezed == progressEdit ? _self.progressEdit : progressEdit // ignore: cast_nullable_to_non_nullable
as bool?,ebooks: freezed == ebooks ? _self.ebooks : ebooks // ignore: cast_nullable_to_non_nullable
as bool?,readalong: freezed == readalong ? _self.readalong : readalong // ignore: cast_nullable_to_non_nullable
as bool?,podcasts: freezed == podcasts ? _self.podcasts : podcasts // ignore: cast_nullable_to_non_nullable
as bool?,podcastFetch: freezed == podcastFetch ? _self.podcastFetch : podcastFetch // ignore: cast_nullable_to_non_nullable
as bool?,podcastDiscovery: freezed == podcastDiscovery ? _self.podcastDiscovery : podcastDiscovery // ignore: cast_nullable_to_non_nullable
as bool?,podcastOpml: freezed == podcastOpml ? _self.podcastOpml : podcastOpml // ignore: cast_nullable_to_non_nullable
as bool?,podcastRequestDismiss: freezed == podcastRequestDismiss ? _self.podcastRequestDismiss : podcastRequestDismiss // ignore: cast_nullable_to_non_nullable
as bool?,nextBook: freezed == nextBook ? _self.nextBook : nextBook // ignore: cast_nullable_to_non_nullable
as bool?,ratings: freezed == ratings ? _self.ratings : ratings // ignore: cast_nullable_to_non_nullable
as bool?,queue: freezed == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as bool?,household: freezed == household ? _self.household : household // ignore: cast_nullable_to_non_nullable
as bool?,householdMembers: freezed == householdMembers ? _self.householdMembers : householdMembers // ignore: cast_nullable_to_non_nullable
as bool?,cast: freezed == cast ? _self.cast : cast // ignore: cast_nullable_to_non_nullable
as bool?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as bool?,metaBundle: freezed == metaBundle ? _self.metaBundle : metaBundle // ignore: cast_nullable_to_non_nullable
as bool?,metaCovers: freezed == metaCovers ? _self.metaCovers : metaCovers // ignore: cast_nullable_to_non_nullable
as bool?,otherRecordings: freezed == otherRecordings ? _self.otherRecordings : otherRecordings // ignore: cast_nullable_to_non_nullable
as bool?,personPortraits: freezed == personPortraits ? _self.personPortraits : personPortraits // ignore: cast_nullable_to_non_nullable
as bool?,personDescriptions: freezed == personDescriptions ? _self.personDescriptions : personDescriptions // ignore: cast_nullable_to_non_nullable
as bool?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as bool?,myDevices: freezed == myDevices ? _self.myDevices : myDevices // ignore: cast_nullable_to_non_nullable
as bool?,upcoming: freezed == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as bool?,upcomingCalendar: freezed == upcomingCalendar ? _self.upcomingCalendar : upcomingCalendar // ignore: cast_nullable_to_non_nullable
as bool?,upcomingCovers: freezed == upcomingCovers ? _self.upcomingCovers : upcomingCovers // ignore: cast_nullable_to_non_nullable
as bool?,renditions: freezed == renditions ? _self.renditions : renditions // ignore: cast_nullable_to_non_nullable
as bool?,kosync: freezed == kosync ? _self.kosync : kosync // ignore: cast_nullable_to_non_nullable
as bool?,opds: freezed == opds ? _self.opds : opds // ignore: cast_nullable_to_non_nullable
as bool?,bridge: freezed == bridge ? _self.bridge : bridge // ignore: cast_nullable_to_non_nullable
as bool?,upload: freezed == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as bool?,export: freezed == export ? _self.export : export // ignore: cast_nullable_to_non_nullable
as bool?,unauthorizedMark: freezed == unauthorizedMark ? _self.unauthorizedMark : unauthorizedMark // ignore: cast_nullable_to_non_nullable
as bool?,adminUi: freezed == adminUi ? _self.adminUi : adminUi // ignore: cast_nullable_to_non_nullable
as bool?,webPlayer: freezed == webPlayer ? _self.webPlayer : webPlayer // ignore: cast_nullable_to_non_nullable
as bool?,audible: freezed == audible ? _self.audible : audible // ignore: cast_nullable_to_non_nullable
as bool?,contributions: freezed == contributions ? _self.contributions : contributions // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloServerCapabilitiesDto].
extension AudioSiloServerCapabilitiesDtoPatterns on AudioSiloServerCapabilitiesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloServerCapabilitiesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloServerCapabilitiesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloServerCapabilitiesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerCapabilitiesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloServerCapabilitiesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerCapabilitiesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic)  bool? apiKeys, @JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic)  bool? coverSizes, @JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic)  bool? transcode, @JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic)  bool? listeningSync, @JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic)  bool? listeningStay, @JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic)  bool? websocket, @JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic)  bool? oidc, @JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic)  bool? browsePeople, @JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic)  bool? seriesMemberships, @JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic)  bool? seriesBooks, @JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic)  bool? collections, @JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic)  bool? userStats, @JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic)  bool? annotations, @JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic)  bool? bookmarkClientId, @JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic)  bool? progressEdit, @JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic)  bool? ebooks, @JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic)  bool? readalong, @JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic)  bool? podcasts, @JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic)  bool? podcastFetch, @JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic)  bool? podcastDiscovery, @JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic)  bool? podcastOpml, @JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic)  bool? podcastRequestDismiss, @JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic)  bool? nextBook, @JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic)  bool? ratings, @JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic)  bool? queue, @JsonKey(name: 'household', fromJson: jsonBoolFromDynamic)  bool? household, @JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic)  bool? householdMembers, @JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic)  bool? cast, @JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic)  bool? metadata, @JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic)  bool? metaBundle, @JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic)  bool? metaCovers, @JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic)  bool? otherRecordings, @JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic)  bool? personPortraits, @JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic)  bool? personDescriptions, @JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic)  bool? addresses, @JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic)  bool? myDevices, @JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic)  bool? upcoming, @JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic)  bool? upcomingCalendar, @JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic)  bool? upcomingCovers, @JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic)  bool? renditions, @JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic)  bool? kosync, @JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic)  bool? opds, @JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic)  bool? bridge, @JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic)  bool? upload, @JsonKey(name: 'export', fromJson: jsonBoolFromDynamic)  bool? export, @JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic)  bool? unauthorizedMark, @JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic)  bool? adminUi, @JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic)  bool? webPlayer, @JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic)  bool? audible, @JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic)  bool? contributions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloServerCapabilitiesDto() when $default != null:
return $default(_that.apiKeys,_that.coverSizes,_that.transcode,_that.listeningSync,_that.listeningStay,_that.websocket,_that.oidc,_that.browsePeople,_that.seriesMemberships,_that.seriesBooks,_that.collections,_that.userStats,_that.annotations,_that.bookmarkClientId,_that.progressEdit,_that.ebooks,_that.readalong,_that.podcasts,_that.podcastFetch,_that.podcastDiscovery,_that.podcastOpml,_that.podcastRequestDismiss,_that.nextBook,_that.ratings,_that.queue,_that.household,_that.householdMembers,_that.cast,_that.metadata,_that.metaBundle,_that.metaCovers,_that.otherRecordings,_that.personPortraits,_that.personDescriptions,_that.addresses,_that.myDevices,_that.upcoming,_that.upcomingCalendar,_that.upcomingCovers,_that.renditions,_that.kosync,_that.opds,_that.bridge,_that.upload,_that.export,_that.unauthorizedMark,_that.adminUi,_that.webPlayer,_that.audible,_that.contributions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic)  bool? apiKeys, @JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic)  bool? coverSizes, @JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic)  bool? transcode, @JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic)  bool? listeningSync, @JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic)  bool? listeningStay, @JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic)  bool? websocket, @JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic)  bool? oidc, @JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic)  bool? browsePeople, @JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic)  bool? seriesMemberships, @JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic)  bool? seriesBooks, @JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic)  bool? collections, @JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic)  bool? userStats, @JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic)  bool? annotations, @JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic)  bool? bookmarkClientId, @JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic)  bool? progressEdit, @JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic)  bool? ebooks, @JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic)  bool? readalong, @JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic)  bool? podcasts, @JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic)  bool? podcastFetch, @JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic)  bool? podcastDiscovery, @JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic)  bool? podcastOpml, @JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic)  bool? podcastRequestDismiss, @JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic)  bool? nextBook, @JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic)  bool? ratings, @JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic)  bool? queue, @JsonKey(name: 'household', fromJson: jsonBoolFromDynamic)  bool? household, @JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic)  bool? householdMembers, @JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic)  bool? cast, @JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic)  bool? metadata, @JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic)  bool? metaBundle, @JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic)  bool? metaCovers, @JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic)  bool? otherRecordings, @JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic)  bool? personPortraits, @JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic)  bool? personDescriptions, @JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic)  bool? addresses, @JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic)  bool? myDevices, @JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic)  bool? upcoming, @JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic)  bool? upcomingCalendar, @JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic)  bool? upcomingCovers, @JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic)  bool? renditions, @JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic)  bool? kosync, @JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic)  bool? opds, @JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic)  bool? bridge, @JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic)  bool? upload, @JsonKey(name: 'export', fromJson: jsonBoolFromDynamic)  bool? export, @JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic)  bool? unauthorizedMark, @JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic)  bool? adminUi, @JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic)  bool? webPlayer, @JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic)  bool? audible, @JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic)  bool? contributions)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerCapabilitiesDto():
return $default(_that.apiKeys,_that.coverSizes,_that.transcode,_that.listeningSync,_that.listeningStay,_that.websocket,_that.oidc,_that.browsePeople,_that.seriesMemberships,_that.seriesBooks,_that.collections,_that.userStats,_that.annotations,_that.bookmarkClientId,_that.progressEdit,_that.ebooks,_that.readalong,_that.podcasts,_that.podcastFetch,_that.podcastDiscovery,_that.podcastOpml,_that.podcastRequestDismiss,_that.nextBook,_that.ratings,_that.queue,_that.household,_that.householdMembers,_that.cast,_that.metadata,_that.metaBundle,_that.metaCovers,_that.otherRecordings,_that.personPortraits,_that.personDescriptions,_that.addresses,_that.myDevices,_that.upcoming,_that.upcomingCalendar,_that.upcomingCovers,_that.renditions,_that.kosync,_that.opds,_that.bridge,_that.upload,_that.export,_that.unauthorizedMark,_that.adminUi,_that.webPlayer,_that.audible,_that.contributions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic)  bool? apiKeys, @JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic)  bool? coverSizes, @JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic)  bool? transcode, @JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic)  bool? listeningSync, @JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic)  bool? listeningStay, @JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic)  bool? websocket, @JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic)  bool? oidc, @JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic)  bool? browsePeople, @JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic)  bool? seriesMemberships, @JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic)  bool? seriesBooks, @JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic)  bool? collections, @JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic)  bool? userStats, @JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic)  bool? annotations, @JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic)  bool? bookmarkClientId, @JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic)  bool? progressEdit, @JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic)  bool? ebooks, @JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic)  bool? readalong, @JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic)  bool? podcasts, @JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic)  bool? podcastFetch, @JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic)  bool? podcastDiscovery, @JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic)  bool? podcastOpml, @JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic)  bool? podcastRequestDismiss, @JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic)  bool? nextBook, @JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic)  bool? ratings, @JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic)  bool? queue, @JsonKey(name: 'household', fromJson: jsonBoolFromDynamic)  bool? household, @JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic)  bool? householdMembers, @JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic)  bool? cast, @JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic)  bool? metadata, @JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic)  bool? metaBundle, @JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic)  bool? metaCovers, @JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic)  bool? otherRecordings, @JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic)  bool? personPortraits, @JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic)  bool? personDescriptions, @JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic)  bool? addresses, @JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic)  bool? myDevices, @JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic)  bool? upcoming, @JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic)  bool? upcomingCalendar, @JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic)  bool? upcomingCovers, @JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic)  bool? renditions, @JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic)  bool? kosync, @JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic)  bool? opds, @JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic)  bool? bridge, @JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic)  bool? upload, @JsonKey(name: 'export', fromJson: jsonBoolFromDynamic)  bool? export, @JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic)  bool? unauthorizedMark, @JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic)  bool? adminUi, @JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic)  bool? webPlayer, @JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic)  bool? audible, @JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic)  bool? contributions)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerCapabilitiesDto() when $default != null:
return $default(_that.apiKeys,_that.coverSizes,_that.transcode,_that.listeningSync,_that.listeningStay,_that.websocket,_that.oidc,_that.browsePeople,_that.seriesMemberships,_that.seriesBooks,_that.collections,_that.userStats,_that.annotations,_that.bookmarkClientId,_that.progressEdit,_that.ebooks,_that.readalong,_that.podcasts,_that.podcastFetch,_that.podcastDiscovery,_that.podcastOpml,_that.podcastRequestDismiss,_that.nextBook,_that.ratings,_that.queue,_that.household,_that.householdMembers,_that.cast,_that.metadata,_that.metaBundle,_that.metaCovers,_that.otherRecordings,_that.personPortraits,_that.personDescriptions,_that.addresses,_that.myDevices,_that.upcoming,_that.upcomingCalendar,_that.upcomingCovers,_that.renditions,_that.kosync,_that.opds,_that.bridge,_that.upload,_that.export,_that.unauthorizedMark,_that.adminUi,_that.webPlayer,_that.audible,_that.contributions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloServerCapabilitiesDto implements AudioSiloServerCapabilitiesDto {
  const _AudioSiloServerCapabilitiesDto({@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic) this.apiKeys, @JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic) this.coverSizes, @JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic) this.transcode, @JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic) this.listeningSync, @JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic) this.listeningStay, @JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic) this.websocket, @JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic) this.oidc, @JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic) this.browsePeople, @JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic) this.seriesMemberships, @JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic) this.seriesBooks, @JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic) this.collections, @JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic) this.userStats, @JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic) this.annotations, @JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic) this.bookmarkClientId, @JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic) this.progressEdit, @JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic) this.ebooks, @JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic) this.readalong, @JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic) this.podcasts, @JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic) this.podcastFetch, @JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic) this.podcastDiscovery, @JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic) this.podcastOpml, @JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic) this.podcastRequestDismiss, @JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic) this.nextBook, @JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic) this.ratings, @JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic) this.queue, @JsonKey(name: 'household', fromJson: jsonBoolFromDynamic) this.household, @JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic) this.householdMembers, @JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic) this.cast, @JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic) this.metadata, @JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic) this.metaBundle, @JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic) this.metaCovers, @JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic) this.otherRecordings, @JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic) this.personPortraits, @JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic) this.personDescriptions, @JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic) this.addresses, @JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic) this.myDevices, @JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic) this.upcoming, @JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic) this.upcomingCalendar, @JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic) this.upcomingCovers, @JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic) this.renditions, @JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic) this.kosync, @JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic) this.opds, @JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic) this.bridge, @JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic) this.upload, @JsonKey(name: 'export', fromJson: jsonBoolFromDynamic) this.export, @JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic) this.unauthorizedMark, @JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic) this.adminUi, @JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic) this.webPlayer, @JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic) this.audible, @JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic) this.contributions});
  factory _AudioSiloServerCapabilitiesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerCapabilitiesDtoFromJson(json);

@override@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic) final  bool? apiKeys;
@override@JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic) final  bool? coverSizes;
@override@JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic) final  bool? transcode;
@override@JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic) final  bool? listeningSync;
@override@JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic) final  bool? listeningStay;
@override@JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic) final  bool? websocket;
@override@JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic) final  bool? oidc;
@override@JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic) final  bool? browsePeople;
@override@JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic) final  bool? seriesMemberships;
@override@JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic) final  bool? seriesBooks;
@override@JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic) final  bool? collections;
@override@JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic) final  bool? userStats;
@override@JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic) final  bool? annotations;
@override@JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic) final  bool? bookmarkClientId;
@override@JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic) final  bool? progressEdit;
@override@JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic) final  bool? ebooks;
@override@JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic) final  bool? readalong;
@override@JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic) final  bool? podcasts;
@override@JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic) final  bool? podcastFetch;
@override@JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic) final  bool? podcastDiscovery;
@override@JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic) final  bool? podcastOpml;
@override@JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic) final  bool? podcastRequestDismiss;
@override@JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic) final  bool? nextBook;
@override@JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic) final  bool? ratings;
@override@JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic) final  bool? queue;
@override@JsonKey(name: 'household', fromJson: jsonBoolFromDynamic) final  bool? household;
@override@JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic) final  bool? householdMembers;
@override@JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic) final  bool? cast;
@override@JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic) final  bool? metadata;
@override@JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic) final  bool? metaBundle;
@override@JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic) final  bool? metaCovers;
@override@JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic) final  bool? otherRecordings;
@override@JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic) final  bool? personPortraits;
@override@JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic) final  bool? personDescriptions;
@override@JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic) final  bool? addresses;
@override@JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic) final  bool? myDevices;
@override@JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic) final  bool? upcoming;
@override@JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic) final  bool? upcomingCalendar;
@override@JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic) final  bool? upcomingCovers;
@override@JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic) final  bool? renditions;
@override@JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic) final  bool? kosync;
@override@JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic) final  bool? opds;
@override@JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic) final  bool? bridge;
@override@JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic) final  bool? upload;
@override@JsonKey(name: 'export', fromJson: jsonBoolFromDynamic) final  bool? export;
@override@JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic) final  bool? unauthorizedMark;
@override@JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic) final  bool? adminUi;
@override@JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic) final  bool? webPlayer;
@override@JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic) final  bool? audible;
@override@JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic) final  bool? contributions;

/// Create a copy of AudioSiloServerCapabilitiesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloServerCapabilitiesDtoCopyWith<_AudioSiloServerCapabilitiesDto> get copyWith => __$AudioSiloServerCapabilitiesDtoCopyWithImpl<_AudioSiloServerCapabilitiesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloServerCapabilitiesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloServerCapabilitiesDto&&(identical(other.apiKeys, apiKeys) || other.apiKeys == apiKeys)&&(identical(other.coverSizes, coverSizes) || other.coverSizes == coverSizes)&&(identical(other.transcode, transcode) || other.transcode == transcode)&&(identical(other.listeningSync, listeningSync) || other.listeningSync == listeningSync)&&(identical(other.listeningStay, listeningStay) || other.listeningStay == listeningStay)&&(identical(other.websocket, websocket) || other.websocket == websocket)&&(identical(other.oidc, oidc) || other.oidc == oidc)&&(identical(other.browsePeople, browsePeople) || other.browsePeople == browsePeople)&&(identical(other.seriesMemberships, seriesMemberships) || other.seriesMemberships == seriesMemberships)&&(identical(other.seriesBooks, seriesBooks) || other.seriesBooks == seriesBooks)&&(identical(other.collections, collections) || other.collections == collections)&&(identical(other.userStats, userStats) || other.userStats == userStats)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.bookmarkClientId, bookmarkClientId) || other.bookmarkClientId == bookmarkClientId)&&(identical(other.progressEdit, progressEdit) || other.progressEdit == progressEdit)&&(identical(other.ebooks, ebooks) || other.ebooks == ebooks)&&(identical(other.readalong, readalong) || other.readalong == readalong)&&(identical(other.podcasts, podcasts) || other.podcasts == podcasts)&&(identical(other.podcastFetch, podcastFetch) || other.podcastFetch == podcastFetch)&&(identical(other.podcastDiscovery, podcastDiscovery) || other.podcastDiscovery == podcastDiscovery)&&(identical(other.podcastOpml, podcastOpml) || other.podcastOpml == podcastOpml)&&(identical(other.podcastRequestDismiss, podcastRequestDismiss) || other.podcastRequestDismiss == podcastRequestDismiss)&&(identical(other.nextBook, nextBook) || other.nextBook == nextBook)&&(identical(other.ratings, ratings) || other.ratings == ratings)&&(identical(other.queue, queue) || other.queue == queue)&&(identical(other.household, household) || other.household == household)&&(identical(other.householdMembers, householdMembers) || other.householdMembers == householdMembers)&&(identical(other.cast, cast) || other.cast == cast)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.metaBundle, metaBundle) || other.metaBundle == metaBundle)&&(identical(other.metaCovers, metaCovers) || other.metaCovers == metaCovers)&&(identical(other.otherRecordings, otherRecordings) || other.otherRecordings == otherRecordings)&&(identical(other.personPortraits, personPortraits) || other.personPortraits == personPortraits)&&(identical(other.personDescriptions, personDescriptions) || other.personDescriptions == personDescriptions)&&(identical(other.addresses, addresses) || other.addresses == addresses)&&(identical(other.myDevices, myDevices) || other.myDevices == myDevices)&&(identical(other.upcoming, upcoming) || other.upcoming == upcoming)&&(identical(other.upcomingCalendar, upcomingCalendar) || other.upcomingCalendar == upcomingCalendar)&&(identical(other.upcomingCovers, upcomingCovers) || other.upcomingCovers == upcomingCovers)&&(identical(other.renditions, renditions) || other.renditions == renditions)&&(identical(other.kosync, kosync) || other.kosync == kosync)&&(identical(other.opds, opds) || other.opds == opds)&&(identical(other.bridge, bridge) || other.bridge == bridge)&&(identical(other.upload, upload) || other.upload == upload)&&(identical(other.export, export) || other.export == export)&&(identical(other.unauthorizedMark, unauthorizedMark) || other.unauthorizedMark == unauthorizedMark)&&(identical(other.adminUi, adminUi) || other.adminUi == adminUi)&&(identical(other.webPlayer, webPlayer) || other.webPlayer == webPlayer)&&(identical(other.audible, audible) || other.audible == audible)&&(identical(other.contributions, contributions) || other.contributions == contributions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,apiKeys,coverSizes,transcode,listeningSync,listeningStay,websocket,oidc,browsePeople,seriesMemberships,seriesBooks,collections,userStats,annotations,bookmarkClientId,progressEdit,ebooks,readalong,podcasts,podcastFetch,podcastDiscovery,podcastOpml,podcastRequestDismiss,nextBook,ratings,queue,household,householdMembers,cast,metadata,metaBundle,metaCovers,otherRecordings,personPortraits,personDescriptions,addresses,myDevices,upcoming,upcomingCalendar,upcomingCovers,renditions,kosync,opds,bridge,upload,export,unauthorizedMark,adminUi,webPlayer,audible,contributions]);
}

@override
String toString() {
    return 'AudioSiloServerCapabilitiesDto(apiKeys: $apiKeys, coverSizes: $coverSizes, transcode: $transcode, listeningSync: $listeningSync, listeningStay: $listeningStay, websocket: $websocket, oidc: $oidc, browsePeople: $browsePeople, seriesMemberships: $seriesMemberships, seriesBooks: $seriesBooks, collections: $collections, userStats: $userStats, annotations: $annotations, bookmarkClientId: $bookmarkClientId, progressEdit: $progressEdit, ebooks: $ebooks, readalong: $readalong, podcasts: $podcasts, podcastFetch: $podcastFetch, podcastDiscovery: $podcastDiscovery, podcastOpml: $podcastOpml, podcastRequestDismiss: $podcastRequestDismiss, nextBook: $nextBook, ratings: $ratings, queue: $queue, household: $household, householdMembers: $householdMembers, cast: $cast, metadata: $metadata, metaBundle: $metaBundle, metaCovers: $metaCovers, otherRecordings: $otherRecordings, personPortraits: $personPortraits, personDescriptions: $personDescriptions, addresses: $addresses, myDevices: $myDevices, upcoming: $upcoming, upcomingCalendar: $upcomingCalendar, upcomingCovers: $upcomingCovers, renditions: $renditions, kosync: $kosync, opds: $opds, bridge: $bridge, upload: $upload, export: $export, unauthorizedMark: $unauthorizedMark, adminUi: $adminUi, webPlayer: $webPlayer, audible: $audible, contributions: $contributions)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloServerCapabilitiesDtoCopyWith<$Res> implements $AudioSiloServerCapabilitiesDtoCopyWith<$Res> {
  factory _$AudioSiloServerCapabilitiesDtoCopyWith(_AudioSiloServerCapabilitiesDto value, $Res Function(_AudioSiloServerCapabilitiesDto) _then) = __$AudioSiloServerCapabilitiesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'api_keys', fromJson: jsonBoolFromDynamic) bool? apiKeys,@JsonKey(name: 'cover_sizes', fromJson: jsonBoolFromDynamic) bool? coverSizes,@JsonKey(name: 'transcode', fromJson: jsonBoolFromDynamic) bool? transcode,@JsonKey(name: 'listening_sync', fromJson: jsonBoolFromDynamic) bool? listeningSync,@JsonKey(name: 'listening_stay', fromJson: jsonBoolFromDynamic) bool? listeningStay,@JsonKey(name: 'websocket', fromJson: jsonBoolFromDynamic) bool? websocket,@JsonKey(name: 'oidc', fromJson: jsonBoolFromDynamic) bool? oidc,@JsonKey(name: 'browse_people', fromJson: jsonBoolFromDynamic) bool? browsePeople,@JsonKey(name: 'series_memberships', fromJson: jsonBoolFromDynamic) bool? seriesMemberships,@JsonKey(name: 'series_books', fromJson: jsonBoolFromDynamic) bool? seriesBooks,@JsonKey(name: 'collections', fromJson: jsonBoolFromDynamic) bool? collections,@JsonKey(name: 'user_stats', fromJson: jsonBoolFromDynamic) bool? userStats,@JsonKey(name: 'annotations', fromJson: jsonBoolFromDynamic) bool? annotations,@JsonKey(name: 'bookmark_client_id', fromJson: jsonBoolFromDynamic) bool? bookmarkClientId,@JsonKey(name: 'progress_edit', fromJson: jsonBoolFromDynamic) bool? progressEdit,@JsonKey(name: 'ebooks', fromJson: jsonBoolFromDynamic) bool? ebooks,@JsonKey(name: 'readalong', fromJson: jsonBoolFromDynamic) bool? readalong,@JsonKey(name: 'podcasts', fromJson: jsonBoolFromDynamic) bool? podcasts,@JsonKey(name: 'podcast_fetch', fromJson: jsonBoolFromDynamic) bool? podcastFetch,@JsonKey(name: 'podcast_discovery', fromJson: jsonBoolFromDynamic) bool? podcastDiscovery,@JsonKey(name: 'podcast_opml', fromJson: jsonBoolFromDynamic) bool? podcastOpml,@JsonKey(name: 'podcast_request_dismiss', fromJson: jsonBoolFromDynamic) bool? podcastRequestDismiss,@JsonKey(name: 'next_book', fromJson: jsonBoolFromDynamic) bool? nextBook,@JsonKey(name: 'ratings', fromJson: jsonBoolFromDynamic) bool? ratings,@JsonKey(name: 'queue', fromJson: jsonBoolFromDynamic) bool? queue,@JsonKey(name: 'household', fromJson: jsonBoolFromDynamic) bool? household,@JsonKey(name: 'household_members', fromJson: jsonBoolFromDynamic) bool? householdMembers,@JsonKey(name: 'cast', fromJson: jsonBoolFromDynamic) bool? cast,@JsonKey(name: 'metadata', fromJson: jsonBoolFromDynamic) bool? metadata,@JsonKey(name: 'meta_bundle', fromJson: jsonBoolFromDynamic) bool? metaBundle,@JsonKey(name: 'meta_covers', fromJson: jsonBoolFromDynamic) bool? metaCovers,@JsonKey(name: 'other_recordings', fromJson: jsonBoolFromDynamic) bool? otherRecordings,@JsonKey(name: 'person_portraits', fromJson: jsonBoolFromDynamic) bool? personPortraits,@JsonKey(name: 'person_descriptions', fromJson: jsonBoolFromDynamic) bool? personDescriptions,@JsonKey(name: 'addresses', fromJson: jsonBoolFromDynamic) bool? addresses,@JsonKey(name: 'my_devices', fromJson: jsonBoolFromDynamic) bool? myDevices,@JsonKey(name: 'upcoming', fromJson: jsonBoolFromDynamic) bool? upcoming,@JsonKey(name: 'upcoming_calendar', fromJson: jsonBoolFromDynamic) bool? upcomingCalendar,@JsonKey(name: 'upcoming_covers', fromJson: jsonBoolFromDynamic) bool? upcomingCovers,@JsonKey(name: 'renditions', fromJson: jsonBoolFromDynamic) bool? renditions,@JsonKey(name: 'kosync', fromJson: jsonBoolFromDynamic) bool? kosync,@JsonKey(name: 'opds', fromJson: jsonBoolFromDynamic) bool? opds,@JsonKey(name: 'bridge', fromJson: jsonBoolFromDynamic) bool? bridge,@JsonKey(name: 'upload', fromJson: jsonBoolFromDynamic) bool? upload,@JsonKey(name: 'export', fromJson: jsonBoolFromDynamic) bool? export,@JsonKey(name: 'unauthorized_mark', fromJson: jsonBoolFromDynamic) bool? unauthorizedMark,@JsonKey(name: 'admin_ui', fromJson: jsonBoolFromDynamic) bool? adminUi,@JsonKey(name: 'web_player', fromJson: jsonBoolFromDynamic) bool? webPlayer,@JsonKey(name: 'audible', fromJson: jsonBoolFromDynamic) bool? audible,@JsonKey(name: 'contributions', fromJson: jsonBoolFromDynamic) bool? contributions
});




}
/// @nodoc
class __$AudioSiloServerCapabilitiesDtoCopyWithImpl<$Res>
    implements _$AudioSiloServerCapabilitiesDtoCopyWith<$Res> {
  __$AudioSiloServerCapabilitiesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloServerCapabilitiesDto _self;
  final $Res Function(_AudioSiloServerCapabilitiesDto) _then;

/// Create a copy of AudioSiloServerCapabilitiesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiKeys = freezed,Object? coverSizes = freezed,Object? transcode = freezed,Object? listeningSync = freezed,Object? listeningStay = freezed,Object? websocket = freezed,Object? oidc = freezed,Object? browsePeople = freezed,Object? seriesMemberships = freezed,Object? seriesBooks = freezed,Object? collections = freezed,Object? userStats = freezed,Object? annotations = freezed,Object? bookmarkClientId = freezed,Object? progressEdit = freezed,Object? ebooks = freezed,Object? readalong = freezed,Object? podcasts = freezed,Object? podcastFetch = freezed,Object? podcastDiscovery = freezed,Object? podcastOpml = freezed,Object? podcastRequestDismiss = freezed,Object? nextBook = freezed,Object? ratings = freezed,Object? queue = freezed,Object? household = freezed,Object? householdMembers = freezed,Object? cast = freezed,Object? metadata = freezed,Object? metaBundle = freezed,Object? metaCovers = freezed,Object? otherRecordings = freezed,Object? personPortraits = freezed,Object? personDescriptions = freezed,Object? addresses = freezed,Object? myDevices = freezed,Object? upcoming = freezed,Object? upcomingCalendar = freezed,Object? upcomingCovers = freezed,Object? renditions = freezed,Object? kosync = freezed,Object? opds = freezed,Object? bridge = freezed,Object? upload = freezed,Object? export = freezed,Object? unauthorizedMark = freezed,Object? adminUi = freezed,Object? webPlayer = freezed,Object? audible = freezed,Object? contributions = freezed,}) {
  return _then(_AudioSiloServerCapabilitiesDto(
apiKeys: freezed == apiKeys ? _self.apiKeys : apiKeys // ignore: cast_nullable_to_non_nullable
as bool?,coverSizes: freezed == coverSizes ? _self.coverSizes : coverSizes // ignore: cast_nullable_to_non_nullable
as bool?,transcode: freezed == transcode ? _self.transcode : transcode // ignore: cast_nullable_to_non_nullable
as bool?,listeningSync: freezed == listeningSync ? _self.listeningSync : listeningSync // ignore: cast_nullable_to_non_nullable
as bool?,listeningStay: freezed == listeningStay ? _self.listeningStay : listeningStay // ignore: cast_nullable_to_non_nullable
as bool?,websocket: freezed == websocket ? _self.websocket : websocket // ignore: cast_nullable_to_non_nullable
as bool?,oidc: freezed == oidc ? _self.oidc : oidc // ignore: cast_nullable_to_non_nullable
as bool?,browsePeople: freezed == browsePeople ? _self.browsePeople : browsePeople // ignore: cast_nullable_to_non_nullable
as bool?,seriesMemberships: freezed == seriesMemberships ? _self.seriesMemberships : seriesMemberships // ignore: cast_nullable_to_non_nullable
as bool?,seriesBooks: freezed == seriesBooks ? _self.seriesBooks : seriesBooks // ignore: cast_nullable_to_non_nullable
as bool?,collections: freezed == collections ? _self.collections : collections // ignore: cast_nullable_to_non_nullable
as bool?,userStats: freezed == userStats ? _self.userStats : userStats // ignore: cast_nullable_to_non_nullable
as bool?,annotations: freezed == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as bool?,bookmarkClientId: freezed == bookmarkClientId ? _self.bookmarkClientId : bookmarkClientId // ignore: cast_nullable_to_non_nullable
as bool?,progressEdit: freezed == progressEdit ? _self.progressEdit : progressEdit // ignore: cast_nullable_to_non_nullable
as bool?,ebooks: freezed == ebooks ? _self.ebooks : ebooks // ignore: cast_nullable_to_non_nullable
as bool?,readalong: freezed == readalong ? _self.readalong : readalong // ignore: cast_nullable_to_non_nullable
as bool?,podcasts: freezed == podcasts ? _self.podcasts : podcasts // ignore: cast_nullable_to_non_nullable
as bool?,podcastFetch: freezed == podcastFetch ? _self.podcastFetch : podcastFetch // ignore: cast_nullable_to_non_nullable
as bool?,podcastDiscovery: freezed == podcastDiscovery ? _self.podcastDiscovery : podcastDiscovery // ignore: cast_nullable_to_non_nullable
as bool?,podcastOpml: freezed == podcastOpml ? _self.podcastOpml : podcastOpml // ignore: cast_nullable_to_non_nullable
as bool?,podcastRequestDismiss: freezed == podcastRequestDismiss ? _self.podcastRequestDismiss : podcastRequestDismiss // ignore: cast_nullable_to_non_nullable
as bool?,nextBook: freezed == nextBook ? _self.nextBook : nextBook // ignore: cast_nullable_to_non_nullable
as bool?,ratings: freezed == ratings ? _self.ratings : ratings // ignore: cast_nullable_to_non_nullable
as bool?,queue: freezed == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as bool?,household: freezed == household ? _self.household : household // ignore: cast_nullable_to_non_nullable
as bool?,householdMembers: freezed == householdMembers ? _self.householdMembers : householdMembers // ignore: cast_nullable_to_non_nullable
as bool?,cast: freezed == cast ? _self.cast : cast // ignore: cast_nullable_to_non_nullable
as bool?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as bool?,metaBundle: freezed == metaBundle ? _self.metaBundle : metaBundle // ignore: cast_nullable_to_non_nullable
as bool?,metaCovers: freezed == metaCovers ? _self.metaCovers : metaCovers // ignore: cast_nullable_to_non_nullable
as bool?,otherRecordings: freezed == otherRecordings ? _self.otherRecordings : otherRecordings // ignore: cast_nullable_to_non_nullable
as bool?,personPortraits: freezed == personPortraits ? _self.personPortraits : personPortraits // ignore: cast_nullable_to_non_nullable
as bool?,personDescriptions: freezed == personDescriptions ? _self.personDescriptions : personDescriptions // ignore: cast_nullable_to_non_nullable
as bool?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as bool?,myDevices: freezed == myDevices ? _self.myDevices : myDevices // ignore: cast_nullable_to_non_nullable
as bool?,upcoming: freezed == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as bool?,upcomingCalendar: freezed == upcomingCalendar ? _self.upcomingCalendar : upcomingCalendar // ignore: cast_nullable_to_non_nullable
as bool?,upcomingCovers: freezed == upcomingCovers ? _self.upcomingCovers : upcomingCovers // ignore: cast_nullable_to_non_nullable
as bool?,renditions: freezed == renditions ? _self.renditions : renditions // ignore: cast_nullable_to_non_nullable
as bool?,kosync: freezed == kosync ? _self.kosync : kosync // ignore: cast_nullable_to_non_nullable
as bool?,opds: freezed == opds ? _self.opds : opds // ignore: cast_nullable_to_non_nullable
as bool?,bridge: freezed == bridge ? _self.bridge : bridge // ignore: cast_nullable_to_non_nullable
as bool?,upload: freezed == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as bool?,export: freezed == export ? _self.export : export // ignore: cast_nullable_to_non_nullable
as bool?,unauthorizedMark: freezed == unauthorizedMark ? _self.unauthorizedMark : unauthorizedMark // ignore: cast_nullable_to_non_nullable
as bool?,adminUi: freezed == adminUi ? _self.adminUi : adminUi // ignore: cast_nullable_to_non_nullable
as bool?,webPlayer: freezed == webPlayer ? _self.webPlayer : webPlayer // ignore: cast_nullable_to_non_nullable
as bool?,audible: freezed == audible ? _self.audible : audible // ignore: cast_nullable_to_non_nullable
as bool?,contributions: freezed == contributions ? _self.contributions : contributions // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloServerDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? get serverId;@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? get version;@JsonKey(name: 'api', fromJson: jsonStringFromDynamic) String? get api;@JsonKey(name: 'capabilities') AudioSiloServerCapabilitiesDto? get capabilities;@JsonKey(name: 'auth') AudioSiloServerAuthDto? get auth;@JsonKey(name: 'demo') AudioSiloServerDemoDto? get demo;@JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic) List<String> get renditions;
/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloServerDtoCopyWith<AudioSiloServerDto> get copyWith => _$AudioSiloServerDtoCopyWithImpl<AudioSiloServerDto>(this as AudioSiloServerDto, _$identity);

  /// Serializes this AudioSiloServerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloServerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloServerDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.serverId, _this.serverId) || other.serverId == _this.serverId)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.api, _this.api) || other.api == _this.api)&&(identical(other.capabilities, _this.capabilities) || other.capabilities == _this.capabilities)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.demo, _this.demo) || other.demo == _this.demo)&&const DeepCollectionEquality().equals(other.renditions, _this.renditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloServerDto;
  return Object.hash(runtimeType,_this.name,_this.serverId,_this.version,_this.api,_this.capabilities,_this.auth,_this.demo,const DeepCollectionEquality().hash(_this.renditions));
}

@override
String toString() {
  final _this = this as AudioSiloServerDto;
  return 'AudioSiloServerDto(name: ${_this.name}, serverId: ${_this.serverId}, version: ${_this.version}, api: ${_this.api}, capabilities: ${_this.capabilities}, auth: ${_this.auth}, demo: ${_this.demo}, renditions: ${_this.renditions})';
}


}

/// @nodoc
abstract mixin class $AudioSiloServerDtoCopyWith<$Res>  {
  factory $AudioSiloServerDtoCopyWith(AudioSiloServerDto value, $Res Function(AudioSiloServerDto) _then) = _$AudioSiloServerDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? version,@JsonKey(name: 'api', fromJson: jsonStringFromDynamic) String? api,@JsonKey(name: 'capabilities') AudioSiloServerCapabilitiesDto? capabilities,@JsonKey(name: 'auth') AudioSiloServerAuthDto? auth,@JsonKey(name: 'demo') AudioSiloServerDemoDto? demo,@JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic) List<String> renditions
});


$AudioSiloServerCapabilitiesDtoCopyWith<$Res>? get capabilities;$AudioSiloServerAuthDtoCopyWith<$Res>? get auth;$AudioSiloServerDemoDtoCopyWith<$Res>? get demo;

}
/// @nodoc
class _$AudioSiloServerDtoCopyWithImpl<$Res>
    implements $AudioSiloServerDtoCopyWith<$Res> {
  _$AudioSiloServerDtoCopyWithImpl(this._self, this._then);

  final AudioSiloServerDto _self;
  final $Res Function(AudioSiloServerDto) _then;

/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? serverId = freezed,Object? version = freezed,Object? api = freezed,Object? capabilities = freezed,Object? auth = freezed,Object? demo = freezed,Object? renditions = null,}) {
  return _then(AudioSiloServerDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,api: freezed == api ? _self.api : api // ignore: cast_nullable_to_non_nullable
as String?,capabilities: freezed == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as AudioSiloServerCapabilitiesDto?,auth: freezed == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AudioSiloServerAuthDto?,demo: freezed == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as AudioSiloServerDemoDto?,renditions: null == renditions ? _self.renditions : renditions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerCapabilitiesDtoCopyWith<$Res>? get capabilities {
    if (_self.capabilities == null) {
    return null;
  }

  return $AudioSiloServerCapabilitiesDtoCopyWith<$Res>(_self.capabilities!, (value) {
    return _then(_self.copyWith(capabilities: value));
  });
}/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerAuthDtoCopyWith<$Res>? get auth {
    if (_self.auth == null) {
    return null;
  }

  return $AudioSiloServerAuthDtoCopyWith<$Res>(_self.auth!, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerDemoDtoCopyWith<$Res>? get demo {
    if (_self.demo == null) {
    return null;
  }

  return $AudioSiloServerDemoDtoCopyWith<$Res>(_self.demo!, (value) {
    return _then(_self.copyWith(demo: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloServerDto].
extension AudioSiloServerDtoPatterns on AudioSiloServerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloServerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloServerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloServerDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloServerDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloServerDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic)  String? version, @JsonKey(name: 'api', fromJson: jsonStringFromDynamic)  String? api, @JsonKey(name: 'capabilities')  AudioSiloServerCapabilitiesDto? capabilities, @JsonKey(name: 'auth')  AudioSiloServerAuthDto? auth, @JsonKey(name: 'demo')  AudioSiloServerDemoDto? demo, @JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic)  List<String> renditions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloServerDto() when $default != null:
return $default(_that.name,_that.serverId,_that.version,_that.api,_that.capabilities,_that.auth,_that.demo,_that.renditions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic)  String? version, @JsonKey(name: 'api', fromJson: jsonStringFromDynamic)  String? api, @JsonKey(name: 'capabilities')  AudioSiloServerCapabilitiesDto? capabilities, @JsonKey(name: 'auth')  AudioSiloServerAuthDto? auth, @JsonKey(name: 'demo')  AudioSiloServerDemoDto? demo, @JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic)  List<String> renditions)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerDto():
return $default(_that.name,_that.serverId,_that.version,_that.api,_that.capabilities,_that.auth,_that.demo,_that.renditions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic)  String? version, @JsonKey(name: 'api', fromJson: jsonStringFromDynamic)  String? api, @JsonKey(name: 'capabilities')  AudioSiloServerCapabilitiesDto? capabilities, @JsonKey(name: 'auth')  AudioSiloServerAuthDto? auth, @JsonKey(name: 'demo')  AudioSiloServerDemoDto? demo, @JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic)  List<String> renditions)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloServerDto() when $default != null:
return $default(_that.name,_that.serverId,_that.version,_that.api,_that.capabilities,_that.auth,_that.demo,_that.renditions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloServerDto implements AudioSiloServerDto {
  const _AudioSiloServerDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) this.serverId, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic) this.version, @JsonKey(name: 'api', fromJson: jsonStringFromDynamic) this.api, @JsonKey(name: 'capabilities') this.capabilities, @JsonKey(name: 'auth') this.auth, @JsonKey(name: 'demo') this.demo, @JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic)  List<String> renditions = const <String>[]}): _renditions = renditions;
  factory _AudioSiloServerDto.fromJson(Map<String, dynamic> json) => _$AudioSiloServerDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) final  String? serverId;
@override@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) final  String? version;
@override@JsonKey(name: 'api', fromJson: jsonStringFromDynamic) final  String? api;
@override@JsonKey(name: 'capabilities') final  AudioSiloServerCapabilitiesDto? capabilities;
@override@JsonKey(name: 'auth') final  AudioSiloServerAuthDto? auth;
@override@JsonKey(name: 'demo') final  AudioSiloServerDemoDto? demo;
 final  List<String> _renditions;
@override@JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic) List<String> get renditions {
  if (_renditions is EqualUnmodifiableListView) return _renditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_renditions);
}


/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloServerDtoCopyWith<_AudioSiloServerDto> get copyWith => __$AudioSiloServerDtoCopyWithImpl<_AudioSiloServerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloServerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloServerDto&&(identical(other.name, name) || other.name == name)&&(identical(other.serverId, serverId) || other.serverId == serverId)&&(identical(other.version, version) || other.version == version)&&(identical(other.api, api) || other.api == api)&&(identical(other.capabilities, capabilities) || other.capabilities == capabilities)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.demo, demo) || other.demo == demo)&&const DeepCollectionEquality().equals(other.renditions, _renditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,serverId,version,api,capabilities,auth,demo,const DeepCollectionEquality().hash(_renditions));
}

@override
String toString() {
    return 'AudioSiloServerDto(name: $name, serverId: $serverId, version: $version, api: $api, capabilities: $capabilities, auth: $auth, demo: $demo, renditions: $renditions)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloServerDtoCopyWith<$Res> implements $AudioSiloServerDtoCopyWith<$Res> {
  factory _$AudioSiloServerDtoCopyWith(_AudioSiloServerDto value, $Res Function(_AudioSiloServerDto) _then) = __$AudioSiloServerDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? version,@JsonKey(name: 'api', fromJson: jsonStringFromDynamic) String? api,@JsonKey(name: 'capabilities') AudioSiloServerCapabilitiesDto? capabilities,@JsonKey(name: 'auth') AudioSiloServerAuthDto? auth,@JsonKey(name: 'demo') AudioSiloServerDemoDto? demo,@JsonKey(name: 'renditions', fromJson: jsonStringListFromDynamic) List<String> renditions
});


@override $AudioSiloServerCapabilitiesDtoCopyWith<$Res>? get capabilities;@override $AudioSiloServerAuthDtoCopyWith<$Res>? get auth;@override $AudioSiloServerDemoDtoCopyWith<$Res>? get demo;

}
/// @nodoc
class __$AudioSiloServerDtoCopyWithImpl<$Res>
    implements _$AudioSiloServerDtoCopyWith<$Res> {
  __$AudioSiloServerDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloServerDto _self;
  final $Res Function(_AudioSiloServerDto) _then;

/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? serverId = freezed,Object? version = freezed,Object? api = freezed,Object? capabilities = freezed,Object? auth = freezed,Object? demo = freezed,Object? renditions = null,}) {
  return _then(_AudioSiloServerDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,api: freezed == api ? _self.api : api // ignore: cast_nullable_to_non_nullable
as String?,capabilities: freezed == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as AudioSiloServerCapabilitiesDto?,auth: freezed == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AudioSiloServerAuthDto?,demo: freezed == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as AudioSiloServerDemoDto?,renditions: null == renditions ? _self._renditions : renditions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerCapabilitiesDtoCopyWith<$Res>? get capabilities {
    if (_self.capabilities == null) {
    return null;
  }

  return $AudioSiloServerCapabilitiesDtoCopyWith<$Res>(_self.capabilities!, (value) {
    return _then(_self.copyWith(capabilities: value));
  });
}/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerAuthDtoCopyWith<$Res>? get auth {
    if (_self.auth == null) {
    return null;
  }

  return $AudioSiloServerAuthDtoCopyWith<$Res>(_self.auth!, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of AudioSiloServerDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloServerDemoDtoCopyWith<$Res>? get demo {
    if (_self.demo == null) {
    return null;
  }

  return $AudioSiloServerDemoDtoCopyWith<$Res>(_self.demo!, (value) {
    return _then(_self.copyWith(demo: value));
  });
}
}

// dart format on
