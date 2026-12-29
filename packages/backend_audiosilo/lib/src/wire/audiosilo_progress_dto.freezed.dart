// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_progress_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloProgressDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) double get position;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;@JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic) bool get finished;@JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic) double? get playbackSpeed;@JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic) int get version;@JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic) String? get deviceId;@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? get updatedAt;@JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic) String? get startedAt;@JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic) String? get finishedAt;
/// Create a copy of AudioSiloProgressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloProgressDtoCopyWith<AudioSiloProgressDto> get copyWith => _$AudioSiloProgressDtoCopyWithImpl<AudioSiloProgressDto>(this as AudioSiloProgressDto, _$identity);

  /// Serializes this AudioSiloProgressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloProgressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloProgressDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.finished, _this.finished) || other.finished == _this.finished)&&(identical(other.playbackSpeed, _this.playbackSpeed) || other.playbackSpeed == _this.playbackSpeed)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.finishedAt, _this.finishedAt) || other.finishedAt == _this.finishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloProgressDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.position,_this.duration,_this.finished,_this.playbackSpeed,_this.version,_this.deviceId,_this.updatedAt,_this.startedAt,_this.finishedAt);
}

@override
String toString() {
  final _this = this as AudioSiloProgressDto;
  return 'AudioSiloProgressDto(libraryId: ${_this.libraryId}, path: ${_this.path}, position: ${_this.position}, duration: ${_this.duration}, finished: ${_this.finished}, playbackSpeed: ${_this.playbackSpeed}, version: ${_this.version}, deviceId: ${_this.deviceId}, updatedAt: ${_this.updatedAt}, startedAt: ${_this.startedAt}, finishedAt: ${_this.finishedAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloProgressDtoCopyWith<$Res>  {
  factory $AudioSiloProgressDtoCopyWith(AudioSiloProgressDto value, $Res Function(AudioSiloProgressDto) _then) = _$AudioSiloProgressDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) double position,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic) bool finished,@JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic) double? playbackSpeed,@JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic) int version,@JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic) String? deviceId,@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? updatedAt,@JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic) String? startedAt,@JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic) String? finishedAt
});




}
/// @nodoc
class _$AudioSiloProgressDtoCopyWithImpl<$Res>
    implements $AudioSiloProgressDtoCopyWith<$Res> {
  _$AudioSiloProgressDtoCopyWithImpl(this._self, this._then);

  final AudioSiloProgressDto _self;
  final $Res Function(AudioSiloProgressDto) _then;

/// Create a copy of AudioSiloProgressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? position = null,Object? duration = null,Object? finished = null,Object? playbackSpeed = freezed,Object? version = null,Object? deviceId = freezed,Object? updatedAt = freezed,Object? startedAt = freezed,Object? finishedAt = freezed,}) {
  return _then(AudioSiloProgressDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,playbackSpeed: freezed == playbackSpeed ? _self.playbackSpeed : playbackSpeed // ignore: cast_nullable_to_non_nullable
as double?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloProgressDto].
extension AudioSiloProgressDtoPatterns on AudioSiloProgressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloProgressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloProgressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloProgressDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloProgressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloProgressDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloProgressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic)  double position, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic)  bool finished, @JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic)  double? playbackSpeed, @JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic)  int version, @JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic)  String? deviceId, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic)  String? updatedAt, @JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic)  String? startedAt, @JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic)  String? finishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloProgressDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.position,_that.duration,_that.finished,_that.playbackSpeed,_that.version,_that.deviceId,_that.updatedAt,_that.startedAt,_that.finishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic)  double position, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic)  bool finished, @JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic)  double? playbackSpeed, @JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic)  int version, @JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic)  String? deviceId, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic)  String? updatedAt, @JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic)  String? startedAt, @JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic)  String? finishedAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloProgressDto():
return $default(_that.libraryId,_that.path,_that.position,_that.duration,_that.finished,_that.playbackSpeed,_that.version,_that.deviceId,_that.updatedAt,_that.startedAt,_that.finishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic)  double position, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic)  bool finished, @JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic)  double? playbackSpeed, @JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic)  int version, @JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic)  String? deviceId, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic)  String? updatedAt, @JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic)  String? startedAt, @JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic)  String? finishedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloProgressDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.position,_that.duration,_that.finished,_that.playbackSpeed,_that.version,_that.deviceId,_that.updatedAt,_that.startedAt,_that.finishedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloProgressDto implements AudioSiloProgressDto {
  const _AudioSiloProgressDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) this.position = 0, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0, @JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic) this.finished = false, @JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic) this.playbackSpeed, @JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic) this.version = 0, @JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic) this.deviceId, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) this.updatedAt, @JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic) this.startedAt, @JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic) this.finishedAt});
  factory _AudioSiloProgressDto.fromJson(Map<String, dynamic> json) => _$AudioSiloProgressDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
