// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_bookmark_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloBookmarkDto {

@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int get id;@JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic) int get libraryId;@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) double get position;@JsonKey(name: 'note', fromJson: jsonStringFromDynamic) String? get note;@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? get label;@JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic) String? get clientId;@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? get createdAt;
/// Create a copy of AudioSiloBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBookmarkDtoCopyWith<AudioSiloBookmarkDto> get copyWith => _$AudioSiloBookmarkDtoCopyWithImpl<AudioSiloBookmarkDto>(this as AudioSiloBookmarkDto, _$identity);

  /// Serializes this AudioSiloBookmarkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBookmarkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBookmarkDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBookmarkDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.path,_this.position,_this.note,_this.label,_this.clientId,_this.createdAt);
}

@override
String toString() {
  final _this = this as AudioSiloBookmarkDto;
  return 'AudioSiloBookmarkDto(id: ${_this.id}, libraryId: ${_this.libraryId}, path: ${_this.path}, position: ${_this.position}, note: ${_this.note}, label: ${_this.label}, clientId: ${_this.clientId}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBookmarkDtoCopyWith<$Res>  {
  factory $AudioSiloBookmarkDtoCopyWith(AudioSiloBookmarkDto value, $Res Function(AudioSiloBookmarkDto) _then) = _$AudioSiloBookmarkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int id,@JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic) int libraryId,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) double position,@JsonKey(name: 'note', fromJson: jsonStringFromDynamic) String? note,@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? label,@JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic) String? clientId,@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? createdAt
});




}
/// @nodoc
class _$AudioSiloBookmarkDtoCopyWithImpl<$Res>
    implements $AudioSiloBookmarkDtoCopyWith<$Res> {
  _$AudioSiloBookmarkDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBookmarkDto _self;
  final $Res Function(AudioSiloBookmarkDto) _then;

/// Create a copy of AudioSiloBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = null,Object? path = freezed,Object? position = null,Object? note = freezed,Object? label = freezed,Object? clientId = freezed,Object? createdAt = freezed,}) {
  return _then(AudioSiloBookmarkDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as int,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloBookmarkDto].
extension AudioSiloBookmarkDtoPatterns on AudioSiloBookmarkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBookmarkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBookmarkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBookmarkDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookmarkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBookmarkDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookmarkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic)  int libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic)  double position, @JsonKey(name: 'note', fromJson: jsonStringFromDynamic)  String? note, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic)  String? label, @JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic)  String? clientId, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBookmarkDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.path,_that.position,_that.note,_that.label,_that.clientId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic)  int libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic)  double position, @JsonKey(name: 'note', fromJson: jsonStringFromDynamic)  String? note, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic)  String? label, @JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic)  String? clientId, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookmarkDto():
return $default(_that.id,_that.libraryId,_that.path,_that.position,_that.note,_that.label,_that.clientId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic)  int libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic)  double position, @JsonKey(name: 'note', fromJson: jsonStringFromDynamic)  String? note, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic)  String? label, @JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic)  String? clientId, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookmarkDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.path,_that.position,_that.note,_that.label,_that.clientId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBookmarkDto implements AudioSiloBookmarkDto {
  const _AudioSiloBookmarkDto({@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) required this.id, @JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic) required this.libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) required this.position, @JsonKey(name: 'note', fromJson: jsonStringFromDynamic) this.note, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic) this.label, @JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic) this.clientId, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) this.createdAt});
  factory _AudioSiloBookmarkDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookmarkDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) final  int id;
@override@JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic) final  int libraryId;
@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
@override@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) final  double position;
@override@JsonKey(name: 'note', fromJson: jsonStringFromDynamic) final  String? note;
@override@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) final  String? label;
@override@JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic) final  String? clientId;
@override@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) final  String? createdAt;

/// Create a copy of AudioSiloBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBookmarkDtoCopyWith<_AudioSiloBookmarkDto> get copyWith => __$AudioSiloBookmarkDtoCopyWithImpl<_AudioSiloBookmarkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBookmarkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBookmarkDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.position, position) || other.position == position)&&(identical(other.note, note) || other.note == note)&&(identical(other.label, label) || other.label == label)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,path,position,note,label,clientId,createdAt);
}

