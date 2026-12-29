// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_progress_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsMediaProgressDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? get libraryItemId;@JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic) String? get itemId;@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? get episodeId;@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) double get currentTime;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;@JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic) double? get progress;@JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic) bool get isFinished;@JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic) bool get hideFromContinueListening;@JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic) String? get ebookLocation;@JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic) double? get ebookProgress;@JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic) int? get startedAt;@JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic) int? get finishedAt;@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? get lastUpdate;@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? get updatedAt;
/// Create a copy of AbsMediaProgressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsMediaProgressDtoCopyWith<AbsMediaProgressDto> get copyWith => _$AbsMediaProgressDtoCopyWithImpl<AbsMediaProgressDto>(this as AbsMediaProgressDto, _$identity);

  /// Serializes this AbsMediaProgressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsMediaProgressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsMediaProgressDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.currentTime, _this.currentTime) || other.currentTime == _this.currentTime)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.isFinished, _this.isFinished) || other.isFinished == _this.isFinished)&&(identical(other.hideFromContinueListening, _this.hideFromContinueListening) || other.hideFromContinueListening == _this.hideFromContinueListening)&&(identical(other.ebookLocation, _this.ebookLocation) || other.ebookLocation == _this.ebookLocation)&&(identical(other.ebookProgress, _this.ebookProgress) || other.ebookProgress == _this.ebookProgress)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.finishedAt, _this.finishedAt) || other.finishedAt == _this.finishedAt)&&(identical(other.lastUpdate, _this.lastUpdate) || other.lastUpdate == _this.lastUpdate)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsMediaProgressDto;
  return Object.hash(runtimeType,_this.id,_this.libraryItemId,_this.itemId,_this.episodeId,_this.currentTime,_this.duration,_this.progress,_this.isFinished,_this.hideFromContinueListening,_this.ebookLocation,_this.ebookProgress,_this.startedAt,_this.finishedAt,_this.lastUpdate,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AbsMediaProgressDto;
  return 'AbsMediaProgressDto(id: ${_this.id}, libraryItemId: ${_this.libraryItemId}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, currentTime: ${_this.currentTime}, duration: ${_this.duration}, progress: ${_this.progress}, isFinished: ${_this.isFinished}, hideFromContinueListening: ${_this.hideFromContinueListening}, ebookLocation: ${_this.ebookLocation}, ebookProgress: ${_this.ebookProgress}, startedAt: ${_this.startedAt}, finishedAt: ${_this.finishedAt}, lastUpdate: ${_this.lastUpdate}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AbsMediaProgressDtoCopyWith<$Res>  {
  factory $AbsMediaProgressDtoCopyWith(AbsMediaProgressDto value, $Res Function(AbsMediaProgressDto) _then) = _$AbsMediaProgressDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic) String? itemId,@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) double currentTime,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic) double? progress,@JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic) bool isFinished,@JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic) bool hideFromContinueListening,@JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic) String? ebookLocation,@JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic) double? ebookProgress,@JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic) int? startedAt,@JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic) int? finishedAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt
});




}
/// @nodoc
class _$AbsMediaProgressDtoCopyWithImpl<$Res>
    implements $AbsMediaProgressDtoCopyWith<$Res> {
  _$AbsMediaProgressDtoCopyWithImpl(this._self, this._then);

  final AbsMediaProgressDto _self;
  final $Res Function(AbsMediaProgressDto) _then;

/// Create a copy of AbsMediaProgressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryItemId = freezed,Object? itemId = freezed,Object? episodeId = freezed,Object? currentTime = null,Object? duration = null,Object? progress = freezed,Object? isFinished = null,Object? hideFromContinueListening = null,Object? ebookLocation = freezed,Object? ebookProgress = freezed,Object? startedAt = freezed,Object? finishedAt = freezed,Object? lastUpdate = freezed,Object? updatedAt = freezed,}) {
  return _then(AbsMediaProgressDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,hideFromContinueListening: null == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool,ebookLocation: freezed == ebookLocation ? _self.ebookLocation : ebookLocation // ignore: cast_nullable_to_non_nullable
as String?,ebookProgress: freezed == ebookProgress ? _self.ebookProgress : ebookProgress // ignore: cast_nullable_to_non_nullable
as double?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as int?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsMediaProgressDto].
extension AbsMediaProgressDtoPatterns on AbsMediaProgressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsMediaProgressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsMediaProgressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsMediaProgressDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsMediaProgressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsMediaProgressDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsMediaProgressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic)  String? itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic)  double currentTime, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic)  double? progress, @JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic)  bool isFinished, @JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic)  bool hideFromContinueListening, @JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic)  String? ebookLocation, @JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic)  double? ebookProgress, @JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic)  int? startedAt, @JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic)  int? finishedAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsMediaProgressDto() when $default != null:
return $default(_that.id,_that.libraryItemId,_that.itemId,_that.episodeId,_that.currentTime,_that.duration,_that.progress,_that.isFinished,_that.hideFromContinueListening,_that.ebookLocation,_that.ebookProgress,_that.startedAt,_that.finishedAt,_that.lastUpdate,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic)  String? itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic)  double currentTime, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic)  double? progress, @JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic)  bool isFinished, @JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic)  bool hideFromContinueListening, @JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic)  String? ebookLocation, @JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic)  double? ebookProgress, @JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic)  int? startedAt, @JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic)  int? finishedAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AbsMediaProgressDto():
return $default(_that.id,_that.libraryItemId,_that.itemId,_that.episodeId,_that.currentTime,_that.duration,_that.progress,_that.isFinished,_that.hideFromContinueListening,_that.ebookLocation,_that.ebookProgress,_that.startedAt,_that.finishedAt,_that.lastUpdate,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic)  String? itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic)  double currentTime, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic)  double? progress, @JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic)  bool isFinished, @JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic)  bool hideFromContinueListening, @JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic)  String? ebookLocation, @JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic)  double? ebookProgress, @JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic)  int? startedAt, @JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic)  int? finishedAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AbsMediaProgressDto() when $default != null:
return $default(_that.id,_that.libraryItemId,_that.itemId,_that.episodeId,_that.currentTime,_that.duration,_that.progress,_that.isFinished,_that.hideFromContinueListening,_that.ebookLocation,_that.ebookProgress,_that.startedAt,_that.finishedAt,_that.lastUpdate,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsMediaProgressDto implements AbsMediaProgressDto {
  const _AbsMediaProgressDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) this.libraryItemId, @JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic) this.itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) this.episodeId, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) this.currentTime = 0, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0, @JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic) this.progress, @JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic) this.isFinished = false, @JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic) this.hideFromContinueListening = false, @JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic) this.ebookLocation, @JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic) this.ebookProgress, @JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic) this.startedAt, @JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic) this.finishedAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) this.lastUpdate, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) this.updatedAt});
  factory _AbsMediaProgressDto.fromJson(Map<String, dynamic> json) => _$AbsMediaProgressDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) final  String? libraryItemId;
