// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_engagement_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloReadingDto {

@JsonKey(name: 'reading_progress') AudioSiloReadingProgressDto? get readingProgress;
/// Create a copy of AudioSiloReadingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloReadingDtoCopyWith<AudioSiloReadingDto> get copyWith => _$AudioSiloReadingDtoCopyWithImpl<AudioSiloReadingDto>(this as AudioSiloReadingDto, _$identity);

  /// Serializes this AudioSiloReadingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloReadingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloReadingDto&&(identical(other.readingProgress, _this.readingProgress) || other.readingProgress == _this.readingProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloReadingDto;
  return Object.hash(runtimeType,_this.readingProgress);
}

@override
String toString() {
  final _this = this as AudioSiloReadingDto;
  return 'AudioSiloReadingDto(readingProgress: ${_this.readingProgress})';
}


}

/// @nodoc
abstract mixin class $AudioSiloReadingDtoCopyWith<$Res>  {
  factory $AudioSiloReadingDtoCopyWith(AudioSiloReadingDto value, $Res Function(AudioSiloReadingDto) _then) = _$AudioSiloReadingDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reading_progress') AudioSiloReadingProgressDto? readingProgress
});


$AudioSiloReadingProgressDtoCopyWith<$Res>? get readingProgress;

}
/// @nodoc
class _$AudioSiloReadingDtoCopyWithImpl<$Res>
    implements $AudioSiloReadingDtoCopyWith<$Res> {
  _$AudioSiloReadingDtoCopyWithImpl(this._self, this._then);

  final AudioSiloReadingDto _self;
  final $Res Function(AudioSiloReadingDto) _then;

/// Create a copy of AudioSiloReadingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? readingProgress = freezed,}) {
  return _then(AudioSiloReadingDto(
readingProgress: freezed == readingProgress ? _self.readingProgress : readingProgress // ignore: cast_nullable_to_non_nullable
as AudioSiloReadingProgressDto?,
  ));
}
/// Create a copy of AudioSiloReadingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloReadingProgressDtoCopyWith<$Res>? get readingProgress {
    if (_self.readingProgress == null) {
    return null;
  }

  return $AudioSiloReadingProgressDtoCopyWith<$Res>(_self.readingProgress!, (value) {
    return _then(_self.copyWith(readingProgress: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloReadingDto].
extension AudioSiloReadingDtoPatterns on AudioSiloReadingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloReadingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloReadingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloReadingDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloReadingDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reading_progress')  AudioSiloReadingProgressDto? readingProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloReadingDto() when $default != null:
return $default(_that.readingProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reading_progress')  AudioSiloReadingProgressDto? readingProgress)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadingDto():
return $default(_that.readingProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reading_progress')  AudioSiloReadingProgressDto? readingProgress)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadingDto() when $default != null:
return $default(_that.readingProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloReadingDto implements AudioSiloReadingDto {
  const _AudioSiloReadingDto({@JsonKey(name: 'reading_progress') this.readingProgress});
  factory _AudioSiloReadingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadingDtoFromJson(json);

@override@JsonKey(name: 'reading_progress') final  AudioSiloReadingProgressDto? readingProgress;

/// Create a copy of AudioSiloReadingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloReadingDtoCopyWith<_AudioSiloReadingDto> get copyWith => __$AudioSiloReadingDtoCopyWithImpl<_AudioSiloReadingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloReadingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloReadingDto&&(identical(other.readingProgress, readingProgress) || other.readingProgress == readingProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,readingProgress);
}

@override
String toString() {
    return 'AudioSiloReadingDto(readingProgress: $readingProgress)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloReadingDtoCopyWith<$Res> implements $AudioSiloReadingDtoCopyWith<$Res> {
  factory _$AudioSiloReadingDtoCopyWith(_AudioSiloReadingDto value, $Res Function(_AudioSiloReadingDto) _then) = __$AudioSiloReadingDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reading_progress') AudioSiloReadingProgressDto? readingProgress
});


@override $AudioSiloReadingProgressDtoCopyWith<$Res>? get readingProgress;

}
/// @nodoc
class __$AudioSiloReadingDtoCopyWithImpl<$Res>
    implements _$AudioSiloReadingDtoCopyWith<$Res> {
  __$AudioSiloReadingDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloReadingDto _self;
  final $Res Function(_AudioSiloReadingDto) _then;

/// Create a copy of AudioSiloReadingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? readingProgress = freezed,}) {
  return _then(_AudioSiloReadingDto(
readingProgress: freezed == readingProgress ? _self.readingProgress : readingProgress // ignore: cast_nullable_to_non_nullable
as AudioSiloReadingProgressDto?,
  ));
}

/// Create a copy of AudioSiloReadingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloReadingProgressDtoCopyWith<$Res>? get readingProgress {
    if (_self.readingProgress == null) {
    return null;
  }

  return $AudioSiloReadingProgressDtoCopyWith<$Res>(_self.readingProgress!, (value) {
    return _then(_self.copyWith(readingProgress: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloReadingProgressDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get cfi;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get progression;@JsonKey(fromJson: jsonIntFromDynamic) int? get version;@JsonKey(name: 'device_id', fromJson: jsonNonEmptyString) String? get deviceId;@JsonKey(name: 'device_name', fromJson: jsonNonEmptyString) String? get deviceName;@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? get updatedAt;@JsonKey(fromJson: jsonNonEmptyString) String? get source;
/// Create a copy of AudioSiloReadingProgressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloReadingProgressDtoCopyWith<AudioSiloReadingProgressDto> get copyWith => _$AudioSiloReadingProgressDtoCopyWithImpl<AudioSiloReadingProgressDto>(this as AudioSiloReadingProgressDto, _$identity);

  /// Serializes this AudioSiloReadingProgressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloReadingProgressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloReadingProgressDto&&(identical(other.cfi, _this.cfi) || other.cfi == _this.cfi)&&(identical(other.progression, _this.progression) || other.progression == _this.progression)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.deviceName, _this.deviceName) || other.deviceName == _this.deviceName)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloReadingProgressDto;
  return Object.hash(runtimeType,_this.cfi,_this.progression,_this.version,_this.deviceId,_this.deviceName,_this.updatedAt,_this.source);
}

@override
String toString() {
  final _this = this as AudioSiloReadingProgressDto;
  return 'AudioSiloReadingProgressDto(cfi: ${_this.cfi}, progression: ${_this.progression}, version: ${_this.version}, deviceId: ${_this.deviceId}, deviceName: ${_this.deviceName}, updatedAt: ${_this.updatedAt}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $AudioSiloReadingProgressDtoCopyWith<$Res>  {
  factory $AudioSiloReadingProgressDtoCopyWith(AudioSiloReadingProgressDto value, $Res Function(AudioSiloReadingProgressDto) _then) = _$AudioSiloReadingProgressDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? cfi,@JsonKey(fromJson: jsonDoubleFromDynamic) double? progression,@JsonKey(fromJson: jsonIntFromDynamic) int? version,@JsonKey(name: 'device_id', fromJson: jsonNonEmptyString) String? deviceId,@JsonKey(name: 'device_name', fromJson: jsonNonEmptyString) String? deviceName,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,@JsonKey(fromJson: jsonNonEmptyString) String? source
});




}
/// @nodoc
class _$AudioSiloReadingProgressDtoCopyWithImpl<$Res>
    implements $AudioSiloReadingProgressDtoCopyWith<$Res> {
  _$AudioSiloReadingProgressDtoCopyWithImpl(this._self, this._then);

  final AudioSiloReadingProgressDto _self;
  final $Res Function(AudioSiloReadingProgressDto) _then;

/// Create a copy of AudioSiloReadingProgressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cfi = freezed,Object? progression = freezed,Object? version = freezed,Object? deviceId = freezed,Object? deviceName = freezed,Object? updatedAt = freezed,Object? source = freezed,}) {
  return _then(AudioSiloReadingProgressDto(
cfi: freezed == cfi ? _self.cfi : cfi // ignore: cast_nullable_to_non_nullable
as String?,progression: freezed == progression ? _self.progression : progression // ignore: cast_nullable_to_non_nullable
as double?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloReadingProgressDto].
extension AudioSiloReadingProgressDtoPatterns on AudioSiloReadingProgressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloReadingProgressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloReadingProgressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloReadingProgressDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadingProgressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloReadingProgressDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadingProgressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? cfi, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? progression, @JsonKey(fromJson: jsonIntFromDynamic)  int? version, @JsonKey(name: 'device_id', fromJson: jsonNonEmptyString)  String? deviceId, @JsonKey(name: 'device_name', fromJson: jsonNonEmptyString)  String? deviceName, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(fromJson: jsonNonEmptyString)  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloReadingProgressDto() when $default != null:
return $default(_that.cfi,_that.progression,_that.version,_that.deviceId,_that.deviceName,_that.updatedAt,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? cfi, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? progression, @JsonKey(fromJson: jsonIntFromDynamic)  int? version, @JsonKey(name: 'device_id', fromJson: jsonNonEmptyString)  String? deviceId, @JsonKey(name: 'device_name', fromJson: jsonNonEmptyString)  String? deviceName, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(fromJson: jsonNonEmptyString)  String? source)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadingProgressDto():
return $default(_that.cfi,_that.progression,_that.version,_that.deviceId,_that.deviceName,_that.updatedAt,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? cfi, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? progression, @JsonKey(fromJson: jsonIntFromDynamic)  int? version, @JsonKey(name: 'device_id', fromJson: jsonNonEmptyString)  String? deviceId, @JsonKey(name: 'device_name', fromJson: jsonNonEmptyString)  String? deviceName, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(fromJson: jsonNonEmptyString)  String? source)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadingProgressDto() when $default != null:
return $default(_that.cfi,_that.progression,_that.version,_that.deviceId,_that.deviceName,_that.updatedAt,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloReadingProgressDto implements AudioSiloReadingProgressDto {
  const _AudioSiloReadingProgressDto({@JsonKey(fromJson: jsonStringFromDynamic) this.cfi, @JsonKey(fromJson: jsonDoubleFromDynamic) this.progression, @JsonKey(fromJson: jsonIntFromDynamic) this.version, @JsonKey(name: 'device_id', fromJson: jsonNonEmptyString) this.deviceId, @JsonKey(name: 'device_name', fromJson: jsonNonEmptyString) this.deviceName, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) this.updatedAt, @JsonKey(fromJson: jsonNonEmptyString) this.source});
  factory _AudioSiloReadingProgressDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadingProgressDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? cfi;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? progression;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? version;
@override@JsonKey(name: 'device_id', fromJson: jsonNonEmptyString) final  String? deviceId;
@override@JsonKey(name: 'device_name', fromJson: jsonNonEmptyString) final  String? deviceName;
@override@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) final  String? updatedAt;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? source;

/// Create a copy of AudioSiloReadingProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloReadingProgressDtoCopyWith<_AudioSiloReadingProgressDto> get copyWith => __$AudioSiloReadingProgressDtoCopyWithImpl<_AudioSiloReadingProgressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloReadingProgressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloReadingProgressDto&&(identical(other.cfi, cfi) || other.cfi == cfi)&&(identical(other.progression, progression) || other.progression == progression)&&(identical(other.version, version) || other.version == version)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cfi,progression,version,deviceId,deviceName,updatedAt,source);
}

@override
String toString() {
    return 'AudioSiloReadingProgressDto(cfi: $cfi, progression: $progression, version: $version, deviceId: $deviceId, deviceName: $deviceName, updatedAt: $updatedAt, source: $source)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloReadingProgressDtoCopyWith<$Res> implements $AudioSiloReadingProgressDtoCopyWith<$Res> {
  factory _$AudioSiloReadingProgressDtoCopyWith(_AudioSiloReadingProgressDto value, $Res Function(_AudioSiloReadingProgressDto) _then) = __$AudioSiloReadingProgressDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? cfi,@JsonKey(fromJson: jsonDoubleFromDynamic) double? progression,@JsonKey(fromJson: jsonIntFromDynamic) int? version,@JsonKey(name: 'device_id', fromJson: jsonNonEmptyString) String? deviceId,@JsonKey(name: 'device_name', fromJson: jsonNonEmptyString) String? deviceName,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,@JsonKey(fromJson: jsonNonEmptyString) String? source
});




}
/// @nodoc
class __$AudioSiloReadingProgressDtoCopyWithImpl<$Res>
    implements _$AudioSiloReadingProgressDtoCopyWith<$Res> {
  __$AudioSiloReadingProgressDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloReadingProgressDto _self;
  final $Res Function(_AudioSiloReadingProgressDto) _then;

/// Create a copy of AudioSiloReadingProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cfi = freezed,Object? progression = freezed,Object? version = freezed,Object? deviceId = freezed,Object? deviceName = freezed,Object? updatedAt = freezed,Object? source = freezed,}) {
  return _then(_AudioSiloReadingProgressDto(
cfi: freezed == cfi ? _self.cfi : cfi // ignore: cast_nullable_to_non_nullable
as String?,progression: freezed == progression ? _self.progression : progression // ignore: cast_nullable_to_non_nullable
as double?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloRatingResponseDto {

 AudioSiloRatingDto? get rating;
/// Create a copy of AudioSiloRatingResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRatingResponseDtoCopyWith<AudioSiloRatingResponseDto> get copyWith => _$AudioSiloRatingResponseDtoCopyWithImpl<AudioSiloRatingResponseDto>(this as AudioSiloRatingResponseDto, _$identity);

  /// Serializes this AudioSiloRatingResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRatingResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRatingResponseDto&&(identical(other.rating, _this.rating) || other.rating == _this.rating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRatingResponseDto;
  return Object.hash(runtimeType,_this.rating);
}

@override
String toString() {
  final _this = this as AudioSiloRatingResponseDto;
  return 'AudioSiloRatingResponseDto(rating: ${_this.rating})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRatingResponseDtoCopyWith<$Res>  {
  factory $AudioSiloRatingResponseDtoCopyWith(AudioSiloRatingResponseDto value, $Res Function(AudioSiloRatingResponseDto) _then) = _$AudioSiloRatingResponseDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloRatingDto? rating
});


$AudioSiloRatingDtoCopyWith<$Res>? get rating;

}
/// @nodoc
class _$AudioSiloRatingResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloRatingResponseDtoCopyWith<$Res> {
  _$AudioSiloRatingResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRatingResponseDto _self;
  final $Res Function(AudioSiloRatingResponseDto) _then;

/// Create a copy of AudioSiloRatingResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rating = freezed,}) {
  return _then(AudioSiloRatingResponseDto(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as AudioSiloRatingDto?,
  ));
}
/// Create a copy of AudioSiloRatingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloRatingDtoCopyWith<$Res>? get rating {
    if (_self.rating == null) {
    return null;
  }

  return $AudioSiloRatingDtoCopyWith<$Res>(_self.rating!, (value) {
    return _then(_self.copyWith(rating: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloRatingResponseDto].
extension AudioSiloRatingResponseDtoPatterns on AudioSiloRatingResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRatingResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRatingResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRatingResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRatingResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRatingResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRatingResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloRatingDto? rating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRatingResponseDto() when $default != null:
return $default(_that.rating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloRatingDto? rating)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRatingResponseDto():
return $default(_that.rating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloRatingDto? rating)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRatingResponseDto() when $default != null:
return $default(_that.rating);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRatingResponseDto implements AudioSiloRatingResponseDto {
  const _AudioSiloRatingResponseDto({this.rating});
  factory _AudioSiloRatingResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRatingResponseDtoFromJson(json);

@override final  AudioSiloRatingDto? rating;

/// Create a copy of AudioSiloRatingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRatingResponseDtoCopyWith<_AudioSiloRatingResponseDto> get copyWith => __$AudioSiloRatingResponseDtoCopyWithImpl<_AudioSiloRatingResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRatingResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRatingResponseDto&&(identical(other.rating, rating) || other.rating == rating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rating);
}

@override
String toString() {
    return 'AudioSiloRatingResponseDto(rating: $rating)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRatingResponseDtoCopyWith<$Res> implements $AudioSiloRatingResponseDtoCopyWith<$Res> {
  factory _$AudioSiloRatingResponseDtoCopyWith(_AudioSiloRatingResponseDto value, $Res Function(_AudioSiloRatingResponseDto) _then) = __$AudioSiloRatingResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloRatingDto? rating
});


@override $AudioSiloRatingDtoCopyWith<$Res>? get rating;

}
/// @nodoc
class __$AudioSiloRatingResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloRatingResponseDtoCopyWith<$Res> {
  __$AudioSiloRatingResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRatingResponseDto _self;
  final $Res Function(_AudioSiloRatingResponseDto) _then;

/// Create a copy of AudioSiloRatingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rating = freezed,}) {
  return _then(_AudioSiloRatingResponseDto(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as AudioSiloRatingDto?,
  ));
}

/// Create a copy of AudioSiloRatingResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloRatingDtoCopyWith<$Res>? get rating {
    if (_self.rating == null) {
    return null;
  }

  return $AudioSiloRatingDtoCopyWith<$Res>(_self.rating!, (value) {
    return _then(_self.copyWith(rating: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloRatingDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonIntFromDynamic) int? get rating;@JsonKey(fromJson: jsonNonEmptyString) String? get note;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? get updatedAt; AudioSiloBookDto? get book;
/// Create a copy of AudioSiloRatingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRatingDtoCopyWith<AudioSiloRatingDto> get copyWith => _$AudioSiloRatingDtoCopyWithImpl<AudioSiloRatingDto>(this as AudioSiloRatingDto, _$identity);

  /// Serializes this AudioSiloRatingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRatingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRatingDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.book, _this.book) || other.book == _this.book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRatingDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.rating,_this.note,_this.createdAt,_this.updatedAt,_this.book);
}

@override
String toString() {
  final _this = this as AudioSiloRatingDto;
  return 'AudioSiloRatingDto(libraryId: ${_this.libraryId}, path: ${_this.path}, rating: ${_this.rating}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, book: ${_this.book})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRatingDtoCopyWith<$Res>  {
  factory $AudioSiloRatingDtoCopyWith(AudioSiloRatingDto value, $Res Function(AudioSiloRatingDto) _then) = _$AudioSiloRatingDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonIntFromDynamic) int? rating,@JsonKey(fromJson: jsonNonEmptyString) String? note,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt, AudioSiloBookDto? book
});


$AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class _$AudioSiloRatingDtoCopyWithImpl<$Res>
    implements $AudioSiloRatingDtoCopyWith<$Res> {
  _$AudioSiloRatingDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRatingDto _self;
  final $Res Function(AudioSiloRatingDto) _then;

/// Create a copy of AudioSiloRatingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? rating = freezed,Object? note = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? book = freezed,}) {
  return _then(AudioSiloRatingDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}
/// Create a copy of AudioSiloRatingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<$Res>? get book {
    if (_self.book == null) {
    return null;
  }

  return $AudioSiloBookDtoCopyWith<$Res>(_self.book!, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloRatingDto].
extension AudioSiloRatingDtoPatterns on AudioSiloRatingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRatingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRatingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRatingDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRatingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRatingDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRatingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonIntFromDynamic)  int? rating, @JsonKey(fromJson: jsonNonEmptyString)  String? note, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt,  AudioSiloBookDto? book)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRatingDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.rating,_that.note,_that.createdAt,_that.updatedAt,_that.book);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonIntFromDynamic)  int? rating, @JsonKey(fromJson: jsonNonEmptyString)  String? note, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt,  AudioSiloBookDto? book)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRatingDto():
return $default(_that.libraryId,_that.path,_that.rating,_that.note,_that.createdAt,_that.updatedAt,_that.book);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonIntFromDynamic)  int? rating, @JsonKey(fromJson: jsonNonEmptyString)  String? note, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt,  AudioSiloBookDto? book)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRatingDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.rating,_that.note,_that.createdAt,_that.updatedAt,_that.book);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRatingDto implements AudioSiloRatingDto {
  const _AudioSiloRatingDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonIntFromDynamic) this.rating, @JsonKey(fromJson: jsonNonEmptyString) this.note, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) this.updatedAt, this.book});
  factory _AudioSiloRatingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRatingDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? rating;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? note;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) final  String? updatedAt;
