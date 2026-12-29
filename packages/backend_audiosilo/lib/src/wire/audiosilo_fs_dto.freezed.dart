// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_fs_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloFsEntryDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic) bool get isDir;@JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic) bool get isAudio;@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;@JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic) bool get isBook;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? get author;@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? get coverVersion;
/// Create a copy of AudioSiloFsEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFsEntryDtoCopyWith<AudioSiloFsEntryDto> get copyWith => _$AudioSiloFsEntryDtoCopyWithImpl<AudioSiloFsEntryDto>(this as AudioSiloFsEntryDto, _$identity);

  /// Serializes this AudioSiloFsEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFsEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFsEntryDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.isDir, _this.isDir) || other.isDir == _this.isDir)&&(identical(other.isAudio, _this.isAudio) || other.isAudio == _this.isAudio)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.isBook, _this.isBook) || other.isBook == _this.isBook)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.coverVersion, _this.coverVersion) || other.coverVersion == _this.coverVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFsEntryDto;
  return Object.hash(runtimeType,_this.name,_this.path,_this.isDir,_this.isAudio,_this.size,_this.isBook,_this.title,_this.author,_this.coverVersion);
}

@override
String toString() {
  final _this = this as AudioSiloFsEntryDto;
  return 'AudioSiloFsEntryDto(name: ${_this.name}, path: ${_this.path}, isDir: ${_this.isDir}, isAudio: ${_this.isAudio}, size: ${_this.size}, isBook: ${_this.isBook}, title: ${_this.title}, author: ${_this.author}, coverVersion: ${_this.coverVersion})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFsEntryDtoCopyWith<$Res>  {
  factory $AudioSiloFsEntryDtoCopyWith(AudioSiloFsEntryDto value, $Res Function(AudioSiloFsEntryDto) _then) = _$AudioSiloFsEntryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic) bool isDir,@JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic) bool isAudio,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic) bool isBook,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? coverVersion
});




}
/// @nodoc
class _$AudioSiloFsEntryDtoCopyWithImpl<$Res>
    implements $AudioSiloFsEntryDtoCopyWith<$Res> {
  _$AudioSiloFsEntryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFsEntryDto _self;
  final $Res Function(AudioSiloFsEntryDto) _then;

/// Create a copy of AudioSiloFsEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? path = freezed,Object? isDir = null,Object? isAudio = null,Object? size = freezed,Object? isBook = null,Object? title = freezed,Object? author = freezed,Object? coverVersion = freezed,}) {
  return _then(AudioSiloFsEntryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,isDir: null == isDir ? _self.isDir : isDir // ignore: cast_nullable_to_non_nullable
as bool,isAudio: null == isAudio ? _self.isAudio : isAudio // ignore: cast_nullable_to_non_nullable
as bool,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,isBook: null == isBook ? _self.isBook : isBook // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloFsEntryDto].
extension AudioSiloFsEntryDtoPatterns on AudioSiloFsEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFsEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFsEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFsEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFsEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFsEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFsEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic)  bool isDir, @JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic)  bool isAudio, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic)  bool isBook, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic)  String? coverVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFsEntryDto() when $default != null:
return $default(_that.name,_that.path,_that.isDir,_that.isAudio,_that.size,_that.isBook,_that.title,_that.author,_that.coverVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic)  bool isDir, @JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic)  bool isAudio, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic)  bool isBook, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic)  String? coverVersion)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFsEntryDto():
return $default(_that.name,_that.path,_that.isDir,_that.isAudio,_that.size,_that.isBook,_that.title,_that.author,_that.coverVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic)  bool isDir, @JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic)  bool isAudio, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic)  bool isBook, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic)  String? coverVersion)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFsEntryDto() when $default != null:
return $default(_that.name,_that.path,_that.isDir,_that.isAudio,_that.size,_that.isBook,_that.title,_that.author,_that.coverVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFsEntryDto implements AudioSiloFsEntryDto {
  const _AudioSiloFsEntryDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic) this.isDir = false, @JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic) this.isAudio = false, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size, @JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic) this.isBook = false, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) this.author, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) this.coverVersion});
  factory _AudioSiloFsEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFsEntryDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
@override@JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic) final  bool isDir;
@override@JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic) final  bool isAudio;
@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;
@override@JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic) final  bool isBook;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) final  String? author;
@override@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) final  String? coverVersion;

/// Create a copy of AudioSiloFsEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFsEntryDtoCopyWith<_AudioSiloFsEntryDto> get copyWith => __$AudioSiloFsEntryDtoCopyWithImpl<_AudioSiloFsEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFsEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFsEntryDto&&(identical(other.name, name) || other.name == name)&&(identical(other.path, path) || other.path == path)&&(identical(other.isDir, isDir) || other.isDir == isDir)&&(identical(other.isAudio, isAudio) || other.isAudio == isAudio)&&(identical(other.size, size) || other.size == size)&&(identical(other.isBook, isBook) || other.isBook == isBook)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.coverVersion, coverVersion) || other.coverVersion == coverVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,path,isDir,isAudio,size,isBook,title,author,coverVersion);
}

