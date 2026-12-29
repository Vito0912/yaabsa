// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_podcast_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloShowsDto {

 List<AudioSiloShowDto> get shows;
/// Create a copy of AudioSiloShowsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloShowsDtoCopyWith<AudioSiloShowsDto> get copyWith => _$AudioSiloShowsDtoCopyWithImpl<AudioSiloShowsDto>(this as AudioSiloShowsDto, _$identity);

  /// Serializes this AudioSiloShowsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloShowsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloShowsDto&&const DeepCollectionEquality().equals(other.shows, _this.shows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloShowsDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shows));
}

@override
String toString() {
  final _this = this as AudioSiloShowsDto;
  return 'AudioSiloShowsDto(shows: ${_this.shows})';
}


}

/// @nodoc
abstract mixin class $AudioSiloShowsDtoCopyWith<$Res>  {
  factory $AudioSiloShowsDtoCopyWith(AudioSiloShowsDto value, $Res Function(AudioSiloShowsDto) _then) = _$AudioSiloShowsDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloShowDto> shows
});




}
/// @nodoc
class _$AudioSiloShowsDtoCopyWithImpl<$Res>
    implements $AudioSiloShowsDtoCopyWith<$Res> {
  _$AudioSiloShowsDtoCopyWithImpl(this._self, this._then);

  final AudioSiloShowsDto _self;
  final $Res Function(AudioSiloShowsDto) _then;

/// Create a copy of AudioSiloShowsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shows = null,}) {
  return _then(AudioSiloShowsDto(
shows: null == shows ? _self.shows : shows // ignore: cast_nullable_to_non_nullable
as List<AudioSiloShowDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloShowsDto].
extension AudioSiloShowsDtoPatterns on AudioSiloShowsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloShowsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloShowsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloShowsDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShowsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloShowsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShowsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloShowDto> shows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloShowsDto() when $default != null:
return $default(_that.shows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloShowDto> shows)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShowsDto():
return $default(_that.shows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloShowDto> shows)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShowsDto() when $default != null:
return $default(_that.shows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloShowsDto implements AudioSiloShowsDto {
  const _AudioSiloShowsDto({ List<AudioSiloShowDto> shows = const <AudioSiloShowDto>[]}): _shows = shows;
  factory _AudioSiloShowsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShowsDtoFromJson(json);

 final  List<AudioSiloShowDto> _shows;
@override@JsonKey() List<AudioSiloShowDto> get shows {
  if (_shows is EqualUnmodifiableListView) return _shows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shows);
}


/// Create a copy of AudioSiloShowsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloShowsDtoCopyWith<_AudioSiloShowsDto> get copyWith => __$AudioSiloShowsDtoCopyWithImpl<_AudioSiloShowsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloShowsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloShowsDto&&const DeepCollectionEquality().equals(other.shows, _shows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shows));
}

@override
String toString() {
    return 'AudioSiloShowsDto(shows: $shows)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloShowsDtoCopyWith<$Res> implements $AudioSiloShowsDtoCopyWith<$Res> {
  factory _$AudioSiloShowsDtoCopyWith(_AudioSiloShowsDto value, $Res Function(_AudioSiloShowsDto) _then) = __$AudioSiloShowsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloShowDto> shows
});




}
/// @nodoc
class __$AudioSiloShowsDtoCopyWithImpl<$Res>
    implements _$AudioSiloShowsDtoCopyWith<$Res> {
  __$AudioSiloShowsDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloShowsDto _self;
  final $Res Function(_AudioSiloShowsDto) _then;

/// Create a copy of AudioSiloShowsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shows = null,}) {
  return _then(_AudioSiloShowsDto(
shows: null == shows ? _self._shows : shows // ignore: cast_nullable_to_non_nullable
as List<AudioSiloShowDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloShowDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get author;@JsonKey(fromJson: jsonNonEmptyString) String? get description;@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? get feedUrl;@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? get episodeCount;@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? get coverVersion;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get following;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get private;
/// Create a copy of AudioSiloShowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloShowDtoCopyWith<AudioSiloShowDto> get copyWith => _$AudioSiloShowDtoCopyWithImpl<AudioSiloShowDto>(this as AudioSiloShowDto, _$identity);

  /// Serializes this AudioSiloShowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloShowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloShowDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl)&&(identical(other.episodeCount, _this.episodeCount) || other.episodeCount == _this.episodeCount)&&(identical(other.coverVersion, _this.coverVersion) || other.coverVersion == _this.coverVersion)&&(identical(other.following, _this.following) || other.following == _this.following)&&(identical(other.private, _this.private) || other.private == _this.private));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloShowDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.title,_this.author,_this.description,_this.feedUrl,_this.episodeCount,_this.coverVersion,_this.following,_this.private);
}

@override
String toString() {
  final _this = this as AudioSiloShowDto;
  return 'AudioSiloShowDto(libraryId: ${_this.libraryId}, path: ${_this.path}, title: ${_this.title}, author: ${_this.author}, description: ${_this.description}, feedUrl: ${_this.feedUrl}, episodeCount: ${_this.episodeCount}, coverVersion: ${_this.coverVersion}, following: ${_this.following}, private: ${_this.private})';
}


}

/// @nodoc
abstract mixin class $AudioSiloShowDtoCopyWith<$Res>  {
  factory $AudioSiloShowDtoCopyWith(AudioSiloShowDto value, $Res Function(AudioSiloShowDto) _then) = _$AudioSiloShowDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? feedUrl,@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? episodeCount,@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion,@JsonKey(fromJson: jsonBoolFromDynamic) bool? following,@JsonKey(fromJson: jsonBoolFromDynamic) bool? private
});




}
/// @nodoc
class _$AudioSiloShowDtoCopyWithImpl<$Res>
    implements $AudioSiloShowDtoCopyWith<$Res> {
  _$AudioSiloShowDtoCopyWithImpl(this._self, this._then);

  final AudioSiloShowDto _self;
  final $Res Function(AudioSiloShowDto) _then;

/// Create a copy of AudioSiloShowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? title = freezed,Object? author = freezed,Object? description = freezed,Object? feedUrl = freezed,Object? episodeCount = freezed,Object? coverVersion = freezed,Object? following = freezed,Object? private = freezed,}) {
  return _then(AudioSiloShowDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,following: freezed == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as bool?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloShowDto].
extension AudioSiloShowDtoPatterns on AudioSiloShowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloShowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloShowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloShowDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloShowDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString)  String? feedUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic)  int? episodeCount, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? following, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloShowDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.title,_that.author,_that.description,_that.feedUrl,_that.episodeCount,_that.coverVersion,_that.following,_that.private);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString)  String? feedUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic)  int? episodeCount, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? following, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShowDto():
return $default(_that.libraryId,_that.path,_that.title,_that.author,_that.description,_that.feedUrl,_that.episodeCount,_that.coverVersion,_that.following,_that.private);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString)  String? feedUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic)  int? episodeCount, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? following, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShowDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.title,_that.author,_that.description,_that.feedUrl,_that.episodeCount,_that.coverVersion,_that.following,_that.private);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloShowDto implements AudioSiloShowDto {
  const _AudioSiloShowDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.author, @JsonKey(fromJson: jsonNonEmptyString) this.description, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) this.feedUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) this.episodeCount, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) this.coverVersion, @JsonKey(fromJson: jsonBoolFromDynamic) this.following, @JsonKey(fromJson: jsonBoolFromDynamic) this.private});
  factory _AudioSiloShowDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShowDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? author;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;
@override@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) final  String? feedUrl;
@override@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) final  int? episodeCount;
@override@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) final  String? coverVersion;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? following;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? private;

/// Create a copy of AudioSiloShowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloShowDtoCopyWith<_AudioSiloShowDto> get copyWith => __$AudioSiloShowDtoCopyWithImpl<_AudioSiloShowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloShowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloShowDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.description, description) || other.description == description)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&(identical(other.episodeCount, episodeCount) || other.episodeCount == episodeCount)&&(identical(other.coverVersion, coverVersion) || other.coverVersion == coverVersion)&&(identical(other.following, following) || other.following == following)&&(identical(other.private, private) || other.private == private));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,title,author,description,feedUrl,episodeCount,coverVersion,following,private);
}