@override@JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic) final  String? itemId;
@override@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) final  String? episodeId;
@override@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) final  double currentTime;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;
@override@JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic) final  double? progress;
@override@JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic) final  bool isFinished;
@override@JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic) final  bool hideFromContinueListening;
@override@JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic) final  String? ebookLocation;
@override@JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic) final  double? ebookProgress;
@override@JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic) final  int? startedAt;
@override@JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic) final  int? finishedAt;
@override@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) final  int? lastUpdate;
@override@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) final  int? updatedAt;

/// Create a copy of AbsMediaProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsMediaProgressDtoCopyWith<_AbsMediaProgressDto> get copyWith => __$AbsMediaProgressDtoCopyWithImpl<_AbsMediaProgressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsMediaProgressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsMediaProgressDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished)&&(identical(other.hideFromContinueListening, hideFromContinueListening) || other.hideFromContinueListening == hideFromContinueListening)&&(identical(other.ebookLocation, ebookLocation) || other.ebookLocation == ebookLocation)&&(identical(other.ebookProgress, ebookProgress) || other.ebookProgress == ebookProgress)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.lastUpdate, lastUpdate) || other.lastUpdate == lastUpdate)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryItemId,itemId,episodeId,currentTime,duration,progress,isFinished,hideFromContinueListening,ebookLocation,ebookProgress,startedAt,finishedAt,lastUpdate,updatedAt);
}

