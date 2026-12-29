// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'internal_media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InternalMedia {

@JsonKey(name: "libraryId") String get libraryId;@JsonKey(name: "libraryId") set libraryId(String value);@JsonKey(name: "itemId") String get itemId;@JsonKey(name: "itemId") set itemId(String value);@JsonKey(name: "episodeId") String? get episodeId;@JsonKey(name: "episodeId") set episodeId(String? value);@JsonKey(name: "sessionId") String get sessionId;@JsonKey(name: "sessionId") set sessionId(String value);@JsonKey(name: "title") String get title;@JsonKey(name: "title") set title(String value);@JsonKey(name: "subtitle") String? get subtitle;@JsonKey(name: "subtitle") set subtitle(String? value);@JsonKey(name: "author") String? get author;@JsonKey(name: "author") set author(String? value);@JsonKey(name: "narrator") String? get narrator;@JsonKey(name: "narrator") set narrator(String? value);@JsonKey(name: "series") String? get series;@JsonKey(name: "series") set series(String? value);@JsonKey(name: "seriesPosition") String? get seriesPosition;@JsonKey(name: "seriesPosition") set seriesPosition(String? value);@JsonKey(name: "cover") Uri? get cover;@JsonKey(name: "cover") set cover(Uri? value);@JsonKey(name: "coverAsset") CoverAsset? get coverAsset;@JsonKey(name: "coverAsset") set coverAsset(CoverAsset? value);@JsonKey(name: "tracks") List<InternalTrack> get tracks;@JsonKey(name: "tracks") set tracks(List<InternalTrack> value);@JsonKey(name: "chapters") List<InternalChapter>? get chapters;@JsonKey(name: "chapters") set chapters(List<InternalChapter>? value);@JsonKey(name: "duration") double? get duration;@JsonKey(name: "duration") set duration(double? value);@JsonKey(name: "local", defaultValue: false) bool get local;@JsonKey(name: "local", defaultValue: false) set local(bool value);@JsonKey(name: "saf") bool get saf;@JsonKey(name: "saf") set saf(bool value);
/// Create a copy of InternalMedia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternalMediaCopyWith<InternalMedia> get copyWith => _$InternalMediaCopyWithImpl<InternalMedia>(this as InternalMedia, _$identity);

  /// Serializes this InternalMedia to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  final _this = this as InternalMedia;
  return 'InternalMedia(libraryId: ${_this.libraryId}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, sessionId: ${_this.sessionId}, title: ${_this.title}, subtitle: ${_this.subtitle}, author: ${_this.author}, narrator: ${_this.narrator}, series: ${_this.series}, seriesPosition: ${_this.seriesPosition}, cover: ${_this.cover}, coverAsset: ${_this.coverAsset}, tracks: ${_this.tracks}, chapters: ${_this.chapters}, duration: ${_this.duration}, local: ${_this.local}, saf: ${_this.saf})';
}


}

/// @nodoc
abstract mixin class $InternalMediaCopyWith<$Res>  {
  factory $InternalMediaCopyWith(InternalMedia value, $Res Function(InternalMedia) _then) = _$InternalMediaCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "libraryId") String libraryId,@JsonKey(name: "itemId") String itemId,@JsonKey(name: "episodeId") String? episodeId,@JsonKey(name: "sessionId") String sessionId,@JsonKey(name: "title") String title,@JsonKey(name: "subtitle") String? subtitle,@JsonKey(name: "author") String? author,@JsonKey(name: "narrator") String? narrator,@JsonKey(name: "series") String? series,@JsonKey(name: "seriesPosition") String? seriesPosition,@JsonKey(name: "cover") Uri? cover,@JsonKey(name: "coverAsset") CoverAsset? coverAsset,@JsonKey(name: "tracks") List<InternalTrack> tracks,@JsonKey(name: "chapters") List<InternalChapter>? chapters,@JsonKey(name: "duration") double? duration,@JsonKey(name: "local", defaultValue: false) bool local,@JsonKey(name: "saf") bool saf
});