@override
String toString() {
    return 'AudioSiloShowDto(libraryId: $libraryId, path: $path, title: $title, author: $author, description: $description, feedUrl: $feedUrl, episodeCount: $episodeCount, coverVersion: $coverVersion, following: $following, private: $private)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloShowDtoCopyWith<$Res> implements $AudioSiloShowDtoCopyWith<$Res> {
  factory _$AudioSiloShowDtoCopyWith(_AudioSiloShowDto value, $Res Function(_AudioSiloShowDto) _then) = __$AudioSiloShowDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? feedUrl,@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? episodeCount,@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion,@JsonKey(fromJson: jsonBoolFromDynamic) bool? following,@JsonKey(fromJson: jsonBoolFromDynamic) bool? private
});




}
/// @nodoc
class __$AudioSiloShowDtoCopyWithImpl<$Res>
    implements _$AudioSiloShowDtoCopyWith<$Res> {
  __$AudioSiloShowDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloShowDto _self;
  final $Res Function(_AudioSiloShowDto) _then;

/// Create a copy of AudioSiloShowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? title = freezed,Object? author = freezed,Object? description = freezed,Object? feedUrl = freezed,Object? episodeCount = freezed,Object? coverVersion = freezed,Object? following = freezed,Object? private = freezed,}) {
  return _then(_AudioSiloShowDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,following: freezed == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as bool?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloEpisodesDto {

 List<AudioSiloEpisodeDto> get episodes;@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? get nextCursor;
/// Create a copy of AudioSiloEpisodesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloEpisodesDtoCopyWith<AudioSiloEpisodesDto> get copyWith => _$AudioSiloEpisodesDtoCopyWithImpl<AudioSiloEpisodesDto>(this as AudioSiloEpisodesDto, _$identity);

  /// Serializes this AudioSiloEpisodesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloEpisodesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloEpisodesDto&&const DeepCollectionEquality().equals(other.episodes, _this.episodes)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloEpisodesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.episodes),_this.nextCursor);
}

@override
String toString() {
  final _this = this as AudioSiloEpisodesDto;
  return 'AudioSiloEpisodesDto(episodes: ${_this.episodes}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $AudioSiloEpisodesDtoCopyWith<$Res>  {
  factory $AudioSiloEpisodesDtoCopyWith(AudioSiloEpisodesDto value, $Res Function(AudioSiloEpisodesDto) _then) = _$AudioSiloEpisodesDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloEpisodeDto> episodes,@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor
});




}
/// @nodoc
class _$AudioSiloEpisodesDtoCopyWithImpl<$Res>
    implements $AudioSiloEpisodesDtoCopyWith<$Res> {
  _$AudioSiloEpisodesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloEpisodesDto _self;
  final $Res Function(AudioSiloEpisodesDto) _then;

/// Create a copy of AudioSiloEpisodesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodes = null,Object? nextCursor = freezed,}) {
  return _then(AudioSiloEpisodesDto(
episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<AudioSiloEpisodeDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloEpisodesDto].
extension AudioSiloEpisodesDtoPatterns on AudioSiloEpisodesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloEpisodesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloEpisodesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloEpisodesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEpisodesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloEpisodesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEpisodesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloEpisodeDto> episodes, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloEpisodesDto() when $default != null:
return $default(_that.episodes,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloEpisodeDto> episodes, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEpisodesDto():
return $default(_that.episodes,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloEpisodeDto> episodes, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEpisodesDto() when $default != null:
return $default(_that.episodes,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloEpisodesDto implements AudioSiloEpisodesDto {
  const _AudioSiloEpisodesDto({ List<AudioSiloEpisodeDto> episodes = const <AudioSiloEpisodeDto>[], @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) this.nextCursor}): _episodes = episodes;
  factory _AudioSiloEpisodesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEpisodesDtoFromJson(json);

 final  List<AudioSiloEpisodeDto> _episodes;
@override@JsonKey() List<AudioSiloEpisodeDto> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}

@override@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) final  String? nextCursor;

/// Create a copy of AudioSiloEpisodesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloEpisodesDtoCopyWith<_AudioSiloEpisodesDto> get copyWith => __$AudioSiloEpisodesDtoCopyWithImpl<_AudioSiloEpisodesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloEpisodesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloEpisodesDto&&const DeepCollectionEquality().equals(other.episodes, _episodes)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_episodes),nextCursor);
}

@override
String toString() {
    return 'AudioSiloEpisodesDto(episodes: $episodes, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloEpisodesDtoCopyWith<$Res> implements $AudioSiloEpisodesDtoCopyWith<$Res> {
  factory _$AudioSiloEpisodesDtoCopyWith(_AudioSiloEpisodesDto value, $Res Function(_AudioSiloEpisodesDto) _then) = __$AudioSiloEpisodesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloEpisodeDto> episodes,@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor
});




}
/// @nodoc
class __$AudioSiloEpisodesDtoCopyWithImpl<$Res>
    implements _$AudioSiloEpisodesDtoCopyWith<$Res> {
  __$AudioSiloEpisodesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloEpisodesDto _self;
  final $Res Function(_AudioSiloEpisodesDto) _then;

/// Create a copy of AudioSiloEpisodesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodes = null,Object? nextCursor = freezed,}) {
  return _then(_AudioSiloEpisodesDto(
episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<AudioSiloEpisodeDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloEpisodeDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get published;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(fromJson: jsonStringFromDynamic) String? get season;@JsonKey(fromJson: jsonStringFromDynamic) String? get episode;@JsonKey(fromJson: jsonNonEmptyString) String? get description;
/// Create a copy of AudioSiloEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloEpisodeDtoCopyWith<AudioSiloEpisodeDto> get copyWith => _$AudioSiloEpisodeDtoCopyWithImpl<AudioSiloEpisodeDto>(this as AudioSiloEpisodeDto, _$identity);

  /// Serializes this AudioSiloEpisodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloEpisodeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloEpisodeDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.published, _this.published) || other.published == _this.published)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episode, _this.episode) || other.episode == _this.episode)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloEpisodeDto;
  return Object.hash(runtimeType,_this.path,_this.title,_this.published,_this.duration,_this.season,_this.episode,_this.description);
}

@override
String toString() {
  final _this = this as AudioSiloEpisodeDto;
  return 'AudioSiloEpisodeDto(path: ${_this.path}, title: ${_this.title}, published: ${_this.published}, duration: ${_this.duration}, season: ${_this.season}, episode: ${_this.episode}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $AudioSiloEpisodeDtoCopyWith<$Res>  {
  factory $AudioSiloEpisodeDtoCopyWith(AudioSiloEpisodeDto value, $Res Function(AudioSiloEpisodeDto) _then) = _$AudioSiloEpisodeDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? published,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(fromJson: jsonStringFromDynamic) String? season,@JsonKey(fromJson: jsonStringFromDynamic) String? episode,@JsonKey(fromJson: jsonNonEmptyString) String? description
});




}
/// @nodoc
class _$AudioSiloEpisodeDtoCopyWithImpl<$Res>
    implements $AudioSiloEpisodeDtoCopyWith<$Res> {
  _$AudioSiloEpisodeDtoCopyWithImpl(this._self, this._then);

  final AudioSiloEpisodeDto _self;
  final $Res Function(AudioSiloEpisodeDto) _then;

/// Create a copy of AudioSiloEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? title = freezed,Object? published = freezed,Object? duration = freezed,Object? season = freezed,Object? episode = freezed,Object? description = freezed,}) {
  return _then(AudioSiloEpisodeDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,published: freezed == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloEpisodeDto].
extension AudioSiloEpisodeDtoPatterns on AudioSiloEpisodeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloEpisodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloEpisodeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloEpisodeDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEpisodeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloEpisodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEpisodeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? published, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(fromJson: jsonStringFromDynamic)  String? season, @JsonKey(fromJson: jsonStringFromDynamic)  String? episode, @JsonKey(fromJson: jsonNonEmptyString)  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloEpisodeDto() when $default != null:
return $default(_that.path,_that.title,_that.published,_that.duration,_that.season,_that.episode,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? published, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(fromJson: jsonStringFromDynamic)  String? season, @JsonKey(fromJson: jsonStringFromDynamic)  String? episode, @JsonKey(fromJson: jsonNonEmptyString)  String? description)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEpisodeDto():
return $default(_that.path,_that.title,_that.published,_that.duration,_that.season,_that.episode,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? published, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(fromJson: jsonStringFromDynamic)  String? season, @JsonKey(fromJson: jsonStringFromDynamic)  String? episode, @JsonKey(fromJson: jsonNonEmptyString)  String? description)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEpisodeDto() when $default != null:
return $default(_that.path,_that.title,_that.published,_that.duration,_that.season,_that.episode,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloEpisodeDto implements AudioSiloEpisodeDto {
  const _AudioSiloEpisodeDto({@JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.published, @JsonKey(fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(fromJson: jsonStringFromDynamic) this.season, @JsonKey(fromJson: jsonStringFromDynamic) this.episode, @JsonKey(fromJson: jsonNonEmptyString) this.description});
  factory _AudioSiloEpisodeDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEpisodeDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? published;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? season;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? episode;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;

/// Create a copy of AudioSiloEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloEpisodeDtoCopyWith<_AudioSiloEpisodeDto> get copyWith => __$AudioSiloEpisodeDtoCopyWithImpl<_AudioSiloEpisodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloEpisodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloEpisodeDto&&(identical(other.path, path) || other.path == path)&&(identical(other.title, title) || other.title == title)&&(identical(other.published, published) || other.published == published)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.season, season) || other.season == season)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,title,published,duration,season,episode,description);
}

@override
String toString() {
    return 'AudioSiloEpisodeDto(path: $path, title: $title, published: $published, duration: $duration, season: $season, episode: $episode, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloEpisodeDtoCopyWith<$Res> implements $AudioSiloEpisodeDtoCopyWith<$Res> {
  factory _$AudioSiloEpisodeDtoCopyWith(_AudioSiloEpisodeDto value, $Res Function(_AudioSiloEpisodeDto) _then) = __$AudioSiloEpisodeDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? published,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(fromJson: jsonStringFromDynamic) String? season,@JsonKey(fromJson: jsonStringFromDynamic) String? episode,@JsonKey(fromJson: jsonNonEmptyString) String? description
});




}
/// @nodoc
class __$AudioSiloEpisodeDtoCopyWithImpl<$Res>
    implements _$AudioSiloEpisodeDtoCopyWith<$Res> {
  __$AudioSiloEpisodeDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloEpisodeDto _self;
  final $Res Function(_AudioSiloEpisodeDto) _then;

/// Create a copy of AudioSiloEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? title = freezed,Object? published = freezed,Object? duration = freezed,Object? season = freezed,Object? episode = freezed,Object? description = freezed,}) {
  return _then(_AudioSiloEpisodeDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,published: freezed == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloFollowDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get state; AudioSiloPodcastRequestDto? get request; AudioSiloShowDto? get show;
/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFollowDtoCopyWith<AudioSiloFollowDto> get copyWith => _$AudioSiloFollowDtoCopyWithImpl<AudioSiloFollowDto>(this as AudioSiloFollowDto, _$identity);

  /// Serializes this AudioSiloFollowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFollowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFollowDto&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.request, _this.request) || other.request == _this.request)&&(identical(other.show, _this.show) || other.show == _this.show));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFollowDto;
  return Object.hash(runtimeType,_this.state,_this.request,_this.show);
}

@override
String toString() {
  final _this = this as AudioSiloFollowDto;
  return 'AudioSiloFollowDto(state: ${_this.state}, request: ${_this.request}, show: ${_this.show})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFollowDtoCopyWith<$Res>  {
  factory $AudioSiloFollowDtoCopyWith(AudioSiloFollowDto value, $Res Function(AudioSiloFollowDto) _then) = _$AudioSiloFollowDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? state, AudioSiloPodcastRequestDto? request, AudioSiloShowDto? show
});


$AudioSiloPodcastRequestDtoCopyWith<$Res>? get request;$AudioSiloShowDtoCopyWith<$Res>? get show;

}
/// @nodoc
class _$AudioSiloFollowDtoCopyWithImpl<$Res>
    implements $AudioSiloFollowDtoCopyWith<$Res> {
  _$AudioSiloFollowDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFollowDto _self;
  final $Res Function(AudioSiloFollowDto) _then;

/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = freezed,Object? request = freezed,Object? show = freezed,}) {
  return _then(AudioSiloFollowDto(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,request: freezed == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastRequestDto?,show: freezed == show ? _self.show : show // ignore: cast_nullable_to_non_nullable
as AudioSiloShowDto?,
  ));
}
/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastRequestDtoCopyWith<$Res>? get request {
    if (_self.request == null) {
    return null;
  }

  return $AudioSiloPodcastRequestDtoCopyWith<$Res>(_self.request!, (value) {
    return _then(_self.copyWith(request: value));
  });
}/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloShowDtoCopyWith<$Res>? get show {
    if (_self.show == null) {
    return null;
  }

  return $AudioSiloShowDtoCopyWith<$Res>(_self.show!, (value) {
    return _then(_self.copyWith(show: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloFollowDto].
extension AudioSiloFollowDtoPatterns on AudioSiloFollowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFollowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFollowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFollowDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFollowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFollowDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFollowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? state,  AudioSiloPodcastRequestDto? request,  AudioSiloShowDto? show)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFollowDto() when $default != null:
return $default(_that.state,_that.request,_that.show);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? state,  AudioSiloPodcastRequestDto? request,  AudioSiloShowDto? show)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFollowDto():
return $default(_that.state,_that.request,_that.show);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? state,  AudioSiloPodcastRequestDto? request,  AudioSiloShowDto? show)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFollowDto() when $default != null:
return $default(_that.state,_that.request,_that.show);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFollowDto implements AudioSiloFollowDto {
  const _AudioSiloFollowDto({@JsonKey(fromJson: jsonNonEmptyString) this.state, this.request, this.show});
  factory _AudioSiloFollowDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFollowDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? state;
@override final  AudioSiloPodcastRequestDto? request;
@override final  AudioSiloShowDto? show;

/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFollowDtoCopyWith<_AudioSiloFollowDto> get copyWith => __$AudioSiloFollowDtoCopyWithImpl<_AudioSiloFollowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFollowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFollowDto&&(identical(other.state, state) || other.state == state)&&(identical(other.request, request) || other.request == request)&&(identical(other.show, show) || other.show == show));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,request,show);
}

