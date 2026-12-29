// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_playback_session_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsPlaybackSessionDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? get libraryItemId;@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? get episodeId;@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? get mediaType;@JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic) String? get displayTitle;@JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic) String? get displayAuthor;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) double get currentTime;@JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic) int? get playMethod;@JsonKey(name: 'audioTracks') List<AbsAudioTrackDto> get audioTracks;@JsonKey(name: 'chapters') List<AbsChapterDto> get chapters;
/// Create a copy of AbsPlaybackSessionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsPlaybackSessionDtoCopyWith<AbsPlaybackSessionDto> get copyWith => _$AbsPlaybackSessionDtoCopyWithImpl<AbsPlaybackSessionDto>(this as AbsPlaybackSessionDto, _$identity);

  /// Serializes this AbsPlaybackSessionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsPlaybackSessionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsPlaybackSessionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.displayTitle, _this.displayTitle) || other.displayTitle == _this.displayTitle)&&(identical(other.displayAuthor, _this.displayAuthor) || other.displayAuthor == _this.displayAuthor)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.currentTime, _this.currentTime) || other.currentTime == _this.currentTime)&&(identical(other.playMethod, _this.playMethod) || other.playMethod == _this.playMethod)&&const DeepCollectionEquality().equals(other.audioTracks, _this.audioTracks)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsPlaybackSessionDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.libraryItemId,_this.episodeId,_this.mediaType,_this.displayTitle,_this.displayAuthor,_this.duration,_this.currentTime,_this.playMethod,const DeepCollectionEquality().hash(_this.audioTracks),const DeepCollectionEquality().hash(_this.chapters));
}

@override
String toString() {
  final _this = this as AbsPlaybackSessionDto;
  return 'AbsPlaybackSessionDto(id: ${_this.id}, libraryId: ${_this.libraryId}, libraryItemId: ${_this.libraryItemId}, episodeId: ${_this.episodeId}, mediaType: ${_this.mediaType}, displayTitle: ${_this.displayTitle}, displayAuthor: ${_this.displayAuthor}, duration: ${_this.duration}, currentTime: ${_this.currentTime}, playMethod: ${_this.playMethod}, audioTracks: ${_this.audioTracks}, chapters: ${_this.chapters})';
}


}

/// @nodoc
abstract mixin class $AbsPlaybackSessionDtoCopyWith<$Res>  {
  factory $AbsPlaybackSessionDtoCopyWith(AbsPlaybackSessionDto value, $Res Function(AbsPlaybackSessionDto) _then) = _$AbsPlaybackSessionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,@JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic) String? displayTitle,@JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic) String? displayAuthor,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) double currentTime,@JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic) int? playMethod,@JsonKey(name: 'audioTracks') List<AbsAudioTrackDto> audioTracks,@JsonKey(name: 'chapters') List<AbsChapterDto> chapters
});




}
/// @nodoc
class _$AbsPlaybackSessionDtoCopyWithImpl<$Res>
    implements $AbsPlaybackSessionDtoCopyWith<$Res> {
  _$AbsPlaybackSessionDtoCopyWithImpl(this._self, this._then);

  final AbsPlaybackSessionDto _self;
  final $Res Function(AbsPlaybackSessionDto) _then;

/// Create a copy of AbsPlaybackSessionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? libraryItemId = freezed,Object? episodeId = freezed,Object? mediaType = freezed,Object? displayTitle = freezed,Object? displayAuthor = freezed,Object? duration = null,Object? currentTime = null,Object? playMethod = freezed,Object? audioTracks = null,Object? chapters = null,}) {
  return _then(AbsPlaybackSessionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,displayTitle: freezed == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String?,displayAuthor: freezed == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as double,playMethod: freezed == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as int?,audioTracks: null == audioTracks ? _self.audioTracks : audioTracks // ignore: cast_nullable_to_non_nullable
as List<AbsAudioTrackDto>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AbsChapterDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsPlaybackSessionDto].
extension AbsPlaybackSessionDtoPatterns on AbsPlaybackSessionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsPlaybackSessionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsPlaybackSessionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsPlaybackSessionDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsPlaybackSessionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsPlaybackSessionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsPlaybackSessionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic)  String? displayTitle, @JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic)  String? displayAuthor, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic)  double currentTime, @JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic)  int? playMethod, @JsonKey(name: 'audioTracks')  List<AbsAudioTrackDto> audioTracks, @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsPlaybackSessionDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.displayTitle,_that.displayAuthor,_that.duration,_that.currentTime,_that.playMethod,_that.audioTracks,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic)  String? displayTitle, @JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic)  String? displayAuthor, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic)  double currentTime, @JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic)  int? playMethod, @JsonKey(name: 'audioTracks')  List<AbsAudioTrackDto> audioTracks, @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters)  $default,) {final _that = this;
switch (_that) {
case _AbsPlaybackSessionDto():
return $default(_that.id,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.displayTitle,_that.displayAuthor,_that.duration,_that.currentTime,_that.playMethod,_that.audioTracks,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic)  String? displayTitle, @JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic)  String? displayAuthor, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic)  double currentTime, @JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic)  int? playMethod, @JsonKey(name: 'audioTracks')  List<AbsAudioTrackDto> audioTracks, @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters)?  $default,) {final _that = this;
switch (_that) {
case _AbsPlaybackSessionDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.libraryItemId,_that.episodeId,_that.mediaType,_that.displayTitle,_that.displayAuthor,_that.duration,_that.currentTime,_that.playMethod,_that.audioTracks,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsPlaybackSessionDto implements AbsPlaybackSessionDto {
  const _AbsPlaybackSessionDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) this.libraryItemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) this.episodeId, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) this.mediaType, @JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic) this.displayTitle, @JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic) this.displayAuthor, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0, @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) this.currentTime = 0, @JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic) this.playMethod, @JsonKey(name: 'audioTracks')  List<AbsAudioTrackDto> audioTracks = const <AbsAudioTrackDto>[], @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters = const <AbsChapterDto>[]}): _audioTracks = audioTracks,_chapters = chapters;
  factory _AbsPlaybackSessionDto.fromJson(Map<String, dynamic> json) => _$AbsPlaybackSessionDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) final  String? libraryItemId;