$CoverAssetCopyWith<$Res>? get coverAsset;

}
/// @nodoc
class _$InternalMediaCopyWithImpl<$Res>
    implements $InternalMediaCopyWith<$Res> {
  _$InternalMediaCopyWithImpl(this._self, this._then);

  final InternalMedia _self;
  final $Res Function(InternalMedia) _then;

/// Create a copy of InternalMedia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = null,Object? itemId = null,Object? episodeId = freezed,Object? sessionId = null,Object? title = null,Object? subtitle = freezed,Object? author = freezed,Object? narrator = freezed,Object? series = freezed,Object? seriesPosition = freezed,Object? cover = freezed,Object? coverAsset = freezed,Object? tracks = null,Object? chapters = freezed,Object? duration = freezed,Object? local = null,Object? saf = null,}) {
  return _then(InternalMedia(
libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,seriesPosition: freezed == seriesPosition ? _self.seriesPosition : seriesPosition // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as Uri?,coverAsset: freezed == coverAsset ? _self.coverAsset : coverAsset // ignore: cast_nullable_to_non_nullable
as CoverAsset?,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<InternalTrack>,chapters: freezed == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<InternalChapter>?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as bool,saf: null == saf ? _self.saf : saf // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of InternalMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get coverAsset {
    if (_self.coverAsset == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.coverAsset!, (value) {
    return _then(_self.copyWith(coverAsset: value));
  });
}
}


/// Adds pattern-matching-related methods to [InternalMedia].
extension InternalMediaPatterns on InternalMedia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternalMedia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternalMedia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternalMedia value)  $default,){
final _that = this;
switch (_that) {
case _InternalMedia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternalMedia value)?  $default,){
final _that = this;
switch (_that) {
case _InternalMedia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "libraryId")  String libraryId, @JsonKey(name: "itemId")  String itemId, @JsonKey(name: "episodeId")  String? episodeId, @JsonKey(name: "sessionId")  String sessionId, @JsonKey(name: "title")  String title, @JsonKey(name: "subtitle")  String? subtitle, @JsonKey(name: "author")  String? author, @JsonKey(name: "narrator")  String? narrator, @JsonKey(name: "series")  String? series, @JsonKey(name: "seriesPosition")  String? seriesPosition, @JsonKey(name: "cover")  Uri? cover, @JsonKey(name: "coverAsset")  CoverAsset? coverAsset, @JsonKey(name: "tracks")  List<InternalTrack> tracks, @JsonKey(name: "chapters")  List<InternalChapter>? chapters, @JsonKey(name: "duration")  double? duration, @JsonKey(name: "local", defaultValue: false)  bool local, @JsonKey(name: "saf")  bool saf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternalMedia() when $default != null:
return $default(_that.libraryId,_that.itemId,_that.episodeId,_that.sessionId,_that.title,_that.subtitle,_that.author,_that.narrator,_that.series,_that.seriesPosition,_that.cover,_that.coverAsset,_that.tracks,_that.chapters,_that.duration,_that.local,_that.saf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "libraryId")  String libraryId, @JsonKey(name: "itemId")  String itemId, @JsonKey(name: "episodeId")  String? episodeId, @JsonKey(name: "sessionId")  String sessionId, @JsonKey(name: "title")  String title, @JsonKey(name: "subtitle")  String? subtitle, @JsonKey(name: "author")  String? author, @JsonKey(name: "narrator")  String? narrator, @JsonKey(name: "series")  String? series, @JsonKey(name: "seriesPosition")  String? seriesPosition, @JsonKey(name: "cover")  Uri? cover, @JsonKey(name: "coverAsset")  CoverAsset? coverAsset, @JsonKey(name: "tracks")  List<InternalTrack> tracks, @JsonKey(name: "chapters")  List<InternalChapter>? chapters, @JsonKey(name: "duration")  double? duration, @JsonKey(name: "local", defaultValue: false)  bool local, @JsonKey(name: "saf")  bool saf)  $default,) {final _that = this;
switch (_that) {
case _InternalMedia():
return $default(_that.libraryId,_that.itemId,_that.episodeId,_that.sessionId,_that.title,_that.subtitle,_that.author,_that.narrator,_that.series,_that.seriesPosition,_that.cover,_that.coverAsset,_that.tracks,_that.chapters,_that.duration,_that.local,_that.saf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "libraryId")  String libraryId, @JsonKey(name: "itemId")  String itemId, @JsonKey(name: "episodeId")  String? episodeId, @JsonKey(name: "sessionId")  String sessionId, @JsonKey(name: "title")  String title, @JsonKey(name: "subtitle")  String? subtitle, @JsonKey(name: "author")  String? author, @JsonKey(name: "narrator")  String? narrator, @JsonKey(name: "series")  String? series, @JsonKey(name: "seriesPosition")  String? seriesPosition, @JsonKey(name: "cover")  Uri? cover, @JsonKey(name: "coverAsset")  CoverAsset? coverAsset, @JsonKey(name: "tracks")  List<InternalTrack> tracks, @JsonKey(name: "chapters")  List<InternalChapter>? chapters, @JsonKey(name: "duration")  double? duration, @JsonKey(name: "local", defaultValue: false)  bool local, @JsonKey(name: "saf")  bool saf)?  $default,) {final _that = this;
switch (_that) {
case _InternalMedia() when $default != null:
return $default(_that.libraryId,_that.itemId,_that.episodeId,_that.sessionId,_that.title,_that.subtitle,_that.author,_that.narrator,_that.series,_that.seriesPosition,_that.cover,_that.coverAsset,_that.tracks,_that.chapters,_that.duration,_that.local,_that.saf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternalMedia extends InternalMedia {
   _InternalMedia({@JsonKey(name: "libraryId") required this.libraryId, @JsonKey(name: "itemId") required this.itemId, @JsonKey(name: "episodeId") required this.episodeId, @JsonKey(name: "sessionId") required this.sessionId, @JsonKey(name: "title") required this.title, @JsonKey(name: "subtitle") this.subtitle, @JsonKey(name: "author") this.author, @JsonKey(name: "narrator") this.narrator, @JsonKey(name: "series") this.series, @JsonKey(name: "seriesPosition") this.seriesPosition, @JsonKey(name: "cover") this.cover, @JsonKey(name: "coverAsset") this.coverAsset, @JsonKey(name: "tracks") required this.tracks, @JsonKey(name: "chapters") this.chapters, @JsonKey(name: "duration") this.duration, @JsonKey(name: "local", defaultValue: false) required this.local, @JsonKey(name: "saf") required this.saf}): super._();
  factory _InternalMedia.fromJson(Map<String, dynamic> json) => _$InternalMediaFromJson(json);

@override@JsonKey(name: "libraryId")  String libraryId;
@override@JsonKey(name: "itemId")  String itemId;
@override@JsonKey(name: "episodeId")  String? episodeId;
@override@JsonKey(name: "sessionId")  String sessionId;
@override@JsonKey(name: "title")  String title;
@override@JsonKey(name: "subtitle")  String? subtitle;
@override@JsonKey(name: "author")  String? author;
@override@JsonKey(name: "narrator")  String? narrator;
@override@JsonKey(name: "series")  String? series;
@override@JsonKey(name: "seriesPosition")  String? seriesPosition;
@override@JsonKey(name: "cover")  Uri? cover;
@override@JsonKey(name: "coverAsset")  CoverAsset? coverAsset;
@override@JsonKey(name: "tracks")  List<InternalTrack> tracks;
@override@JsonKey(name: "chapters")  List<InternalChapter>? chapters;
@override@JsonKey(name: "duration")  double? duration;
@override@JsonKey(name: "local", defaultValue: false)  bool local;
@override@JsonKey(name: "saf")  bool saf;

/// Create a copy of InternalMedia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalMediaCopyWith<_InternalMedia> get copyWith => __$InternalMediaCopyWithImpl<_InternalMedia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternalMediaToJson(this, );
}



@override
String toString() {
    return 'InternalMedia(libraryId: $libraryId, itemId: $itemId, episodeId: $episodeId, sessionId: $sessionId, title: $title, subtitle: $subtitle, author: $author, narrator: $narrator, series: $series, seriesPosition: $seriesPosition, cover: $cover, coverAsset: $coverAsset, tracks: $tracks, chapters: $chapters, duration: $duration, local: $local, saf: $saf)';
}


}

/// @nodoc
abstract mixin class _$InternalMediaCopyWith<$Res> implements $InternalMediaCopyWith<$Res> {
  factory _$InternalMediaCopyWith(_InternalMedia value, $Res Function(_InternalMedia) _then) = __$InternalMediaCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "libraryId") String libraryId,@JsonKey(name: "itemId") String itemId,@JsonKey(name: "episodeId") String? episodeId,@JsonKey(name: "sessionId") String sessionId,@JsonKey(name: "title") String title,@JsonKey(name: "subtitle") String? subtitle,@JsonKey(name: "author") String? author,@JsonKey(name: "narrator") String? narrator,@JsonKey(name: "series") String? series,@JsonKey(name: "seriesPosition") String? seriesPosition,@JsonKey(name: "cover") Uri? cover,@JsonKey(name: "coverAsset") CoverAsset? coverAsset,@JsonKey(name: "tracks") List<InternalTrack> tracks,@JsonKey(name: "chapters") List<InternalChapter>? chapters,@JsonKey(name: "duration") double? duration,@JsonKey(name: "local", defaultValue: false) bool local,@JsonKey(name: "saf") bool saf
});


