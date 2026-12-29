// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_people_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloPortraitVariantsDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get flat;@JsonKey(fromJson: jsonNonEmptyString) String? get painted;@JsonKey(fromJson: jsonNonEmptyString) String? get engraved;
/// Create a copy of AudioSiloPortraitVariantsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPortraitVariantsDtoCopyWith<AudioSiloPortraitVariantsDto> get copyWith => _$AudioSiloPortraitVariantsDtoCopyWithImpl<AudioSiloPortraitVariantsDto>(this as AudioSiloPortraitVariantsDto, _$identity);

  /// Serializes this AudioSiloPortraitVariantsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPortraitVariantsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPortraitVariantsDto&&(identical(other.flat, _this.flat) || other.flat == _this.flat)&&(identical(other.painted, _this.painted) || other.painted == _this.painted)&&(identical(other.engraved, _this.engraved) || other.engraved == _this.engraved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPortraitVariantsDto;
  return Object.hash(runtimeType,_this.flat,_this.painted,_this.engraved);
}

@override
String toString() {
  final _this = this as AudioSiloPortraitVariantsDto;
  return 'AudioSiloPortraitVariantsDto(flat: ${_this.flat}, painted: ${_this.painted}, engraved: ${_this.engraved})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPortraitVariantsDtoCopyWith<$Res>  {
  factory $AudioSiloPortraitVariantsDtoCopyWith(AudioSiloPortraitVariantsDto value, $Res Function(AudioSiloPortraitVariantsDto) _then) = _$AudioSiloPortraitVariantsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? flat,@JsonKey(fromJson: jsonNonEmptyString) String? painted,@JsonKey(fromJson: jsonNonEmptyString) String? engraved
});




}
/// @nodoc
class _$AudioSiloPortraitVariantsDtoCopyWithImpl<$Res>
    implements $AudioSiloPortraitVariantsDtoCopyWith<$Res> {
  _$AudioSiloPortraitVariantsDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPortraitVariantsDto _self;
  final $Res Function(AudioSiloPortraitVariantsDto) _then;

/// Create a copy of AudioSiloPortraitVariantsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flat = freezed,Object? painted = freezed,Object? engraved = freezed,}) {
  return _then(AudioSiloPortraitVariantsDto(
flat: freezed == flat ? _self.flat : flat // ignore: cast_nullable_to_non_nullable
as String?,painted: freezed == painted ? _self.painted : painted // ignore: cast_nullable_to_non_nullable
as String?,engraved: freezed == engraved ? _self.engraved : engraved // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloPortraitVariantsDto].
extension AudioSiloPortraitVariantsDtoPatterns on AudioSiloPortraitVariantsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPortraitVariantsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPortraitVariantsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPortraitVariantsDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPortraitVariantsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPortraitVariantsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPortraitVariantsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? flat, @JsonKey(fromJson: jsonNonEmptyString)  String? painted, @JsonKey(fromJson: jsonNonEmptyString)  String? engraved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPortraitVariantsDto() when $default != null:
return $default(_that.flat,_that.painted,_that.engraved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? flat, @JsonKey(fromJson: jsonNonEmptyString)  String? painted, @JsonKey(fromJson: jsonNonEmptyString)  String? engraved)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPortraitVariantsDto():
return $default(_that.flat,_that.painted,_that.engraved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? flat, @JsonKey(fromJson: jsonNonEmptyString)  String? painted, @JsonKey(fromJson: jsonNonEmptyString)  String? engraved)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPortraitVariantsDto() when $default != null:
return $default(_that.flat,_that.painted,_that.engraved);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPortraitVariantsDto implements AudioSiloPortraitVariantsDto {
  const _AudioSiloPortraitVariantsDto({@JsonKey(fromJson: jsonNonEmptyString) this.flat, @JsonKey(fromJson: jsonNonEmptyString) this.painted, @JsonKey(fromJson: jsonNonEmptyString) this.engraved});
  factory _AudioSiloPortraitVariantsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPortraitVariantsDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? flat;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? painted;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? engraved;

/// Create a copy of AudioSiloPortraitVariantsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPortraitVariantsDtoCopyWith<_AudioSiloPortraitVariantsDto> get copyWith => __$AudioSiloPortraitVariantsDtoCopyWithImpl<_AudioSiloPortraitVariantsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPortraitVariantsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPortraitVariantsDto&&(identical(other.flat, flat) || other.flat == flat)&&(identical(other.painted, painted) || other.painted == painted)&&(identical(other.engraved, engraved) || other.engraved == engraved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,flat,painted,engraved);
}

@override
String toString() {
    return 'AudioSiloPortraitVariantsDto(flat: $flat, painted: $painted, engraved: $engraved)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPortraitVariantsDtoCopyWith<$Res> implements $AudioSiloPortraitVariantsDtoCopyWith<$Res> {
  factory _$AudioSiloPortraitVariantsDtoCopyWith(_AudioSiloPortraitVariantsDto value, $Res Function(_AudioSiloPortraitVariantsDto) _then) = __$AudioSiloPortraitVariantsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? flat,@JsonKey(fromJson: jsonNonEmptyString) String? painted,@JsonKey(fromJson: jsonNonEmptyString) String? engraved
});




}
/// @nodoc
class __$AudioSiloPortraitVariantsDtoCopyWithImpl<$Res>
    implements _$AudioSiloPortraitVariantsDtoCopyWith<$Res> {
  __$AudioSiloPortraitVariantsDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPortraitVariantsDto _self;
  final $Res Function(_AudioSiloPortraitVariantsDto) _then;

/// Create a copy of AudioSiloPortraitVariantsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flat = freezed,Object? painted = freezed,Object? engraved = freezed,}) {
  return _then(_AudioSiloPortraitVariantsDto(
flat: freezed == flat ? _self.flat : flat // ignore: cast_nullable_to_non_nullable
as String?,painted: freezed == painted ? _self.painted : painted // ignore: cast_nullable_to_non_nullable
as String?,engraved: freezed == engraved ? _self.engraved : engraved // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloPersonPortraitDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get role;@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? get personId; AudioSiloPortraitVariantsDto? get portraits;
/// Create a copy of AudioSiloPersonPortraitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPersonPortraitDtoCopyWith<AudioSiloPersonPortraitDto> get copyWith => _$AudioSiloPersonPortraitDtoCopyWithImpl<AudioSiloPersonPortraitDto>(this as AudioSiloPersonPortraitDto, _$identity);

  /// Serializes this AudioSiloPersonPortraitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPersonPortraitDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPersonPortraitDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.personId, _this.personId) || other.personId == _this.personId)&&(identical(other.portraits, _this.portraits) || other.portraits == _this.portraits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPersonPortraitDto;
  return Object.hash(runtimeType,_this.name,_this.role,_this.personId,_this.portraits);
}

@override
String toString() {
  final _this = this as AudioSiloPersonPortraitDto;
  return 'AudioSiloPersonPortraitDto(name: ${_this.name}, role: ${_this.role}, personId: ${_this.personId}, portraits: ${_this.portraits})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPersonPortraitDtoCopyWith<$Res>  {
  factory $AudioSiloPersonPortraitDtoCopyWith(AudioSiloPersonPortraitDto value, $Res Function(AudioSiloPersonPortraitDto) _then) = _$AudioSiloPersonPortraitDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? role,@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? personId, AudioSiloPortraitVariantsDto? portraits
});


$AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits;

}
/// @nodoc
class _$AudioSiloPersonPortraitDtoCopyWithImpl<$Res>
    implements $AudioSiloPersonPortraitDtoCopyWith<$Res> {
  _$AudioSiloPersonPortraitDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPersonPortraitDto _self;
  final $Res Function(AudioSiloPersonPortraitDto) _then;

/// Create a copy of AudioSiloPersonPortraitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? role = freezed,Object? personId = freezed,Object? portraits = freezed,}) {
  return _then(AudioSiloPersonPortraitDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,personId: freezed == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String?,portraits: freezed == portraits ? _self.portraits : portraits // ignore: cast_nullable_to_non_nullable
as AudioSiloPortraitVariantsDto?,
  ));
}
/// Create a copy of AudioSiloPersonPortraitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits {
    if (_self.portraits == null) {
    return null;
  }

  return $AudioSiloPortraitVariantsDtoCopyWith<$Res>(_self.portraits!, (value) {
    return _then(_self.copyWith(portraits: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloPersonPortraitDto].
extension AudioSiloPersonPortraitDtoPatterns on AudioSiloPersonPortraitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPersonPortraitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPersonPortraitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPersonPortraitDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPersonPortraitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPersonPortraitDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPersonPortraitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? role, @JsonKey(name: 'person_id', fromJson: jsonNonEmptyString)  String? personId,  AudioSiloPortraitVariantsDto? portraits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPersonPortraitDto() when $default != null:
return $default(_that.name,_that.role,_that.personId,_that.portraits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? role, @JsonKey(name: 'person_id', fromJson: jsonNonEmptyString)  String? personId,  AudioSiloPortraitVariantsDto? portraits)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPersonPortraitDto():
return $default(_that.name,_that.role,_that.personId,_that.portraits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? role, @JsonKey(name: 'person_id', fromJson: jsonNonEmptyString)  String? personId,  AudioSiloPortraitVariantsDto? portraits)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPersonPortraitDto() when $default != null:
return $default(_that.name,_that.role,_that.personId,_that.portraits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPersonPortraitDto implements AudioSiloPersonPortraitDto {
  const _AudioSiloPersonPortraitDto({@JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.role, @JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) this.personId, this.portraits});
  factory _AudioSiloPersonPortraitDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPersonPortraitDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? role;
@override@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) final  String? personId;
@override final  AudioSiloPortraitVariantsDto? portraits;

/// Create a copy of AudioSiloPersonPortraitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPersonPortraitDtoCopyWith<_AudioSiloPersonPortraitDto> get copyWith => __$AudioSiloPersonPortraitDtoCopyWithImpl<_AudioSiloPersonPortraitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPersonPortraitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPersonPortraitDto&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.personId, personId) || other.personId == personId)&&(identical(other.portraits, portraits) || other.portraits == portraits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,role,personId,portraits);
}

@override
String toString() {
    return 'AudioSiloPersonPortraitDto(name: $name, role: $role, personId: $personId, portraits: $portraits)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPersonPortraitDtoCopyWith<$Res> implements $AudioSiloPersonPortraitDtoCopyWith<$Res> {
  factory _$AudioSiloPersonPortraitDtoCopyWith(_AudioSiloPersonPortraitDto value, $Res Function(_AudioSiloPersonPortraitDto) _then) = __$AudioSiloPersonPortraitDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? role,@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? personId, AudioSiloPortraitVariantsDto? portraits
});


@override $AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits;

}
/// @nodoc
class __$AudioSiloPersonPortraitDtoCopyWithImpl<$Res>
    implements _$AudioSiloPersonPortraitDtoCopyWith<$Res> {
  __$AudioSiloPersonPortraitDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPersonPortraitDto _self;
  final $Res Function(_AudioSiloPersonPortraitDto) _then;

/// Create a copy of AudioSiloPersonPortraitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? role = freezed,Object? personId = freezed,Object? portraits = freezed,}) {
  return _then(_AudioSiloPersonPortraitDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,personId: freezed == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String?,portraits: freezed == portraits ? _self.portraits : portraits // ignore: cast_nullable_to_non_nullable
as AudioSiloPortraitVariantsDto?,
  ));
}

/// Create a copy of AudioSiloPersonPortraitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits {
    if (_self.portraits == null) {
    return null;
  }

  return $AudioSiloPortraitVariantsDtoCopyWith<$Res>(_self.portraits!, (value) {
    return _then(_self.copyWith(portraits: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloPeoplePortraitsResponseDto {

 List<AudioSiloPersonPortraitDto> get people;
/// Create a copy of AudioSiloPeoplePortraitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPeoplePortraitsResponseDtoCopyWith<AudioSiloPeoplePortraitsResponseDto> get copyWith => _$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl<AudioSiloPeoplePortraitsResponseDto>(this as AudioSiloPeoplePortraitsResponseDto, _$identity);

  /// Serializes this AudioSiloPeoplePortraitsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPeoplePortraitsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPeoplePortraitsResponseDto&&const DeepCollectionEquality().equals(other.people, _this.people));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPeoplePortraitsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.people));
}

@override
String toString() {
  final _this = this as AudioSiloPeoplePortraitsResponseDto;
  return 'AudioSiloPeoplePortraitsResponseDto(people: ${_this.people})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPeoplePortraitsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloPeoplePortraitsResponseDtoCopyWith(AudioSiloPeoplePortraitsResponseDto value, $Res Function(AudioSiloPeoplePortraitsResponseDto) _then) = _$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloPersonPortraitDto> people
});




}
/// @nodoc
class _$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloPeoplePortraitsResponseDtoCopyWith<$Res> {
  _$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPeoplePortraitsResponseDto _self;
  final $Res Function(AudioSiloPeoplePortraitsResponseDto) _then;

/// Create a copy of AudioSiloPeoplePortraitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? people = null,}) {
  return _then(AudioSiloPeoplePortraitsResponseDto(
people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as List<AudioSiloPersonPortraitDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloPeoplePortraitsResponseDto].
extension AudioSiloPeoplePortraitsResponseDtoPatterns on AudioSiloPeoplePortraitsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPeoplePortraitsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPeoplePortraitsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPeoplePortraitsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPeoplePortraitsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPeoplePortraitsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPeoplePortraitsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloPersonPortraitDto> people)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPeoplePortraitsResponseDto() when $default != null:
return $default(_that.people);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloPersonPortraitDto> people)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPeoplePortraitsResponseDto():
return $default(_that.people);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloPersonPortraitDto> people)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPeoplePortraitsResponseDto() when $default != null:
return $default(_that.people);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPeoplePortraitsResponseDto implements AudioSiloPeoplePortraitsResponseDto {
  const _AudioSiloPeoplePortraitsResponseDto({ List<AudioSiloPersonPortraitDto> people = const <AudioSiloPersonPortraitDto>[]}): _people = people;
  factory _AudioSiloPeoplePortraitsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPeoplePortraitsResponseDtoFromJson(json);

 final  List<AudioSiloPersonPortraitDto> _people;
@override@JsonKey() List<AudioSiloPersonPortraitDto> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}


/// Create a copy of AudioSiloPeoplePortraitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPeoplePortraitsResponseDtoCopyWith<_AudioSiloPeoplePortraitsResponseDto> get copyWith => __$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl<_AudioSiloPeoplePortraitsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPeoplePortraitsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPeoplePortraitsResponseDto&&const DeepCollectionEquality().equals(other.people, _people));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_people));
}