@override
String toString() {
    return 'AudioSiloFollowDto(state: $state, request: $request, show: $show)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFollowDtoCopyWith<$Res> implements $AudioSiloFollowDtoCopyWith<$Res> {
  factory _$AudioSiloFollowDtoCopyWith(_AudioSiloFollowDto value, $Res Function(_AudioSiloFollowDto) _then) = __$AudioSiloFollowDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? state, AudioSiloPodcastRequestDto? request, AudioSiloShowDto? show
});


@override $AudioSiloPodcastRequestDtoCopyWith<$Res>? get request;@override $AudioSiloShowDtoCopyWith<$Res>? get show;

}
/// @nodoc
class __$AudioSiloFollowDtoCopyWithImpl<$Res>
    implements _$AudioSiloFollowDtoCopyWith<$Res> {
  __$AudioSiloFollowDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFollowDto _self;
  final $Res Function(_AudioSiloFollowDto) _then;

/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = freezed,Object? request = freezed,Object? show = freezed,}) {
  return _then(_AudioSiloFollowDto(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,request: freezed == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastRequestDto?,show: freezed == show ? _self.show : show // ignore: cast_nullable_to_non_nullable
as AudioSiloShowDto?,
  ));
}

/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastRequestDtoCopyWith<$Res>? get request {
    if (_self.request == null) {
    return null;
  }

  return $AudioSiloPodcastRequestDtoCopyWith<$Res>(_self.request!, (value) {
    return _then(_self.copyWith(request: value));
  });
}/// Create a copy of AudioSiloFollowDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloShowDtoCopyWith<$Res>? get show {
    if (_self.show == null) {
    return null;
  }

  return $AudioSiloShowDtoCopyWith<$Res>(_self.show!, (value) {
    return _then(_self.copyWith(show: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloPodcastRequestDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get state;@JsonKey(fromJson: jsonNonEmptyString) String? get feed;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get private;@JsonKey(name: 'show_path', fromJson: jsonNonEmptyString) String? get showPath; AudioSiloPodcastErrorDto? get error;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? get updatedAt;
/// Create a copy of AudioSiloPodcastRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPodcastRequestDtoCopyWith<AudioSiloPodcastRequestDto> get copyWith => _$AudioSiloPodcastRequestDtoCopyWithImpl<AudioSiloPodcastRequestDto>(this as AudioSiloPodcastRequestDto, _$identity);

  /// Serializes this AudioSiloPodcastRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPodcastRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPodcastRequestDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.feed, _this.feed) || other.feed == _this.feed)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.private, _this.private) || other.private == _this.private)&&(identical(other.showPath, _this.showPath) || other.showPath == _this.showPath)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPodcastRequestDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.state,_this.feed,_this.title,_this.private,_this.showPath,_this.error,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AudioSiloPodcastRequestDto;
  return 'AudioSiloPodcastRequestDto(id: ${_this.id}, libraryId: ${_this.libraryId}, state: ${_this.state}, feed: ${_this.feed}, title: ${_this.title}, private: ${_this.private}, showPath: ${_this.showPath}, error: ${_this.error}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPodcastRequestDtoCopyWith<$Res>  {
  factory $AudioSiloPodcastRequestDtoCopyWith(AudioSiloPodcastRequestDto value, $Res Function(AudioSiloPodcastRequestDto) _then) = _$AudioSiloPodcastRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(fromJson: jsonNonEmptyString) String? feed,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonBoolFromDynamic) bool? private,@JsonKey(name: 'show_path', fromJson: jsonNonEmptyString) String? showPath, AudioSiloPodcastErrorDto? error,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt
});


$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error;

}
/// @nodoc
class _$AudioSiloPodcastRequestDtoCopyWithImpl<$Res>
    implements $AudioSiloPodcastRequestDtoCopyWith<$Res> {
  _$AudioSiloPodcastRequestDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPodcastRequestDto _self;
  final $Res Function(AudioSiloPodcastRequestDto) _then;

/// Create a copy of AudioSiloPodcastRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? state = freezed,Object? feed = freezed,Object? title = freezed,Object? private = freezed,Object? showPath = freezed,Object? error = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(AudioSiloPodcastRequestDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,feed: freezed == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,showPath: freezed == showPath ? _self.showPath : showPath // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastErrorDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloPodcastRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $AudioSiloPodcastErrorDtoCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloPodcastRequestDto].
extension AudioSiloPodcastRequestDtoPatterns on AudioSiloPodcastRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPodcastRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPodcastRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPodcastRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPodcastRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPodcastRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPodcastRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonNonEmptyString)  String? feed, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private, @JsonKey(name: 'show_path', fromJson: jsonNonEmptyString)  String? showPath,  AudioSiloPodcastErrorDto? error, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPodcastRequestDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.state,_that.feed,_that.title,_that.private,_that.showPath,_that.error,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonNonEmptyString)  String? feed, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private, @JsonKey(name: 'show_path', fromJson: jsonNonEmptyString)  String? showPath,  AudioSiloPodcastErrorDto? error, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPodcastRequestDto():
return $default(_that.id,_that.libraryId,_that.state,_that.feed,_that.title,_that.private,_that.showPath,_that.error,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonNonEmptyString)  String? feed, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private, @JsonKey(name: 'show_path', fromJson: jsonNonEmptyString)  String? showPath,  AudioSiloPodcastErrorDto? error, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPodcastRequestDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.state,_that.feed,_that.title,_that.private,_that.showPath,_that.error,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPodcastRequestDto implements AudioSiloPodcastRequestDto {
  const _AudioSiloPodcastRequestDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.state, @JsonKey(fromJson: jsonNonEmptyString) this.feed, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonBoolFromDynamic) this.private, @JsonKey(name: 'show_path', fromJson: jsonNonEmptyString) this.showPath, this.error, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) this.updatedAt});
  factory _AudioSiloPodcastRequestDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPodcastRequestDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? state;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? feed;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? private;