@override $CoverAssetCopyWith<$Res>? get coverAsset;

}
/// @nodoc
class __$InternalMediaCopyWithImpl<$Res>
    implements _$InternalMediaCopyWith<$Res> {
  __$InternalMediaCopyWithImpl(this._self, this._then);

  final _InternalMedia _self;
  final $Res Function(_InternalMedia) _then;

/// Create a copy of InternalMedia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = null,Object? itemId = null,Object? episodeId = freezed,Object? sessionId = null,Object? title = null,Object? subtitle = freezed,Object? author = freezed,Object? narrator = freezed,Object? series = freezed,Object? seriesPosition = freezed,Object? cover = freezed,Object? coverAsset = freezed,Object? tracks = null,Object? chapters = freezed,Object? duration = freezed,Object? local = null,Object? saf = null,}) {
  return _then(_InternalMedia(
libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,seriesPosition: freezed == seriesPosition ? _self.seriesPosition : seriesPosition // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as Uri?,coverAsset: freezed == coverAsset ? _self.coverAsset : coverAsset // ignore: cast_nullable_to_non_nullable
as CoverAsset?,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<InternalTrack>,chapters: freezed == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<InternalChapter>?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,local: null == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as bool,saf: null == saf ? _self.saf : saf // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of InternalMedia
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get coverAsset {
    if (_self.coverAsset == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.coverAsset!, (value) {
    return _then(_self.copyWith(coverAsset: value));
  });
}
}


/// @nodoc
mixin _$InternalTrack {

@JsonKey(name: "index") int get index;@JsonKey(name: "duration") double get duration;@JsonKey(name: "url") String? get url;@JsonKey(name: "mimeType") String get mimeType;@JsonKey(name: "start") double? get start;@JsonKey(name: "end") double? get end;
/// Create a copy of InternalTrack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternalTrackCopyWith<InternalTrack> get copyWith => _$InternalTrackCopyWithImpl<InternalTrack>(this as InternalTrack, _$identity);

  /// Serializes this InternalTrack to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternalTrack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternalTrack&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternalTrack;
  return Object.hash(runtimeType,_this.index,_this.duration,_this.url,_this.mimeType,_this.start,_this.end);
}

@override
String toString() {
  final _this = this as InternalTrack;
  return 'InternalTrack(index: ${_this.index}, duration: ${_this.duration}, url: ${_this.url}, mimeType: ${_this.mimeType}, start: ${_this.start}, end: ${_this.end})';
}


}

/// @nodoc
abstract mixin class $InternalTrackCopyWith<$Res>  {
  factory $InternalTrackCopyWith(InternalTrack value, $Res Function(InternalTrack) _then) = _$InternalTrackCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "index") int index,@JsonKey(name: "duration") double duration,@JsonKey(name: "url") String? url,@JsonKey(name: "mimeType") String mimeType,@JsonKey(name: "start") double? start,@JsonKey(name: "end") double? end
});




}
/// @nodoc
class _$InternalTrackCopyWithImpl<$Res>
    implements $InternalTrackCopyWith<$Res> {
  _$InternalTrackCopyWithImpl(this._self, this._then);

  final InternalTrack _self;
  final $Res Function(InternalTrack) _then;

/// Create a copy of InternalTrack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? duration = null,Object? url = freezed,Object? mimeType = null,Object? start = freezed,Object? end = freezed,}) {
  return _then(InternalTrack(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [InternalTrack].
extension InternalTrackPatterns on InternalTrack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternalTrack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternalTrack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternalTrack value)  $default,){
final _that = this;
switch (_that) {
case _InternalTrack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternalTrack value)?  $default,){
final _that = this;
switch (_that) {
case _InternalTrack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "index")  int index, @JsonKey(name: "duration")  double duration, @JsonKey(name: "url")  String? url, @JsonKey(name: "mimeType")  String mimeType, @JsonKey(name: "start")  double? start, @JsonKey(name: "end")  double? end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternalTrack() when $default != null:
return $default(_that.index,_that.duration,_that.url,_that.mimeType,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "index")  int index, @JsonKey(name: "duration")  double duration, @JsonKey(name: "url")  String? url, @JsonKey(name: "mimeType")  String mimeType, @JsonKey(name: "start")  double? start, @JsonKey(name: "end")  double? end)  $default,) {final _that = this;
switch (_that) {
case _InternalTrack():
return $default(_that.index,_that.duration,_that.url,_that.mimeType,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "index")  int index, @JsonKey(name: "duration")  double duration, @JsonKey(name: "url")  String? url, @JsonKey(name: "mimeType")  String mimeType, @JsonKey(name: "start")  double? start, @JsonKey(name: "end")  double? end)?  $default,) {final _that = this;
switch (_that) {
case _InternalTrack() when $default != null:
return $default(_that.index,_that.duration,_that.url,_that.mimeType,_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternalTrack implements InternalTrack {
  const _InternalTrack({@JsonKey(name: "index") required this.index, @JsonKey(name: "duration") required this.duration, @JsonKey(name: "url") required this.url, @JsonKey(name: "mimeType") required this.mimeType, @JsonKey(name: "start") this.start, @JsonKey(name: "end") this.end});
  factory _InternalTrack.fromJson(Map<String, dynamic> json) => _$InternalTrackFromJson(json);

@override@JsonKey(name: "index") final  int index;
@override@JsonKey(name: "duration") final  double duration;
@override@JsonKey(name: "url") final  String? url;
@override@JsonKey(name: "mimeType") final  String mimeType;
@override@JsonKey(name: "start") final  double? start;
@override@JsonKey(name: "end") final  double? end;

/// Create a copy of InternalTrack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalTrackCopyWith<_InternalTrack> get copyWith => __$InternalTrackCopyWithImpl<_InternalTrack>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternalTrackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternalTrack&&(identical(other.index, index) || other.index == index)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.url, url) || other.url == url)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,duration,url,mimeType,start,end);
}

@override
String toString() {
    return 'InternalTrack(index: $index, duration: $duration, url: $url, mimeType: $mimeType, start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$InternalTrackCopyWith<$Res> implements $InternalTrackCopyWith<$Res> {
  factory _$InternalTrackCopyWith(_InternalTrack value, $Res Function(_InternalTrack) _then) = __$InternalTrackCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "index") int index,@JsonKey(name: "duration") double duration,@JsonKey(name: "url") String? url,@JsonKey(name: "mimeType") String mimeType,@JsonKey(name: "start") double? start,@JsonKey(name: "end") double? end
});




}
/// @nodoc
class __$InternalTrackCopyWithImpl<$Res>
    implements _$InternalTrackCopyWith<$Res> {
  __$InternalTrackCopyWithImpl(this._self, this._then);

  final _InternalTrack _self;
  final $Res Function(_InternalTrack) _then;

/// Create a copy of InternalTrack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? duration = null,Object? url = freezed,Object? mimeType = null,Object? start = freezed,Object? end = freezed,}) {
  return _then(_InternalTrack(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$InternalChapter {

@JsonKey(name: "start") double get start;@JsonKey(name: "end") double get end;@JsonKey(name: "title") String get title;
/// Create a copy of InternalChapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternalChapterCopyWith<InternalChapter> get copyWith => _$InternalChapterCopyWithImpl<InternalChapter>(this as InternalChapter, _$identity);

  /// Serializes this InternalChapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InternalChapter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternalChapter&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InternalChapter;
  return Object.hash(runtimeType,_this.start,_this.end,_this.title);
}

@override
String toString() {
  final _this = this as InternalChapter;
  return 'InternalChapter(start: ${_this.start}, end: ${_this.end}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $InternalChapterCopyWith<$Res>  {
  factory $InternalChapterCopyWith(InternalChapter value, $Res Function(InternalChapter) _then) = _$InternalChapterCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "start") double start,@JsonKey(name: "end") double end,@JsonKey(name: "title") String title
});




}
/// @nodoc
class _$InternalChapterCopyWithImpl<$Res>
    implements $InternalChapterCopyWith<$Res> {
  _$InternalChapterCopyWithImpl(this._self, this._then);

  final InternalChapter _self;
  final $Res Function(InternalChapter) _then;

/// Create a copy of InternalChapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,Object? title = null,}) {
  return _then(InternalChapter(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InternalChapter].
extension InternalChapterPatterns on InternalChapter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InternalChapter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InternalChapter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InternalChapter value)  $default,){
final _that = this;
switch (_that) {
case _InternalChapter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InternalChapter value)?  $default,){
final _that = this;
switch (_that) {
case _InternalChapter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "start")  double start, @JsonKey(name: "end")  double end, @JsonKey(name: "title")  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InternalChapter() when $default != null:
return $default(_that.start,_that.end,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "start")  double start, @JsonKey(name: "end")  double end, @JsonKey(name: "title")  String title)  $default,) {final _that = this;
switch (_that) {
case _InternalChapter():
return $default(_that.start,_that.end,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "start")  double start, @JsonKey(name: "end")  double end, @JsonKey(name: "title")  String title)?  $default,) {final _that = this;
switch (_that) {
case _InternalChapter() when $default != null:
return $default(_that.start,_that.end,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InternalChapter implements InternalChapter {
  const _InternalChapter({@JsonKey(name: "start") required this.start, @JsonKey(name: "end") required this.end, @JsonKey(name: "title") required this.title});
  factory _InternalChapter.fromJson(Map<String, dynamic> json) => _$InternalChapterFromJson(json);

@override@JsonKey(name: "start") final  double start;
@override@JsonKey(name: "end") final  double end;
@override@JsonKey(name: "title") final  String title;

/// Create a copy of InternalChapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalChapterCopyWith<_InternalChapter> get copyWith => __$InternalChapterCopyWithImpl<_InternalChapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InternalChapterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternalChapter&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,start,end,title);
}

@override
String toString() {
    return 'InternalChapter(start: $start, end: $end, title: $title)';
}


}

/// @nodoc
abstract mixin class _$InternalChapterCopyWith<$Res> implements $InternalChapterCopyWith<$Res> {
  factory _$InternalChapterCopyWith(_InternalChapter value, $Res Function(_InternalChapter) _then) = __$InternalChapterCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "start") double start,@JsonKey(name: "end") double end,@JsonKey(name: "title") String title
});




}
/// @nodoc
class __$InternalChapterCopyWithImpl<$Res>
    implements _$InternalChapterCopyWith<$Res> {
  __$InternalChapterCopyWithImpl(this._self, this._then);

  final _InternalChapter _self;
  final $Res Function(_InternalChapter) _then;

/// Create a copy of InternalChapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,Object? title = null,}) {
  return _then(_InternalChapter(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$QueueItem {

@JsonKey(name: "itemId") String get itemId;@JsonKey(name: "episodeId") String? get episodeId;
/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueueItemCopyWith<QueueItem> get copyWith => _$QueueItemCopyWithImpl<QueueItem>(this as QueueItem, _$identity);

  /// Serializes this QueueItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QueueItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QueueItem&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QueueItem;
  return Object.hash(runtimeType,_this.itemId,_this.episodeId);
}

@override
String toString() {
  final _this = this as QueueItem;
  return 'QueueItem(itemId: ${_this.itemId}, episodeId: ${_this.episodeId})';
}


}

/// @nodoc
abstract mixin class $QueueItemCopyWith<$Res>  {
  factory $QueueItemCopyWith(QueueItem value, $Res Function(QueueItem) _then) = _$QueueItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "itemId") String itemId,@JsonKey(name: "episodeId") String? episodeId
});




}
/// @nodoc
class _$QueueItemCopyWithImpl<$Res>
    implements $QueueItemCopyWith<$Res> {
  _$QueueItemCopyWithImpl(this._self, this._then);

  final QueueItem _self;
  final $Res Function(QueueItem) _then;

/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? episodeId = freezed,}) {
  return _then(QueueItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QueueItem].
extension QueueItemPatterns on QueueItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QueueItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QueueItem value)  $default,){
final _that = this;
switch (_that) {
case _QueueItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QueueItem value)?  $default,){
final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "itemId")  String itemId, @JsonKey(name: "episodeId")  String? episodeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
return $default(_that.itemId,_that.episodeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "itemId")  String itemId, @JsonKey(name: "episodeId")  String? episodeId)  $default,) {final _that = this;
switch (_that) {
case _QueueItem():
return $default(_that.itemId,_that.episodeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "itemId")  String itemId, @JsonKey(name: "episodeId")  String? episodeId)?  $default,) {final _that = this;
switch (_that) {
case _QueueItem() when $default != null:
return $default(_that.itemId,_that.episodeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QueueItem implements QueueItem {
  const _QueueItem({@JsonKey(name: "itemId") required this.itemId, @JsonKey(name: "episodeId") this.episodeId});
  factory _QueueItem.fromJson(Map<String, dynamic> json) => _$QueueItemFromJson(json);

@override@JsonKey(name: "itemId") final  String itemId;
@override@JsonKey(name: "episodeId") final  String? episodeId;

/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QueueItemCopyWith<_QueueItem> get copyWith => __$QueueItemCopyWithImpl<_QueueItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QueueItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QueueItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,episodeId);
}

@override
String toString() {
    return 'QueueItem(itemId: $itemId, episodeId: $episodeId)';
}


}

/// @nodoc
abstract mixin class _$QueueItemCopyWith<$Res> implements $QueueItemCopyWith<$Res> {
  factory _$QueueItemCopyWith(_QueueItem value, $Res Function(_QueueItem) _then) = __$QueueItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "itemId") String itemId,@JsonKey(name: "episodeId") String? episodeId
});




}
/// @nodoc
class __$QueueItemCopyWithImpl<$Res>
    implements _$QueueItemCopyWith<$Res> {
  __$QueueItemCopyWithImpl(this._self, this._then);

  final _QueueItem _self;
  final $Res Function(_QueueItem) _then;

/// Create a copy of QueueItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? episodeId = freezed,}) {
  return _then(_QueueItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
