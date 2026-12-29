// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_bookmark_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsBookmarkDto {

@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? get libraryItemId;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic) double get time;@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? get createdAt;
/// Create a copy of AbsBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsBookmarkDtoCopyWith<AbsBookmarkDto> get copyWith => _$AbsBookmarkDtoCopyWithImpl<AbsBookmarkDto>(this as AbsBookmarkDto, _$identity);

  /// Serializes this AbsBookmarkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsBookmarkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsBookmarkDto&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsBookmarkDto;
  return Object.hash(runtimeType,_this.libraryItemId,_this.title,_this.time,_this.createdAt);
}

@override
String toString() {
  final _this = this as AbsBookmarkDto;
  return 'AbsBookmarkDto(libraryItemId: ${_this.libraryItemId}, title: ${_this.title}, time: ${_this.time}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AbsBookmarkDtoCopyWith<$Res>  {
  factory $AbsBookmarkDtoCopyWith(AbsBookmarkDto value, $Res Function(AbsBookmarkDto) _then) = _$AbsBookmarkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic) double time,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt
});




}
/// @nodoc
class _$AbsBookmarkDtoCopyWithImpl<$Res>
    implements $AbsBookmarkDtoCopyWith<$Res> {
  _$AbsBookmarkDtoCopyWithImpl(this._self, this._then);

  final AbsBookmarkDto _self;
  final $Res Function(AbsBookmarkDto) _then;

/// Create a copy of AbsBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryItemId = freezed,Object? title = freezed,Object? time = null,Object? createdAt = freezed,}) {
  return _then(AbsBookmarkDto(
libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsBookmarkDto].
extension AbsBookmarkDtoPatterns on AbsBookmarkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsBookmarkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsBookmarkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsBookmarkDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsBookmarkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsBookmarkDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsBookmarkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic)  double time, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsBookmarkDto() when $default != null:
return $default(_that.libraryItemId,_that.title,_that.time,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic)  double time, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt)  $default,) {final _that = this;
switch (_that) {
case _AbsBookmarkDto():
return $default(_that.libraryItemId,_that.title,_that.time,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic)  double time, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AbsBookmarkDto() when $default != null:
return $default(_that.libraryItemId,_that.title,_that.time,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsBookmarkDto implements AbsBookmarkDto {
  const _AbsBookmarkDto({@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) this.libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic) this.time = 0, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) this.createdAt});
  factory _AbsBookmarkDto.fromJson(Map<String, dynamic> json) => _$AbsBookmarkDtoFromJson(json);

@override@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) final  String? libraryItemId;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic) final  double time;
@override@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) final  int? createdAt;

/// Create a copy of AbsBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsBookmarkDtoCopyWith<_AbsBookmarkDto> get copyWith => __$AbsBookmarkDtoCopyWithImpl<_AbsBookmarkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsBookmarkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsBookmarkDto&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.time, time) || other.time == time)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryItemId,title,time,createdAt);
}

