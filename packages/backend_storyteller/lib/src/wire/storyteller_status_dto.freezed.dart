// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_status_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerStatusDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get uuid;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get label;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get isDefault;
/// Create a copy of StorytellerStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerStatusDtoCopyWith<StorytellerStatusDto> get copyWith => _$StorytellerStatusDtoCopyWithImpl<StorytellerStatusDto>(this as StorytellerStatusDto, _$identity);

  /// Serializes this StorytellerStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerStatusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerStatusDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerStatusDto;
  return Object.hash(runtimeType,_this.uuid,_this.name,_this.label,_this.isDefault);
}

@override
String toString() {
  final _this = this as StorytellerStatusDto;
  return 'StorytellerStatusDto(uuid: ${_this.uuid}, name: ${_this.name}, label: ${_this.label}, isDefault: ${_this.isDefault})';
}


}

/// @nodoc
abstract mixin class $StorytellerStatusDtoCopyWith<$Res>  {
  factory $StorytellerStatusDtoCopyWith(StorytellerStatusDto value, $Res Function(StorytellerStatusDto) _then) = _$StorytellerStatusDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? label,@JsonKey(fromJson: jsonBoolFromDynamic) bool? isDefault
});




}
/// @nodoc
class _$StorytellerStatusDtoCopyWithImpl<$Res>
    implements $StorytellerStatusDtoCopyWith<$Res> {
  _$StorytellerStatusDtoCopyWithImpl(this._self, this._then);

  final StorytellerStatusDto _self;
  final $Res Function(StorytellerStatusDto) _then;

/// Create a copy of StorytellerStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = freezed,Object? label = freezed,Object? isDefault = freezed,}) {
  return _then(StorytellerStatusDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,isDefault: freezed == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerStatusDto].
extension StorytellerStatusDtoPatterns on StorytellerStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerStatusDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? label, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerStatusDto() when $default != null:
return $default(_that.uuid,_that.name,_that.label,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? label, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? isDefault)  $default,) {final _that = this;
switch (_that) {
case _StorytellerStatusDto():
return $default(_that.uuid,_that.name,_that.label,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? label, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? isDefault)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerStatusDto() when $default != null:
return $default(_that.uuid,_that.name,_that.label,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerStatusDto implements StorytellerStatusDto {
  const _StorytellerStatusDto({@JsonKey(fromJson: jsonNonEmptyString) this.uuid, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.label, @JsonKey(fromJson: jsonBoolFromDynamic) this.isDefault});
  factory _StorytellerStatusDto.fromJson(Map<String, dynamic> json) => _$StorytellerStatusDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? uuid;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? label;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? isDefault;

/// Create a copy of StorytellerStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerStatusDtoCopyWith<_StorytellerStatusDto> get copyWith => __$StorytellerStatusDtoCopyWithImpl<_StorytellerStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerStatusDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.label, label) || other.label == label)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,label,isDefault);
}

@override
String toString() {
    return 'StorytellerStatusDto(uuid: $uuid, name: $name, label: $label, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$StorytellerStatusDtoCopyWith<$Res> implements $StorytellerStatusDtoCopyWith<$Res> {
  factory _$StorytellerStatusDtoCopyWith(_StorytellerStatusDto value, $Res Function(_StorytellerStatusDto) _then) = __$StorytellerStatusDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? label,@JsonKey(fromJson: jsonBoolFromDynamic) bool? isDefault
});




}
/// @nodoc
class __$StorytellerStatusDtoCopyWithImpl<$Res>
    implements _$StorytellerStatusDtoCopyWith<$Res> {
  __$StorytellerStatusDtoCopyWithImpl(this._self, this._then);

  final _StorytellerStatusDto _self;
  final $Res Function(_StorytellerStatusDto) _then;

/// Create a copy of StorytellerStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = freezed,Object? label = freezed,Object? isDefault = freezed,}) {
  return _then(_StorytellerStatusDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,isDefault: freezed == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