@override@JsonKey(name: 'show_path', fromJson: jsonNonEmptyString) final  String? showPath;
@override final  AudioSiloPodcastErrorDto? error;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) final  String? updatedAt;

/// Create a copy of AudioSiloPodcastRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPodcastRequestDtoCopyWith<_AudioSiloPodcastRequestDto> get copyWith => __$AudioSiloPodcastRequestDtoCopyWithImpl<_AudioSiloPodcastRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPodcastRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPodcastRequestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.state, state) || other.state == state)&&(identical(other.feed, feed) || other.feed == feed)&&(identical(other.title, title) || other.title == title)&&(identical(other.private, private) || other.private == private)&&(identical(other.showPath, showPath) || other.showPath == showPath)&&(identical(other.error, error) || other.error == error)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,state,feed,title,private,showPath,error,createdAt,updatedAt);
}

@override
String toString() {
    return 'AudioSiloPodcastRequestDto(id: $id, libraryId: $libraryId, state: $state, feed: $feed, title: $title, private: $private, showPath: $showPath, error: $error, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPodcastRequestDtoCopyWith<$Res> implements $AudioSiloPodcastRequestDtoCopyWith<$Res> {
  factory _$AudioSiloPodcastRequestDtoCopyWith(_AudioSiloPodcastRequestDto value, $Res Function(_AudioSiloPodcastRequestDto) _then) = __$AudioSiloPodcastRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(fromJson: jsonNonEmptyString) String? feed,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonBoolFromDynamic) bool? private,@JsonKey(name: 'show_path', fromJson: jsonNonEmptyString) String? showPath, AudioSiloPodcastErrorDto? error,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt
});


@override $AudioSiloPodcastErrorDtoCopyWith<$Res>? get error;

}
/// @nodoc
class __$AudioSiloPodcastRequestDtoCopyWithImpl<$Res>
    implements _$AudioSiloPodcastRequestDtoCopyWith<$Res> {
  __$AudioSiloPodcastRequestDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPodcastRequestDto _self;
  final $Res Function(_AudioSiloPodcastRequestDto) _then;

/// Create a copy of AudioSiloPodcastRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? state = freezed,Object? feed = freezed,Object? title = freezed,Object? private = freezed,Object? showPath = freezed,Object? error = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_AudioSiloPodcastRequestDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,feed: freezed == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,showPath: freezed == showPath ? _self.showPath : showPath // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastErrorDto?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloPodcastRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $AudioSiloPodcastErrorDtoCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloPodcastErrorDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get code;@JsonKey(fromJson: jsonNonEmptyString) String? get message;
/// Create a copy of AudioSiloPodcastErrorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<AudioSiloPodcastErrorDto> get copyWith => _$AudioSiloPodcastErrorDtoCopyWithImpl<AudioSiloPodcastErrorDto>(this as AudioSiloPodcastErrorDto, _$identity);

  /// Serializes this AudioSiloPodcastErrorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPodcastErrorDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPodcastErrorDto&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPodcastErrorDto;
  return Object.hash(runtimeType,_this.code,_this.message);
}

