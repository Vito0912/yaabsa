// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerStatsDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get inLibrary;@JsonKey(fromJson: jsonIntFromDynamic) int? get authors;@JsonKey(fromJson: jsonIntFromDynamic) int? get tags;@JsonKey(fromJson: jsonIntFromDynamic) int? get inProgress;@JsonKey(fromJson: jsonIntFromDynamic) int? get finishedThisYear;
/// Create a copy of StorytellerStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerStatsDtoCopyWith<StorytellerStatsDto> get copyWith => _$StorytellerStatsDtoCopyWithImpl<StorytellerStatsDto>(this as StorytellerStatsDto, _$identity);

  /// Serializes this StorytellerStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerStatsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerStatsDto&&(identical(other.inLibrary, _this.inLibrary) || other.inLibrary == _this.inLibrary)&&(identical(other.authors, _this.authors) || other.authors == _this.authors)&&(identical(other.tags, _this.tags) || other.tags == _this.tags)&&(identical(other.inProgress, _this.inProgress) || other.inProgress == _this.inProgress)&&(identical(other.finishedThisYear, _this.finishedThisYear) || other.finishedThisYear == _this.finishedThisYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerStatsDto;
  return Object.hash(runtimeType,_this.inLibrary,_this.authors,_this.tags,_this.inProgress,_this.finishedThisYear);
}

@override
String toString() {
  final _this = this as StorytellerStatsDto;
  return 'StorytellerStatsDto(inLibrary: ${_this.inLibrary}, authors: ${_this.authors}, tags: ${_this.tags}, inProgress: ${_this.inProgress}, finishedThisYear: ${_this.finishedThisYear})';
}


}

/// @nodoc
abstract mixin class $StorytellerStatsDtoCopyWith<$Res>  {
  factory $StorytellerStatsDtoCopyWith(StorytellerStatsDto value, $Res Function(StorytellerStatsDto) _then) = _$StorytellerStatsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? inLibrary,@JsonKey(fromJson: jsonIntFromDynamic) int? authors,@JsonKey(fromJson: jsonIntFromDynamic) int? tags,@JsonKey(fromJson: jsonIntFromDynamic) int? inProgress,@JsonKey(fromJson: jsonIntFromDynamic) int? finishedThisYear
});




}
/// @nodoc
class _$StorytellerStatsDtoCopyWithImpl<$Res>
    implements $StorytellerStatsDtoCopyWith<$Res> {
  _$StorytellerStatsDtoCopyWithImpl(this._self, this._then);

  final StorytellerStatsDto _self;
  final $Res Function(StorytellerStatsDto) _then;

/// Create a copy of StorytellerStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inLibrary = freezed,Object? authors = freezed,Object? tags = freezed,Object? inProgress = freezed,Object? finishedThisYear = freezed,}) {
  return _then(StorytellerStatsDto(
inLibrary: freezed == inLibrary ? _self.inLibrary : inLibrary // ignore: cast_nullable_to_non_nullable
as int?,authors: freezed == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as int?,inProgress: freezed == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as int?,finishedThisYear: freezed == finishedThisYear ? _self.finishedThisYear : finishedThisYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerStatsDto].
extension StorytellerStatsDtoPatterns on StorytellerStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? inLibrary, @JsonKey(fromJson: jsonIntFromDynamic)  int? authors, @JsonKey(fromJson: jsonIntFromDynamic)  int? tags, @JsonKey(fromJson: jsonIntFromDynamic)  int? inProgress, @JsonKey(fromJson: jsonIntFromDynamic)  int? finishedThisYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerStatsDto() when $default != null:
return $default(_that.inLibrary,_that.authors,_that.tags,_that.inProgress,_that.finishedThisYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? inLibrary, @JsonKey(fromJson: jsonIntFromDynamic)  int? authors, @JsonKey(fromJson: jsonIntFromDynamic)  int? tags, @JsonKey(fromJson: jsonIntFromDynamic)  int? inProgress, @JsonKey(fromJson: jsonIntFromDynamic)  int? finishedThisYear)  $default,) {final _that = this;
switch (_that) {
case _StorytellerStatsDto():
return $default(_that.inLibrary,_that.authors,_that.tags,_that.inProgress,_that.finishedThisYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? inLibrary, @JsonKey(fromJson: jsonIntFromDynamic)  int? authors, @JsonKey(fromJson: jsonIntFromDynamic)  int? tags, @JsonKey(fromJson: jsonIntFromDynamic)  int? inProgress, @JsonKey(fromJson: jsonIntFromDynamic)  int? finishedThisYear)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerStatsDto() when $default != null:
return $default(_that.inLibrary,_that.authors,_that.tags,_that.inProgress,_that.finishedThisYear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerStatsDto implements StorytellerStatsDto {
  const _StorytellerStatsDto({@JsonKey(fromJson: jsonIntFromDynamic) this.inLibrary, @JsonKey(fromJson: jsonIntFromDynamic) this.authors, @JsonKey(fromJson: jsonIntFromDynamic) this.tags, @JsonKey(fromJson: jsonIntFromDynamic) this.inProgress, @JsonKey(fromJson: jsonIntFromDynamic) this.finishedThisYear});
  factory _StorytellerStatsDto.fromJson(Map<String, dynamic> json) => _$StorytellerStatsDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? inLibrary;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? authors;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? tags;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? inProgress;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? finishedThisYear;

/// Create a copy of StorytellerStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerStatsDtoCopyWith<_StorytellerStatsDto> get copyWith => __$StorytellerStatsDtoCopyWithImpl<_StorytellerStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerStatsDto&&(identical(other.inLibrary, inLibrary) || other.inLibrary == inLibrary)&&(identical(other.authors, authors) || other.authors == authors)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress)&&(identical(other.finishedThisYear, finishedThisYear) || other.finishedThisYear == finishedThisYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inLibrary,authors,tags,inProgress,finishedThisYear);
}

@override
String toString() {
    return 'StorytellerStatsDto(inLibrary: $inLibrary, authors: $authors, tags: $tags, inProgress: $inProgress, finishedThisYear: $finishedThisYear)';
}


}

/// @nodoc
abstract mixin class _$StorytellerStatsDtoCopyWith<$Res> implements $StorytellerStatsDtoCopyWith<$Res> {
  factory _$StorytellerStatsDtoCopyWith(_StorytellerStatsDto value, $Res Function(_StorytellerStatsDto) _then) = __$StorytellerStatsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? inLibrary,@JsonKey(fromJson: jsonIntFromDynamic) int? authors,@JsonKey(fromJson: jsonIntFromDynamic) int? tags,@JsonKey(fromJson: jsonIntFromDynamic) int? inProgress,@JsonKey(fromJson: jsonIntFromDynamic) int? finishedThisYear
});




}
/// @nodoc
class __$StorytellerStatsDtoCopyWithImpl<$Res>
    implements _$StorytellerStatsDtoCopyWith<$Res> {
  __$StorytellerStatsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerStatsDto _self;
  final $Res Function(_StorytellerStatsDto) _then;

/// Create a copy of StorytellerStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inLibrary = freezed,Object? authors = freezed,Object? tags = freezed,Object? inProgress = freezed,Object? finishedThisYear = freezed,}) {
  return _then(_StorytellerStatsDto(
inLibrary: freezed == inLibrary ? _self.inLibrary : inLibrary // ignore: cast_nullable_to_non_nullable
as int?,authors: freezed == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as int?,inProgress: freezed == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as int?,finishedThisYear: freezed == finishedThisYear ? _self.finishedThisYear : finishedThisYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
