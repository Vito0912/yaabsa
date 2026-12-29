// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_processing_tools_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerJobDto {

 String get uuid; String get type; String? get bookTitle; String get status; String? get stage; double get progress; String? get error;
/// Create a copy of StorytellerJobDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerJobDtoCopyWith<StorytellerJobDto> get copyWith => _$StorytellerJobDtoCopyWithImpl<StorytellerJobDto>(this as StorytellerJobDto, _$identity);

  /// Serializes this StorytellerJobDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerJobDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerJobDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.bookTitle, _this.bookTitle) || other.bookTitle == _this.bookTitle)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerJobDto;
  return Object.hash(runtimeType,_this.uuid,_this.type,_this.bookTitle,_this.status,_this.stage,_this.progress,_this.error);
}

@override
String toString() {
  final _this = this as StorytellerJobDto;
  return 'StorytellerJobDto(uuid: ${_this.uuid}, type: ${_this.type}, bookTitle: ${_this.bookTitle}, status: ${_this.status}, stage: ${_this.stage}, progress: ${_this.progress}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $StorytellerJobDtoCopyWith<$Res>  {
  factory $StorytellerJobDtoCopyWith(StorytellerJobDto value, $Res Function(StorytellerJobDto) _then) = _$StorytellerJobDtoCopyWithImpl;
@useResult
$Res call({
 String uuid, String type, String? bookTitle, String status, String? stage, double progress, String? error
});




}
/// @nodoc
class _$StorytellerJobDtoCopyWithImpl<$Res>
    implements $StorytellerJobDtoCopyWith<$Res> {
  _$StorytellerJobDtoCopyWithImpl(this._self, this._then);

  final StorytellerJobDto _self;
  final $Res Function(StorytellerJobDto) _then;

/// Create a copy of StorytellerJobDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? type = null,Object? bookTitle = freezed,Object? status = null,Object? stage = freezed,Object? progress = null,Object? error = freezed,}) {
  return _then(StorytellerJobDto(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,bookTitle: freezed == bookTitle ? _self.bookTitle : bookTitle // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,stage: freezed == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String?,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerJobDto].
extension StorytellerJobDtoPatterns on StorytellerJobDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerJobDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerJobDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerJobDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerJobDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerJobDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerJobDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid,  String type,  String? bookTitle,  String status,  String? stage,  double progress,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerJobDto() when $default != null:
return $default(_that.uuid,_that.type,_that.bookTitle,_that.status,_that.stage,_that.progress,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid,  String type,  String? bookTitle,  String status,  String? stage,  double progress,  String? error)  $default,) {final _that = this;
switch (_that) {
case _StorytellerJobDto():
return $default(_that.uuid,_that.type,_that.bookTitle,_that.status,_that.stage,_that.progress,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid,  String type,  String? bookTitle,  String status,  String? stage,  double progress,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerJobDto() when $default != null:
return $default(_that.uuid,_that.type,_that.bookTitle,_that.status,_that.stage,_that.progress,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerJobDto implements StorytellerJobDto {
  const _StorytellerJobDto({required this.uuid, required this.type, this.bookTitle, required this.status, this.stage, required this.progress, this.error});
  factory _StorytellerJobDto.fromJson(Map<String, dynamic> json) => _$StorytellerJobDtoFromJson(json);

@override final  String uuid;
@override final  String type;
@override final  String? bookTitle;
@override final  String status;
@override final  String? stage;
@override final  double progress;
@override final  String? error;

/// Create a copy of StorytellerJobDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerJobDtoCopyWith<_StorytellerJobDto> get copyWith => __$StorytellerJobDtoCopyWithImpl<_StorytellerJobDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerJobDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerJobDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.type, type) || other.type == type)&&(identical(other.bookTitle, bookTitle) || other.bookTitle == bookTitle)&&(identical(other.status, status) || other.status == status)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,type,bookTitle,status,stage,progress,error);
}

@override
String toString() {
    return 'StorytellerJobDto(uuid: $uuid, type: $type, bookTitle: $bookTitle, status: $status, stage: $stage, progress: $progress, error: $error)';
}


}

/// @nodoc
abstract mixin class _$StorytellerJobDtoCopyWith<$Res> implements $StorytellerJobDtoCopyWith<$Res> {
  factory _$StorytellerJobDtoCopyWith(_StorytellerJobDto value, $Res Function(_StorytellerJobDto) _then) = __$StorytellerJobDtoCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String type, String? bookTitle, String status, String? stage, double progress, String? error
});




}
/// @nodoc
class __$StorytellerJobDtoCopyWithImpl<$Res>
    implements _$StorytellerJobDtoCopyWith<$Res> {
  __$StorytellerJobDtoCopyWithImpl(this._self, this._then);

  final _StorytellerJobDto _self;
  final $Res Function(_StorytellerJobDto) _then;

/// Create a copy of StorytellerJobDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? type = null,Object? bookTitle = freezed,Object? status = null,Object? stage = freezed,Object? progress = null,Object? error = freezed,}) {
  return _then(_StorytellerJobDto(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,bookTitle: freezed == bookTitle ? _self.bookTitle : bookTitle // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,stage: freezed == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String?,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerQualityDto {

 String get grade; double? get score; double? get confidence; double? get sentenceCoverage; double? get audioCoverage;
/// Create a copy of StorytellerQualityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerQualityDtoCopyWith<StorytellerQualityDto> get copyWith => _$StorytellerQualityDtoCopyWithImpl<StorytellerQualityDto>(this as StorytellerQualityDto, _$identity);

  /// Serializes this StorytellerQualityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerQualityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerQualityDto&&(identical(other.grade, _this.grade) || other.grade == _this.grade)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence)&&(identical(other.sentenceCoverage, _this.sentenceCoverage) || other.sentenceCoverage == _this.sentenceCoverage)&&(identical(other.audioCoverage, _this.audioCoverage) || other.audioCoverage == _this.audioCoverage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerQualityDto;
  return Object.hash(runtimeType,_this.grade,_this.score,_this.confidence,_this.sentenceCoverage,_this.audioCoverage);
}

@override
String toString() {
  final _this = this as StorytellerQualityDto;
  return 'StorytellerQualityDto(grade: ${_this.grade}, score: ${_this.score}, confidence: ${_this.confidence}, sentenceCoverage: ${_this.sentenceCoverage}, audioCoverage: ${_this.audioCoverage})';
}


}

/// @nodoc
abstract mixin class $StorytellerQualityDtoCopyWith<$Res>  {
  factory $StorytellerQualityDtoCopyWith(StorytellerQualityDto value, $Res Function(StorytellerQualityDto) _then) = _$StorytellerQualityDtoCopyWithImpl;
@useResult
$Res call({
 String grade, double? score, double? confidence, double? sentenceCoverage, double? audioCoverage
});




}
/// @nodoc
class _$StorytellerQualityDtoCopyWithImpl<$Res>
    implements $StorytellerQualityDtoCopyWith<$Res> {
  _$StorytellerQualityDtoCopyWithImpl(this._self, this._then);

  final StorytellerQualityDto _self;
  final $Res Function(StorytellerQualityDto) _then;

/// Create a copy of StorytellerQualityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? grade = null,Object? score = freezed,Object? confidence = freezed,Object? sentenceCoverage = freezed,Object? audioCoverage = freezed,}) {
  return _then(StorytellerQualityDto(
grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,confidence: freezed == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double?,sentenceCoverage: freezed == sentenceCoverage ? _self.sentenceCoverage : sentenceCoverage // ignore: cast_nullable_to_non_nullable
as double?,audioCoverage: freezed == audioCoverage ? _self.audioCoverage : audioCoverage // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerQualityDto].
extension StorytellerQualityDtoPatterns on StorytellerQualityDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerQualityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerQualityDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerQualityDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerQualityDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerQualityDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerQualityDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String grade,  double? score,  double? confidence,  double? sentenceCoverage,  double? audioCoverage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerQualityDto() when $default != null:
return $default(_that.grade,_that.score,_that.confidence,_that.sentenceCoverage,_that.audioCoverage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String grade,  double? score,  double? confidence,  double? sentenceCoverage,  double? audioCoverage)  $default,) {final _that = this;
switch (_that) {
case _StorytellerQualityDto():
return $default(_that.grade,_that.score,_that.confidence,_that.sentenceCoverage,_that.audioCoverage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String grade,  double? score,  double? confidence,  double? sentenceCoverage,  double? audioCoverage)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerQualityDto() when $default != null:
return $default(_that.grade,_that.score,_that.confidence,_that.sentenceCoverage,_that.audioCoverage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerQualityDto implements StorytellerQualityDto {
  const _StorytellerQualityDto({required this.grade, this.score, this.confidence, this.sentenceCoverage, this.audioCoverage});
  factory _StorytellerQualityDto.fromJson(Map<String, dynamic> json) => _$StorytellerQualityDtoFromJson(json);

@override final  String grade;
@override final  double? score;
@override final  double? confidence;
@override final  double? sentenceCoverage;
@override final  double? audioCoverage;

/// Create a copy of StorytellerQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerQualityDtoCopyWith<_StorytellerQualityDto> get copyWith => __$StorytellerQualityDtoCopyWithImpl<_StorytellerQualityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerQualityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerQualityDto&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.score, score) || other.score == score)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.sentenceCoverage, sentenceCoverage) || other.sentenceCoverage == sentenceCoverage)&&(identical(other.audioCoverage, audioCoverage) || other.audioCoverage == audioCoverage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,grade,score,confidence,sentenceCoverage,audioCoverage);
}

@override
String toString() {
    return 'StorytellerQualityDto(grade: $grade, score: $score, confidence: $confidence, sentenceCoverage: $sentenceCoverage, audioCoverage: $audioCoverage)';
}


}

/// @nodoc
abstract mixin class _$StorytellerQualityDtoCopyWith<$Res> implements $StorytellerQualityDtoCopyWith<$Res> {
  factory _$StorytellerQualityDtoCopyWith(_StorytellerQualityDto value, $Res Function(_StorytellerQualityDto) _then) = __$StorytellerQualityDtoCopyWithImpl;
@override @useResult
$Res call({
 String grade, double? score, double? confidence, double? sentenceCoverage, double? audioCoverage
});




}
/// @nodoc
class __$StorytellerQualityDtoCopyWithImpl<$Res>
    implements _$StorytellerQualityDtoCopyWith<$Res> {
  __$StorytellerQualityDtoCopyWithImpl(this._self, this._then);

  final _StorytellerQualityDto _self;
  final $Res Function(_StorytellerQualityDto) _then;

/// Create a copy of StorytellerQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? grade = null,Object? score = freezed,Object? confidence = freezed,Object? sentenceCoverage = freezed,Object? audioCoverage = freezed,}) {
  return _then(_StorytellerQualityDto(
grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,confidence: freezed == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double?,sentenceCoverage: freezed == sentenceCoverage ? _self.sentenceCoverage : sentenceCoverage // ignore: cast_nullable_to_non_nullable
as double?,audioCoverage: freezed == audioCoverage ? _self.audioCoverage : audioCoverage // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$StorytellerTotalsDto {

 int get sentences; int get unmatchedSentences; int get unalignedTracks;
/// Create a copy of StorytellerTotalsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerTotalsDtoCopyWith<StorytellerTotalsDto> get copyWith => _$StorytellerTotalsDtoCopyWithImpl<StorytellerTotalsDto>(this as StorytellerTotalsDto, _$identity);

  /// Serializes this StorytellerTotalsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerTotalsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerTotalsDto&&(identical(other.sentences, _this.sentences) || other.sentences == _this.sentences)&&(identical(other.unmatchedSentences, _this.unmatchedSentences) || other.unmatchedSentences == _this.unmatchedSentences)&&(identical(other.unalignedTracks, _this.unalignedTracks) || other.unalignedTracks == _this.unalignedTracks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerTotalsDto;
  return Object.hash(runtimeType,_this.sentences,_this.unmatchedSentences,_this.unalignedTracks);
}

@override
String toString() {
  final _this = this as StorytellerTotalsDto;
  return 'StorytellerTotalsDto(sentences: ${_this.sentences}, unmatchedSentences: ${_this.unmatchedSentences}, unalignedTracks: ${_this.unalignedTracks})';
}


}

/// @nodoc
abstract mixin class $StorytellerTotalsDtoCopyWith<$Res>  {
  factory $StorytellerTotalsDtoCopyWith(StorytellerTotalsDto value, $Res Function(StorytellerTotalsDto) _then) = _$StorytellerTotalsDtoCopyWithImpl;
@useResult
$Res call({
 int sentences, int unmatchedSentences, int unalignedTracks
});




}
/// @nodoc
class _$StorytellerTotalsDtoCopyWithImpl<$Res>
    implements $StorytellerTotalsDtoCopyWith<$Res> {
  _$StorytellerTotalsDtoCopyWithImpl(this._self, this._then);

  final StorytellerTotalsDto _self;
  final $Res Function(StorytellerTotalsDto) _then;

/// Create a copy of StorytellerTotalsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentences = null,Object? unmatchedSentences = null,Object? unalignedTracks = null,}) {
  return _then(StorytellerTotalsDto(
sentences: null == sentences ? _self.sentences : sentences // ignore: cast_nullable_to_non_nullable
as int,unmatchedSentences: null == unmatchedSentences ? _self.unmatchedSentences : unmatchedSentences // ignore: cast_nullable_to_non_nullable
as int,unalignedTracks: null == unalignedTracks ? _self.unalignedTracks : unalignedTracks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerTotalsDto].
extension StorytellerTotalsDtoPatterns on StorytellerTotalsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerTotalsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerTotalsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerTotalsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerTotalsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerTotalsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerTotalsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sentences,  int unmatchedSentences,  int unalignedTracks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerTotalsDto() when $default != null:
return $default(_that.sentences,_that.unmatchedSentences,_that.unalignedTracks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sentences,  int unmatchedSentences,  int unalignedTracks)  $default,) {final _that = this;
switch (_that) {
case _StorytellerTotalsDto():
return $default(_that.sentences,_that.unmatchedSentences,_that.unalignedTracks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sentences,  int unmatchedSentences,  int unalignedTracks)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerTotalsDto() when $default != null:
return $default(_that.sentences,_that.unmatchedSentences,_that.unalignedTracks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerTotalsDto implements StorytellerTotalsDto {
  const _StorytellerTotalsDto({required this.sentences, required this.unmatchedSentences, required this.unalignedTracks});
  factory _StorytellerTotalsDto.fromJson(Map<String, dynamic> json) => _$StorytellerTotalsDtoFromJson(json);

@override final  int sentences;
@override final  int unmatchedSentences;
@override final  int unalignedTracks;

/// Create a copy of StorytellerTotalsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerTotalsDtoCopyWith<_StorytellerTotalsDto> get copyWith => __$StorytellerTotalsDtoCopyWithImpl<_StorytellerTotalsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerTotalsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerTotalsDto&&(identical(other.sentences, sentences) || other.sentences == sentences)&&(identical(other.unmatchedSentences, unmatchedSentences) || other.unmatchedSentences == unmatchedSentences)&&(identical(other.unalignedTracks, unalignedTracks) || other.unalignedTracks == unalignedTracks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sentences,unmatchedSentences,unalignedTracks);
}

@override
String toString() {
    return 'StorytellerTotalsDto(sentences: $sentences, unmatchedSentences: $unmatchedSentences, unalignedTracks: $unalignedTracks)';
}


}

/// @nodoc
abstract mixin class _$StorytellerTotalsDtoCopyWith<$Res> implements $StorytellerTotalsDtoCopyWith<$Res> {
  factory _$StorytellerTotalsDtoCopyWith(_StorytellerTotalsDto value, $Res Function(_StorytellerTotalsDto) _then) = __$StorytellerTotalsDtoCopyWithImpl;
@override @useResult
$Res call({
 int sentences, int unmatchedSentences, int unalignedTracks
});




}
/// @nodoc
class __$StorytellerTotalsDtoCopyWithImpl<$Res>
    implements _$StorytellerTotalsDtoCopyWith<$Res> {
  __$StorytellerTotalsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerTotalsDto _self;
  final $Res Function(_StorytellerTotalsDto) _then;

/// Create a copy of StorytellerTotalsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentences = null,Object? unmatchedSentences = null,Object? unalignedTracks = null,}) {
  return _then(_StorytellerTotalsDto(
sentences: null == sentences ? _self.sentences : sentences // ignore: cast_nullable_to_non_nullable
as int,unmatchedSentences: null == unmatchedSentences ? _self.unmatchedSentences : unmatchedSentences // ignore: cast_nullable_to_non_nullable
as int,unalignedTracks: null == unalignedTracks ? _self.unalignedTracks : unalignedTracks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StorytellerReportDto {

 StorytellerQualityDto get summary; StorytellerQualityDto? get previous; String get createdAt; StorytellerTotalsDto get totals;
/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerReportDtoCopyWith<StorytellerReportDto> get copyWith => _$StorytellerReportDtoCopyWithImpl<StorytellerReportDto>(this as StorytellerReportDto, _$identity);

  /// Serializes this StorytellerReportDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerReportDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerReportDto&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.previous, _this.previous) || other.previous == _this.previous)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.totals, _this.totals) || other.totals == _this.totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerReportDto;
  return Object.hash(runtimeType,_this.summary,_this.previous,_this.createdAt,_this.totals);
}

@override
String toString() {
  final _this = this as StorytellerReportDto;
  return 'StorytellerReportDto(summary: ${_this.summary}, previous: ${_this.previous}, createdAt: ${_this.createdAt}, totals: ${_this.totals})';
}


}

/// @nodoc
abstract mixin class $StorytellerReportDtoCopyWith<$Res>  {
  factory $StorytellerReportDtoCopyWith(StorytellerReportDto value, $Res Function(StorytellerReportDto) _then) = _$StorytellerReportDtoCopyWithImpl;
@useResult
$Res call({
 StorytellerQualityDto summary, StorytellerQualityDto? previous, String createdAt, StorytellerTotalsDto totals
});


$StorytellerQualityDtoCopyWith<$Res> get summary;$StorytellerQualityDtoCopyWith<$Res>? get previous;$StorytellerTotalsDtoCopyWith<$Res> get totals;

}
/// @nodoc
class _$StorytellerReportDtoCopyWithImpl<$Res>
    implements $StorytellerReportDtoCopyWith<$Res> {
  _$StorytellerReportDtoCopyWithImpl(this._self, this._then);

  final StorytellerReportDto _self;
  final $Res Function(StorytellerReportDto) _then;

/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? previous = freezed,Object? createdAt = null,Object? totals = null,}) {
  return _then(StorytellerReportDto(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as StorytellerQualityDto,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as StorytellerQualityDto?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as StorytellerTotalsDto,
  ));
}
/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerQualityDtoCopyWith<$Res> get summary {
  
  return $StorytellerQualityDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerQualityDtoCopyWith<$Res>? get previous {
    if (_self.previous == null) {
    return null;
  }

  return $StorytellerQualityDtoCopyWith<$Res>(_self.previous!, (value) {
    return _then(_self.copyWith(previous: value));
  });
}/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerTotalsDtoCopyWith<$Res> get totals {
  
  return $StorytellerTotalsDtoCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerReportDto].
extension StorytellerReportDtoPatterns on StorytellerReportDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerReportDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerReportDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerReportDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerReportDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerReportDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerReportDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StorytellerQualityDto summary,  StorytellerQualityDto? previous,  String createdAt,  StorytellerTotalsDto totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerReportDto() when $default != null:
return $default(_that.summary,_that.previous,_that.createdAt,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StorytellerQualityDto summary,  StorytellerQualityDto? previous,  String createdAt,  StorytellerTotalsDto totals)  $default,) {final _that = this;
switch (_that) {
case _StorytellerReportDto():
return $default(_that.summary,_that.previous,_that.createdAt,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StorytellerQualityDto summary,  StorytellerQualityDto? previous,  String createdAt,  StorytellerTotalsDto totals)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerReportDto() when $default != null:
return $default(_that.summary,_that.previous,_that.createdAt,_that.totals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerReportDto implements StorytellerReportDto {
  const _StorytellerReportDto({required this.summary, this.previous, required this.createdAt, required this.totals});
  factory _StorytellerReportDto.fromJson(Map<String, dynamic> json) => _$StorytellerReportDtoFromJson(json);

@override final  StorytellerQualityDto summary;
@override final  StorytellerQualityDto? previous;
@override final  String createdAt;
@override final  StorytellerTotalsDto totals;

/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerReportDtoCopyWith<_StorytellerReportDto> get copyWith => __$StorytellerReportDtoCopyWithImpl<_StorytellerReportDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerReportDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerReportDto&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.previous, previous) || other.previous == previous)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.totals, totals) || other.totals == totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,summary,previous,createdAt,totals);
}

@override
String toString() {
    return 'StorytellerReportDto(summary: $summary, previous: $previous, createdAt: $createdAt, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$StorytellerReportDtoCopyWith<$Res> implements $StorytellerReportDtoCopyWith<$Res> {
  factory _$StorytellerReportDtoCopyWith(_StorytellerReportDto value, $Res Function(_StorytellerReportDto) _then) = __$StorytellerReportDtoCopyWithImpl;
@override @useResult
$Res call({
 StorytellerQualityDto summary, StorytellerQualityDto? previous, String createdAt, StorytellerTotalsDto totals
});


@override $StorytellerQualityDtoCopyWith<$Res> get summary;@override $StorytellerQualityDtoCopyWith<$Res>? get previous;@override $StorytellerTotalsDtoCopyWith<$Res> get totals;

}
/// @nodoc
class __$StorytellerReportDtoCopyWithImpl<$Res>
    implements _$StorytellerReportDtoCopyWith<$Res> {
  __$StorytellerReportDtoCopyWithImpl(this._self, this._then);

  final _StorytellerReportDto _self;
  final $Res Function(_StorytellerReportDto) _then;

/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? previous = freezed,Object? createdAt = null,Object? totals = null,}) {
  return _then(_StorytellerReportDto(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as StorytellerQualityDto,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as StorytellerQualityDto?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as StorytellerTotalsDto,
  ));
}

/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerQualityDtoCopyWith<$Res> get summary {
  
  return $StorytellerQualityDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerQualityDtoCopyWith<$Res>? get previous {
    if (_self.previous == null) {
    return null;
  }

  return $StorytellerQualityDtoCopyWith<$Res>(_self.previous!, (value) {
    return _then(_self.copyWith(previous: value));
  });
}/// Create a copy of StorytellerReportDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerTotalsDtoCopyWith<$Res> get totals {
  
  return $StorytellerTotalsDtoCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$StorytellerScanProgressDto {

 int get processed; int get total;
/// Create a copy of StorytellerScanProgressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerScanProgressDtoCopyWith<StorytellerScanProgressDto> get copyWith => _$StorytellerScanProgressDtoCopyWithImpl<StorytellerScanProgressDto>(this as StorytellerScanProgressDto, _$identity);

  /// Serializes this StorytellerScanProgressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerScanProgressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerScanProgressDto&&(identical(other.processed, _this.processed) || other.processed == _this.processed)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerScanProgressDto;
  return Object.hash(runtimeType,_this.processed,_this.total);
}

@override
String toString() {
  final _this = this as StorytellerScanProgressDto;
  return 'StorytellerScanProgressDto(processed: ${_this.processed}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $StorytellerScanProgressDtoCopyWith<$Res>  {
  factory $StorytellerScanProgressDtoCopyWith(StorytellerScanProgressDto value, $Res Function(StorytellerScanProgressDto) _then) = _$StorytellerScanProgressDtoCopyWithImpl;
@useResult
$Res call({
 int processed, int total
});




}
/// @nodoc
class _$StorytellerScanProgressDtoCopyWithImpl<$Res>
    implements $StorytellerScanProgressDtoCopyWith<$Res> {
  _$StorytellerScanProgressDtoCopyWithImpl(this._self, this._then);

  final StorytellerScanProgressDto _self;
  final $Res Function(StorytellerScanProgressDto) _then;

/// Create a copy of StorytellerScanProgressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? processed = null,Object? total = null,}) {
  return _then(StorytellerScanProgressDto(
processed: null == processed ? _self.processed : processed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerScanProgressDto].
extension StorytellerScanProgressDtoPatterns on StorytellerScanProgressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerScanProgressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerScanProgressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerScanProgressDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerScanProgressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerScanProgressDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerScanProgressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int processed,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerScanProgressDto() when $default != null:
return $default(_that.processed,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int processed,  int total)  $default,) {final _that = this;
switch (_that) {
case _StorytellerScanProgressDto():
return $default(_that.processed,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int processed,  int total)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerScanProgressDto() when $default != null:
return $default(_that.processed,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerScanProgressDto implements StorytellerScanProgressDto {
  const _StorytellerScanProgressDto({required this.processed, required this.total});
  factory _StorytellerScanProgressDto.fromJson(Map<String, dynamic> json) => _$StorytellerScanProgressDtoFromJson(json);

@override final  int processed;
@override final  int total;

/// Create a copy of StorytellerScanProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerScanProgressDtoCopyWith<_StorytellerScanProgressDto> get copyWith => __$StorytellerScanProgressDtoCopyWithImpl<_StorytellerScanProgressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerScanProgressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerScanProgressDto&&(identical(other.processed, processed) || other.processed == processed)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,processed,total);
}

@override
String toString() {
    return 'StorytellerScanProgressDto(processed: $processed, total: $total)';
}


}

/// @nodoc
abstract mixin class _$StorytellerScanProgressDtoCopyWith<$Res> implements $StorytellerScanProgressDtoCopyWith<$Res> {
  factory _$StorytellerScanProgressDtoCopyWith(_StorytellerScanProgressDto value, $Res Function(_StorytellerScanProgressDto) _then) = __$StorytellerScanProgressDtoCopyWithImpl;
@override @useResult
$Res call({
 int processed, int total
});




}
/// @nodoc
class __$StorytellerScanProgressDtoCopyWithImpl<$Res>
    implements _$StorytellerScanProgressDtoCopyWith<$Res> {
  __$StorytellerScanProgressDtoCopyWithImpl(this._self, this._then);

  final _StorytellerScanProgressDto _self;
  final $Res Function(_StorytellerScanProgressDto) _then;

/// Create a copy of StorytellerScanProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? processed = null,Object? total = null,}) {
  return _then(_StorytellerScanProgressDto(
processed: null == processed ? _self.processed : processed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StorytellerScanDto {

 bool get running; StorytellerScanProgressDto? get progress;
/// Create a copy of StorytellerScanDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerScanDtoCopyWith<StorytellerScanDto> get copyWith => _$StorytellerScanDtoCopyWithImpl<StorytellerScanDto>(this as StorytellerScanDto, _$identity);

  /// Serializes this StorytellerScanDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerScanDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerScanDto&&(identical(other.running, _this.running) || other.running == _this.running)&&(identical(other.progress, _this.progress) || other.progress == _this.progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerScanDto;
  return Object.hash(runtimeType,_this.running,_this.progress);
}

@override
String toString() {
  final _this = this as StorytellerScanDto;
  return 'StorytellerScanDto(running: ${_this.running}, progress: ${_this.progress})';
}


}

/// @nodoc
abstract mixin class $StorytellerScanDtoCopyWith<$Res>  {
  factory $StorytellerScanDtoCopyWith(StorytellerScanDto value, $Res Function(StorytellerScanDto) _then) = _$StorytellerScanDtoCopyWithImpl;
@useResult
$Res call({
 bool running, StorytellerScanProgressDto? progress
});


$StorytellerScanProgressDtoCopyWith<$Res>? get progress;

}
/// @nodoc
class _$StorytellerScanDtoCopyWithImpl<$Res>
    implements $StorytellerScanDtoCopyWith<$Res> {
  _$StorytellerScanDtoCopyWithImpl(this._self, this._then);

  final StorytellerScanDto _self;
  final $Res Function(StorytellerScanDto) _then;

/// Create a copy of StorytellerScanDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? running = null,Object? progress = freezed,}) {
  return _then(StorytellerScanDto(
running: null == running ? _self.running : running // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as StorytellerScanProgressDto?,
  ));
}
/// Create a copy of StorytellerScanDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerScanProgressDtoCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $StorytellerScanProgressDtoCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerScanDto].
extension StorytellerScanDtoPatterns on StorytellerScanDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerScanDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerScanDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerScanDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerScanDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerScanDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerScanDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool running,  StorytellerScanProgressDto? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerScanDto() when $default != null:
return $default(_that.running,_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool running,  StorytellerScanProgressDto? progress)  $default,) {final _that = this;
switch (_that) {
case _StorytellerScanDto():
return $default(_that.running,_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool running,  StorytellerScanProgressDto? progress)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerScanDto() when $default != null:
return $default(_that.running,_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerScanDto implements StorytellerScanDto {
  const _StorytellerScanDto({required this.running, this.progress});
  factory _StorytellerScanDto.fromJson(Map<String, dynamic> json) => _$StorytellerScanDtoFromJson(json);

@override final  bool running;
@override final  StorytellerScanProgressDto? progress;

/// Create a copy of StorytellerScanDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerScanDtoCopyWith<_StorytellerScanDto> get copyWith => __$StorytellerScanDtoCopyWithImpl<_StorytellerScanDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerScanDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerScanDto&&(identical(other.running, running) || other.running == running)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,running,progress);
}

@override
String toString() {
    return 'StorytellerScanDto(running: $running, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$StorytellerScanDtoCopyWith<$Res> implements $StorytellerScanDtoCopyWith<$Res> {
  factory _$StorytellerScanDtoCopyWith(_StorytellerScanDto value, $Res Function(_StorytellerScanDto) _then) = __$StorytellerScanDtoCopyWithImpl;
@override @useResult
$Res call({
 bool running, StorytellerScanProgressDto? progress
});


@override $StorytellerScanProgressDtoCopyWith<$Res>? get progress;

}
/// @nodoc
class __$StorytellerScanDtoCopyWithImpl<$Res>
    implements _$StorytellerScanDtoCopyWith<$Res> {
  __$StorytellerScanDtoCopyWithImpl(this._self, this._then);

  final _StorytellerScanDto _self;
  final $Res Function(_StorytellerScanDto) _then;

/// Create a copy of StorytellerScanDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? running = null,Object? progress = freezed,}) {
  return _then(_StorytellerScanDto(
running: null == running ? _self.running : running // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as StorytellerScanProgressDto?,
  ));
}

/// Create a copy of StorytellerScanDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerScanProgressDtoCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $StorytellerScanProgressDtoCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// @nodoc
mixin _$StorytellerLogLevelDto {

 String get level;
/// Create a copy of StorytellerLogLevelDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerLogLevelDtoCopyWith<StorytellerLogLevelDto> get copyWith => _$StorytellerLogLevelDtoCopyWithImpl<StorytellerLogLevelDto>(this as StorytellerLogLevelDto, _$identity);

  /// Serializes this StorytellerLogLevelDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerLogLevelDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerLogLevelDto&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerLogLevelDto;
  return Object.hash(runtimeType,_this.level);
}

@override
String toString() {
  final _this = this as StorytellerLogLevelDto;
  return 'StorytellerLogLevelDto(level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $StorytellerLogLevelDtoCopyWith<$Res>  {
  factory $StorytellerLogLevelDtoCopyWith(StorytellerLogLevelDto value, $Res Function(StorytellerLogLevelDto) _then) = _$StorytellerLogLevelDtoCopyWithImpl;
@useResult
$Res call({
 String level
});




}
/// @nodoc
class _$StorytellerLogLevelDtoCopyWithImpl<$Res>
    implements $StorytellerLogLevelDtoCopyWith<$Res> {
  _$StorytellerLogLevelDtoCopyWithImpl(this._self, this._then);

  final StorytellerLogLevelDto _self;
  final $Res Function(StorytellerLogLevelDto) _then;

/// Create a copy of StorytellerLogLevelDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,}) {
  return _then(StorytellerLogLevelDto(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerLogLevelDto].
extension StorytellerLogLevelDtoPatterns on StorytellerLogLevelDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerLogLevelDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerLogLevelDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerLogLevelDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerLogLevelDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerLogLevelDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerLogLevelDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerLogLevelDto() when $default != null:
return $default(_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String level)  $default,) {final _that = this;
switch (_that) {
case _StorytellerLogLevelDto():
return $default(_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String level)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerLogLevelDto() when $default != null:
return $default(_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerLogLevelDto implements StorytellerLogLevelDto {
  const _StorytellerLogLevelDto({required this.level});
  factory _StorytellerLogLevelDto.fromJson(Map<String, dynamic> json) => _$StorytellerLogLevelDtoFromJson(json);

@override final  String level;

/// Create a copy of StorytellerLogLevelDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerLogLevelDtoCopyWith<_StorytellerLogLevelDto> get copyWith => __$StorytellerLogLevelDtoCopyWithImpl<_StorytellerLogLevelDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerLogLevelDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerLogLevelDto&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level);
}

@override
String toString() {
    return 'StorytellerLogLevelDto(level: $level)';
}


}

/// @nodoc
abstract mixin class _$StorytellerLogLevelDtoCopyWith<$Res> implements $StorytellerLogLevelDtoCopyWith<$Res> {
  factory _$StorytellerLogLevelDtoCopyWith(_StorytellerLogLevelDto value, $Res Function(_StorytellerLogLevelDto) _then) = __$StorytellerLogLevelDtoCopyWithImpl;
@override @useResult
$Res call({
 String level
});




}
/// @nodoc
class __$StorytellerLogLevelDtoCopyWithImpl<$Res>
    implements _$StorytellerLogLevelDtoCopyWith<$Res> {
  __$StorytellerLogLevelDtoCopyWithImpl(this._self, this._then);

  final _StorytellerLogLevelDto _self;
  final $Res Function(_StorytellerLogLevelDto) _then;

/// Create a copy of StorytellerLogLevelDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,}) {
  return _then(_StorytellerLogLevelDto(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
