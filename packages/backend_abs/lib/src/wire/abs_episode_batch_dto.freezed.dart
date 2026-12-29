// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_episode_batch_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsEpisodeBatchDto {

 List<Episode> get episodes;
/// Create a copy of AbsEpisodeBatchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsEpisodeBatchDtoCopyWith<AbsEpisodeBatchDto> get copyWith => _$AbsEpisodeBatchDtoCopyWithImpl<AbsEpisodeBatchDto>(this as AbsEpisodeBatchDto, _$identity);

  /// Serializes this AbsEpisodeBatchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsEpisodeBatchDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsEpisodeBatchDto&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsEpisodeBatchDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as AbsEpisodeBatchDto;
  return 'AbsEpisodeBatchDto(episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $AbsEpisodeBatchDtoCopyWith<$Res>  {
  factory $AbsEpisodeBatchDtoCopyWith(AbsEpisodeBatchDto value, $Res Function(AbsEpisodeBatchDto) _then) = _$AbsEpisodeBatchDtoCopyWithImpl;
@useResult
$Res call({
 List<Episode> episodes
});




}
/// @nodoc
class _$AbsEpisodeBatchDtoCopyWithImpl<$Res>
    implements $AbsEpisodeBatchDtoCopyWith<$Res> {
  _$AbsEpisodeBatchDtoCopyWithImpl(this._self, this._then);

  final AbsEpisodeBatchDto _self;
  final $Res Function(AbsEpisodeBatchDto) _then;

/// Create a copy of AbsEpisodeBatchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodes = null,}) {
  return _then(AbsEpisodeBatchDto(
episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<Episode>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsEpisodeBatchDto].
extension AbsEpisodeBatchDtoPatterns on AbsEpisodeBatchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsEpisodeBatchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsEpisodeBatchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsEpisodeBatchDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsEpisodeBatchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsEpisodeBatchDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsEpisodeBatchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Episode> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsEpisodeBatchDto() when $default != null:
return $default(_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Episode> episodes)  $default,) {final _that = this;
switch (_that) {
case _AbsEpisodeBatchDto():
return $default(_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Episode> episodes)?  $default,) {final _that = this;
switch (_that) {
case _AbsEpisodeBatchDto() when $default != null:
return $default(_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsEpisodeBatchDto implements AbsEpisodeBatchDto {
  const _AbsEpisodeBatchDto({required  List<Episode> episodes}): _episodes = episodes;
  factory _AbsEpisodeBatchDto.fromJson(Map<String, dynamic> json) => _$AbsEpisodeBatchDtoFromJson(json);

 final  List<Episode> _episodes;
@override List<Episode> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of AbsEpisodeBatchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsEpisodeBatchDtoCopyWith<_AbsEpisodeBatchDto> get copyWith => __$AbsEpisodeBatchDtoCopyWithImpl<_AbsEpisodeBatchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsEpisodeBatchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsEpisodeBatchDto&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'AbsEpisodeBatchDto(episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$AbsEpisodeBatchDtoCopyWith<$Res> implements $AbsEpisodeBatchDtoCopyWith<$Res> {
  factory _$AbsEpisodeBatchDtoCopyWith(_AbsEpisodeBatchDto value, $Res Function(_AbsEpisodeBatchDto) _then) = __$AbsEpisodeBatchDtoCopyWithImpl;
@override @useResult
$Res call({
 List<Episode> episodes
});




}
/// @nodoc
class __$AbsEpisodeBatchDtoCopyWithImpl<$Res>
    implements _$AbsEpisodeBatchDtoCopyWith<$Res> {
  __$AbsEpisodeBatchDtoCopyWithImpl(this._self, this._then);

  final _AbsEpisodeBatchDto _self;
  final $Res Function(_AbsEpisodeBatchDto) _then;

/// Create a copy of AbsEpisodeBatchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodes = null,}) {
  return _then(_AbsEpisodeBatchDto(
episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<Episode>,
  ));
}


}

// dart format on