@override
String toString() {
    return 'AbsMediaProgressDto(id: $id, libraryItemId: $libraryItemId, itemId: $itemId, episodeId: $episodeId, currentTime: $currentTime, duration: $duration, progress: $progress, isFinished: $isFinished, hideFromContinueListening: $hideFromContinueListening, ebookLocation: $ebookLocation, ebookProgress: $ebookProgress, startedAt: $startedAt, finishedAt: $finishedAt, lastUpdate: $lastUpdate, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AbsMediaProgressDtoCopyWith<$Res> implements $AbsMediaProgressDtoCopyWith<$Res> {
  factory _$AbsMediaProgressDtoCopyWith(_AbsMediaProgressDto value, $Res Function(_AbsMediaProgressDto) _then) = __$AbsMediaProgressDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'itemId', fromJson: jsonStringFromDynamic) String? itemId,@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) double currentTime,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'progress', fromJson: jsonDoubleFromDynamic) double? progress,@JsonKey(name: 'isFinished', fromJson: jsonBoolRequiredFromDynamic) bool isFinished,@JsonKey(name: 'hideFromContinueListening', fromJson: jsonBoolRequiredFromDynamic) bool hideFromContinueListening,@JsonKey(name: 'ebookLocation', fromJson: jsonStringFromDynamic) String? ebookLocation,@JsonKey(name: 'ebookProgress', fromJson: jsonDoubleFromDynamic) double? ebookProgress,@JsonKey(name: 'startedAt', fromJson: jsonIntFromDynamic) int? startedAt,@JsonKey(name: 'finishedAt', fromJson: jsonIntFromDynamic) int? finishedAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt
});




}
/// @nodoc
class __$AbsMediaProgressDtoCopyWithImpl<$Res>
    implements _$AbsMediaProgressDtoCopyWith<$Res> {
  __$AbsMediaProgressDtoCopyWithImpl(this._self, this._then);

  final _AbsMediaProgressDto _self;
  final $Res Function(_AbsMediaProgressDto) _then;

/// Create a copy of AbsMediaProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryItemId = freezed,Object? itemId = freezed,Object? episodeId = freezed,Object? currentTime = null,Object? duration = null,Object? progress = freezed,Object? isFinished = null,Object? hideFromContinueListening = null,Object? ebookLocation = freezed,Object? ebookProgress = freezed,Object? startedAt = freezed,Object? finishedAt = freezed,Object? lastUpdate = freezed,Object? updatedAt = freezed,}) {
  return _then(_AbsMediaProgressDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,hideFromContinueListening: null == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool,ebookLocation: freezed == ebookLocation ? _self.ebookLocation : ebookLocation // ignore: cast_nullable_to_non_nullable
as String?,ebookProgress: freezed == ebookProgress ? _self.ebookProgress : ebookProgress // ignore: cast_nullable_to_non_nullable
as double?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as int?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsMediaProgressResponseDto {

@JsonKey(name: 'mediaProgress') List<AbsMediaProgressDto> get mediaProgress;
/// Create a copy of AbsMediaProgressResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsMediaProgressResponseDtoCopyWith<AbsMediaProgressResponseDto> get copyWith => _$AbsMediaProgressResponseDtoCopyWithImpl<AbsMediaProgressResponseDto>(this as AbsMediaProgressResponseDto, _$identity);

  /// Serializes this AbsMediaProgressResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsMediaProgressResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsMediaProgressResponseDto&&const DeepCollectionEquality().equals(other.mediaProgress, _this.mediaProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsMediaProgressResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.mediaProgress));
}

@override
String toString() {
  final _this = this as AbsMediaProgressResponseDto;
  return 'AbsMediaProgressResponseDto(mediaProgress: ${_this.mediaProgress})';
}


}

/// @nodoc
abstract mixin class $AbsMediaProgressResponseDtoCopyWith<$Res>  {
  factory $AbsMediaProgressResponseDtoCopyWith(AbsMediaProgressResponseDto value, $Res Function(AbsMediaProgressResponseDto) _then) = _$AbsMediaProgressResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'mediaProgress') List<AbsMediaProgressDto> mediaProgress
});




}
/// @nodoc
class _$AbsMediaProgressResponseDtoCopyWithImpl<$Res>
    implements $AbsMediaProgressResponseDtoCopyWith<$Res> {
  _$AbsMediaProgressResponseDtoCopyWithImpl(this._self, this._then);

  final AbsMediaProgressResponseDto _self;
  final $Res Function(AbsMediaProgressResponseDto) _then;

/// Create a copy of AbsMediaProgressResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mediaProgress = null,}) {
  return _then(AbsMediaProgressResponseDto(
mediaProgress: null == mediaProgress ? _self.mediaProgress : mediaProgress // ignore: cast_nullable_to_non_nullable
as List<AbsMediaProgressDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsMediaProgressResponseDto].
extension AbsMediaProgressResponseDtoPatterns on AbsMediaProgressResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsMediaProgressResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsMediaProgressResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsMediaProgressResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsMediaProgressResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsMediaProgressResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsMediaProgressResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'mediaProgress')  List<AbsMediaProgressDto> mediaProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsMediaProgressResponseDto() when $default != null:
return $default(_that.mediaProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'mediaProgress')  List<AbsMediaProgressDto> mediaProgress)  $default,) {final _that = this;
switch (_that) {
case _AbsMediaProgressResponseDto():
return $default(_that.mediaProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'mediaProgress')  List<AbsMediaProgressDto> mediaProgress)?  $default,) {final _that = this;
switch (_that) {
case _AbsMediaProgressResponseDto() when $default != null:
return $default(_that.mediaProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsMediaProgressResponseDto implements AbsMediaProgressResponseDto {
  const _AbsMediaProgressResponseDto({@JsonKey(name: 'mediaProgress')  List<AbsMediaProgressDto> mediaProgress = const <AbsMediaProgressDto>[]}): _mediaProgress = mediaProgress;
  factory _AbsMediaProgressResponseDto.fromJson(Map<String, dynamic> json) => _$AbsMediaProgressResponseDtoFromJson(json);

 final  List<AbsMediaProgressDto> _mediaProgress;
@override@JsonKey(name: 'mediaProgress') List<AbsMediaProgressDto> get mediaProgress {
  if (_mediaProgress is EqualUnmodifiableListView) return _mediaProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mediaProgress);
}


/// Create a copy of AbsMediaProgressResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsMediaProgressResponseDtoCopyWith<_AbsMediaProgressResponseDto> get copyWith => __$AbsMediaProgressResponseDtoCopyWithImpl<_AbsMediaProgressResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsMediaProgressResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsMediaProgressResponseDto&&const DeepCollectionEquality().equals(other.mediaProgress, _mediaProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_mediaProgress));
}

@override
String toString() {
    return 'AbsMediaProgressResponseDto(mediaProgress: $mediaProgress)';
}


}

/// @nodoc
abstract mixin class _$AbsMediaProgressResponseDtoCopyWith<$Res> implements $AbsMediaProgressResponseDtoCopyWith<$Res> {
  factory _$AbsMediaProgressResponseDtoCopyWith(_AbsMediaProgressResponseDto value, $Res Function(_AbsMediaProgressResponseDto) _then) = __$AbsMediaProgressResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'mediaProgress') List<AbsMediaProgressDto> mediaProgress
});




}
/// @nodoc
class __$AbsMediaProgressResponseDtoCopyWithImpl<$Res>
    implements _$AbsMediaProgressResponseDtoCopyWith<$Res> {
  __$AbsMediaProgressResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsMediaProgressResponseDto _self;
  final $Res Function(_AbsMediaProgressResponseDto) _then;

/// Create a copy of AbsMediaProgressResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mediaProgress = null,}) {
  return _then(_AbsMediaProgressResponseDto(
mediaProgress: null == mediaProgress ? _self._mediaProgress : mediaProgress // ignore: cast_nullable_to_non_nullable
as List<AbsMediaProgressDto>,
  ));
}


}

// dart format on