@override
String toString() {
  final _this = this as AudioSiloPodcastErrorDto;
  return 'AudioSiloPodcastErrorDto(code: ${_this.code}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPodcastErrorDtoCopyWith<$Res>  {
  factory $AudioSiloPodcastErrorDtoCopyWith(AudioSiloPodcastErrorDto value, $Res Function(AudioSiloPodcastErrorDto) _then) = _$AudioSiloPodcastErrorDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? code,@JsonKey(fromJson: jsonNonEmptyString) String? message
});




}
/// @nodoc
class _$AudioSiloPodcastErrorDtoCopyWithImpl<$Res>
    implements $AudioSiloPodcastErrorDtoCopyWith<$Res> {
  _$AudioSiloPodcastErrorDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPodcastErrorDto _self;
  final $Res Function(AudioSiloPodcastErrorDto) _then;

/// Create a copy of AudioSiloPodcastErrorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? message = freezed,}) {
  return _then(AudioSiloPodcastErrorDto(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloPodcastErrorDto].
extension AudioSiloPodcastErrorDtoPatterns on AudioSiloPodcastErrorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPodcastErrorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPodcastErrorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPodcastErrorDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPodcastErrorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPodcastErrorDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPodcastErrorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? code, @JsonKey(fromJson: jsonNonEmptyString)  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPodcastErrorDto() when $default != null:
return $default(_that.code,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? code, @JsonKey(fromJson: jsonNonEmptyString)  String? message)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPodcastErrorDto():
return $default(_that.code,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? code, @JsonKey(fromJson: jsonNonEmptyString)  String? message)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPodcastErrorDto() when $default != null:
return $default(_that.code,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPodcastErrorDto implements AudioSiloPodcastErrorDto {
  const _AudioSiloPodcastErrorDto({@JsonKey(fromJson: jsonNonEmptyString) this.code, @JsonKey(fromJson: jsonNonEmptyString) this.message});
  factory _AudioSiloPodcastErrorDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPodcastErrorDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? code;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? message;

/// Create a copy of AudioSiloPodcastErrorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPodcastErrorDtoCopyWith<_AudioSiloPodcastErrorDto> get copyWith => __$AudioSiloPodcastErrorDtoCopyWithImpl<_AudioSiloPodcastErrorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPodcastErrorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPodcastErrorDto&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message);
}

@override
String toString() {
    return 'AudioSiloPodcastErrorDto(code: $code, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPodcastErrorDtoCopyWith<$Res> implements $AudioSiloPodcastErrorDtoCopyWith<$Res> {
  factory _$AudioSiloPodcastErrorDtoCopyWith(_AudioSiloPodcastErrorDto value, $Res Function(_AudioSiloPodcastErrorDto) _then) = __$AudioSiloPodcastErrorDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? code,@JsonKey(fromJson: jsonNonEmptyString) String? message
});




}
/// @nodoc
class __$AudioSiloPodcastErrorDtoCopyWithImpl<$Res>
    implements _$AudioSiloPodcastErrorDtoCopyWith<$Res> {
  __$AudioSiloPodcastErrorDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPodcastErrorDto _self;
  final $Res Function(_AudioSiloPodcastErrorDto) _then;

/// Create a copy of AudioSiloPodcastErrorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? message = freezed,}) {
  return _then(_AudioSiloPodcastErrorDto(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSearchDto {

 List<AudioSiloSearchResultDto> get results;
/// Create a copy of AudioSiloSearchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSearchDtoCopyWith<AudioSiloSearchDto> get copyWith => _$AudioSiloSearchDtoCopyWithImpl<AudioSiloSearchDto>(this as AudioSiloSearchDto, _$identity);

  /// Serializes this AudioSiloSearchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSearchDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSearchDto&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSearchDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as AudioSiloSearchDto;
  return 'AudioSiloSearchDto(results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSearchDtoCopyWith<$Res>  {
  factory $AudioSiloSearchDtoCopyWith(AudioSiloSearchDto value, $Res Function(AudioSiloSearchDto) _then) = _$AudioSiloSearchDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloSearchResultDto> results
});




}
/// @nodoc
class _$AudioSiloSearchDtoCopyWithImpl<$Res>
    implements $AudioSiloSearchDtoCopyWith<$Res> {
  _$AudioSiloSearchDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSearchDto _self;
  final $Res Function(AudioSiloSearchDto) _then;

/// Create a copy of AudioSiloSearchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,}) {
  return _then(AudioSiloSearchDto(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSearchResultDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSearchDto].
extension AudioSiloSearchDtoPatterns on AudioSiloSearchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSearchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSearchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSearchDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSearchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSearchDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSearchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloSearchResultDto> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSearchDto() when $default != null:
return $default(_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloSearchResultDto> results)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSearchDto():
return $default(_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloSearchResultDto> results)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSearchDto() when $default != null:
return $default(_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSearchDto implements AudioSiloSearchDto {
  const _AudioSiloSearchDto({ List<AudioSiloSearchResultDto> results = const <AudioSiloSearchResultDto>[]}): _results = results;
  factory _AudioSiloSearchDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSearchDtoFromJson(json);

 final  List<AudioSiloSearchResultDto> _results;
@override@JsonKey() List<AudioSiloSearchResultDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of AudioSiloSearchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSearchDtoCopyWith<_AudioSiloSearchDto> get copyWith => __$AudioSiloSearchDtoCopyWithImpl<_AudioSiloSearchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSearchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSearchDto&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'AudioSiloSearchDto(results: $results)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSearchDtoCopyWith<$Res> implements $AudioSiloSearchDtoCopyWith<$Res> {
  factory _$AudioSiloSearchDtoCopyWith(_AudioSiloSearchDto value, $Res Function(_AudioSiloSearchDto) _then) = __$AudioSiloSearchDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloSearchResultDto> results
});




}
/// @nodoc
class __$AudioSiloSearchDtoCopyWithImpl<$Res>
    implements _$AudioSiloSearchDtoCopyWith<$Res> {
  __$AudioSiloSearchDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSearchDto _self;
  final $Res Function(_AudioSiloSearchDto) _then;

/// Create a copy of AudioSiloSearchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,}) {
  return _then(_AudioSiloSearchDto(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSearchResultDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSearchResultDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get author;@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? get feedUrl;@JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString) String? get artworkUrl;@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? get episodeCount;
/// Create a copy of AudioSiloSearchResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSearchResultDtoCopyWith<AudioSiloSearchResultDto> get copyWith => _$AudioSiloSearchResultDtoCopyWithImpl<AudioSiloSearchResultDto>(this as AudioSiloSearchResultDto, _$identity);

  /// Serializes this AudioSiloSearchResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSearchResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSearchResultDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl)&&(identical(other.artworkUrl, _this.artworkUrl) || other.artworkUrl == _this.artworkUrl)&&(identical(other.episodeCount, _this.episodeCount) || other.episodeCount == _this.episodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSearchResultDto;
  return Object.hash(runtimeType,_this.title,_this.author,_this.feedUrl,_this.artworkUrl,_this.episodeCount);
}

@override
String toString() {
  final _this = this as AudioSiloSearchResultDto;
  return 'AudioSiloSearchResultDto(title: ${_this.title}, author: ${_this.author}, feedUrl: ${_this.feedUrl}, artworkUrl: ${_this.artworkUrl}, episodeCount: ${_this.episodeCount})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSearchResultDtoCopyWith<$Res>  {
  factory $AudioSiloSearchResultDtoCopyWith(AudioSiloSearchResultDto value, $Res Function(AudioSiloSearchResultDto) _then) = _$AudioSiloSearchResultDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? feedUrl,@JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString) String? artworkUrl,@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? episodeCount
});




}
/// @nodoc
class _$AudioSiloSearchResultDtoCopyWithImpl<$Res>
    implements $AudioSiloSearchResultDtoCopyWith<$Res> {
  _$AudioSiloSearchResultDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSearchResultDto _self;
  final $Res Function(AudioSiloSearchResultDto) _then;

/// Create a copy of AudioSiloSearchResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? author = freezed,Object? feedUrl = freezed,Object? artworkUrl = freezed,Object? episodeCount = freezed,}) {
  return _then(AudioSiloSearchResultDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,artworkUrl: freezed == artworkUrl ? _self.artworkUrl : artworkUrl // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSearchResultDto].
extension AudioSiloSearchResultDtoPatterns on AudioSiloSearchResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSearchResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSearchResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSearchResultDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSearchResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSearchResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSearchResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString)  String? feedUrl, @JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString)  String? artworkUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic)  int? episodeCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSearchResultDto() when $default != null:
return $default(_that.title,_that.author,_that.feedUrl,_that.artworkUrl,_that.episodeCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString)  String? feedUrl, @JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString)  String? artworkUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic)  int? episodeCount)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSearchResultDto():
return $default(_that.title,_that.author,_that.feedUrl,_that.artworkUrl,_that.episodeCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString)  String? feedUrl, @JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString)  String? artworkUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic)  int? episodeCount)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSearchResultDto() when $default != null:
return $default(_that.title,_that.author,_that.feedUrl,_that.artworkUrl,_that.episodeCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSearchResultDto implements AudioSiloSearchResultDto {
  const _AudioSiloSearchResultDto({@JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.author, @JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) this.feedUrl, @JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString) this.artworkUrl, @JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) this.episodeCount});
  factory _AudioSiloSearchResultDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSearchResultDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? author;
@override@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) final  String? feedUrl;
@override@JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString) final  String? artworkUrl;
@override@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) final  int? episodeCount;

/// Create a copy of AudioSiloSearchResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSearchResultDtoCopyWith<_AudioSiloSearchResultDto> get copyWith => __$AudioSiloSearchResultDtoCopyWithImpl<_AudioSiloSearchResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSearchResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSearchResultDto&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&(identical(other.artworkUrl, artworkUrl) || other.artworkUrl == artworkUrl)&&(identical(other.episodeCount, episodeCount) || other.episodeCount == episodeCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,author,feedUrl,artworkUrl,episodeCount);
}