@override
String toString() {
    return 'AudioSiloPeoplePortraitsResponseDto(people: $people)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPeoplePortraitsResponseDtoCopyWith<$Res> implements $AudioSiloPeoplePortraitsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloPeoplePortraitsResponseDtoCopyWith(_AudioSiloPeoplePortraitsResponseDto value, $Res Function(_AudioSiloPeoplePortraitsResponseDto) _then) = __$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloPersonPortraitDto> people
});




}
/// @nodoc
class __$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloPeoplePortraitsResponseDtoCopyWith<$Res> {
  __$AudioSiloPeoplePortraitsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPeoplePortraitsResponseDto _self;
  final $Res Function(_AudioSiloPeoplePortraitsResponseDto) _then;

/// Create a copy of AudioSiloPeoplePortraitsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? people = null,}) {
  return _then(_AudioSiloPeoplePortraitsResponseDto(
people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<AudioSiloPersonPortraitDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloPersonProfileDto {

@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? get personId;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get role;@JsonKey(fromJson: jsonNonEmptyString) String? get description; AudioSiloPortraitVariantsDto? get portraits;
/// Create a copy of AudioSiloPersonProfileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPersonProfileDtoCopyWith<AudioSiloPersonProfileDto> get copyWith => _$AudioSiloPersonProfileDtoCopyWithImpl<AudioSiloPersonProfileDto>(this as AudioSiloPersonProfileDto, _$identity);

  /// Serializes this AudioSiloPersonProfileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPersonProfileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPersonProfileDto&&(identical(other.personId, _this.personId) || other.personId == _this.personId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.portraits, _this.portraits) || other.portraits == _this.portraits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPersonProfileDto;
  return Object.hash(runtimeType,_this.personId,_this.name,_this.role,_this.description,_this.portraits);
}

@override
String toString() {
  final _this = this as AudioSiloPersonProfileDto;
  return 'AudioSiloPersonProfileDto(personId: ${_this.personId}, name: ${_this.name}, role: ${_this.role}, description: ${_this.description}, portraits: ${_this.portraits})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPersonProfileDtoCopyWith<$Res>  {
  factory $AudioSiloPersonProfileDtoCopyWith(AudioSiloPersonProfileDto value, $Res Function(AudioSiloPersonProfileDto) _then) = _$AudioSiloPersonProfileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? personId,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? role,@JsonKey(fromJson: jsonNonEmptyString) String? description, AudioSiloPortraitVariantsDto? portraits
});


$AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits;

}
/// @nodoc
class _$AudioSiloPersonProfileDtoCopyWithImpl<$Res>
    implements $AudioSiloPersonProfileDtoCopyWith<$Res> {
  _$AudioSiloPersonProfileDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPersonProfileDto _self;
  final $Res Function(AudioSiloPersonProfileDto) _then;

/// Create a copy of AudioSiloPersonProfileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personId = freezed,Object? name = freezed,Object? role = freezed,Object? description = freezed,Object? portraits = freezed,}) {
  return _then(AudioSiloPersonProfileDto(
personId: freezed == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,portraits: freezed == portraits ? _self.portraits : portraits // ignore: cast_nullable_to_non_nullable
as AudioSiloPortraitVariantsDto?,
  ));
}
/// Create a copy of AudioSiloPersonProfileDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits {
    if (_self.portraits == null) {
    return null;
  }

