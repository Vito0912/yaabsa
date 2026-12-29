// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'podcast_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PodcastShowSummary {

 String get id; String get libraryId; String get title; String? get author; String? get description; String? get feedUrl; CoverAsset? get cover; int get episodeCount; bool get isFollowed;
/// Create a copy of PodcastShowSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastShowSummaryCopyWith<PodcastShowSummary> get copyWith => _$PodcastShowSummaryCopyWithImpl<PodcastShowSummary>(this as PodcastShowSummary, _$identity);

  /// Serializes this PodcastShowSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PodcastShowSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastShowSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.episodeCount, _this.episodeCount) || other.episodeCount == _this.episodeCount)&&(identical(other.isFollowed, _this.isFollowed) || other.isFollowed == _this.isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PodcastShowSummary;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.title,_this.author,_this.description,_this.feedUrl,_this.cover,_this.episodeCount,_this.isFollowed);
}

@override
String toString() {
  final _this = this as PodcastShowSummary;
  return 'PodcastShowSummary(id: ${_this.id}, libraryId: ${_this.libraryId}, title: ${_this.title}, author: ${_this.author}, description: ${_this.description}, feedUrl: ${_this.feedUrl}, cover: ${_this.cover}, episodeCount: ${_this.episodeCount}, isFollowed: ${_this.isFollowed})';
}


}

/// @nodoc
abstract mixin class $PodcastShowSummaryCopyWith<$Res>  {
  factory $PodcastShowSummaryCopyWith(PodcastShowSummary value, $Res Function(PodcastShowSummary) _then) = _$PodcastShowSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String libraryId, String title, String? author, String? description, String? feedUrl, CoverAsset? cover, int episodeCount, bool isFollowed
});


$CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class _$PodcastShowSummaryCopyWithImpl<$Res>
    implements $PodcastShowSummaryCopyWith<$Res> {
  _$PodcastShowSummaryCopyWithImpl(this._self, this._then);

  final PodcastShowSummary _self;
  final $Res Function(PodcastShowSummary) _then;

/// Create a copy of PodcastShowSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = null,Object? title = null,Object? author = freezed,Object? description = freezed,Object? feedUrl = freezed,Object? cover = freezed,Object? episodeCount = null,Object? isFollowed = null,}) {
  return _then(PodcastShowSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,episodeCount: null == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PodcastShowSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [PodcastShowSummary].
extension PodcastShowSummaryPatterns on PodcastShowSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastShowSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastShowSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastShowSummary value)  $default,){
final _that = this;
switch (_that) {
case _PodcastShowSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastShowSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastShowSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String libraryId,  String title,  String? author,  String? description,  String? feedUrl,  CoverAsset? cover,  int episodeCount,  bool isFollowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastShowSummary() when $default != null:
return $default(_that.id,_that.libraryId,_that.title,_that.author,_that.description,_that.feedUrl,_that.cover,_that.episodeCount,_that.isFollowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String libraryId,  String title,  String? author,  String? description,  String? feedUrl,  CoverAsset? cover,  int episodeCount,  bool isFollowed)  $default,) {final _that = this;
switch (_that) {
case _PodcastShowSummary():
return $default(_that.id,_that.libraryId,_that.title,_that.author,_that.description,_that.feedUrl,_that.cover,_that.episodeCount,_that.isFollowed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String libraryId,  String title,  String? author,  String? description,  String? feedUrl,  CoverAsset? cover,  int episodeCount,  bool isFollowed)?  $default,) {final _that = this;
switch (_that) {
case _PodcastShowSummary() when $default != null:
return $default(_that.id,_that.libraryId,_that.title,_that.author,_that.description,_that.feedUrl,_that.cover,_that.episodeCount,_that.isFollowed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastShowSummary implements PodcastShowSummary {
  const _PodcastShowSummary({required this.id, required this.libraryId, required this.title, this.author, this.description, this.feedUrl, this.cover, this.episodeCount = 0, this.isFollowed = false});
  factory _PodcastShowSummary.fromJson(Map<String, dynamic> json) => _$PodcastShowSummaryFromJson(json);

@override final  String id;
@override final  String libraryId;
@override final  String title;
@override final  String? author;
@override final  String? description;
@override final  String? feedUrl;
@override final  CoverAsset? cover;
@override@JsonKey() final  int episodeCount;
@override@JsonKey() final  bool isFollowed;

/// Create a copy of PodcastShowSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastShowSummaryCopyWith<_PodcastShowSummary> get copyWith => __$PodcastShowSummaryCopyWithImpl<_PodcastShowSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastShowSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastShowSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.description, description) || other.description == description)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.episodeCount, episodeCount) || other.episodeCount == episodeCount)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,title,author,description,feedUrl,cover,episodeCount,isFollowed);
}

@override
String toString() {
    return 'PodcastShowSummary(id: $id, libraryId: $libraryId, title: $title, author: $author, description: $description, feedUrl: $feedUrl, cover: $cover, episodeCount: $episodeCount, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class _$PodcastShowSummaryCopyWith<$Res> implements $PodcastShowSummaryCopyWith<$Res> {
  factory _$PodcastShowSummaryCopyWith(_PodcastShowSummary value, $Res Function(_PodcastShowSummary) _then) = __$PodcastShowSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String libraryId, String title, String? author, String? description, String? feedUrl, CoverAsset? cover, int episodeCount, bool isFollowed
});


@override $CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class __$PodcastShowSummaryCopyWithImpl<$Res>
    implements _$PodcastShowSummaryCopyWith<$Res> {
  __$PodcastShowSummaryCopyWithImpl(this._self, this._then);

  final _PodcastShowSummary _self;
  final $Res Function(_PodcastShowSummary) _then;

/// Create a copy of PodcastShowSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? title = null,Object? author = freezed,Object? description = freezed,Object? feedUrl = freezed,Object? cover = freezed,Object? episodeCount = null,Object? isFollowed = null,}) {
  return _then(_PodcastShowSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,episodeCount: null == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PodcastShowSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$PodcastDiscoveryResult {

 String get title; String? get author; String get feedUrl; String? get description; String? get artworkUrl; List<String> get genres;
/// Create a copy of PodcastDiscoveryResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastDiscoveryResultCopyWith<PodcastDiscoveryResult> get copyWith => _$PodcastDiscoveryResultCopyWithImpl<PodcastDiscoveryResult>(this as PodcastDiscoveryResult, _$identity);

  /// Serializes this PodcastDiscoveryResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PodcastDiscoveryResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastDiscoveryResult&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.artworkUrl, _this.artworkUrl) || other.artworkUrl == _this.artworkUrl)&&const DeepCollectionEquality().equals(other.genres, _this.genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PodcastDiscoveryResult;
  return Object.hash(runtimeType,_this.title,_this.author,_this.feedUrl,_this.description,_this.artworkUrl,const DeepCollectionEquality().hash(_this.genres));
}

@override
String toString() {
  final _this = this as PodcastDiscoveryResult;
  return 'PodcastDiscoveryResult(title: ${_this.title}, author: ${_this.author}, feedUrl: ${_this.feedUrl}, description: ${_this.description}, artworkUrl: ${_this.artworkUrl}, genres: ${_this.genres})';
}


}

/// @nodoc
abstract mixin class $PodcastDiscoveryResultCopyWith<$Res>  {
  factory $PodcastDiscoveryResultCopyWith(PodcastDiscoveryResult value, $Res Function(PodcastDiscoveryResult) _then) = _$PodcastDiscoveryResultCopyWithImpl;
@useResult
$Res call({
 String title, String? author, String feedUrl, String? description, String? artworkUrl, List<String> genres
});




}
/// @nodoc
class _$PodcastDiscoveryResultCopyWithImpl<$Res>
    implements $PodcastDiscoveryResultCopyWith<$Res> {
  _$PodcastDiscoveryResultCopyWithImpl(this._self, this._then);

  final PodcastDiscoveryResult _self;
  final $Res Function(PodcastDiscoveryResult) _then;

/// Create a copy of PodcastDiscoveryResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? author = freezed,Object? feedUrl = null,Object? description = freezed,Object? artworkUrl = freezed,Object? genres = null,}) {
  return _then(PodcastDiscoveryResult(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: null == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,artworkUrl: freezed == artworkUrl ? _self.artworkUrl : artworkUrl // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastDiscoveryResult].
extension PodcastDiscoveryResultPatterns on PodcastDiscoveryResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastDiscoveryResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastDiscoveryResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastDiscoveryResult value)  $default,){
final _that = this;
switch (_that) {
case _PodcastDiscoveryResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastDiscoveryResult value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastDiscoveryResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? author,  String feedUrl,  String? description,  String? artworkUrl,  List<String> genres)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastDiscoveryResult() when $default != null:
return $default(_that.title,_that.author,_that.feedUrl,_that.description,_that.artworkUrl,_that.genres);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? author,  String feedUrl,  String? description,  String? artworkUrl,  List<String> genres)  $default,) {final _that = this;
switch (_that) {
case _PodcastDiscoveryResult():
return $default(_that.title,_that.author,_that.feedUrl,_that.description,_that.artworkUrl,_that.genres);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? author,  String feedUrl,  String? description,  String? artworkUrl,  List<String> genres)?  $default,) {final _that = this;
switch (_that) {
case _PodcastDiscoveryResult() when $default != null:
return $default(_that.title,_that.author,_that.feedUrl,_that.description,_that.artworkUrl,_that.genres);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastDiscoveryResult implements PodcastDiscoveryResult {
  const _PodcastDiscoveryResult({required this.title, this.author, required this.feedUrl, this.description, this.artworkUrl,  List<String> genres = const <String>[]}): _genres = genres;
  factory _PodcastDiscoveryResult.fromJson(Map<String, dynamic> json) => _$PodcastDiscoveryResultFromJson(json);

@override final  String title;
@override final  String? author;
@override final  String feedUrl;
@override final  String? description;
@override final  String? artworkUrl;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}


/// Create a copy of PodcastDiscoveryResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastDiscoveryResultCopyWith<_PodcastDiscoveryResult> get copyWith => __$PodcastDiscoveryResultCopyWithImpl<_PodcastDiscoveryResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastDiscoveryResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastDiscoveryResult&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.artworkUrl, artworkUrl) || other.artworkUrl == artworkUrl)&&const DeepCollectionEquality().equals(other.genres, _genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,author,feedUrl,description,artworkUrl,const DeepCollectionEquality().hash(_genres));
}

@override
String toString() {
    return 'PodcastDiscoveryResult(title: $title, author: $author, feedUrl: $feedUrl, description: $description, artworkUrl: $artworkUrl, genres: $genres)';
}


}

/// @nodoc
abstract mixin class _$PodcastDiscoveryResultCopyWith<$Res> implements $PodcastDiscoveryResultCopyWith<$Res> {
  factory _$PodcastDiscoveryResultCopyWith(_PodcastDiscoveryResult value, $Res Function(_PodcastDiscoveryResult) _then) = __$PodcastDiscoveryResultCopyWithImpl;
@override @useResult
$Res call({
 String title, String? author, String feedUrl, String? description, String? artworkUrl, List<String> genres
});




}
/// @nodoc
class __$PodcastDiscoveryResultCopyWithImpl<$Res>
    implements _$PodcastDiscoveryResultCopyWith<$Res> {
  __$PodcastDiscoveryResultCopyWithImpl(this._self, this._then);

  final _PodcastDiscoveryResult _self;
  final $Res Function(_PodcastDiscoveryResult) _then;

/// Create a copy of PodcastDiscoveryResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? author = freezed,Object? feedUrl = null,Object? description = freezed,Object? artworkUrl = freezed,Object? genres = null,}) {
  return _then(_PodcastDiscoveryResult(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,feedUrl: null == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,artworkUrl: freezed == artworkUrl ? _self.artworkUrl : artworkUrl // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PodcastFollowRequest {

 String get id; String? get libraryId; String get state; String get feedUrl; String? get title; bool get isPrivate; String? get showPath; String? get errorMessage; int? get createdAtEpochMs; int? get updatedAtEpochMs;
/// Create a copy of PodcastFollowRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastFollowRequestCopyWith<PodcastFollowRequest> get copyWith => _$PodcastFollowRequestCopyWithImpl<PodcastFollowRequest>(this as PodcastFollowRequest, _$identity);

  /// Serializes this PodcastFollowRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PodcastFollowRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastFollowRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.isPrivate, _this.isPrivate) || other.isPrivate == _this.isPrivate)&&(identical(other.showPath, _this.showPath) || other.showPath == _this.showPath)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PodcastFollowRequest;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.state,_this.feedUrl,_this.title,_this.isPrivate,_this.showPath,_this.errorMessage,_this.createdAtEpochMs,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as PodcastFollowRequest;
  return 'PodcastFollowRequest(id: ${_this.id}, libraryId: ${_this.libraryId}, state: ${_this.state}, feedUrl: ${_this.feedUrl}, title: ${_this.title}, isPrivate: ${_this.isPrivate}, showPath: ${_this.showPath}, errorMessage: ${_this.errorMessage}, createdAtEpochMs: ${_this.createdAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $PodcastFollowRequestCopyWith<$Res>  {
  factory $PodcastFollowRequestCopyWith(PodcastFollowRequest value, $Res Function(PodcastFollowRequest) _then) = _$PodcastFollowRequestCopyWithImpl;
@useResult
$Res call({
 String id, String? libraryId, String state, String feedUrl, String? title, bool isPrivate, String? showPath, String? errorMessage, int? createdAtEpochMs, int? updatedAtEpochMs
});




}
/// @nodoc
class _$PodcastFollowRequestCopyWithImpl<$Res>
    implements $PodcastFollowRequestCopyWith<$Res> {
  _$PodcastFollowRequestCopyWithImpl(this._self, this._then);

  final PodcastFollowRequest _self;
  final $Res Function(PodcastFollowRequest) _then;

/// Create a copy of PodcastFollowRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = freezed,Object? state = null,Object? feedUrl = null,Object? title = freezed,Object? isPrivate = null,Object? showPath = freezed,Object? errorMessage = freezed,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(PodcastFollowRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,feedUrl: null == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,showPath: freezed == showPath ? _self.showPath : showPath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastFollowRequest].
extension PodcastFollowRequestPatterns on PodcastFollowRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastFollowRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastFollowRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastFollowRequest value)  $default,){
final _that = this;
switch (_that) {
case _PodcastFollowRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastFollowRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastFollowRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? libraryId,  String state,  String feedUrl,  String? title,  bool isPrivate,  String? showPath,  String? errorMessage,  int? createdAtEpochMs,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastFollowRequest() when $default != null:
return $default(_that.id,_that.libraryId,_that.state,_that.feedUrl,_that.title,_that.isPrivate,_that.showPath,_that.errorMessage,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? libraryId,  String state,  String feedUrl,  String? title,  bool isPrivate,  String? showPath,  String? errorMessage,  int? createdAtEpochMs,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _PodcastFollowRequest():
return $default(_that.id,_that.libraryId,_that.state,_that.feedUrl,_that.title,_that.isPrivate,_that.showPath,_that.errorMessage,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? libraryId,  String state,  String feedUrl,  String? title,  bool isPrivate,  String? showPath,  String? errorMessage,  int? createdAtEpochMs,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _PodcastFollowRequest() when $default != null:
return $default(_that.id,_that.libraryId,_that.state,_that.feedUrl,_that.title,_that.isPrivate,_that.showPath,_that.errorMessage,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastFollowRequest implements PodcastFollowRequest {
  const _PodcastFollowRequest({required this.id, this.libraryId, required this.state, required this.feedUrl, this.title, this.isPrivate = false, this.showPath, this.errorMessage, this.createdAtEpochMs, this.updatedAtEpochMs});
  factory _PodcastFollowRequest.fromJson(Map<String, dynamic> json) => _$PodcastFollowRequestFromJson(json);

@override final  String id;
@override final  String? libraryId;
@override final  String state;
@override final  String feedUrl;
@override final  String? title;
@override@JsonKey() final  bool isPrivate;
@override final  String? showPath;
@override final  String? errorMessage;
@override final  int? createdAtEpochMs;
@override final  int? updatedAtEpochMs;

/// Create a copy of PodcastFollowRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastFollowRequestCopyWith<_PodcastFollowRequest> get copyWith => __$PodcastFollowRequestCopyWithImpl<_PodcastFollowRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastFollowRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastFollowRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.state, state) || other.state == state)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&(identical(other.showPath, showPath) || other.showPath == showPath)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,state,feedUrl,title,isPrivate,showPath,errorMessage,createdAtEpochMs,updatedAtEpochMs);
}

@override
String toString() {
    return 'PodcastFollowRequest(id: $id, libraryId: $libraryId, state: $state, feedUrl: $feedUrl, title: $title, isPrivate: $isPrivate, showPath: $showPath, errorMessage: $errorMessage, createdAtEpochMs: $createdAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$PodcastFollowRequestCopyWith<$Res> implements $PodcastFollowRequestCopyWith<$Res> {
  factory _$PodcastFollowRequestCopyWith(_PodcastFollowRequest value, $Res Function(_PodcastFollowRequest) _then) = __$PodcastFollowRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String? libraryId, String state, String feedUrl, String? title, bool isPrivate, String? showPath, String? errorMessage, int? createdAtEpochMs, int? updatedAtEpochMs
});




}
/// @nodoc
class __$PodcastFollowRequestCopyWithImpl<$Res>
    implements _$PodcastFollowRequestCopyWith<$Res> {
  __$PodcastFollowRequestCopyWithImpl(this._self, this._then);

  final _PodcastFollowRequest _self;
  final $Res Function(_PodcastFollowRequest) _then;

/// Create a copy of PodcastFollowRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = freezed,Object? state = null,Object? feedUrl = null,Object? title = freezed,Object? isPrivate = null,Object? showPath = freezed,Object? errorMessage = freezed,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(_PodcastFollowRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,feedUrl: null == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,showPath: freezed == showPath ? _self.showPath : showPath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$PodcastEpisodeFetchStatus {

 String get state; String? get errorMessage; double? get progress;
/// Create a copy of PodcastEpisodeFetchStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastEpisodeFetchStatusCopyWith<PodcastEpisodeFetchStatus> get copyWith => _$PodcastEpisodeFetchStatusCopyWithImpl<PodcastEpisodeFetchStatus>(this as PodcastEpisodeFetchStatus, _$identity);

  /// Serializes this PodcastEpisodeFetchStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PodcastEpisodeFetchStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastEpisodeFetchStatus&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.progress, _this.progress) || other.progress == _this.progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PodcastEpisodeFetchStatus;
  return Object.hash(runtimeType,_this.state,_this.errorMessage,_this.progress);
}

@override
String toString() {
  final _this = this as PodcastEpisodeFetchStatus;
  return 'PodcastEpisodeFetchStatus(state: ${_this.state}, errorMessage: ${_this.errorMessage}, progress: ${_this.progress})';
}


}

/// @nodoc
abstract mixin class $PodcastEpisodeFetchStatusCopyWith<$Res>  {
  factory $PodcastEpisodeFetchStatusCopyWith(PodcastEpisodeFetchStatus value, $Res Function(PodcastEpisodeFetchStatus) _then) = _$PodcastEpisodeFetchStatusCopyWithImpl;
@useResult
$Res call({
 String state, String? errorMessage, double? progress
});




}
/// @nodoc
class _$PodcastEpisodeFetchStatusCopyWithImpl<$Res>
    implements $PodcastEpisodeFetchStatusCopyWith<$Res> {
  _$PodcastEpisodeFetchStatusCopyWithImpl(this._self, this._then);

  final PodcastEpisodeFetchStatus _self;
  final $Res Function(PodcastEpisodeFetchStatus) _then;

/// Create a copy of PodcastEpisodeFetchStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? errorMessage = freezed,Object? progress = freezed,}) {
  return _then(PodcastEpisodeFetchStatus(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastEpisodeFetchStatus].
extension PodcastEpisodeFetchStatusPatterns on PodcastEpisodeFetchStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastEpisodeFetchStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastEpisodeFetchStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastEpisodeFetchStatus value)  $default,){
final _that = this;
switch (_that) {
case _PodcastEpisodeFetchStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastEpisodeFetchStatus value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastEpisodeFetchStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String state,  String? errorMessage,  double? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastEpisodeFetchStatus() when $default != null:
return $default(_that.state,_that.errorMessage,_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String state,  String? errorMessage,  double? progress)  $default,) {final _that = this;
switch (_that) {
case _PodcastEpisodeFetchStatus():
return $default(_that.state,_that.errorMessage,_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String state,  String? errorMessage,  double? progress)?  $default,) {final _that = this;
switch (_that) {
case _PodcastEpisodeFetchStatus() when $default != null:
return $default(_that.state,_that.errorMessage,_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastEpisodeFetchStatus implements PodcastEpisodeFetchStatus {
  const _PodcastEpisodeFetchStatus({required this.state, this.errorMessage, this.progress});
  factory _PodcastEpisodeFetchStatus.fromJson(Map<String, dynamic> json) => _$PodcastEpisodeFetchStatusFromJson(json);

@override final  String state;
@override final  String? errorMessage;
@override final  double? progress;

/// Create a copy of PodcastEpisodeFetchStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastEpisodeFetchStatusCopyWith<_PodcastEpisodeFetchStatus> get copyWith => __$PodcastEpisodeFetchStatusCopyWithImpl<_PodcastEpisodeFetchStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastEpisodeFetchStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastEpisodeFetchStatus&&(identical(other.state, state) || other.state == state)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,errorMessage,progress);
}

@override
String toString() {
    return 'PodcastEpisodeFetchStatus(state: $state, errorMessage: $errorMessage, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$PodcastEpisodeFetchStatusCopyWith<$Res> implements $PodcastEpisodeFetchStatusCopyWith<$Res> {
  factory _$PodcastEpisodeFetchStatusCopyWith(_PodcastEpisodeFetchStatus value, $Res Function(_PodcastEpisodeFetchStatus) _then) = __$PodcastEpisodeFetchStatusCopyWithImpl;
@override @useResult
$Res call({
 String state, String? errorMessage, double? progress
});




}
/// @nodoc
class __$PodcastEpisodeFetchStatusCopyWithImpl<$Res>
    implements _$PodcastEpisodeFetchStatusCopyWith<$Res> {
  __$PodcastEpisodeFetchStatusCopyWithImpl(this._self, this._then);

  final _PodcastEpisodeFetchStatus _self;
  final $Res Function(_PodcastEpisodeFetchStatus) _then;

/// Create a copy of PodcastEpisodeFetchStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? errorMessage = freezed,Object? progress = freezed,}) {
  return _then(_PodcastEpisodeFetchStatus(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