@override
String toString() {
    return 'AudioSiloBookmarkDto(id: $id, libraryId: $libraryId, path: $path, position: $position, note: $note, label: $label, clientId: $clientId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBookmarkDtoCopyWith<$Res> implements $AudioSiloBookmarkDtoCopyWith<$Res> {
  factory _$AudioSiloBookmarkDtoCopyWith(_AudioSiloBookmarkDto value, $Res Function(_AudioSiloBookmarkDto) _then) = __$AudioSiloBookmarkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int id,@JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic) int libraryId,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) double position,@JsonKey(name: 'note', fromJson: jsonStringFromDynamic) String? note,@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? label,@JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic) String? clientId,@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? createdAt
});




}
/// @nodoc
class __$AudioSiloBookmarkDtoCopyWithImpl<$Res>
    implements _$AudioSiloBookmarkDtoCopyWith<$Res> {
  __$AudioSiloBookmarkDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBookmarkDto _self;
  final $Res Function(_AudioSiloBookmarkDto) _then;

/// Create a copy of AudioSiloBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? path = freezed,Object? position = null,Object? note = freezed,Object? label = freezed,Object? clientId = freezed,Object? createdAt = freezed,}) {
  return _then(_AudioSiloBookmarkDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as int,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloBookmarksResponseDto {

@JsonKey(name: 'bookmarks') List<AudioSiloBookmarkDto> get bookmarks;@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? get nextCursor;
/// Create a copy of AudioSiloBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBookmarksResponseDtoCopyWith<AudioSiloBookmarksResponseDto> get copyWith => _$AudioSiloBookmarksResponseDtoCopyWithImpl<AudioSiloBookmarksResponseDto>(this as AudioSiloBookmarksResponseDto, _$identity);

  /// Serializes this AudioSiloBookmarksResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBookmarksResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBookmarksResponseDto&&const DeepCollectionEquality().equals(other.bookmarks, _this.bookmarks)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBookmarksResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.bookmarks),_this.nextCursor);
}

@override
String toString() {
  final _this = this as AudioSiloBookmarksResponseDto;
  return 'AudioSiloBookmarksResponseDto(bookmarks: ${_this.bookmarks}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBookmarksResponseDtoCopyWith<$Res>  {
  factory $AudioSiloBookmarksResponseDtoCopyWith(AudioSiloBookmarksResponseDto value, $Res Function(AudioSiloBookmarksResponseDto) _then) = _$AudioSiloBookmarksResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'bookmarks') List<AudioSiloBookmarkDto> bookmarks,@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? nextCursor
});




}
/// @nodoc
class _$AudioSiloBookmarksResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloBookmarksResponseDtoCopyWith<$Res> {
  _$AudioSiloBookmarksResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBookmarksResponseDto _self;
  final $Res Function(AudioSiloBookmarksResponseDto) _then;

/// Create a copy of AudioSiloBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookmarks = null,Object? nextCursor = freezed,}) {
  return _then(AudioSiloBookmarksResponseDto(
bookmarks: null == bookmarks ? _self.bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookmarkDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloBookmarksResponseDto].
extension AudioSiloBookmarksResponseDtoPatterns on AudioSiloBookmarksResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBookmarksResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBookmarksResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBookmarksResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookmarksResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBookmarksResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookmarksResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'bookmarks')  List<AudioSiloBookmarkDto> bookmarks, @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic)  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBookmarksResponseDto() when $default != null:
return $default(_that.bookmarks,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'bookmarks')  List<AudioSiloBookmarkDto> bookmarks, @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic)  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookmarksResponseDto():
return $default(_that.bookmarks,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'bookmarks')  List<AudioSiloBookmarkDto> bookmarks, @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic)  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookmarksResponseDto() when $default != null:
return $default(_that.bookmarks,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBookmarksResponseDto implements AudioSiloBookmarksResponseDto {
  const _AudioSiloBookmarksResponseDto({@JsonKey(name: 'bookmarks')  List<AudioSiloBookmarkDto> bookmarks = const <AudioSiloBookmarkDto>[], @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) this.nextCursor}): _bookmarks = bookmarks;
  factory _AudioSiloBookmarksResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookmarksResponseDtoFromJson(json);

 final  List<AudioSiloBookmarkDto> _bookmarks;
@override@JsonKey(name: 'bookmarks') List<AudioSiloBookmarkDto> get bookmarks {
  if (_bookmarks is EqualUnmodifiableListView) return _bookmarks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookmarks);
}

