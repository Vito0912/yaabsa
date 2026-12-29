// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_upload_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerUploadSettingsDto {

 int? get maxUploadChunkSize;
/// Create a copy of StorytellerUploadSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerUploadSettingsDtoCopyWith<StorytellerUploadSettingsDto> get copyWith => _$StorytellerUploadSettingsDtoCopyWithImpl<StorytellerUploadSettingsDto>(this as StorytellerUploadSettingsDto, _$identity);

  /// Serializes this StorytellerUploadSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerUploadSettingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerUploadSettingsDto&&(identical(other.maxUploadChunkSize, _this.maxUploadChunkSize) || other.maxUploadChunkSize == _this.maxUploadChunkSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerUploadSettingsDto;
  return Object.hash(runtimeType,_this.maxUploadChunkSize);
}

@override
String toString() {
  final _this = this as StorytellerUploadSettingsDto;
  return 'StorytellerUploadSettingsDto(maxUploadChunkSize: ${_this.maxUploadChunkSize})';
}


}

/// @nodoc
abstract mixin class $StorytellerUploadSettingsDtoCopyWith<$Res>  {
  factory $StorytellerUploadSettingsDtoCopyWith(StorytellerUploadSettingsDto value, $Res Function(StorytellerUploadSettingsDto) _then) = _$StorytellerUploadSettingsDtoCopyWithImpl;
@useResult
$Res call({
 int? maxUploadChunkSize
});




}
/// @nodoc
class _$StorytellerUploadSettingsDtoCopyWithImpl<$Res>
    implements $StorytellerUploadSettingsDtoCopyWith<$Res> {
  _$StorytellerUploadSettingsDtoCopyWithImpl(this._self, this._then);

  final StorytellerUploadSettingsDto _self;
  final $Res Function(StorytellerUploadSettingsDto) _then;

/// Create a copy of StorytellerUploadSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxUploadChunkSize = freezed,}) {
  return _then(StorytellerUploadSettingsDto(
maxUploadChunkSize: freezed == maxUploadChunkSize ? _self.maxUploadChunkSize : maxUploadChunkSize // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerUploadSettingsDto].
extension StorytellerUploadSettingsDtoPatterns on StorytellerUploadSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerUploadSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerUploadSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerUploadSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerUploadSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerUploadSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerUploadSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? maxUploadChunkSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerUploadSettingsDto() when $default != null:
return $default(_that.maxUploadChunkSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? maxUploadChunkSize)  $default,) {final _that = this;
switch (_that) {
case _StorytellerUploadSettingsDto():
return $default(_that.maxUploadChunkSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? maxUploadChunkSize)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerUploadSettingsDto() when $default != null:
return $default(_that.maxUploadChunkSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerUploadSettingsDto implements StorytellerUploadSettingsDto {
  const _StorytellerUploadSettingsDto({required this.maxUploadChunkSize});
  factory _StorytellerUploadSettingsDto.fromJson(Map<String, dynamic> json) => _$StorytellerUploadSettingsDtoFromJson(json);

@override final  int? maxUploadChunkSize;

/// Create a copy of StorytellerUploadSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerUploadSettingsDtoCopyWith<_StorytellerUploadSettingsDto> get copyWith => __$StorytellerUploadSettingsDtoCopyWithImpl<_StorytellerUploadSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerUploadSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerUploadSettingsDto&&(identical(other.maxUploadChunkSize, maxUploadChunkSize) || other.maxUploadChunkSize == maxUploadChunkSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxUploadChunkSize);
}

@override
String toString() {
    return 'StorytellerUploadSettingsDto(maxUploadChunkSize: $maxUploadChunkSize)';
}


}

/// @nodoc
abstract mixin class _$StorytellerUploadSettingsDtoCopyWith<$Res> implements $StorytellerUploadSettingsDtoCopyWith<$Res> {
  factory _$StorytellerUploadSettingsDtoCopyWith(_StorytellerUploadSettingsDto value, $Res Function(_StorytellerUploadSettingsDto) _then) = __$StorytellerUploadSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
 int? maxUploadChunkSize
});




}
/// @nodoc
class __$StorytellerUploadSettingsDtoCopyWithImpl<$Res>
    implements _$StorytellerUploadSettingsDtoCopyWith<$Res> {
  __$StorytellerUploadSettingsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerUploadSettingsDto _self;
  final $Res Function(_StorytellerUploadSettingsDto) _then;

/// Create a copy of StorytellerUploadSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxUploadChunkSize = freezed,}) {
  return _then(_StorytellerUploadSettingsDto(
maxUploadChunkSize: freezed == maxUploadChunkSize ? _self.maxUploadChunkSize : maxUploadChunkSize // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