@override final  AudioSiloBookDto? book;

/// Create a copy of AudioSiloRatingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRatingDtoCopyWith<_AudioSiloRatingDto> get copyWith => __$AudioSiloRatingDtoCopyWithImpl<_AudioSiloRatingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRatingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRatingDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.book, book) || other.book == book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,rating,note,createdAt,updatedAt,book);
}

@override
String toString() {
    return 'AudioSiloRatingDto(libraryId: $libraryId, path: $path, rating: $rating, note: $note, createdAt: $createdAt, updatedAt: $updatedAt, book: $book)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRatingDtoCopyWith<$Res> implements $AudioSiloRatingDtoCopyWith<$Res> {
  factory _$AudioSiloRatingDtoCopyWith(_AudioSiloRatingDto value, $Res Function(_AudioSiloRatingDto) _then) = __$AudioSiloRatingDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonIntFromDynamic) int? rating,@JsonKey(fromJson: jsonNonEmptyString) String? note,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt, AudioSiloBookDto? book
});


@override $AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class __$AudioSiloRatingDtoCopyWithImpl<$Res>
    implements _$AudioSiloRatingDtoCopyWith<$Res> {
  __$AudioSiloRatingDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRatingDto _self;
  final $Res Function(_AudioSiloRatingDto) _then;

/// Create a copy of AudioSiloRatingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? rating = freezed,Object? note = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? book = freezed,}) {
  return _then(_AudioSiloRatingDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}

/// Create a copy of AudioSiloRatingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<$Res>? get book {
    if (_self.book == null) {
    return null;
  }

  return $AudioSiloBookDtoCopyWith<$Res>(_self.book!, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloRatingsDto {

 List<AudioSiloRatingDto> get ratings;
/// Create a copy of AudioSiloRatingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRatingsDtoCopyWith<AudioSiloRatingsDto> get copyWith => _$AudioSiloRatingsDtoCopyWithImpl<AudioSiloRatingsDto>(this as AudioSiloRatingsDto, _$identity);

  /// Serializes this AudioSiloRatingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRatingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRatingsDto&&const DeepCollectionEquality().equals(other.ratings, _this.ratings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRatingsDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.ratings));
}

@override
String toString() {
  final _this = this as AudioSiloRatingsDto;
  return 'AudioSiloRatingsDto(ratings: ${_this.ratings})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRatingsDtoCopyWith<$Res>  {
  factory $AudioSiloRatingsDtoCopyWith(AudioSiloRatingsDto value, $Res Function(AudioSiloRatingsDto) _then) = _$AudioSiloRatingsDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloRatingDto> ratings
});




}
/// @nodoc
class _$AudioSiloRatingsDtoCopyWithImpl<$Res>
    implements $AudioSiloRatingsDtoCopyWith<$Res> {
  _$AudioSiloRatingsDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRatingsDto _self;
  final $Res Function(AudioSiloRatingsDto) _then;

/// Create a copy of AudioSiloRatingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ratings = null,}) {
  return _then(AudioSiloRatingsDto(
ratings: null == ratings ? _self.ratings : ratings // ignore: cast_nullable_to_non_nullable
as List<AudioSiloRatingDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloRatingsDto].
extension AudioSiloRatingsDtoPatterns on AudioSiloRatingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRatingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRatingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRatingsDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRatingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRatingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRatingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloRatingDto> ratings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRatingsDto() when $default != null:
return $default(_that.ratings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloRatingDto> ratings)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRatingsDto():
return $default(_that.ratings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloRatingDto> ratings)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRatingsDto() when $default != null:
return $default(_that.ratings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRatingsDto implements AudioSiloRatingsDto {
  const _AudioSiloRatingsDto({ List<AudioSiloRatingDto> ratings = const <AudioSiloRatingDto>[]}): _ratings = ratings;
  factory _AudioSiloRatingsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRatingsDtoFromJson(json);

 final  List<AudioSiloRatingDto> _ratings;
@override@JsonKey() List<AudioSiloRatingDto> get ratings {
  if (_ratings is EqualUnmodifiableListView) return _ratings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ratings);
}


/// Create a copy of AudioSiloRatingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRatingsDtoCopyWith<_AudioSiloRatingsDto> get copyWith => __$AudioSiloRatingsDtoCopyWithImpl<_AudioSiloRatingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRatingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRatingsDto&&const DeepCollectionEquality().equals(other.ratings, _ratings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_ratings));
}

@override
String toString() {
    return 'AudioSiloRatingsDto(ratings: $ratings)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRatingsDtoCopyWith<$Res> implements $AudioSiloRatingsDtoCopyWith<$Res> {
  factory _$AudioSiloRatingsDtoCopyWith(_AudioSiloRatingsDto value, $Res Function(_AudioSiloRatingsDto) _then) = __$AudioSiloRatingsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloRatingDto> ratings
});




}
/// @nodoc
class __$AudioSiloRatingsDtoCopyWithImpl<$Res>
    implements _$AudioSiloRatingsDtoCopyWith<$Res> {
  __$AudioSiloRatingsDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRatingsDto _self;
  final $Res Function(_AudioSiloRatingsDto) _then;

/// Create a copy of AudioSiloRatingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ratings = null,}) {
  return _then(_AudioSiloRatingsDto(
ratings: null == ratings ? _self._ratings : ratings // ignore: cast_nullable_to_non_nullable
as List<AudioSiloRatingDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloFavouritesDto {

 List<AudioSiloFavouriteDto> get favourites;
/// Create a copy of AudioSiloFavouritesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFavouritesDtoCopyWith<AudioSiloFavouritesDto> get copyWith => _$AudioSiloFavouritesDtoCopyWithImpl<AudioSiloFavouritesDto>(this as AudioSiloFavouritesDto, _$identity);

  /// Serializes this AudioSiloFavouritesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFavouritesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFavouritesDto&&const DeepCollectionEquality().equals(other.favourites, _this.favourites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFavouritesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.favourites));
}

@override
String toString() {
  final _this = this as AudioSiloFavouritesDto;
  return 'AudioSiloFavouritesDto(favourites: ${_this.favourites})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFavouritesDtoCopyWith<$Res>  {
  factory $AudioSiloFavouritesDtoCopyWith(AudioSiloFavouritesDto value, $Res Function(AudioSiloFavouritesDto) _then) = _$AudioSiloFavouritesDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloFavouriteDto> favourites
});




}
/// @nodoc
class _$AudioSiloFavouritesDtoCopyWithImpl<$Res>
    implements $AudioSiloFavouritesDtoCopyWith<$Res> {
  _$AudioSiloFavouritesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFavouritesDto _self;
  final $Res Function(AudioSiloFavouritesDto) _then;

/// Create a copy of AudioSiloFavouritesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favourites = null,}) {
  return _then(AudioSiloFavouritesDto(
favourites: null == favourites ? _self.favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<AudioSiloFavouriteDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloFavouritesDto].
extension AudioSiloFavouritesDtoPatterns on AudioSiloFavouritesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFavouritesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFavouritesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFavouritesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFavouritesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFavouritesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFavouritesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloFavouriteDto> favourites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFavouritesDto() when $default != null:
return $default(_that.favourites);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloFavouriteDto> favourites)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFavouritesDto():
return $default(_that.favourites);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloFavouriteDto> favourites)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFavouritesDto() when $default != null:
return $default(_that.favourites);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFavouritesDto implements AudioSiloFavouritesDto {
  const _AudioSiloFavouritesDto({ List<AudioSiloFavouriteDto> favourites = const <AudioSiloFavouriteDto>[]}): _favourites = favourites;
  factory _AudioSiloFavouritesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFavouritesDtoFromJson(json);

 final  List<AudioSiloFavouriteDto> _favourites;
@override@JsonKey() List<AudioSiloFavouriteDto> get favourites {
  if (_favourites is EqualUnmodifiableListView) return _favourites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favourites);
}


/// Create a copy of AudioSiloFavouritesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFavouritesDtoCopyWith<_AudioSiloFavouritesDto> get copyWith => __$AudioSiloFavouritesDtoCopyWithImpl<_AudioSiloFavouritesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFavouritesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFavouritesDto&&const DeepCollectionEquality().equals(other.favourites, _favourites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_favourites));
}