@override@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) final  double position;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;
@override@JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic) final  bool finished;
@override@JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic) final  double? playbackSpeed;
@override@JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic) final  int version;
@override@JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic) final  String? deviceId;
@override@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) final  String? updatedAt;
@override@JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic) final  String? startedAt;
@override@JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic) final  String? finishedAt;

/// Create a copy of AudioSiloProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloProgressDtoCopyWith<_AudioSiloProgressDto> get copyWith => __$AudioSiloProgressDtoCopyWithImpl<_AudioSiloProgressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloProgressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloProgressDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.playbackSpeed, playbackSpeed) || other.playbackSpeed == playbackSpeed)&&(identical(other.version, version) || other.version == version)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,position,duration,finished,playbackSpeed,version,deviceId,updatedAt,startedAt,finishedAt);
}

@override
String toString() {
    return 'AudioSiloProgressDto(libraryId: $libraryId, path: $path, position: $position, duration: $duration, finished: $finished, playbackSpeed: $playbackSpeed, version: $version, deviceId: $deviceId, updatedAt: $updatedAt, startedAt: $startedAt, finishedAt: $finishedAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloProgressDtoCopyWith<$Res> implements $AudioSiloProgressDtoCopyWith<$Res> {
  factory _$AudioSiloProgressDtoCopyWith(_AudioSiloProgressDto value, $Res Function(_AudioSiloProgressDto) _then) = __$AudioSiloProgressDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) double position,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'finished', fromJson: jsonBoolRequiredFromDynamic) bool finished,@JsonKey(name: 'playback_speed', fromJson: jsonDoubleFromDynamic) double? playbackSpeed,@JsonKey(name: 'version', fromJson: jsonIntRequiredFromDynamic) int version,@JsonKey(name: 'device_id', fromJson: jsonStringFromDynamic) String? deviceId,@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? updatedAt,@JsonKey(name: 'started_at', fromJson: jsonStringFromDynamic) String? startedAt,@JsonKey(name: 'finished_at', fromJson: jsonStringFromDynamic) String? finishedAt
});




}
/// @nodoc
class __$AudioSiloProgressDtoCopyWithImpl<$Res>
    implements _$AudioSiloProgressDtoCopyWith<$Res> {
  __$AudioSiloProgressDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloProgressDto _self;
  final $Res Function(_AudioSiloProgressDto) _then;

/// Create a copy of AudioSiloProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? position = null,Object? duration = null,Object? finished = null,Object? playbackSpeed = freezed,Object? version = null,Object? deviceId = freezed,Object? updatedAt = freezed,Object? startedAt = freezed,Object? finishedAt = freezed,}) {
  return _then(_AudioSiloProgressDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,playbackSpeed: freezed == playbackSpeed ? _self.playbackSpeed : playbackSpeed // ignore: cast_nullable_to_non_nullable
as double?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloProgressSingleResponseDto {

@JsonKey(name: 'progress') AudioSiloProgressDto? get progress;
/// Create a copy of AudioSiloProgressSingleResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloProgressSingleResponseDtoCopyWith<AudioSiloProgressSingleResponseDto> get copyWith => _$AudioSiloProgressSingleResponseDtoCopyWithImpl<AudioSiloProgressSingleResponseDto>(this as AudioSiloProgressSingleResponseDto, _$identity);

  /// Serializes this AudioSiloProgressSingleResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloProgressSingleResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloProgressSingleResponseDto&&(identical(other.progress, _this.progress) || other.progress == _this.progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloProgressSingleResponseDto;
  return Object.hash(runtimeType,_this.progress);
}

@override
String toString() {
  final _this = this as AudioSiloProgressSingleResponseDto;
  return 'AudioSiloProgressSingleResponseDto(progress: ${_this.progress})';
}


}

/// @nodoc
abstract mixin class $AudioSiloProgressSingleResponseDtoCopyWith<$Res>  {
  factory $AudioSiloProgressSingleResponseDtoCopyWith(AudioSiloProgressSingleResponseDto value, $Res Function(AudioSiloProgressSingleResponseDto) _then) = _$AudioSiloProgressSingleResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'progress') AudioSiloProgressDto? progress
});


