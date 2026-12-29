// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_processing_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerProcessingDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get enqueued;@JsonKey(fromJson: jsonIntFromDynamic) int? get skipped;
/// Create a copy of StorytellerProcessingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerProcessingDtoCopyWith<StorytellerProcessingDto> get copyWith => _$StorytellerProcessingDtoCopyWithImpl<StorytellerProcessingDto>(this as StorytellerProcessingDto, _$identity);

  /// Serializes this StorytellerProcessingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerProcessingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerProcessingDto&&(identical(other.enqueued, _this.enqueued) || other.enqueued == _this.enqueued)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerProcessingDto;
  return Object.hash(runtimeType,_this.enqueued,_this.skipped);
}

@override
String toString() {
  final _this = this as StorytellerProcessingDto;
  return 'StorytellerProcessingDto(enqueued: ${_this.enqueued}, skipped: ${_this.skipped})';
}


}

/// @nodoc
abstract mixin class $StorytellerProcessingDtoCopyWith<$Res>  {
  factory $StorytellerProcessingDtoCopyWith(StorytellerProcessingDto value, $Res Function(StorytellerProcessingDto) _then) = _$StorytellerProcessingDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? enqueued,@JsonKey(fromJson: jsonIntFromDynamic) int? skipped
});




}
/// @nodoc
class _$StorytellerProcessingDtoCopyWithImpl<$Res>
    implements $StorytellerProcessingDtoCopyWith<$Res> {
  _$StorytellerProcessingDtoCopyWithImpl(this._self, this._then);

  final StorytellerProcessingDto _self;
  final $Res Function(StorytellerProcessingDto) _then;

/// Create a copy of StorytellerProcessingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enqueued = freezed,Object? skipped = freezed,}) {
  return _then(StorytellerProcessingDto(
enqueued: freezed == enqueued ? _self.enqueued : enqueued // ignore: cast_nullable_to_non_nullable
as int?,skipped: freezed == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerProcessingDto].
extension StorytellerProcessingDtoPatterns on StorytellerProcessingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerProcessingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerProcessingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerProcessingDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerProcessingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerProcessingDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerProcessingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? enqueued, @JsonKey(fromJson: jsonIntFromDynamic)  int? skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerProcessingDto() when $default != null:
return $default(_that.enqueued,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? enqueued, @JsonKey(fromJson: jsonIntFromDynamic)  int? skipped)  $default,) {final _that = this;
switch (_that) {
case _StorytellerProcessingDto():
return $default(_that.enqueued,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? enqueued, @JsonKey(fromJson: jsonIntFromDynamic)  int? skipped)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerProcessingDto() when $default != null:
return $default(_that.enqueued,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerProcessingDto implements StorytellerProcessingDto {
  const _StorytellerProcessingDto({@JsonKey(fromJson: jsonIntFromDynamic) this.enqueued, @JsonKey(fromJson: jsonIntFromDynamic) this.skipped});
  factory _StorytellerProcessingDto.fromJson(Map<String, dynamic> json) => _$StorytellerProcessingDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? enqueued;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? skipped;

/// Create a copy of StorytellerProcessingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerProcessingDtoCopyWith<_StorytellerProcessingDto> get copyWith => __$StorytellerProcessingDtoCopyWithImpl<_StorytellerProcessingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerProcessingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerProcessingDto&&(identical(other.enqueued, enqueued) || other.enqueued == enqueued)&&(identical(other.skipped, skipped) || other.skipped == skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enqueued,skipped);
}

@override
String toString() {
    return 'StorytellerProcessingDto(enqueued: $enqueued, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$StorytellerProcessingDtoCopyWith<$Res> implements $StorytellerProcessingDtoCopyWith<$Res> {
  factory _$StorytellerProcessingDtoCopyWith(_StorytellerProcessingDto value, $Res Function(_StorytellerProcessingDto) _then) = __$StorytellerProcessingDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? enqueued,@JsonKey(fromJson: jsonIntFromDynamic) int? skipped
});




}
/// @nodoc
class __$StorytellerProcessingDtoCopyWithImpl<$Res>
    implements _$StorytellerProcessingDtoCopyWith<$Res> {
  __$StorytellerProcessingDtoCopyWithImpl(this._self, this._then);

  final _StorytellerProcessingDto _self;
  final $Res Function(_StorytellerProcessingDto) _then;

/// Create a copy of StorytellerProcessingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enqueued = freezed,Object? skipped = freezed,}) {
  return _then(_StorytellerProcessingDto(
enqueued: freezed == enqueued ? _self.enqueued : enqueued // ignore: cast_nullable_to_non_nullable
as int?,skipped: freezed == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