@override
String toString() {
    return 'AudioSiloFavouritesDto(favourites: $favourites)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFavouritesDtoCopyWith<$Res> implements $AudioSiloFavouritesDtoCopyWith<$Res> {
  factory _$AudioSiloFavouritesDtoCopyWith(_AudioSiloFavouritesDto value, $Res Function(_AudioSiloFavouritesDto) _then) = __$AudioSiloFavouritesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloFavouriteDto> favourites
});




}
/// @nodoc
class __$AudioSiloFavouritesDtoCopyWithImpl<$Res>
    implements _$AudioSiloFavouritesDtoCopyWith<$Res> {
  __$AudioSiloFavouritesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFavouritesDto _self;
  final $Res Function(_AudioSiloFavouritesDto) _then;

/// Create a copy of AudioSiloFavouritesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favourites = null,}) {
  return _then(_AudioSiloFavouritesDto(
favourites: null == favourites ? _self._favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<AudioSiloFavouriteDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloFavouriteDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic) bool? get isBook;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get author;@JsonKey(fromJson: jsonNonEmptyString) String? get series;@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? get seriesIndex;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? get coverVersion;
/// Create a copy of AudioSiloFavouriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFavouriteDtoCopyWith<AudioSiloFavouriteDto> get copyWith => _$AudioSiloFavouriteDtoCopyWithImpl<AudioSiloFavouriteDto>(this as AudioSiloFavouriteDto, _$identity);

  /// Serializes this AudioSiloFavouriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFavouriteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFavouriteDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.isBook, _this.isBook) || other.isBook == _this.isBook)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.seriesIndex, _this.seriesIndex) || other.seriesIndex == _this.seriesIndex)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.coverVersion, _this.coverVersion) || other.coverVersion == _this.coverVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFavouriteDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.isBook,_this.title,_this.author,_this.series,_this.seriesIndex,_this.duration,_this.coverVersion);
}

@override
String toString() {
  final _this = this as AudioSiloFavouriteDto;
  return 'AudioSiloFavouriteDto(libraryId: ${_this.libraryId}, path: ${_this.path}, isBook: ${_this.isBook}, title: ${_this.title}, author: ${_this.author}, series: ${_this.series}, seriesIndex: ${_this.seriesIndex}, duration: ${_this.duration}, coverVersion: ${_this.coverVersion})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFavouriteDtoCopyWith<$Res>  {
  factory $AudioSiloFavouriteDtoCopyWith(AudioSiloFavouriteDto value, $Res Function(AudioSiloFavouriteDto) _then) = _$AudioSiloFavouriteDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic) bool? isBook,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? series,@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? seriesIndex,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion
});




}
/// @nodoc
class _$AudioSiloFavouriteDtoCopyWithImpl<$Res>
    implements $AudioSiloFavouriteDtoCopyWith<$Res> {
  _$AudioSiloFavouriteDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFavouriteDto _self;
  final $Res Function(AudioSiloFavouriteDto) _then;

/// Create a copy of AudioSiloFavouriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? isBook = freezed,Object? title = freezed,Object? author = freezed,Object? series = freezed,Object? seriesIndex = freezed,Object? duration = freezed,Object? coverVersion = freezed,}) {
  return _then(AudioSiloFavouriteDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,isBook: freezed == isBook ? _self.isBook : isBook // ignore: cast_nullable_to_non_nullable
as bool?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,seriesIndex: freezed == seriesIndex ? _self.seriesIndex : seriesIndex // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloFavouriteDto].
extension AudioSiloFavouriteDtoPatterns on AudioSiloFavouriteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFavouriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFavouriteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFavouriteDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFavouriteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFavouriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFavouriteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic)  bool? isBook, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic)  String? seriesIndex, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFavouriteDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.isBook,_that.title,_that.author,_that.series,_that.seriesIndex,_that.duration,_that.coverVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic)  bool? isBook, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic)  String? seriesIndex, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFavouriteDto():
return $default(_that.libraryId,_that.path,_that.isBook,_that.title,_that.author,_that.series,_that.seriesIndex,_that.duration,_that.coverVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic)  bool? isBook, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic)  String? seriesIndex, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFavouriteDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.isBook,_that.title,_that.author,_that.series,_that.seriesIndex,_that.duration,_that.coverVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFavouriteDto implements AudioSiloFavouriteDto {
  const _AudioSiloFavouriteDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic) this.isBook, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.author, @JsonKey(fromJson: jsonNonEmptyString) this.series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) this.seriesIndex, @JsonKey(fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) this.coverVersion});
  factory _AudioSiloFavouriteDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFavouriteDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic) final  bool? isBook;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? author;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? series;
