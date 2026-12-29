// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_ebook_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerProgressDto {

@JsonKey(fromJson: jsonDoubleFromDynamic) double? get progression;@JsonKey(fromJson: jsonStringListFromDynamic) List<String> get references;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get modified;
/// Create a copy of StorytellerProgressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerProgressDtoCopyWith<StorytellerProgressDto> get copyWith => _$StorytellerProgressDtoCopyWithImpl<StorytellerProgressDto>(this as StorytellerProgressDto, _$identity);

  /// Serializes this StorytellerProgressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerProgressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerProgressDto&&(identical(other.progression, _this.progression) || other.progression == _this.progression)&&const DeepCollectionEquality().equals(other.references, _this.references)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.modified, _this.modified) || other.modified == _this.modified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerProgressDto;
  return Object.hash(runtimeType,_this.progression,const DeepCollectionEquality().hash(_this.references),_this.title,_this.modified);
}

@override
String toString() {
  final _this = this as StorytellerProgressDto;
  return 'StorytellerProgressDto(progression: ${_this.progression}, references: ${_this.references}, title: ${_this.title}, modified: ${_this.modified})';
}


}

/// @nodoc
abstract mixin class $StorytellerProgressDtoCopyWith<$Res>  {
  factory $StorytellerProgressDtoCopyWith(StorytellerProgressDto value, $Res Function(StorytellerProgressDto) _then) = _$StorytellerProgressDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonDoubleFromDynamic) double? progression,@JsonKey(fromJson: jsonStringListFromDynamic) List<String> references,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? modified
});




}
/// @nodoc
class _$StorytellerProgressDtoCopyWithImpl<$Res>
    implements $StorytellerProgressDtoCopyWith<$Res> {
  _$StorytellerProgressDtoCopyWithImpl(this._self, this._then);

  final StorytellerProgressDto _self;
  final $Res Function(StorytellerProgressDto) _then;

/// Create a copy of StorytellerProgressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progression = freezed,Object? references = null,Object? title = freezed,Object? modified = freezed,}) {
  return _then(StorytellerProgressDto(
progression: freezed == progression ? _self.progression : progression // ignore: cast_nullable_to_non_nullable
as double?,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<String>,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,modified: freezed == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerProgressDto].
extension StorytellerProgressDtoPatterns on StorytellerProgressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerProgressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerProgressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerProgressDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerProgressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerProgressDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerProgressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonDoubleFromDynamic)  double? progression, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> references, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? modified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerProgressDto() when $default != null:
return $default(_that.progression,_that.references,_that.title,_that.modified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonDoubleFromDynamic)  double? progression, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> references, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? modified)  $default,) {final _that = this;
switch (_that) {
case _StorytellerProgressDto():
return $default(_that.progression,_that.references,_that.title,_that.modified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonDoubleFromDynamic)  double? progression, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> references, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? modified)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerProgressDto() when $default != null:
return $default(_that.progression,_that.references,_that.title,_that.modified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerProgressDto implements StorytellerProgressDto {
  const _StorytellerProgressDto({@JsonKey(fromJson: jsonDoubleFromDynamic) this.progression, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> references = const <String>[], @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.modified}): _references = references;
  factory _StorytellerProgressDto.fromJson(Map<String, dynamic> json) => _$StorytellerProgressDtoFromJson(json);

@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? progression;
 final  List<String> _references;
@override@JsonKey(fromJson: jsonStringListFromDynamic) List<String> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? modified;

/// Create a copy of StorytellerProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerProgressDtoCopyWith<_StorytellerProgressDto> get copyWith => __$StorytellerProgressDtoCopyWithImpl<_StorytellerProgressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerProgressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerProgressDto&&(identical(other.progression, progression) || other.progression == progression)&&const DeepCollectionEquality().equals(other.references, _references)&&(identical(other.title, title) || other.title == title)&&(identical(other.modified, modified) || other.modified == modified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,progression,const DeepCollectionEquality().hash(_references),title,modified);
}

@override
String toString() {
    return 'StorytellerProgressDto(progression: $progression, references: $references, title: $title, modified: $modified)';
}


}

/// @nodoc
abstract mixin class _$StorytellerProgressDtoCopyWith<$Res> implements $StorytellerProgressDtoCopyWith<$Res> {
  factory _$StorytellerProgressDtoCopyWith(_StorytellerProgressDto value, $Res Function(_StorytellerProgressDto) _then) = __$StorytellerProgressDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonDoubleFromDynamic) double? progression,@JsonKey(fromJson: jsonStringListFromDynamic) List<String> references,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? modified
});




}
/// @nodoc
class __$StorytellerProgressDtoCopyWithImpl<$Res>
    implements _$StorytellerProgressDtoCopyWith<$Res> {
  __$StorytellerProgressDtoCopyWithImpl(this._self, this._then);

  final _StorytellerProgressDto _self;
  final $Res Function(_StorytellerProgressDto) _then;

/// Create a copy of StorytellerProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progression = freezed,Object? references = null,Object? title = freezed,Object? modified = freezed,}) {
  return _then(_StorytellerProgressDto(
progression: freezed == progression ? _self.progression : progression // ignore: cast_nullable_to_non_nullable
as double?,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<String>,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,modified: freezed == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