$AudioSiloProgressDtoCopyWith<$Res>? get progress;

}
/// @nodoc
class _$AudioSiloProgressSingleResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloProgressSingleResponseDtoCopyWith<$Res> {
  _$AudioSiloProgressSingleResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloProgressSingleResponseDto _self;
  final $Res Function(AudioSiloProgressSingleResponseDto) _then;

/// Create a copy of AudioSiloProgressSingleResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progress = freezed,}) {
  return _then(AudioSiloProgressSingleResponseDto(
progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as AudioSiloProgressDto?,
  ));
}
/// Create a copy of AudioSiloProgressSingleResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloProgressDtoCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $AudioSiloProgressDtoCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloProgressSingleResponseDto].
extension AudioSiloProgressSingleResponseDtoPatterns on AudioSiloProgressSingleResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloProgressSingleResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloProgressSingleResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloProgressSingleResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloProgressSingleResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloProgressSingleResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloProgressSingleResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'progress')  AudioSiloProgressDto? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloProgressSingleResponseDto() when $default != null:
return $default(_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'progress')  AudioSiloProgressDto? progress)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloProgressSingleResponseDto():
return $default(_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'progress')  AudioSiloProgressDto? progress)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloProgressSingleResponseDto() when $default != null:
return $default(_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloProgressSingleResponseDto implements AudioSiloProgressSingleResponseDto {
  const _AudioSiloProgressSingleResponseDto({@JsonKey(name: 'progress') this.progress});
  factory _AudioSiloProgressSingleResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloProgressSingleResponseDtoFromJson(json);

@override@JsonKey(name: 'progress') final  AudioSiloProgressDto? progress;

/// Create a copy of AudioSiloProgressSingleResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloProgressSingleResponseDtoCopyWith<_AudioSiloProgressSingleResponseDto> get copyWith => __$AudioSiloProgressSingleResponseDtoCopyWithImpl<_AudioSiloProgressSingleResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloProgressSingleResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloProgressSingleResponseDto&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,progress);
}

@override
String toString() {
    return 'AudioSiloProgressSingleResponseDto(progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloProgressSingleResponseDtoCopyWith<$Res> implements $AudioSiloProgressSingleResponseDtoCopyWith<$Res> {
  factory _$AudioSiloProgressSingleResponseDtoCopyWith(_AudioSiloProgressSingleResponseDto value, $Res Function(_AudioSiloProgressSingleResponseDto) _then) = __$AudioSiloProgressSingleResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'progress') AudioSiloProgressDto? progress
});


@override $AudioSiloProgressDtoCopyWith<$Res>? get progress;

}
/// @nodoc
class __$AudioSiloProgressSingleResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloProgressSingleResponseDtoCopyWith<$Res> {
  __$AudioSiloProgressSingleResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloProgressSingleResponseDto _self;
  final $Res Function(_AudioSiloProgressSingleResponseDto) _then;

/// Create a copy of AudioSiloProgressSingleResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progress = freezed,}) {
  return _then(_AudioSiloProgressSingleResponseDto(
progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as AudioSiloProgressDto?,
  ));
}

/// Create a copy of AudioSiloProgressSingleResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloProgressDtoCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $AudioSiloProgressDtoCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloProgressListResponseDto {

@JsonKey(name: 'progress') List<AudioSiloProgressDto> get progress;
/// Create a copy of AudioSiloProgressListResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloProgressListResponseDtoCopyWith<AudioSiloProgressListResponseDto> get copyWith => _$AudioSiloProgressListResponseDtoCopyWithImpl<AudioSiloProgressListResponseDto>(this as AudioSiloProgressListResponseDto, _$identity);

  /// Serializes this AudioSiloProgressListResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloProgressListResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloProgressListResponseDto&&const DeepCollectionEquality().equals(other.progress, _this.progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloProgressListResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.progress));
}

@override
String toString() {
  final _this = this as AudioSiloProgressListResponseDto;
  return 'AudioSiloProgressListResponseDto(progress: ${_this.progress})';
}


}

/// @nodoc
abstract mixin class $AudioSiloProgressListResponseDtoCopyWith<$Res>  {
  factory $AudioSiloProgressListResponseDtoCopyWith(AudioSiloProgressListResponseDto value, $Res Function(AudioSiloProgressListResponseDto) _then) = _$AudioSiloProgressListResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'progress') List<AudioSiloProgressDto> progress
});




}
/// @nodoc
class _$AudioSiloProgressListResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloProgressListResponseDtoCopyWith<$Res> {
  _$AudioSiloProgressListResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloProgressListResponseDto _self;
  final $Res Function(AudioSiloProgressListResponseDto) _then;

/// Create a copy of AudioSiloProgressListResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progress = null,}) {
  return _then(AudioSiloProgressListResponseDto(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as List<AudioSiloProgressDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloProgressListResponseDto].
extension AudioSiloProgressListResponseDtoPatterns on AudioSiloProgressListResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloProgressListResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloProgressListResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloProgressListResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloProgressListResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloProgressListResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloProgressListResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'progress')  List<AudioSiloProgressDto> progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloProgressListResponseDto() when $default != null:
return $default(_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'progress')  List<AudioSiloProgressDto> progress)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloProgressListResponseDto():
return $default(_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'progress')  List<AudioSiloProgressDto> progress)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloProgressListResponseDto() when $default != null:
return $default(_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloProgressListResponseDto implements AudioSiloProgressListResponseDto {
  const _AudioSiloProgressListResponseDto({@JsonKey(name: 'progress')  List<AudioSiloProgressDto> progress = const <AudioSiloProgressDto>[]}): _progress = progress;
  factory _AudioSiloProgressListResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloProgressListResponseDtoFromJson(json);

 final  List<AudioSiloProgressDto> _progress;
@override@JsonKey(name: 'progress') List<AudioSiloProgressDto> get progress {
  if (_progress is EqualUnmodifiableListView) return _progress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_progress);
}


/// Create a copy of AudioSiloProgressListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloProgressListResponseDtoCopyWith<_AudioSiloProgressListResponseDto> get copyWith => __$AudioSiloProgressListResponseDtoCopyWithImpl<_AudioSiloProgressListResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloProgressListResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloProgressListResponseDto&&const DeepCollectionEquality().equals(other.progress, _progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_progress));
}