@override@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) final  String? seriesIndex;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) final  String? coverVersion;

/// Create a copy of AudioSiloFavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFavouriteDtoCopyWith<_AudioSiloFavouriteDto> get copyWith => __$AudioSiloFavouriteDtoCopyWithImpl<_AudioSiloFavouriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFavouriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFavouriteDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.isBook, isBook) || other.isBook == isBook)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.series, series) || other.series == series)&&(identical(other.seriesIndex, seriesIndex) || other.seriesIndex == seriesIndex)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.coverVersion, coverVersion) || other.coverVersion == coverVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,isBook,title,author,series,seriesIndex,duration,coverVersion);
}

@override
String toString() {
    return 'AudioSiloFavouriteDto(libraryId: $libraryId, path: $path, isBook: $isBook, title: $title, author: $author, series: $series, seriesIndex: $seriesIndex, duration: $duration, coverVersion: $coverVersion)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFavouriteDtoCopyWith<$Res> implements $AudioSiloFavouriteDtoCopyWith<$Res> {
  factory _$AudioSiloFavouriteDtoCopyWith(_AudioSiloFavouriteDto value, $Res Function(_AudioSiloFavouriteDto) _then) = __$AudioSiloFavouriteDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'is_book', fromJson: jsonBoolFromDynamic) bool? isBook,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? series,@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? seriesIndex,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion
});




}
/// @nodoc
class __$AudioSiloFavouriteDtoCopyWithImpl<$Res>
    implements _$AudioSiloFavouriteDtoCopyWith<$Res> {
  __$AudioSiloFavouriteDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFavouriteDto _self;
  final $Res Function(_AudioSiloFavouriteDto) _then;

/// Create a copy of AudioSiloFavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? isBook = freezed,Object? title = freezed,Object? author = freezed,Object? series = freezed,Object? seriesIndex = freezed,Object? duration = freezed,Object? coverVersion = freezed,}) {
  return _then(_AudioSiloFavouriteDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,isBook: freezed == isBook ? _self.isBook : isBook // ignore: cast_nullable_to_non_nullable
as bool?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,seriesIndex: freezed == seriesIndex ? _self.seriesIndex : seriesIndex // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloStaleAlignmentDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get reason;
/// Create a copy of AudioSiloStaleAlignmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloStaleAlignmentDtoCopyWith<AudioSiloStaleAlignmentDto> get copyWith => _$AudioSiloStaleAlignmentDtoCopyWithImpl<AudioSiloStaleAlignmentDto>(this as AudioSiloStaleAlignmentDto, _$identity);

  /// Serializes this AudioSiloStaleAlignmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloStaleAlignmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloStaleAlignmentDto&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloStaleAlignmentDto;
  return Object.hash(runtimeType,_this.reason);
}

@override
String toString() {
  final _this = this as AudioSiloStaleAlignmentDto;
  return 'AudioSiloStaleAlignmentDto(reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $AudioSiloStaleAlignmentDtoCopyWith<$Res>  {
  factory $AudioSiloStaleAlignmentDtoCopyWith(AudioSiloStaleAlignmentDto value, $Res Function(AudioSiloStaleAlignmentDto) _then) = _$AudioSiloStaleAlignmentDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? reason
});




}
/// @nodoc
class _$AudioSiloStaleAlignmentDtoCopyWithImpl<$Res>
    implements $AudioSiloStaleAlignmentDtoCopyWith<$Res> {
  _$AudioSiloStaleAlignmentDtoCopyWithImpl(this._self, this._then);

  final AudioSiloStaleAlignmentDto _self;
  final $Res Function(AudioSiloStaleAlignmentDto) _then;

/// Create a copy of AudioSiloStaleAlignmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = freezed,}) {
  return _then(AudioSiloStaleAlignmentDto(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloStaleAlignmentDto].
extension AudioSiloStaleAlignmentDtoPatterns on AudioSiloStaleAlignmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloStaleAlignmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloStaleAlignmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloStaleAlignmentDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloStaleAlignmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloStaleAlignmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloStaleAlignmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloStaleAlignmentDto() when $default != null:
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? reason)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloStaleAlignmentDto():
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloStaleAlignmentDto() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloStaleAlignmentDto implements AudioSiloStaleAlignmentDto {
  const _AudioSiloStaleAlignmentDto({@JsonKey(fromJson: jsonNonEmptyString) this.reason});
  factory _AudioSiloStaleAlignmentDto.fromJson(Map<String, dynamic> json) => _$AudioSiloStaleAlignmentDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? reason;

/// Create a copy of AudioSiloStaleAlignmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloStaleAlignmentDtoCopyWith<_AudioSiloStaleAlignmentDto> get copyWith => __$AudioSiloStaleAlignmentDtoCopyWithImpl<_AudioSiloStaleAlignmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloStaleAlignmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloStaleAlignmentDto&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AudioSiloStaleAlignmentDto(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloStaleAlignmentDtoCopyWith<$Res> implements $AudioSiloStaleAlignmentDtoCopyWith<$Res> {
  factory _$AudioSiloStaleAlignmentDtoCopyWith(_AudioSiloStaleAlignmentDto value, $Res Function(_AudioSiloStaleAlignmentDto) _then) = __$AudioSiloStaleAlignmentDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? reason
});




}
/// @nodoc
class __$AudioSiloStaleAlignmentDtoCopyWithImpl<$Res>
    implements _$AudioSiloStaleAlignmentDtoCopyWith<$Res> {
  __$AudioSiloStaleAlignmentDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloStaleAlignmentDto _self;
  final $Res Function(_AudioSiloStaleAlignmentDto) _then;

/// Create a copy of AudioSiloStaleAlignmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(_AudioSiloStaleAlignmentDto(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