@override
String toString() {
    return 'AudioSiloSearchResultDto(title: $title, author: $author, feedUrl: $feedUrl, artworkUrl: $artworkUrl, episodeCount: $episodeCount)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSearchResultDtoCopyWith<$Res> implements $AudioSiloSearchResultDtoCopyWith<$Res> {
  factory _$AudioSiloSearchResultDtoCopyWith(_AudioSiloSearchResultDto value, $Res Function(_AudioSiloSearchResultDto) _then) = __$AudioSiloSearchResultDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(name: 'feed_url', fromJson: jsonNonEmptyString) String? feedUrl,@JsonKey(name: 'artwork_url', fromJson: jsonNonEmptyString) String? artworkUrl,@JsonKey(name: 'episode_count', fromJson: jsonIntFromDynamic) int? episodeCount
});




}
/// @nodoc
class __$AudioSiloSearchResultDtoCopyWithImpl<$Res>
    implements _$AudioSiloSearchResultDtoCopyWith<$Res> {
  __$AudioSiloSearchResultDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSearchResultDto _self;
  final $Res Function(_AudioSiloSearchResultDto) _then;

/// Create a copy of AudioSiloSearchResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? author = freezed,Object? feedUrl = freezed,Object? artworkUrl = freezed,Object? episodeCount = freezed,}) {
  return _then(_AudioSiloSearchResultDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,artworkUrl: freezed == artworkUrl ? _self.artworkUrl : artworkUrl // ignore: cast_nullable_to_non_nullable
as String?,episodeCount: freezed == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloFetchResponseDto {

 AudioSiloFetchDto get fetch;
/// Create a copy of AudioSiloFetchResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFetchResponseDtoCopyWith<AudioSiloFetchResponseDto> get copyWith => _$AudioSiloFetchResponseDtoCopyWithImpl<AudioSiloFetchResponseDto>(this as AudioSiloFetchResponseDto, _$identity);

  /// Serializes this AudioSiloFetchResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFetchResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFetchResponseDto&&(identical(other.fetch, _this.fetch) || other.fetch == _this.fetch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFetchResponseDto;
  return Object.hash(runtimeType,_this.fetch);
}

@override
String toString() {
  final _this = this as AudioSiloFetchResponseDto;
  return 'AudioSiloFetchResponseDto(fetch: ${_this.fetch})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFetchResponseDtoCopyWith<$Res>  {
  factory $AudioSiloFetchResponseDtoCopyWith(AudioSiloFetchResponseDto value, $Res Function(AudioSiloFetchResponseDto) _then) = _$AudioSiloFetchResponseDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloFetchDto fetch
});


$AudioSiloFetchDtoCopyWith<$Res> get fetch;

}
/// @nodoc
class _$AudioSiloFetchResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloFetchResponseDtoCopyWith<$Res> {
  _$AudioSiloFetchResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFetchResponseDto _self;
  final $Res Function(AudioSiloFetchResponseDto) _then;

/// Create a copy of AudioSiloFetchResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fetch = null,}) {
  return _then(AudioSiloFetchResponseDto(
fetch: null == fetch ? _self.fetch : fetch // ignore: cast_nullable_to_non_nullable
as AudioSiloFetchDto,
  ));
}
/// Create a copy of AudioSiloFetchResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloFetchDtoCopyWith<$Res> get fetch {
  
  return $AudioSiloFetchDtoCopyWith<$Res>(_self.fetch, (value) {
    return _then(_self.copyWith(fetch: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloFetchResponseDto].
extension AudioSiloFetchResponseDtoPatterns on AudioSiloFetchResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFetchResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFetchResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFetchResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFetchResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFetchResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFetchResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloFetchDto fetch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFetchResponseDto() when $default != null:
return $default(_that.fetch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloFetchDto fetch)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFetchResponseDto():
return $default(_that.fetch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloFetchDto fetch)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFetchResponseDto() when $default != null:
return $default(_that.fetch);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFetchResponseDto implements AudioSiloFetchResponseDto {
  const _AudioSiloFetchResponseDto({required this.fetch});
  factory _AudioSiloFetchResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFetchResponseDtoFromJson(json);

@override final  AudioSiloFetchDto fetch;

/// Create a copy of AudioSiloFetchResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFetchResponseDtoCopyWith<_AudioSiloFetchResponseDto> get copyWith => __$AudioSiloFetchResponseDtoCopyWithImpl<_AudioSiloFetchResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFetchResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFetchResponseDto&&(identical(other.fetch, fetch) || other.fetch == fetch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fetch);
}

@override
String toString() {
    return 'AudioSiloFetchResponseDto(fetch: $fetch)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFetchResponseDtoCopyWith<$Res> implements $AudioSiloFetchResponseDtoCopyWith<$Res> {
  factory _$AudioSiloFetchResponseDtoCopyWith(_AudioSiloFetchResponseDto value, $Res Function(_AudioSiloFetchResponseDto) _then) = __$AudioSiloFetchResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloFetchDto fetch
});


@override $AudioSiloFetchDtoCopyWith<$Res> get fetch;

}
/// @nodoc
class __$AudioSiloFetchResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloFetchResponseDtoCopyWith<$Res> {
  __$AudioSiloFetchResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFetchResponseDto _self;
  final $Res Function(_AudioSiloFetchResponseDto) _then;

/// Create a copy of AudioSiloFetchResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fetch = null,}) {
  return _then(_AudioSiloFetchResponseDto(
fetch: null == fetch ? _self.fetch : fetch // ignore: cast_nullable_to_non_nullable
as AudioSiloFetchDto,
  ));
}

/// Create a copy of AudioSiloFetchResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloFetchDtoCopyWith<$Res> get fetch {
  
  return $AudioSiloFetchDtoCopyWith<$Res>(_self.fetch, (value) {
    return _then(_self.copyWith(fetch: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloFetchDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get state;@JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic) int? get bytesReceived;@JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic) int? get bytesTotal; AudioSiloPodcastErrorDto? get error;
/// Create a copy of AudioSiloFetchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFetchDtoCopyWith<AudioSiloFetchDto> get copyWith => _$AudioSiloFetchDtoCopyWithImpl<AudioSiloFetchDto>(this as AudioSiloFetchDto, _$identity);

  /// Serializes this AudioSiloFetchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFetchDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFetchDto&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.bytesReceived, _this.bytesReceived) || other.bytesReceived == _this.bytesReceived)&&(identical(other.bytesTotal, _this.bytesTotal) || other.bytesTotal == _this.bytesTotal)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFetchDto;
  return Object.hash(runtimeType,_this.state,_this.bytesReceived,_this.bytesTotal,_this.error);
}

@override
String toString() {
  final _this = this as AudioSiloFetchDto;
  return 'AudioSiloFetchDto(state: ${_this.state}, bytesReceived: ${_this.bytesReceived}, bytesTotal: ${_this.bytesTotal}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFetchDtoCopyWith<$Res>  {
  factory $AudioSiloFetchDtoCopyWith(AudioSiloFetchDto value, $Res Function(AudioSiloFetchDto) _then) = _$AudioSiloFetchDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic) int? bytesReceived,@JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic) int? bytesTotal, AudioSiloPodcastErrorDto? error
});


$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error;

}
/// @nodoc
class _$AudioSiloFetchDtoCopyWithImpl<$Res>
    implements $AudioSiloFetchDtoCopyWith<$Res> {
  _$AudioSiloFetchDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFetchDto _self;
  final $Res Function(AudioSiloFetchDto) _then;

/// Create a copy of AudioSiloFetchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = freezed,Object? bytesReceived = freezed,Object? bytesTotal = freezed,Object? error = freezed,}) {
  return _then(AudioSiloFetchDto(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,bytesReceived: freezed == bytesReceived ? _self.bytesReceived : bytesReceived // ignore: cast_nullable_to_non_nullable
as int?,bytesTotal: freezed == bytesTotal ? _self.bytesTotal : bytesTotal // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastErrorDto?,
  ));
}
/// Create a copy of AudioSiloFetchDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $AudioSiloPodcastErrorDtoCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloFetchDto].
extension AudioSiloFetchDtoPatterns on AudioSiloFetchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFetchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFetchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFetchDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFetchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFetchDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFetchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic)  int? bytesReceived, @JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic)  int? bytesTotal,  AudioSiloPodcastErrorDto? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFetchDto() when $default != null:
return $default(_that.state,_that.bytesReceived,_that.bytesTotal,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic)  int? bytesReceived, @JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic)  int? bytesTotal,  AudioSiloPodcastErrorDto? error)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFetchDto():
return $default(_that.state,_that.bytesReceived,_that.bytesTotal,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic)  int? bytesReceived, @JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic)  int? bytesTotal,  AudioSiloPodcastErrorDto? error)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFetchDto() when $default != null:
return $default(_that.state,_that.bytesReceived,_that.bytesTotal,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFetchDto implements AudioSiloFetchDto {
  const _AudioSiloFetchDto({@JsonKey(fromJson: jsonNonEmptyString) this.state, @JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic) this.bytesReceived, @JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic) this.bytesTotal, this.error});
  factory _AudioSiloFetchDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFetchDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? state;
