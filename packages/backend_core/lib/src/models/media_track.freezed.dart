// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_track.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaTrack {

 int get index; String get title; String get streamUri; Map<String, String> get headers; double get durationSeconds; double get startOffsetSeconds; String? get mimeType; int? get sizeBytes; String? get fileId; String? get codec;
/// Create a copy of MediaTrack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaTrackCopyWith<MediaTrack> get copyWith => _$MediaTrackCopyWithImpl<MediaTrack>(this as MediaTrack, _$identity);

  /// Serializes this MediaTrack to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaTrack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaTrack&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.streamUri, _this.streamUri) || other.streamUri == _this.streamUri)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.startOffsetSeconds, _this.startOffsetSeconds) || other.startOffsetSeconds == _this.startOffsetSeconds)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId)&&(identical(other.codec, _this.codec) || other.codec == _this.codec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaTrack;
  return Object.hash(runtimeType,_this.index,_this.title,_this.streamUri,const DeepCollectionEquality().hash(_this.headers),_this.durationSeconds,_this.startOffsetSeconds,_this.mimeType,_this.sizeBytes,_this.fileId,_this.codec);
}

@override
String toString() {
  final _this = this as MediaTrack;
  return 'MediaTrack(index: ${_this.index}, title: ${_this.title}, streamUri: ${_this.streamUri}, headers: ${_this.headers}, durationSeconds: ${_this.durationSeconds}, startOffsetSeconds: ${_this.startOffsetSeconds}, mimeType: ${_this.mimeType}, sizeBytes: ${_this.sizeBytes}, fileId: ${_this.fileId}, codec: ${_this.codec})';
}


}

/// @nodoc
abstract mixin class $MediaTrackCopyWith<$Res>  {
  factory $MediaTrackCopyWith(MediaTrack value, $Res Function(MediaTrack) _then) = _$MediaTrackCopyWithImpl;
@useResult
$Res call({
 int index, String title, String streamUri, Map<String, String> headers, double durationSeconds, double startOffsetSeconds, String? mimeType, int? sizeBytes, String? fileId, String? codec
});




}
/// @nodoc
class _$MediaTrackCopyWithImpl<$Res>
    implements $MediaTrackCopyWith<$Res> {
  _$MediaTrackCopyWithImpl(this._self, this._then);

  final MediaTrack _self;
  final $Res Function(MediaTrack) _then;

/// Create a copy of MediaTrack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? title = null,Object? streamUri = null,Object? headers = null,Object? durationSeconds = null,Object? startOffsetSeconds = null,Object? mimeType = freezed,Object? sizeBytes = freezed,Object? fileId = freezed,Object? codec = freezed,}) {
  return _then(MediaTrack(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,streamUri: null == streamUri ? _self.streamUri : streamUri // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,startOffsetSeconds: null == startOffsetSeconds ? _self.startOffsetSeconds : startOffsetSeconds // ignore: cast_nullable_to_non_nullable
as double,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaTrack].
extension MediaTrackPatterns on MediaTrack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaTrack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaTrack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaTrack value)  $default,){
final _that = this;
switch (_that) {
case _MediaTrack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaTrack value)?  $default,){
final _that = this;
switch (_that) {
case _MediaTrack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  String title,  String streamUri,  Map<String, String> headers,  double durationSeconds,  double startOffsetSeconds,  String? mimeType,  int? sizeBytes,  String? fileId,  String? codec)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaTrack() when $default != null:
return $default(_that.index,_that.title,_that.streamUri,_that.headers,_that.durationSeconds,_that.startOffsetSeconds,_that.mimeType,_that.sizeBytes,_that.fileId,_that.codec);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  String title,  String streamUri,  Map<String, String> headers,  double durationSeconds,  double startOffsetSeconds,  String? mimeType,  int? sizeBytes,  String? fileId,  String? codec)  $default,) {final _that = this;
switch (_that) {
case _MediaTrack():
return $default(_that.index,_that.title,_that.streamUri,_that.headers,_that.durationSeconds,_that.startOffsetSeconds,_that.mimeType,_that.sizeBytes,_that.fileId,_that.codec);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  String title,  String streamUri,  Map<String, String> headers,  double durationSeconds,  double startOffsetSeconds,  String? mimeType,  int? sizeBytes,  String? fileId,  String? codec)?  $default,) {final _that = this;
switch (_that) {
case _MediaTrack() when $default != null:
return $default(_that.index,_that.title,_that.streamUri,_that.headers,_that.durationSeconds,_that.startOffsetSeconds,_that.mimeType,_that.sizeBytes,_that.fileId,_that.codec);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaTrack implements MediaTrack {
  const _MediaTrack({required this.index, required this.title, required this.streamUri,  Map<String, String> headers = const <String, String>{}, this.durationSeconds = 0, this.startOffsetSeconds = 0, this.mimeType, this.sizeBytes, this.fileId, this.codec}): _headers = headers;
  factory _MediaTrack.fromJson(Map<String, dynamic> json) => _$MediaTrackFromJson(json);

@override final  int index;
@override final  String title;
@override final  String streamUri;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}

@override@JsonKey() final  double durationSeconds;
@override@JsonKey() final  double startOffsetSeconds;
@override final  String? mimeType;
@override final  int? sizeBytes;
@override final  String? fileId;
@override final  String? codec;

/// Create a copy of MediaTrack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaTrackCopyWith<_MediaTrack> get copyWith => __$MediaTrackCopyWithImpl<_MediaTrack>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaTrackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaTrack&&(identical(other.index, index) || other.index == index)&&(identical(other.title, title) || other.title == title)&&(identical(other.streamUri, streamUri) || other.streamUri == streamUri)&&const DeepCollectionEquality().equals(other.headers, _headers)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.startOffsetSeconds, startOffsetSeconds) || other.startOffsetSeconds == startOffsetSeconds)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.codec, codec) || other.codec == codec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,title,streamUri,const DeepCollectionEquality().hash(_headers),durationSeconds,startOffsetSeconds,mimeType,sizeBytes,fileId,codec);
}

@override
String toString() {
    return 'MediaTrack(index: $index, title: $title, streamUri: $streamUri, headers: $headers, durationSeconds: $durationSeconds, startOffsetSeconds: $startOffsetSeconds, mimeType: $mimeType, sizeBytes: $sizeBytes, fileId: $fileId, codec: $codec)';
}


}