@override
String toString() {
    return 'AudioSiloFsEntryDto(name: $name, path: $path, isDir: $isDir, isAudio: $isAudio, size: $size, isBook: $isBook, title: $title, author: $author, coverVersion: $coverVersion)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFsEntryDtoCopyWith<$Res> implements $AudioSiloFsEntryDtoCopyWith<$Res> {
  factory _$AudioSiloFsEntryDtoCopyWith(_AudioSiloFsEntryDto value, $Res Function(_AudioSiloFsEntryDto) _then) = __$AudioSiloFsEntryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic) bool isDir,@JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic) bool isAudio,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic) bool isBook,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? coverVersion
});




}
/// @nodoc
class __$AudioSiloFsEntryDtoCopyWithImpl<$Res>
    implements _$AudioSiloFsEntryDtoCopyWith<$Res> {
  __$AudioSiloFsEntryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFsEntryDto _self;
  final $Res Function(_AudioSiloFsEntryDto) _then;

/// Create a copy of AudioSiloFsEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? path = freezed,Object? isDir = null,Object? isAudio = null,Object? size = freezed,Object? isBook = null,Object? title = freezed,Object? author = freezed,Object? coverVersion = freezed,}) {
  return _then(_AudioSiloFsEntryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,isDir: null == isDir ? _self.isDir : isDir // ignore: cast_nullable_to_non_nullable
as bool,isAudio: null == isAudio ? _self.isAudio : isAudio // ignore: cast_nullable_to_non_nullable
as bool,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,isBook: null == isBook ? _self.isBook : isBook // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloFsResponseDto {

@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'entries') List<AudioSiloFsEntryDto> get entries;
/// Create a copy of AudioSiloFsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloFsResponseDtoCopyWith<AudioSiloFsResponseDto> get copyWith => _$AudioSiloFsResponseDtoCopyWithImpl<AudioSiloFsResponseDto>(this as AudioSiloFsResponseDto, _$identity);

  /// Serializes this AudioSiloFsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloFsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloFsResponseDto&&(identical(other.path, _this.path) || other.path == _this.path)&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloFsResponseDto;
  return Object.hash(runtimeType,_this.path,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as AudioSiloFsResponseDto;
  return 'AudioSiloFsResponseDto(path: ${_this.path}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $AudioSiloFsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloFsResponseDtoCopyWith(AudioSiloFsResponseDto value, $Res Function(AudioSiloFsResponseDto) _then) = _$AudioSiloFsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'entries') List<AudioSiloFsEntryDto> entries
});




}
/// @nodoc
class _$AudioSiloFsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloFsResponseDtoCopyWith<$Res> {
  _$AudioSiloFsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloFsResponseDto _self;
  final $Res Function(AudioSiloFsResponseDto) _then;

/// Create a copy of AudioSiloFsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? entries = null,}) {
  return _then(AudioSiloFsResponseDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<AudioSiloFsEntryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloFsResponseDto].
extension AudioSiloFsResponseDtoPatterns on AudioSiloFsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloFsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloFsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloFsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloFsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloFsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'entries')  List<AudioSiloFsEntryDto> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloFsResponseDto() when $default != null:
return $default(_that.path,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'entries')  List<AudioSiloFsEntryDto> entries)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFsResponseDto():
return $default(_that.path,_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'entries')  List<AudioSiloFsEntryDto> entries)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloFsResponseDto() when $default != null:
return $default(_that.path,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloFsResponseDto implements AudioSiloFsResponseDto {
  const _AudioSiloFsResponseDto({@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'entries')  List<AudioSiloFsEntryDto> entries = const <AudioSiloFsEntryDto>[]}): _entries = entries;
  factory _AudioSiloFsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFsResponseDtoFromJson(json);

@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
 final  List<AudioSiloFsEntryDto> _entries;
@override@JsonKey(name: 'entries') List<AudioSiloFsEntryDto> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of AudioSiloFsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloFsResponseDtoCopyWith<_AudioSiloFsResponseDto> get copyWith => __$AudioSiloFsResponseDtoCopyWithImpl<_AudioSiloFsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloFsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloFsResponseDto&&(identical(other.path, path) || other.path == path)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'AudioSiloFsResponseDto(path: $path, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloFsResponseDtoCopyWith<$Res> implements $AudioSiloFsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloFsResponseDtoCopyWith(_AudioSiloFsResponseDto value, $Res Function(_AudioSiloFsResponseDto) _then) = __$AudioSiloFsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'entries') List<AudioSiloFsEntryDto> entries
});




}
/// @nodoc
class __$AudioSiloFsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloFsResponseDtoCopyWith<$Res> {
  __$AudioSiloFsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloFsResponseDto _self;
  final $Res Function(_AudioSiloFsResponseDto) _then;

/// Create a copy of AudioSiloFsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? entries = null,}) {
  return _then(_AudioSiloFsResponseDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<AudioSiloFsEntryDto>,
  ));
}


}

// dart format on