@override@JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic) final  int? bytesReceived;
@override@JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic) final  int? bytesTotal;
@override final  AudioSiloPodcastErrorDto? error;

/// Create a copy of AudioSiloFetchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFetchDtoCopyWith<_AudioSiloFetchDto> get copyWith => __$AudioSiloFetchDtoCopyWithImpl<_AudioSiloFetchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFetchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFetchDto&&(identical(other.state, state) || other.state == state)&&(identical(other.bytesReceived, bytesReceived) || other.bytesReceived == bytesReceived)&&(identical(other.bytesTotal, bytesTotal) || other.bytesTotal == bytesTotal)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,bytesReceived,bytesTotal,error);
}

@override
String toString() {
    return 'AudioSiloFetchDto(state: $state, bytesReceived: $bytesReceived, bytesTotal: $bytesTotal, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFetchDtoCopyWith<$Res> implements $AudioSiloFetchDtoCopyWith<$Res> {
  factory _$AudioSiloFetchDtoCopyWith(_AudioSiloFetchDto value, $Res Function(_AudioSiloFetchDto) _then) = __$AudioSiloFetchDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(name: 'bytes_received', fromJson: jsonIntFromDynamic) int? bytesReceived,@JsonKey(name: 'bytes_total', fromJson: jsonIntFromDynamic) int? bytesTotal, AudioSiloPodcastErrorDto? error
});


@override $AudioSiloPodcastErrorDtoCopyWith<$Res>? get error;

}
/// @nodoc
class __$AudioSiloFetchDtoCopyWithImpl<$Res>
    implements _$AudioSiloFetchDtoCopyWith<$Res> {
  __$AudioSiloFetchDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFetchDto _self;
  final $Res Function(_AudioSiloFetchDto) _then;

/// Create a copy of AudioSiloFetchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = freezed,Object? bytesReceived = freezed,Object? bytesTotal = freezed,Object? error = freezed,}) {
  return _then(_AudioSiloFetchDto(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,bytesReceived: freezed == bytesReceived ? _self.bytesReceived : bytesReceived // ignore: cast_nullable_to_non_nullable
as int?,bytesTotal: freezed == bytesTotal ? _self.bytesTotal : bytesTotal // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastErrorDto?,
  ));
}

/// Create a copy of AudioSiloFetchDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $AudioSiloPodcastErrorDtoCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloOpmlImportResponseDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId; List<AudioSiloOpmlImportRowDto> get rows;
/// Create a copy of AudioSiloOpmlImportResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloOpmlImportResponseDtoCopyWith<AudioSiloOpmlImportResponseDto> get copyWith => _$AudioSiloOpmlImportResponseDtoCopyWithImpl<AudioSiloOpmlImportResponseDto>(this as AudioSiloOpmlImportResponseDto, _$identity);

  /// Serializes this AudioSiloOpmlImportResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloOpmlImportResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloOpmlImportResponseDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloOpmlImportResponseDto;
  return Object.hash(runtimeType,_this.libraryId,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as AudioSiloOpmlImportResponseDto;
  return 'AudioSiloOpmlImportResponseDto(libraryId: ${_this.libraryId}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $AudioSiloOpmlImportResponseDtoCopyWith<$Res>  {
  factory $AudioSiloOpmlImportResponseDtoCopyWith(AudioSiloOpmlImportResponseDto value, $Res Function(AudioSiloOpmlImportResponseDto) _then) = _$AudioSiloOpmlImportResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId, List<AudioSiloOpmlImportRowDto> rows
});




}
/// @nodoc
class _$AudioSiloOpmlImportResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloOpmlImportResponseDtoCopyWith<$Res> {
  _$AudioSiloOpmlImportResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloOpmlImportResponseDto _self;
  final $Res Function(AudioSiloOpmlImportResponseDto) _then;

/// Create a copy of AudioSiloOpmlImportResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? rows = null,}) {
  return _then(AudioSiloOpmlImportResponseDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<AudioSiloOpmlImportRowDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloOpmlImportResponseDto].
extension AudioSiloOpmlImportResponseDtoPatterns on AudioSiloOpmlImportResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloOpmlImportResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloOpmlImportResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloOpmlImportResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloOpmlImportResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloOpmlImportResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloOpmlImportResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId,  List<AudioSiloOpmlImportRowDto> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloOpmlImportResponseDto() when $default != null:
return $default(_that.libraryId,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId,  List<AudioSiloOpmlImportRowDto> rows)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloOpmlImportResponseDto():
return $default(_that.libraryId,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId,  List<AudioSiloOpmlImportRowDto> rows)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloOpmlImportResponseDto() when $default != null:
return $default(_that.libraryId,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloOpmlImportResponseDto implements AudioSiloOpmlImportResponseDto {
  const _AudioSiloOpmlImportResponseDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId,  List<AudioSiloOpmlImportRowDto> rows = const <AudioSiloOpmlImportRowDto>[]}): _rows = rows;
  factory _AudioSiloOpmlImportResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloOpmlImportResponseDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
 final  List<AudioSiloOpmlImportRowDto> _rows;
@override@JsonKey() List<AudioSiloOpmlImportRowDto> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of AudioSiloOpmlImportResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloOpmlImportResponseDtoCopyWith<_AudioSiloOpmlImportResponseDto> get copyWith => __$AudioSiloOpmlImportResponseDtoCopyWithImpl<_AudioSiloOpmlImportResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloOpmlImportResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloOpmlImportResponseDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&const DeepCollectionEquality().equals(other.rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,const DeepCollectionEquality().hash(_rows));
}

@override
String toString() {
    return 'AudioSiloOpmlImportResponseDto(libraryId: $libraryId, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloOpmlImportResponseDtoCopyWith<$Res> implements $AudioSiloOpmlImportResponseDtoCopyWith<$Res> {
  factory _$AudioSiloOpmlImportResponseDtoCopyWith(_AudioSiloOpmlImportResponseDto value, $Res Function(_AudioSiloOpmlImportResponseDto) _then) = __$AudioSiloOpmlImportResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId, List<AudioSiloOpmlImportRowDto> rows
});




}
/// @nodoc
class __$AudioSiloOpmlImportResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloOpmlImportResponseDtoCopyWith<$Res> {
  __$AudioSiloOpmlImportResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloOpmlImportResponseDto _self;
  final $Res Function(_AudioSiloOpmlImportResponseDto) _then;

/// Create a copy of AudioSiloOpmlImportResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? rows = null,}) {
  return _then(_AudioSiloOpmlImportResponseDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<AudioSiloOpmlImportRowDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloOpmlImportRowDto {

@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic) int? get outlineIndex;@JsonKey(fromJson: jsonNonEmptyString) String? get status;@JsonKey(fromJson: jsonNonEmptyString) String? get feed;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get private;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic) String? get requestId;@JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic) int? get duplicateOf; AudioSiloPodcastErrorDto? get error;
/// Create a copy of AudioSiloOpmlImportRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloOpmlImportRowDtoCopyWith<AudioSiloOpmlImportRowDto> get copyWith => _$AudioSiloOpmlImportRowDtoCopyWithImpl<AudioSiloOpmlImportRowDto>(this as AudioSiloOpmlImportRowDto, _$identity);

  /// Serializes this AudioSiloOpmlImportRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloOpmlImportRowDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloOpmlImportRowDto&&(identical(other.outlineIndex, _this.outlineIndex) || other.outlineIndex == _this.outlineIndex)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.feed, _this.feed) || other.feed == _this.feed)&&(identical(other.private, _this.private) || other.private == _this.private)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.requestId, _this.requestId) || other.requestId == _this.requestId)&&(identical(other.duplicateOf, _this.duplicateOf) || other.duplicateOf == _this.duplicateOf)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloOpmlImportRowDto;
  return Object.hash(runtimeType,_this.outlineIndex,_this.status,_this.feed,_this.private,_this.path,_this.requestId,_this.duplicateOf,_this.error);
}

