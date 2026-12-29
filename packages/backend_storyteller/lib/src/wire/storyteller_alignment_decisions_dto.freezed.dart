// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_alignment_decisions_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerAudioExclusionDto {

 String get track; double? get start; double? get end;
/// Create a copy of StorytellerAudioExclusionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAudioExclusionDtoCopyWith<StorytellerAudioExclusionDto> get copyWith => _$StorytellerAudioExclusionDtoCopyWithImpl<StorytellerAudioExclusionDto>(this as StorytellerAudioExclusionDto, _$identity);

  /// Serializes this StorytellerAudioExclusionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAudioExclusionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAudioExclusionDto&&(identical(other.track, _this.track) || other.track == _this.track)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAudioExclusionDto;
  return Object.hash(runtimeType,_this.track,_this.start,_this.end);
}

@override
String toString() {
  final _this = this as StorytellerAudioExclusionDto;
  return 'StorytellerAudioExclusionDto(track: ${_this.track}, start: ${_this.start}, end: ${_this.end})';
}


}

/// @nodoc
abstract mixin class $StorytellerAudioExclusionDtoCopyWith<$Res>  {
  factory $StorytellerAudioExclusionDtoCopyWith(StorytellerAudioExclusionDto value, $Res Function(StorytellerAudioExclusionDto) _then) = _$StorytellerAudioExclusionDtoCopyWithImpl;
@useResult
$Res call({
 String track, double? start, double? end
});




}
/// @nodoc
class _$StorytellerAudioExclusionDtoCopyWithImpl<$Res>
    implements $StorytellerAudioExclusionDtoCopyWith<$Res> {
  _$StorytellerAudioExclusionDtoCopyWithImpl(this._self, this._then);

  final StorytellerAudioExclusionDto _self;
  final $Res Function(StorytellerAudioExclusionDto) _then;

/// Create a copy of StorytellerAudioExclusionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? track = null,Object? start = freezed,Object? end = freezed,}) {
  return _then(StorytellerAudioExclusionDto(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAudioExclusionDto].
extension StorytellerAudioExclusionDtoPatterns on StorytellerAudioExclusionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAudioExclusionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAudioExclusionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAudioExclusionDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAudioExclusionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAudioExclusionDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAudioExclusionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String track,  double? start,  double? end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAudioExclusionDto() when $default != null:
return $default(_that.track,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String track,  double? start,  double? end)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAudioExclusionDto():
return $default(_that.track,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String track,  double? start,  double? end)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAudioExclusionDto() when $default != null:
return $default(_that.track,_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAudioExclusionDto implements StorytellerAudioExclusionDto {
  const _StorytellerAudioExclusionDto({required this.track, required this.start, required this.end});
  factory _StorytellerAudioExclusionDto.fromJson(Map<String, dynamic> json) => _$StorytellerAudioExclusionDtoFromJson(json);

@override final  String track;
@override final  double? start;
@override final  double? end;

/// Create a copy of StorytellerAudioExclusionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAudioExclusionDtoCopyWith<_StorytellerAudioExclusionDto> get copyWith => __$StorytellerAudioExclusionDtoCopyWithImpl<_StorytellerAudioExclusionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAudioExclusionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAudioExclusionDto&&(identical(other.track, track) || other.track == track)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,track,start,end);
}

@override
String toString() {
    return 'StorytellerAudioExclusionDto(track: $track, start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAudioExclusionDtoCopyWith<$Res> implements $StorytellerAudioExclusionDtoCopyWith<$Res> {
  factory _$StorytellerAudioExclusionDtoCopyWith(_StorytellerAudioExclusionDto value, $Res Function(_StorytellerAudioExclusionDto) _then) = __$StorytellerAudioExclusionDtoCopyWithImpl;
@override @useResult
$Res call({
 String track, double? start, double? end
});




}
/// @nodoc
class __$StorytellerAudioExclusionDtoCopyWithImpl<$Res>
    implements _$StorytellerAudioExclusionDtoCopyWith<$Res> {
  __$StorytellerAudioExclusionDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAudioExclusionDto _self;
  final $Res Function(_StorytellerAudioExclusionDto) _then;

/// Create a copy of StorytellerAudioExclusionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? track = null,Object? start = freezed,Object? end = freezed,}) {
  return _then(_StorytellerAudioExclusionDto(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$StorytellerAlignmentDecisionDto {

 Map<String, StorytellerJudgment> get chapters;@JsonKey(toJson: _encodeAudio) List<StorytellerAudioExclusionDto> get audio;
/// Create a copy of StorytellerAlignmentDecisionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAlignmentDecisionDtoCopyWith<StorytellerAlignmentDecisionDto> get copyWith => _$StorytellerAlignmentDecisionDtoCopyWithImpl<StorytellerAlignmentDecisionDto>(this as StorytellerAlignmentDecisionDto, _$identity);

  /// Serializes this StorytellerAlignmentDecisionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAlignmentDecisionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAlignmentDecisionDto&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&const DeepCollectionEquality().equals(other.audio, _this.audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAlignmentDecisionDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chapters),const DeepCollectionEquality().hash(_this.audio));
}

@override
String toString() {
  final _this = this as StorytellerAlignmentDecisionDto;
  return 'StorytellerAlignmentDecisionDto(chapters: ${_this.chapters}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $StorytellerAlignmentDecisionDtoCopyWith<$Res>  {
  factory $StorytellerAlignmentDecisionDtoCopyWith(StorytellerAlignmentDecisionDto value, $Res Function(StorytellerAlignmentDecisionDto) _then) = _$StorytellerAlignmentDecisionDtoCopyWithImpl;
@useResult
$Res call({
 Map<String, StorytellerJudgment> chapters,@JsonKey(toJson: _encodeAudio) List<StorytellerAudioExclusionDto> audio
});




}
/// @nodoc
class _$StorytellerAlignmentDecisionDtoCopyWithImpl<$Res>
    implements $StorytellerAlignmentDecisionDtoCopyWith<$Res> {
  _$StorytellerAlignmentDecisionDtoCopyWithImpl(this._self, this._then);

  final StorytellerAlignmentDecisionDto _self;
  final $Res Function(StorytellerAlignmentDecisionDto) _then;

/// Create a copy of StorytellerAlignmentDecisionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapters = null,Object? audio = null,}) {
  return _then(StorytellerAlignmentDecisionDto(
chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as Map<String, StorytellerJudgment>,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as List<StorytellerAudioExclusionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAlignmentDecisionDto].
extension StorytellerAlignmentDecisionDtoPatterns on StorytellerAlignmentDecisionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAlignmentDecisionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAlignmentDecisionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAlignmentDecisionDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAlignmentDecisionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAlignmentDecisionDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAlignmentDecisionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, StorytellerJudgment> chapters, @JsonKey(toJson: _encodeAudio)  List<StorytellerAudioExclusionDto> audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAlignmentDecisionDto() when $default != null:
return $default(_that.chapters,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, StorytellerJudgment> chapters, @JsonKey(toJson: _encodeAudio)  List<StorytellerAudioExclusionDto> audio)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAlignmentDecisionDto():
return $default(_that.chapters,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, StorytellerJudgment> chapters, @JsonKey(toJson: _encodeAudio)  List<StorytellerAudioExclusionDto> audio)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAlignmentDecisionDto() when $default != null:
return $default(_that.chapters,_that.audio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAlignmentDecisionDto implements StorytellerAlignmentDecisionDto {
  const _StorytellerAlignmentDecisionDto({required  Map<String, StorytellerJudgment> chapters, @JsonKey(toJson: _encodeAudio) required  List<StorytellerAudioExclusionDto> audio}): _chapters = chapters,_audio = audio;
  factory _StorytellerAlignmentDecisionDto.fromJson(Map<String, dynamic> json) => _$StorytellerAlignmentDecisionDtoFromJson(json);

 final  Map<String, StorytellerJudgment> _chapters;
@override Map<String, StorytellerJudgment> get chapters {
  if (_chapters is EqualUnmodifiableMapView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chapters);
}

 final  List<StorytellerAudioExclusionDto> _audio;
@override@JsonKey(toJson: _encodeAudio) List<StorytellerAudioExclusionDto> get audio {
  if (_audio is EqualUnmodifiableListView) return _audio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audio);
}


/// Create a copy of StorytellerAlignmentDecisionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAlignmentDecisionDtoCopyWith<_StorytellerAlignmentDecisionDto> get copyWith => __$StorytellerAlignmentDecisionDtoCopyWithImpl<_StorytellerAlignmentDecisionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAlignmentDecisionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAlignmentDecisionDto&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&const DeepCollectionEquality().equals(other.audio, _audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chapters),const DeepCollectionEquality().hash(_audio));
}

@override
String toString() {
    return 'StorytellerAlignmentDecisionDto(chapters: $chapters, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAlignmentDecisionDtoCopyWith<$Res> implements $StorytellerAlignmentDecisionDtoCopyWith<$Res> {
  factory _$StorytellerAlignmentDecisionDtoCopyWith(_StorytellerAlignmentDecisionDto value, $Res Function(_StorytellerAlignmentDecisionDto) _then) = __$StorytellerAlignmentDecisionDtoCopyWithImpl;
@override @useResult
$Res call({
 Map<String, StorytellerJudgment> chapters,@JsonKey(toJson: _encodeAudio) List<StorytellerAudioExclusionDto> audio
});




}
/// @nodoc
class __$StorytellerAlignmentDecisionDtoCopyWithImpl<$Res>
    implements _$StorytellerAlignmentDecisionDtoCopyWith<$Res> {
  __$StorytellerAlignmentDecisionDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAlignmentDecisionDto _self;
  final $Res Function(_StorytellerAlignmentDecisionDto) _then;

/// Create a copy of StorytellerAlignmentDecisionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapters = null,Object? audio = null,}) {
  return _then(_StorytellerAlignmentDecisionDto(
chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as Map<String, StorytellerJudgment>,audio: null == audio ? _self._audio : audio // ignore: cast_nullable_to_non_nullable
as List<StorytellerAudioExclusionDto>,
  ));
}


}

// dart format on