/// @nodoc
abstract mixin class _$MediaTrackCopyWith<$Res> implements $MediaTrackCopyWith<$Res> {
  factory _$MediaTrackCopyWith(_MediaTrack value, $Res Function(_MediaTrack) _then) = __$MediaTrackCopyWithImpl;
@override @useResult
$Res call({
 int index, String title, String streamUri, Map<String, String> headers, double durationSeconds, double startOffsetSeconds, String? mimeType, int? sizeBytes, String? fileId, String? codec
});




}
/// @nodoc
class __$MediaTrackCopyWithImpl<$Res>
    implements _$MediaTrackCopyWith<$Res> {
  __$MediaTrackCopyWithImpl(this._self, this._then);

  final _MediaTrack _self;
  final $Res Function(_MediaTrack) _then;

/// Create a copy of MediaTrack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? title = null,Object? streamUri = null,Object? headers = null,Object? durationSeconds = null,Object? startOffsetSeconds = null,Object? mimeType = freezed,Object? sizeBytes = freezed,Object? fileId = freezed,Object? codec = freezed,}) {
  return _then(_MediaTrack(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,streamUri: null == streamUri ? _self.streamUri : streamUri // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,startOffsetSeconds: null == startOffsetSeconds ? _self.startOffsetSeconds : startOffsetSeconds // ignore: cast_nullable_to_non_nullable
as double,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MediaChapter {

 int get id; String get title; double get startSeconds; double get endSeconds;
/// Create a copy of MediaChapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaChapterCopyWith<MediaChapter> get copyWith => _$MediaChapterCopyWithImpl<MediaChapter>(this as MediaChapter, _$identity);

  /// Serializes this MediaChapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaChapter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaChapter&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.startSeconds, _this.startSeconds) || other.startSeconds == _this.startSeconds)&&(identical(other.endSeconds, _this.endSeconds) || other.endSeconds == _this.endSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaChapter;
  return Object.hash(runtimeType,_this.id,_this.title,_this.startSeconds,_this.endSeconds);
}

@override
String toString() {
  final _this = this as MediaChapter;
  return 'MediaChapter(id: ${_this.id}, title: ${_this.title}, startSeconds: ${_this.startSeconds}, endSeconds: ${_this.endSeconds})';
}


}

/// @nodoc
abstract mixin class $MediaChapterCopyWith<$Res>  {
  factory $MediaChapterCopyWith(MediaChapter value, $Res Function(MediaChapter) _then) = _$MediaChapterCopyWithImpl;
@useResult
$Res call({
 int id, String title, double startSeconds, double endSeconds
});




}
/// @nodoc
class _$MediaChapterCopyWithImpl<$Res>
    implements $MediaChapterCopyWith<$Res> {
  _$MediaChapterCopyWithImpl(this._self, this._then);

  final MediaChapter _self;
  final $Res Function(MediaChapter) _then;

/// Create a copy of MediaChapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? startSeconds = null,Object? endSeconds = null,}) {
  return _then(MediaChapter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startSeconds: null == startSeconds ? _self.startSeconds : startSeconds // ignore: cast_nullable_to_non_nullable
as double,endSeconds: null == endSeconds ? _self.endSeconds : endSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaChapter].
extension MediaChapterPatterns on MediaChapter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaChapter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaChapter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaChapter value)  $default,){
final _that = this;
switch (_that) {
case _MediaChapter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaChapter value)?  $default,){
final _that = this;
switch (_that) {
case _MediaChapter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  double startSeconds,  double endSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaChapter() when $default != null:
return $default(_that.id,_that.title,_that.startSeconds,_that.endSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  double startSeconds,  double endSeconds)  $default,) {final _that = this;
switch (_that) {
case _MediaChapter():
return $default(_that.id,_that.title,_that.startSeconds,_that.endSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  double startSeconds,  double endSeconds)?  $default,) {final _that = this;
switch (_that) {
case _MediaChapter() when $default != null:
return $default(_that.id,_that.title,_that.startSeconds,_that.endSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaChapter implements MediaChapter {
  const _MediaChapter({required this.id, required this.title, required this.startSeconds, required this.endSeconds});
  factory _MediaChapter.fromJson(Map<String, dynamic> json) => _$MediaChapterFromJson(json);

@override final  int id;
@override final  String title;
@override final  double startSeconds;
@override final  double endSeconds;

/// Create a copy of MediaChapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaChapterCopyWith<_MediaChapter> get copyWith => __$MediaChapterCopyWithImpl<_MediaChapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaChapterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaChapter&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.startSeconds, startSeconds) || other.startSeconds == startSeconds)&&(identical(other.endSeconds, endSeconds) || other.endSeconds == endSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,startSeconds,endSeconds);
}

@override
String toString() {
    return 'MediaChapter(id: $id, title: $title, startSeconds: $startSeconds, endSeconds: $endSeconds)';
}


}

/// @nodoc
abstract mixin class _$MediaChapterCopyWith<$Res> implements $MediaChapterCopyWith<$Res> {
  factory _$MediaChapterCopyWith(_MediaChapter value, $Res Function(_MediaChapter) _then) = __$MediaChapterCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, double startSeconds, double endSeconds
});




}
/// @nodoc
class __$MediaChapterCopyWithImpl<$Res>
    implements _$MediaChapterCopyWith<$Res> {
  __$MediaChapterCopyWithImpl(this._self, this._then);

  final _MediaChapter _self;
  final $Res Function(_MediaChapter) _then;

/// Create a copy of MediaChapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? startSeconds = null,Object? endSeconds = null,}) {
  return _then(_MediaChapter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startSeconds: null == startSeconds ? _self.startSeconds : startSeconds // ignore: cast_nullable_to_non_nullable
as double,endSeconds: null == endSeconds ? _self.endSeconds : endSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