  return $AudioSiloPortraitVariantsDtoCopyWith<$Res>(_self.portraits!, (value) {
    return _then(_self.copyWith(portraits: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloPersonProfileDto].
extension AudioSiloPersonProfileDtoPatterns on AudioSiloPersonProfileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPersonProfileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPersonProfileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPersonProfileDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPersonProfileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPersonProfileDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPersonProfileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString)  String? personId, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? role, @JsonKey(fromJson: jsonNonEmptyString)  String? description,  AudioSiloPortraitVariantsDto? portraits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPersonProfileDto() when $default != null:
return $default(_that.personId,_that.name,_that.role,_that.description,_that.portraits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString)  String? personId, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? role, @JsonKey(fromJson: jsonNonEmptyString)  String? description,  AudioSiloPortraitVariantsDto? portraits)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPersonProfileDto():
return $default(_that.personId,_that.name,_that.role,_that.description,_that.portraits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString)  String? personId, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? role, @JsonKey(fromJson: jsonNonEmptyString)  String? description,  AudioSiloPortraitVariantsDto? portraits)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPersonProfileDto() when $default != null:
return $default(_that.personId,_that.name,_that.role,_that.description,_that.portraits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPersonProfileDto implements AudioSiloPersonProfileDto {
  const _AudioSiloPersonProfileDto({@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) this.personId, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.role, @JsonKey(fromJson: jsonNonEmptyString) this.description, this.portraits});
  factory _AudioSiloPersonProfileDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPersonProfileDtoFromJson(json);

@override@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) final  String? personId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? role;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;
@override final  AudioSiloPortraitVariantsDto? portraits;

/// Create a copy of AudioSiloPersonProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPersonProfileDtoCopyWith<_AudioSiloPersonProfileDto> get copyWith => __$AudioSiloPersonProfileDtoCopyWithImpl<_AudioSiloPersonProfileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPersonProfileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPersonProfileDto&&(identical(other.personId, personId) || other.personId == personId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.description, description) || other.description == description)&&(identical(other.portraits, portraits) || other.portraits == portraits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,personId,name,role,description,portraits);
}