@override
String toString() {
  final _this = this as AudioSiloOpmlImportRowDto;
  return 'AudioSiloOpmlImportRowDto(outlineIndex: ${_this.outlineIndex}, status: ${_this.status}, feed: ${_this.feed}, private: ${_this.private}, path: ${_this.path}, requestId: ${_this.requestId}, duplicateOf: ${_this.duplicateOf}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $AudioSiloOpmlImportRowDtoCopyWith<$Res>  {
  factory $AudioSiloOpmlImportRowDtoCopyWith(AudioSiloOpmlImportRowDto value, $Res Function(AudioSiloOpmlImportRowDto) _then) = _$AudioSiloOpmlImportRowDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic) int? outlineIndex,@JsonKey(fromJson: jsonNonEmptyString) String? status,@JsonKey(fromJson: jsonNonEmptyString) String? feed,@JsonKey(fromJson: jsonBoolFromDynamic) bool? private,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic) String? requestId,@JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic) int? duplicateOf, AudioSiloPodcastErrorDto? error
});


$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error;

}
/// @nodoc
class _$AudioSiloOpmlImportRowDtoCopyWithImpl<$Res>
    implements $AudioSiloOpmlImportRowDtoCopyWith<$Res> {
  _$AudioSiloOpmlImportRowDtoCopyWithImpl(this._self, this._then);

  final AudioSiloOpmlImportRowDto _self;
  final $Res Function(AudioSiloOpmlImportRowDto) _then;

/// Create a copy of AudioSiloOpmlImportRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outlineIndex = freezed,Object? status = freezed,Object? feed = freezed,Object? private = freezed,Object? path = freezed,Object? requestId = freezed,Object? duplicateOf = freezed,Object? error = freezed,}) {
  return _then(AudioSiloOpmlImportRowDto(
outlineIndex: freezed == outlineIndex ? _self.outlineIndex : outlineIndex // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,feed: freezed == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as String?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,duplicateOf: freezed == duplicateOf ? _self.duplicateOf : duplicateOf // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastErrorDto?,
  ));
}
/// Create a copy of AudioSiloOpmlImportRowDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $AudioSiloPodcastErrorDtoCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloOpmlImportRowDto].
extension AudioSiloOpmlImportRowDtoPatterns on AudioSiloOpmlImportRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloOpmlImportRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloOpmlImportRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloOpmlImportRowDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloOpmlImportRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloOpmlImportRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloOpmlImportRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic)  int? outlineIndex, @JsonKey(fromJson: jsonNonEmptyString)  String? status, @JsonKey(fromJson: jsonNonEmptyString)  String? feed, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic)  String? requestId, @JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic)  int? duplicateOf,  AudioSiloPodcastErrorDto? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloOpmlImportRowDto() when $default != null:
return $default(_that.outlineIndex,_that.status,_that.feed,_that.private,_that.path,_that.requestId,_that.duplicateOf,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic)  int? outlineIndex, @JsonKey(fromJson: jsonNonEmptyString)  String? status, @JsonKey(fromJson: jsonNonEmptyString)  String? feed, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic)  String? requestId, @JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic)  int? duplicateOf,  AudioSiloPodcastErrorDto? error)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloOpmlImportRowDto():
return $default(_that.outlineIndex,_that.status,_that.feed,_that.private,_that.path,_that.requestId,_that.duplicateOf,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic)  int? outlineIndex, @JsonKey(fromJson: jsonNonEmptyString)  String? status, @JsonKey(fromJson: jsonNonEmptyString)  String? feed, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? private, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic)  String? requestId, @JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic)  int? duplicateOf,  AudioSiloPodcastErrorDto? error)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloOpmlImportRowDto() when $default != null:
return $default(_that.outlineIndex,_that.status,_that.feed,_that.private,_that.path,_that.requestId,_that.duplicateOf,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloOpmlImportRowDto implements AudioSiloOpmlImportRowDto {
  const _AudioSiloOpmlImportRowDto({@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic) this.outlineIndex, @JsonKey(fromJson: jsonNonEmptyString) this.status, @JsonKey(fromJson: jsonNonEmptyString) this.feed, @JsonKey(fromJson: jsonBoolFromDynamic) this.private, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic) this.requestId, @JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic) this.duplicateOf, this.error});
  factory _AudioSiloOpmlImportRowDto.fromJson(Map<String, dynamic> json) => _$AudioSiloOpmlImportRowDtoFromJson(json);

@override@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic) final  int? outlineIndex;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? status;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? feed;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? private;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic) final  String? requestId;
@override@JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic) final  int? duplicateOf;
@override final  AudioSiloPodcastErrorDto? error;

/// Create a copy of AudioSiloOpmlImportRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloOpmlImportRowDtoCopyWith<_AudioSiloOpmlImportRowDto> get copyWith => __$AudioSiloOpmlImportRowDtoCopyWithImpl<_AudioSiloOpmlImportRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloOpmlImportRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloOpmlImportRowDto&&(identical(other.outlineIndex, outlineIndex) || other.outlineIndex == outlineIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.feed, feed) || other.feed == feed)&&(identical(other.private, private) || other.private == private)&&(identical(other.path, path) || other.path == path)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.duplicateOf, duplicateOf) || other.duplicateOf == duplicateOf)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,outlineIndex,status,feed,private,path,requestId,duplicateOf,error);
}

@override
String toString() {
    return 'AudioSiloOpmlImportRowDto(outlineIndex: $outlineIndex, status: $status, feed: $feed, private: $private, path: $path, requestId: $requestId, duplicateOf: $duplicateOf, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloOpmlImportRowDtoCopyWith<$Res> implements $AudioSiloOpmlImportRowDtoCopyWith<$Res> {
  factory _$AudioSiloOpmlImportRowDtoCopyWith(_AudioSiloOpmlImportRowDto value, $Res Function(_AudioSiloOpmlImportRowDto) _then) = __$AudioSiloOpmlImportRowDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'outline_index', fromJson: jsonIntFromDynamic) int? outlineIndex,@JsonKey(fromJson: jsonNonEmptyString) String? status,@JsonKey(fromJson: jsonNonEmptyString) String? feed,@JsonKey(fromJson: jsonBoolFromDynamic) bool? private,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'request_id', fromJson: jsonStringFromDynamic) String? requestId,@JsonKey(name: 'duplicate_of', fromJson: jsonIntFromDynamic) int? duplicateOf, AudioSiloPodcastErrorDto? error
});


@override $AudioSiloPodcastErrorDtoCopyWith<$Res>? get error;

}
/// @nodoc
class __$AudioSiloOpmlImportRowDtoCopyWithImpl<$Res>
    implements _$AudioSiloOpmlImportRowDtoCopyWith<$Res> {
  __$AudioSiloOpmlImportRowDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloOpmlImportRowDto _self;
  final $Res Function(_AudioSiloOpmlImportRowDto) _then;

/// Create a copy of AudioSiloOpmlImportRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outlineIndex = freezed,Object? status = freezed,Object? feed = freezed,Object? private = freezed,Object? path = freezed,Object? requestId = freezed,Object? duplicateOf = freezed,Object? error = freezed,}) {
  return _then(_AudioSiloOpmlImportRowDto(
outlineIndex: freezed == outlineIndex ? _self.outlineIndex : outlineIndex // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,feed: freezed == feed ? _self.feed : feed // ignore: cast_nullable_to_non_nullable
as String?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,duplicateOf: freezed == duplicateOf ? _self.duplicateOf : duplicateOf // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AudioSiloPodcastErrorDto?,
  ));
}

/// Create a copy of AudioSiloOpmlImportRowDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPodcastErrorDtoCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $AudioSiloPodcastErrorDtoCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