@override
String toString() {
    return 'AudioSiloProgressListResponseDto(progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloProgressListResponseDtoCopyWith<$Res> implements $AudioSiloProgressListResponseDtoCopyWith<$Res> {
  factory _$AudioSiloProgressListResponseDtoCopyWith(_AudioSiloProgressListResponseDto value, $Res Function(_AudioSiloProgressListResponseDto) _then) = __$AudioSiloProgressListResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'progress') List<AudioSiloProgressDto> progress
});




}
/// @nodoc
class __$AudioSiloProgressListResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloProgressListResponseDtoCopyWith<$Res> {
  __$AudioSiloProgressListResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloProgressListResponseDto _self;
  final $Res Function(_AudioSiloProgressListResponseDto) _then;

/// Create a copy of AudioSiloProgressListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progress = null,}) {
  return _then(_AudioSiloProgressListResponseDto(
progress: null == progress ? _self._progress : progress // ignore: cast_nullable_to_non_nullable
as List<AudioSiloProgressDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSyncResultDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get status;@JsonKey(fromJson: jsonNonEmptyString) String? get reason;
/// Create a copy of AudioSiloSyncResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSyncResultDtoCopyWith<AudioSiloSyncResultDto> get copyWith => _$AudioSiloSyncResultDtoCopyWithImpl<AudioSiloSyncResultDto>(this as AudioSiloSyncResultDto, _$identity);

  /// Serializes this AudioSiloSyncResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSyncResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSyncResultDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSyncResultDto;
  return Object.hash(runtimeType,_this.id,_this.status,_this.reason);
}

@override
String toString() {
  final _this = this as AudioSiloSyncResultDto;
  return 'AudioSiloSyncResultDto(id: ${_this.id}, status: ${_this.status}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSyncResultDtoCopyWith<$Res>  {
  factory $AudioSiloSyncResultDtoCopyWith(AudioSiloSyncResultDto value, $Res Function(AudioSiloSyncResultDto) _then) = _$AudioSiloSyncResultDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? status,@JsonKey(fromJson: jsonNonEmptyString) String? reason
});




}
/// @nodoc
class _$AudioSiloSyncResultDtoCopyWithImpl<$Res>
    implements $AudioSiloSyncResultDtoCopyWith<$Res> {
  _$AudioSiloSyncResultDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSyncResultDto _self;
  final $Res Function(AudioSiloSyncResultDto) _then;

/// Create a copy of AudioSiloSyncResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? status = freezed,Object? reason = freezed,}) {
  return _then(AudioSiloSyncResultDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSyncResultDto].
extension AudioSiloSyncResultDtoPatterns on AudioSiloSyncResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSyncResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSyncResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSyncResultDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSyncResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSyncResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSyncResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? status, @JsonKey(fromJson: jsonNonEmptyString)  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSyncResultDto() when $default != null:
return $default(_that.id,_that.status,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? status, @JsonKey(fromJson: jsonNonEmptyString)  String? reason)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSyncResultDto():
return $default(_that.id,_that.status,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? status, @JsonKey(fromJson: jsonNonEmptyString)  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSyncResultDto() when $default != null:
return $default(_that.id,_that.status,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSyncResultDto implements AudioSiloSyncResultDto {
  const _AudioSiloSyncResultDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.status, @JsonKey(fromJson: jsonNonEmptyString) this.reason});
  factory _AudioSiloSyncResultDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSyncResultDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? status;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? reason;

/// Create a copy of AudioSiloSyncResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSyncResultDtoCopyWith<_AudioSiloSyncResultDto> get copyWith => __$AudioSiloSyncResultDtoCopyWithImpl<_AudioSiloSyncResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSyncResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSyncResultDto&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,reason);
}

@override
String toString() {
    return 'AudioSiloSyncResultDto(id: $id, status: $status, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSyncResultDtoCopyWith<$Res> implements $AudioSiloSyncResultDtoCopyWith<$Res> {
  factory _$AudioSiloSyncResultDtoCopyWith(_AudioSiloSyncResultDto value, $Res Function(_AudioSiloSyncResultDto) _then) = __$AudioSiloSyncResultDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? status,@JsonKey(fromJson: jsonNonEmptyString) String? reason
});




}
/// @nodoc
class __$AudioSiloSyncResultDtoCopyWithImpl<$Res>
    implements _$AudioSiloSyncResultDtoCopyWith<$Res> {
  __$AudioSiloSyncResultDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSyncResultDto _self;
  final $Res Function(_AudioSiloSyncResultDto) _then;

/// Create a copy of AudioSiloSyncResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? status = freezed,Object? reason = freezed,}) {
  return _then(_AudioSiloSyncResultDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSyncResponseDto {

@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString) String? get serverTime; List<AudioSiloSyncResultDto> get results;
/// Create a copy of AudioSiloSyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSyncResponseDtoCopyWith<AudioSiloSyncResponseDto> get copyWith => _$AudioSiloSyncResponseDtoCopyWithImpl<AudioSiloSyncResponseDto>(this as AudioSiloSyncResponseDto, _$identity);

  /// Serializes this AudioSiloSyncResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSyncResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSyncResponseDto&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSyncResponseDto;
  return Object.hash(runtimeType,_this.serverTime,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as AudioSiloSyncResponseDto;
  return 'AudioSiloSyncResponseDto(serverTime: ${_this.serverTime}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSyncResponseDtoCopyWith<$Res>  {
  factory $AudioSiloSyncResponseDtoCopyWith(AudioSiloSyncResponseDto value, $Res Function(AudioSiloSyncResponseDto) _then) = _$AudioSiloSyncResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString) String? serverTime, List<AudioSiloSyncResultDto> results
});




}
/// @nodoc
class _$AudioSiloSyncResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloSyncResponseDtoCopyWith<$Res> {
  _$AudioSiloSyncResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSyncResponseDto _self;
  final $Res Function(AudioSiloSyncResponseDto) _then;

/// Create a copy of AudioSiloSyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = freezed,Object? results = null,}) {
  return _then(AudioSiloSyncResponseDto(
serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSyncResultDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSyncResponseDto].
extension AudioSiloSyncResponseDtoPatterns on AudioSiloSyncResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSyncResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSyncResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSyncResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSyncResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSyncResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSyncResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString)  String? serverTime,  List<AudioSiloSyncResultDto> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSyncResponseDto() when $default != null:
return $default(_that.serverTime,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString)  String? serverTime,  List<AudioSiloSyncResultDto> results)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSyncResponseDto():
return $default(_that.serverTime,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString)  String? serverTime,  List<AudioSiloSyncResultDto> results)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSyncResponseDto() when $default != null:
return $default(_that.serverTime,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSyncResponseDto implements AudioSiloSyncResponseDto {
  const _AudioSiloSyncResponseDto({@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString) this.serverTime,  List<AudioSiloSyncResultDto> results = const <AudioSiloSyncResultDto>[]}): _results = results;
  factory _AudioSiloSyncResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSyncResponseDtoFromJson(json);

@override@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString) final  String? serverTime;
 final  List<AudioSiloSyncResultDto> _results;