@override
String toString() {
    return 'AbsBookmarkDto(libraryItemId: $libraryItemId, title: $title, time: $time, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AbsBookmarkDtoCopyWith<$Res> implements $AbsBookmarkDtoCopyWith<$Res> {
  factory _$AbsBookmarkDtoCopyWith(_AbsBookmarkDto value, $Res Function(_AbsBookmarkDto) _then) = __$AbsBookmarkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic) double time,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt
});




}
/// @nodoc
class __$AbsBookmarkDtoCopyWithImpl<$Res>
    implements _$AbsBookmarkDtoCopyWith<$Res> {
  __$AbsBookmarkDtoCopyWithImpl(this._self, this._then);

  final _AbsBookmarkDto _self;
  final $Res Function(_AbsBookmarkDto) _then;

/// Create a copy of AbsBookmarkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryItemId = freezed,Object? title = freezed,Object? time = null,Object? createdAt = freezed,}) {
  return _then(_AbsBookmarkDto(
libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsBookmarksResponseDto {

@JsonKey(name: 'bookmarks') List<AbsBookmarkDto> get bookmarks;
/// Create a copy of AbsBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsBookmarksResponseDtoCopyWith<AbsBookmarksResponseDto> get copyWith => _$AbsBookmarksResponseDtoCopyWithImpl<AbsBookmarksResponseDto>(this as AbsBookmarksResponseDto, _$identity);

  /// Serializes this AbsBookmarksResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsBookmarksResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsBookmarksResponseDto&&const DeepCollectionEquality().equals(other.bookmarks, _this.bookmarks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsBookmarksResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.bookmarks));
}

@override
String toString() {
  final _this = this as AbsBookmarksResponseDto;
  return 'AbsBookmarksResponseDto(bookmarks: ${_this.bookmarks})';
}


}

/// @nodoc
abstract mixin class $AbsBookmarksResponseDtoCopyWith<$Res>  {
  factory $AbsBookmarksResponseDtoCopyWith(AbsBookmarksResponseDto value, $Res Function(AbsBookmarksResponseDto) _then) = _$AbsBookmarksResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'bookmarks') List<AbsBookmarkDto> bookmarks
});




}
/// @nodoc
class _$AbsBookmarksResponseDtoCopyWithImpl<$Res>
    implements $AbsBookmarksResponseDtoCopyWith<$Res> {
  _$AbsBookmarksResponseDtoCopyWithImpl(this._self, this._then);

  final AbsBookmarksResponseDto _self;
  final $Res Function(AbsBookmarksResponseDto) _then;

/// Create a copy of AbsBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookmarks = null,}) {
  return _then(AbsBookmarksResponseDto(
bookmarks: null == bookmarks ? _self.bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<AbsBookmarkDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsBookmarksResponseDto].
extension AbsBookmarksResponseDtoPatterns on AbsBookmarksResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsBookmarksResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsBookmarksResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsBookmarksResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsBookmarksResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsBookmarksResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsBookmarksResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'bookmarks')  List<AbsBookmarkDto> bookmarks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsBookmarksResponseDto() when $default != null:
return $default(_that.bookmarks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'bookmarks')  List<AbsBookmarkDto> bookmarks)  $default,) {final _that = this;
switch (_that) {
case _AbsBookmarksResponseDto():
return $default(_that.bookmarks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'bookmarks')  List<AbsBookmarkDto> bookmarks)?  $default,) {final _that = this;
switch (_that) {
case _AbsBookmarksResponseDto() when $default != null:
return $default(_that.bookmarks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsBookmarksResponseDto implements AbsBookmarksResponseDto {
  const _AbsBookmarksResponseDto({@JsonKey(name: 'bookmarks')  List<AbsBookmarkDto> bookmarks = const <AbsBookmarkDto>[]}): _bookmarks = bookmarks;
  factory _AbsBookmarksResponseDto.fromJson(Map<String, dynamic> json) => _$AbsBookmarksResponseDtoFromJson(json);

 final  List<AbsBookmarkDto> _bookmarks;
@override@JsonKey(name: 'bookmarks') List<AbsBookmarkDto> get bookmarks {
  if (_bookmarks is EqualUnmodifiableListView) return _bookmarks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookmarks);
}


/// Create a copy of AbsBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsBookmarksResponseDtoCopyWith<_AbsBookmarksResponseDto> get copyWith => __$AbsBookmarksResponseDtoCopyWithImpl<_AbsBookmarksResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsBookmarksResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsBookmarksResponseDto&&const DeepCollectionEquality().equals(other.bookmarks, _bookmarks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookmarks));
}

@override
String toString() {
    return 'AbsBookmarksResponseDto(bookmarks: $bookmarks)';
}


}

/// @nodoc
abstract mixin class _$AbsBookmarksResponseDtoCopyWith<$Res> implements $AbsBookmarksResponseDtoCopyWith<$Res> {
  factory _$AbsBookmarksResponseDtoCopyWith(_AbsBookmarksResponseDto value, $Res Function(_AbsBookmarksResponseDto) _then) = __$AbsBookmarksResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'bookmarks') List<AbsBookmarkDto> bookmarks
});




}
/// @nodoc
class __$AbsBookmarksResponseDtoCopyWithImpl<$Res>
    implements _$AbsBookmarksResponseDtoCopyWith<$Res> {
  __$AbsBookmarksResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsBookmarksResponseDto _self;
  final $Res Function(_AbsBookmarksResponseDto) _then;

/// Create a copy of AbsBookmarksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookmarks = null,}) {
  return _then(_AbsBookmarksResponseDto(
bookmarks: null == bookmarks ? _self._bookmarks : bookmarks // ignore: cast_nullable_to_non_nullable
as List<AbsBookmarkDto>,
  ));
}


}

// dart format on