@override
String toString() {
    return 'AudioSiloPersonProfileDto(personId: $personId, name: $name, role: $role, description: $description, portraits: $portraits)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPersonProfileDtoCopyWith<$Res> implements $AudioSiloPersonProfileDtoCopyWith<$Res> {
  factory _$AudioSiloPersonProfileDtoCopyWith(_AudioSiloPersonProfileDto value, $Res Function(_AudioSiloPersonProfileDto) _then) = __$AudioSiloPersonProfileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? personId,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? role,@JsonKey(fromJson: jsonNonEmptyString) String? description, AudioSiloPortraitVariantsDto? portraits
});


@override $AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits;

}
/// @nodoc
class __$AudioSiloPersonProfileDtoCopyWithImpl<$Res>
    implements _$AudioSiloPersonProfileDtoCopyWith<$Res> {
  __$AudioSiloPersonProfileDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPersonProfileDto _self;
  final $Res Function(_AudioSiloPersonProfileDto) _then;

/// Create a copy of AudioSiloPersonProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personId = freezed,Object? name = freezed,Object? role = freezed,Object? description = freezed,Object? portraits = freezed,}) {
  return _then(_AudioSiloPersonProfileDto(
personId: freezed == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,portraits: freezed == portraits ? _self.portraits : portraits // ignore: cast_nullable_to_non_nullable
as AudioSiloPortraitVariantsDto?,
  ));
}

/// Create a copy of AudioSiloPersonProfileDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPortraitVariantsDtoCopyWith<$Res>? get portraits {
    if (_self.portraits == null) {
    return null;
  }

  return $AudioSiloPortraitVariantsDtoCopyWith<$Res>(_self.portraits!, (value) {
    return _then(_self.copyWith(portraits: value));
  });
}
}

// dart format on