@override@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) final  String? episodeId;
@override@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) final  String? mediaType;
@override@JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic) final  String? displayTitle;
@override@JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic) final  String? displayAuthor;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;
@override@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) final  double currentTime;
@override@JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic) final  int? playMethod;
 final  List<AbsAudioTrackDto> _audioTracks;
@override@JsonKey(name: 'audioTracks') List<AbsAudioTrackDto> get audioTracks {
  if (_audioTracks is EqualUnmodifiableListView) return _audioTracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioTracks);
}

 final  List<AbsChapterDto> _chapters;
@override@JsonKey(name: 'chapters') List<AbsChapterDto> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}


/// Create a copy of AbsPlaybackSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsPlaybackSessionDtoCopyWith<_AbsPlaybackSessionDto> get copyWith => __$AbsPlaybackSessionDtoCopyWithImpl<_AbsPlaybackSessionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsPlaybackSessionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsPlaybackSessionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.displayTitle, displayTitle) || other.displayTitle == displayTitle)&&(identical(other.displayAuthor, displayAuthor) || other.displayAuthor == displayAuthor)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod)&&const DeepCollectionEquality().equals(other.audioTracks, _audioTracks)&&const DeepCollectionEquality().equals(other.chapters, _chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,libraryItemId,episodeId,mediaType,displayTitle,displayAuthor,duration,currentTime,playMethod,const DeepCollectionEquality().hash(_audioTracks),const DeepCollectionEquality().hash(_chapters));
}

@override
String toString() {
    return 'AbsPlaybackSessionDto(id: $id, libraryId: $libraryId, libraryItemId: $libraryItemId, episodeId: $episodeId, mediaType: $mediaType, displayTitle: $displayTitle, displayAuthor: $displayAuthor, duration: $duration, currentTime: $currentTime, playMethod: $playMethod, audioTracks: $audioTracks, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$AbsPlaybackSessionDtoCopyWith<$Res> implements $AbsPlaybackSessionDtoCopyWith<$Res> {
  factory _$AbsPlaybackSessionDtoCopyWith(_AbsPlaybackSessionDto value, $Res Function(_AbsPlaybackSessionDto) _then) = __$AbsPlaybackSessionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,@JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic) String? displayTitle,@JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic) String? displayAuthor,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) double currentTime,@JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic) int? playMethod,@JsonKey(name: 'audioTracks') List<AbsAudioTrackDto> audioTracks,@JsonKey(name: 'chapters') List<AbsChapterDto> chapters
});




}
/// @nodoc
class __$AbsPlaybackSessionDtoCopyWithImpl<$Res>
    implements _$AbsPlaybackSessionDtoCopyWith<$Res> {
  __$AbsPlaybackSessionDtoCopyWithImpl(this._self, this._then);

  final _AbsPlaybackSessionDto _self;
  final $Res Function(_AbsPlaybackSessionDto) _then;

/// Create a copy of AbsPlaybackSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? libraryItemId = freezed,Object? episodeId = freezed,Object? mediaType = freezed,Object? displayTitle = freezed,Object? displayAuthor = freezed,Object? duration = null,Object? currentTime = null,Object? playMethod = freezed,Object? audioTracks = null,Object? chapters = null,}) {
  return _then(_AbsPlaybackSessionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,displayTitle: freezed == displayTitle ? _self.displayTitle : displayTitle // ignore: cast_nullable_to_non_nullable
as String?,displayAuthor: freezed == displayAuthor ? _self.displayAuthor : displayAuthor // ignore: cast_nullable_to_non_nullable
as String?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as double,playMethod: freezed == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as int?,audioTracks: null == audioTracks ? _self._audioTracks : audioTracks // ignore: cast_nullable_to_non_nullable
as List<AbsAudioTrackDto>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AbsChapterDto>,
  ));
}


}

// dart format on