@override@JsonKey() List<AudioSiloSyncResultDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of AudioSiloSyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSyncResponseDtoCopyWith<_AudioSiloSyncResponseDto> get copyWith => __$AudioSiloSyncResponseDtoCopyWithImpl<_AudioSiloSyncResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSyncResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSyncResponseDto&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'AudioSiloSyncResponseDto(serverTime: $serverTime, results: $results)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSyncResponseDtoCopyWith<$Res> implements $AudioSiloSyncResponseDtoCopyWith<$Res> {
  factory _$AudioSiloSyncResponseDtoCopyWith(_AudioSiloSyncResponseDto value, $Res Function(_AudioSiloSyncResponseDto) _then) = __$AudioSiloSyncResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_time', fromJson: jsonNonEmptyString) String? serverTime, List<AudioSiloSyncResultDto> results
});




}
/// @nodoc
class __$AudioSiloSyncResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloSyncResponseDtoCopyWith<$Res> {
  __$AudioSiloSyncResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSyncResponseDto _self;
  final $Res Function(_AudioSiloSyncResponseDto) _then;

/// Create a copy of AudioSiloSyncResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = freezed,Object? results = null,}) {
  return _then(_AudioSiloSyncResponseDto(
serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSyncResultDto>,
  ));
}


}

// dart format on