@override@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) final  String? nextCursor;

/// Create a copy of AudioSiloBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBookmarksResponseDtoCopyWith<_AudioSiloBookmarksResponseDto> get copyWith => __$AudioSiloBookmarksResponseDtoCopyWithImpl<_AudioSiloBookmarksResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBookmarksResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBookmarksResponseDto&&const DeepCollectionEquality().equals(other.bookmarks, _bookmarks)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookmarks),nextCursor);
}

@override
String toString() {
    return 'AudioSiloBookmarksResponseDto(bookmarks: $bookmarks, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBookmarksResponseDtoCopyWith<$Res> implements $AudioSiloBookmarksResponseDtoCopyWith<$Res> {
  factory _$AudioSiloBookmarksResponseDtoCopyWith(_AudioSiloBookmarksResponseDto value, $Res Function(_AudioSiloBookmarksResponseDto) _then) = __$AudioSiloBookmarksResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'bookmarks') List<AudioSiloBookmarkDto> bookmarks,@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? nextCursor
});




}
/// @nodoc
class __$AudioSiloBookmarksResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloBookmarksResponseDtoCopyWith<$Res> {
  __$AudioSiloBookmarksResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBookmarksResponseDto _self;
  final $Res Function(_AudioSiloBookmarksResponseDto) _then;

/// Create a copy of AudioSiloBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookmarks = null,Object? nextCursor = freezed,}) {
  return _then(_AudioSiloBookmarksResponseDto(
bookmarks: null == bookmarks ? _self._bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookmarkDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloNoteDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get position;@JsonKey(fromJson: jsonStringFromDynamic) String? get body;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;
/// Create a copy of AudioSiloNoteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloNoteDtoCopyWith<AudioSiloNoteDto> get copyWith => _$AudioSiloNoteDtoCopyWithImpl<AudioSiloNoteDto>(this as AudioSiloNoteDto, _$identity);

  /// Serializes this AudioSiloNoteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloNoteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloNoteDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloNoteDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.path,_this.position,_this.body,_this.createdAt);
}

@override
String toString() {
  final _this = this as AudioSiloNoteDto;
  return 'AudioSiloNoteDto(id: ${_this.id}, libraryId: ${_this.libraryId}, path: ${_this.path}, position: ${_this.position}, body: ${_this.body}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloNoteDtoCopyWith<$Res>  {
  factory $AudioSiloNoteDtoCopyWith(AudioSiloNoteDto value, $Res Function(AudioSiloNoteDto) _then) = _$AudioSiloNoteDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonDoubleFromDynamic) double? position,@JsonKey(fromJson: jsonStringFromDynamic) String? body,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class _$AudioSiloNoteDtoCopyWithImpl<$Res>
    implements $AudioSiloNoteDtoCopyWith<$Res> {
  _$AudioSiloNoteDtoCopyWithImpl(this._self, this._then);

  final AudioSiloNoteDto _self;
  final $Res Function(AudioSiloNoteDto) _then;

/// Create a copy of AudioSiloNoteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? path = freezed,Object? position = freezed,Object? body = freezed,Object? createdAt = freezed,}) {
  return _then(AudioSiloNoteDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloNoteDto].
extension AudioSiloNoteDtoPatterns on AudioSiloNoteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloNoteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloNoteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloNoteDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNoteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloNoteDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNoteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(fromJson: jsonStringFromDynamic)  String? body, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloNoteDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.path,_that.position,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(fromJson: jsonStringFromDynamic)  String? body, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNoteDto():
return $default(_that.id,_that.libraryId,_that.path,_that.position,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(fromJson: jsonStringFromDynamic)  String? body, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNoteDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.path,_that.position,_that.body,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloNoteDto implements AudioSiloNoteDto {
  const _AudioSiloNoteDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonDoubleFromDynamic) this.position, @JsonKey(fromJson: jsonStringFromDynamic) this.body, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt});
  factory _AudioSiloNoteDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNoteDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? position;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? body;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;

/// Create a copy of AudioSiloNoteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloNoteDtoCopyWith<_AudioSiloNoteDto> get copyWith => __$AudioSiloNoteDtoCopyWithImpl<_AudioSiloNoteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloNoteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloNoteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.position, position) || other.position == position)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,path,position,body,createdAt);
}

@override
String toString() {
    return 'AudioSiloNoteDto(id: $id, libraryId: $libraryId, path: $path, position: $position, body: $body, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloNoteDtoCopyWith<$Res> implements $AudioSiloNoteDtoCopyWith<$Res> {
  factory _$AudioSiloNoteDtoCopyWith(_AudioSiloNoteDto value, $Res Function(_AudioSiloNoteDto) _then) = __$AudioSiloNoteDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonDoubleFromDynamic) double? position,@JsonKey(fromJson: jsonStringFromDynamic) String? body,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class __$AudioSiloNoteDtoCopyWithImpl<$Res>
    implements _$AudioSiloNoteDtoCopyWith<$Res> {
  __$AudioSiloNoteDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloNoteDto _self;
  final $Res Function(_AudioSiloNoteDto) _then;

/// Create a copy of AudioSiloNoteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? path = freezed,Object? position = freezed,Object? body = freezed,Object? createdAt = freezed,}) {
  return _then(_AudioSiloNoteDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloNotesDto {

 List<AudioSiloNoteDto> get notes;@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? get nextCursor;
/// Create a copy of AudioSiloNotesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloNotesDtoCopyWith<AudioSiloNotesDto> get copyWith => _$AudioSiloNotesDtoCopyWithImpl<AudioSiloNotesDto>(this as AudioSiloNotesDto, _$identity);

  /// Serializes this AudioSiloNotesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloNotesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloNotesDto&&const DeepCollectionEquality().equals(other.notes, _this.notes)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloNotesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notes),_this.nextCursor);
}

@override
String toString() {
  final _this = this as AudioSiloNotesDto;
  return 'AudioSiloNotesDto(notes: ${_this.notes}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $AudioSiloNotesDtoCopyWith<$Res>  {
  factory $AudioSiloNotesDtoCopyWith(AudioSiloNotesDto value, $Res Function(AudioSiloNotesDto) _then) = _$AudioSiloNotesDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloNoteDto> notes,@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor
});




}
/// @nodoc
class _$AudioSiloNotesDtoCopyWithImpl<$Res>
    implements $AudioSiloNotesDtoCopyWith<$Res> {
  _$AudioSiloNotesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloNotesDto _self;
  final $Res Function(AudioSiloNotesDto) _then;

/// Create a copy of AudioSiloNotesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notes = null,Object? nextCursor = freezed,}) {
  return _then(AudioSiloNotesDto(
notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<AudioSiloNoteDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloNotesDto].
extension AudioSiloNotesDtoPatterns on AudioSiloNotesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloNotesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloNotesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloNotesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNotesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloNotesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNotesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloNoteDto> notes, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloNotesDto() when $default != null:
return $default(_that.notes,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloNoteDto> notes, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNotesDto():
return $default(_that.notes,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloNoteDto> notes, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNotesDto() when $default != null:
return $default(_that.notes,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloNotesDto implements AudioSiloNotesDto {
  const _AudioSiloNotesDto({ List<AudioSiloNoteDto> notes = const <AudioSiloNoteDto>[], @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) this.nextCursor}): _notes = notes;
  factory _AudioSiloNotesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNotesDtoFromJson(json);

 final  List<AudioSiloNoteDto> _notes;
@override@JsonKey() List<AudioSiloNoteDto> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

@override@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) final  String? nextCursor;

/// Create a copy of AudioSiloNotesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloNotesDtoCopyWith<_AudioSiloNotesDto> get copyWith => __$AudioSiloNotesDtoCopyWithImpl<_AudioSiloNotesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloNotesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloNotesDto&&const DeepCollectionEquality().equals(other.notes, _notes)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notes),nextCursor);
}

@override
String toString() {
    return 'AudioSiloNotesDto(notes: $notes, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloNotesDtoCopyWith<$Res> implements $AudioSiloNotesDtoCopyWith<$Res> {
  factory _$AudioSiloNotesDtoCopyWith(_AudioSiloNotesDto value, $Res Function(_AudioSiloNotesDto) _then) = __$AudioSiloNotesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloNoteDto> notes,@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor
});




}
/// @nodoc
class __$AudioSiloNotesDtoCopyWithImpl<$Res>
    implements _$AudioSiloNotesDtoCopyWith<$Res> {
  __$AudioSiloNotesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloNotesDto _self;
  final $Res Function(_AudioSiloNotesDto) _then;

/// Create a copy of AudioSiloNotesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notes = null,Object? nextCursor = freezed,}) {
  return _then(_AudioSiloNotesDto(
notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<AudioSiloNoteDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
