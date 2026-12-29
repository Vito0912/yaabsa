// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_catalog_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerCreatorDto {

@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? get uuid;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? get bookCount;
/// Create a copy of StorytellerCreatorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerCreatorDtoCopyWith<StorytellerCreatorDto> get copyWith => _$StorytellerCreatorDtoCopyWithImpl<StorytellerCreatorDto>(this as StorytellerCreatorDto, _$identity);

  /// Serializes this StorytellerCreatorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerCreatorDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerCreatorDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.bookCount, _this.bookCount) || other.bookCount == _this.bookCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerCreatorDto;
  return Object.hash(runtimeType,_this.uuid,_this.name,_this.bookCount);
}

@override
String toString() {
  final _this = this as StorytellerCreatorDto;
  return 'StorytellerCreatorDto(uuid: ${_this.uuid}, name: ${_this.name}, bookCount: ${_this.bookCount})';
}


}

/// @nodoc
abstract mixin class $StorytellerCreatorDtoCopyWith<$Res>  {
  factory $StorytellerCreatorDtoCopyWith(StorytellerCreatorDto value, $Res Function(StorytellerCreatorDto) _then) = _$StorytellerCreatorDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? bookCount
});




}
/// @nodoc
class _$StorytellerCreatorDtoCopyWithImpl<$Res>
    implements $StorytellerCreatorDtoCopyWith<$Res> {
  _$StorytellerCreatorDtoCopyWithImpl(this._self, this._then);

  final StorytellerCreatorDto _self;
  final $Res Function(StorytellerCreatorDto) _then;

/// Create a copy of StorytellerCreatorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = freezed,Object? bookCount = freezed,}) {
  return _then(StorytellerCreatorDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,bookCount: freezed == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerCreatorDto].
extension StorytellerCreatorDtoPatterns on StorytellerCreatorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerCreatorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerCreatorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerCreatorDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerCreatorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerCreatorDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerCreatorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic)  int? bookCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerCreatorDto() when $default != null:
return $default(_that.uuid,_that.name,_that.bookCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic)  int? bookCount)  $default,) {final _that = this;
switch (_that) {
case _StorytellerCreatorDto():
return $default(_that.uuid,_that.name,_that.bookCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic)  int? bookCount)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerCreatorDto() when $default != null:
return $default(_that.uuid,_that.name,_that.bookCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerCreatorDto implements StorytellerCreatorDto {
  const _StorytellerCreatorDto({@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) this.uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) this.bookCount});
  factory _StorytellerCreatorDto.fromJson(Map<String, dynamic> json) => _$StorytellerCreatorDtoFromJson(json);

@override@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) final  String? uuid;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) final  int? bookCount;

/// Create a copy of StorytellerCreatorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerCreatorDtoCopyWith<_StorytellerCreatorDto> get copyWith => __$StorytellerCreatorDtoCopyWithImpl<_StorytellerCreatorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerCreatorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerCreatorDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.bookCount, bookCount) || other.bookCount == bookCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,bookCount);
}

@override
String toString() {
    return 'StorytellerCreatorDto(uuid: $uuid, name: $name, bookCount: $bookCount)';
}


}

/// @nodoc
abstract mixin class _$StorytellerCreatorDtoCopyWith<$Res> implements $StorytellerCreatorDtoCopyWith<$Res> {
  factory _$StorytellerCreatorDtoCopyWith(_StorytellerCreatorDto value, $Res Function(_StorytellerCreatorDto) _then) = __$StorytellerCreatorDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? bookCount
});




}
/// @nodoc
class __$StorytellerCreatorDtoCopyWithImpl<$Res>
    implements _$StorytellerCreatorDtoCopyWith<$Res> {
  __$StorytellerCreatorDtoCopyWithImpl(this._self, this._then);

  final _StorytellerCreatorDto _self;
  final $Res Function(_StorytellerCreatorDto) _then;

/// Create a copy of StorytellerCreatorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = freezed,Object? bookCount = freezed,}) {
  return _then(_StorytellerCreatorDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,bookCount: freezed == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerCreatorDetailDto {

@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? get uuid;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false) List<StorytellerBookDto> get books;
/// Create a copy of StorytellerCreatorDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerCreatorDetailDtoCopyWith<StorytellerCreatorDetailDto> get copyWith => _$StorytellerCreatorDetailDtoCopyWithImpl<StorytellerCreatorDetailDto>(this as StorytellerCreatorDetailDto, _$identity);

  /// Serializes this StorytellerCreatorDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerCreatorDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerCreatorDetailDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerCreatorDetailDto;
  return Object.hash(runtimeType,_this.uuid,_this.name,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as StorytellerCreatorDetailDto;
  return 'StorytellerCreatorDetailDto(uuid: ${_this.uuid}, name: ${_this.name}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $StorytellerCreatorDetailDtoCopyWith<$Res>  {
  factory $StorytellerCreatorDetailDtoCopyWith(StorytellerCreatorDetailDto value, $Res Function(StorytellerCreatorDetailDto) _then) = _$StorytellerCreatorDetailDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false) List<StorytellerBookDto> books
});




}
/// @nodoc
class _$StorytellerCreatorDetailDtoCopyWithImpl<$Res>
    implements $StorytellerCreatorDetailDtoCopyWith<$Res> {
  _$StorytellerCreatorDetailDtoCopyWithImpl(this._self, this._then);

  final StorytellerCreatorDetailDto _self;
  final $Res Function(StorytellerCreatorDetailDto) _then;

/// Create a copy of StorytellerCreatorDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = freezed,Object? books = null,}) {
  return _then(StorytellerCreatorDetailDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<StorytellerBookDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerCreatorDetailDto].
extension StorytellerCreatorDetailDtoPatterns on StorytellerCreatorDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerCreatorDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerCreatorDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerCreatorDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerCreatorDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerCreatorDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerCreatorDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false)  List<StorytellerBookDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerCreatorDetailDto() when $default != null:
return $default(_that.uuid,_that.name,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false)  List<StorytellerBookDto> books)  $default,) {final _that = this;
switch (_that) {
case _StorytellerCreatorDetailDto():
return $default(_that.uuid,_that.name,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false)  List<StorytellerBookDto> books)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerCreatorDetailDto() when $default != null:
return $default(_that.uuid,_that.name,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerCreatorDetailDto implements StorytellerCreatorDetailDto {
  const _StorytellerCreatorDetailDto({@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) this.uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false)  List<StorytellerBookDto> books = const <StorytellerBookDto>[]}): _books = books;
  factory _StorytellerCreatorDetailDto.fromJson(Map<String, dynamic> json) => _$StorytellerCreatorDetailDtoFromJson(json);

@override@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) final  String? uuid;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
 final  List<StorytellerBookDto> _books;
@override@JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false) List<StorytellerBookDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of StorytellerCreatorDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerCreatorDetailDtoCopyWith<_StorytellerCreatorDetailDto> get copyWith => __$StorytellerCreatorDetailDtoCopyWithImpl<_StorytellerCreatorDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerCreatorDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerCreatorDetailDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'StorytellerCreatorDetailDto(uuid: $uuid, name: $name, books: $books)';
}


}

/// @nodoc
abstract mixin class _$StorytellerCreatorDetailDtoCopyWith<$Res> implements $StorytellerCreatorDetailDtoCopyWith<$Res> {
  factory _$StorytellerCreatorDetailDtoCopyWith(_StorytellerCreatorDetailDto value, $Res Function(_StorytellerCreatorDetailDto) _then) = __$StorytellerCreatorDetailDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false) List<StorytellerBookDto> books
});




}
/// @nodoc
class __$StorytellerCreatorDetailDtoCopyWithImpl<$Res>
    implements _$StorytellerCreatorDetailDtoCopyWith<$Res> {
  __$StorytellerCreatorDetailDtoCopyWithImpl(this._self, this._then);

  final _StorytellerCreatorDetailDto _self;
  final $Res Function(_StorytellerCreatorDetailDto) _then;

/// Create a copy of StorytellerCreatorDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = freezed,Object? books = null,}) {
  return _then(_StorytellerCreatorDetailDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<StorytellerBookDto>,
  ));
}


}


/// @nodoc
mixin _$StorytellerSeriesBookRefDto {

@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? get uuid;
/// Create a copy of StorytellerSeriesBookRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerSeriesBookRefDtoCopyWith<StorytellerSeriesBookRefDto> get copyWith => _$StorytellerSeriesBookRefDtoCopyWithImpl<StorytellerSeriesBookRefDto>(this as StorytellerSeriesBookRefDto, _$identity);

  /// Serializes this StorytellerSeriesBookRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerSeriesBookRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerSeriesBookRefDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerSeriesBookRefDto;
  return Object.hash(runtimeType,_this.uuid);
}

@override
String toString() {
  final _this = this as StorytellerSeriesBookRefDto;
  return 'StorytellerSeriesBookRefDto(uuid: ${_this.uuid})';
}


}

/// @nodoc
abstract mixin class $StorytellerSeriesBookRefDtoCopyWith<$Res>  {
  factory $StorytellerSeriesBookRefDtoCopyWith(StorytellerSeriesBookRefDto value, $Res Function(StorytellerSeriesBookRefDto) _then) = _$StorytellerSeriesBookRefDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid
});




}
/// @nodoc
class _$StorytellerSeriesBookRefDtoCopyWithImpl<$Res>
    implements $StorytellerSeriesBookRefDtoCopyWith<$Res> {
  _$StorytellerSeriesBookRefDtoCopyWithImpl(this._self, this._then);

  final StorytellerSeriesBookRefDto _self;
  final $Res Function(StorytellerSeriesBookRefDto) _then;

/// Create a copy of StorytellerSeriesBookRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,}) {
  return _then(StorytellerSeriesBookRefDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerSeriesBookRefDto].
extension StorytellerSeriesBookRefDtoPatterns on StorytellerSeriesBookRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerSeriesBookRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerSeriesBookRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerSeriesBookRefDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerSeriesBookRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerSeriesBookRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerSeriesBookRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerSeriesBookRefDto() when $default != null:
return $default(_that.uuid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid)  $default,) {final _that = this;
switch (_that) {
case _StorytellerSeriesBookRefDto():
return $default(_that.uuid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerSeriesBookRefDto() when $default != null:
return $default(_that.uuid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerSeriesBookRefDto implements StorytellerSeriesBookRefDto {
  const _StorytellerSeriesBookRefDto({@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) this.uuid});
  factory _StorytellerSeriesBookRefDto.fromJson(Map<String, dynamic> json) => _$StorytellerSeriesBookRefDtoFromJson(json);

@override@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) final  String? uuid;

/// Create a copy of StorytellerSeriesBookRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerSeriesBookRefDtoCopyWith<_StorytellerSeriesBookRefDto> get copyWith => __$StorytellerSeriesBookRefDtoCopyWithImpl<_StorytellerSeriesBookRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerSeriesBookRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerSeriesBookRefDto&&(identical(other.uuid, uuid) || other.uuid == uuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid);
}

@override
String toString() {
    return 'StorytellerSeriesBookRefDto(uuid: $uuid)';
}


}

/// @nodoc
abstract mixin class _$StorytellerSeriesBookRefDtoCopyWith<$Res> implements $StorytellerSeriesBookRefDtoCopyWith<$Res> {
  factory _$StorytellerSeriesBookRefDtoCopyWith(_StorytellerSeriesBookRefDto value, $Res Function(_StorytellerSeriesBookRefDto) _then) = __$StorytellerSeriesBookRefDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid
});




}
/// @nodoc
class __$StorytellerSeriesBookRefDtoCopyWithImpl<$Res>
    implements _$StorytellerSeriesBookRefDtoCopyWith<$Res> {
  __$StorytellerSeriesBookRefDtoCopyWithImpl(this._self, this._then);

  final _StorytellerSeriesBookRefDto _self;
  final $Res Function(_StorytellerSeriesBookRefDto) _then;

/// Create a copy of StorytellerSeriesBookRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,}) {
  return _then(_StorytellerSeriesBookRefDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerSeriesListItemDto {

@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? get uuid;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? get bookCount;@JsonKey(name: 'books') List<StorytellerSeriesBookRefDto> get books;
/// Create a copy of StorytellerSeriesListItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerSeriesListItemDtoCopyWith<StorytellerSeriesListItemDto> get copyWith => _$StorytellerSeriesListItemDtoCopyWithImpl<StorytellerSeriesListItemDto>(this as StorytellerSeriesListItemDto, _$identity);

  /// Serializes this StorytellerSeriesListItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerSeriesListItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerSeriesListItemDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.bookCount, _this.bookCount) || other.bookCount == _this.bookCount)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerSeriesListItemDto;
  return Object.hash(runtimeType,_this.uuid,_this.name,_this.description,_this.bookCount,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as StorytellerSeriesListItemDto;
  return 'StorytellerSeriesListItemDto(uuid: ${_this.uuid}, name: ${_this.name}, description: ${_this.description}, bookCount: ${_this.bookCount}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $StorytellerSeriesListItemDtoCopyWith<$Res>  {
  factory $StorytellerSeriesListItemDtoCopyWith(StorytellerSeriesListItemDto value, $Res Function(StorytellerSeriesListItemDto) _then) = _$StorytellerSeriesListItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? bookCount,@JsonKey(name: 'books') List<StorytellerSeriesBookRefDto> books
});




}
/// @nodoc
class _$StorytellerSeriesListItemDtoCopyWithImpl<$Res>
    implements $StorytellerSeriesListItemDtoCopyWith<$Res> {
  _$StorytellerSeriesListItemDtoCopyWithImpl(this._self, this._then);

  final StorytellerSeriesListItemDto _self;
  final $Res Function(StorytellerSeriesListItemDto) _then;

/// Create a copy of StorytellerSeriesListItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = freezed,Object? description = freezed,Object? bookCount = freezed,Object? books = null,}) {
  return _then(StorytellerSeriesListItemDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,bookCount: freezed == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<StorytellerSeriesBookRefDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerSeriesListItemDto].
extension StorytellerSeriesListItemDtoPatterns on StorytellerSeriesListItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerSeriesListItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerSeriesListItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerSeriesListItemDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerSeriesListItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerSeriesListItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerSeriesListItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic)  int? bookCount, @JsonKey(name: 'books')  List<StorytellerSeriesBookRefDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerSeriesListItemDto() when $default != null:
return $default(_that.uuid,_that.name,_that.description,_that.bookCount,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic)  int? bookCount, @JsonKey(name: 'books')  List<StorytellerSeriesBookRefDto> books)  $default,) {final _that = this;
switch (_that) {
case _StorytellerSeriesListItemDto():
return $default(_that.uuid,_that.name,_that.description,_that.bookCount,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic)  String? uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic)  int? bookCount, @JsonKey(name: 'books')  List<StorytellerSeriesBookRefDto> books)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerSeriesListItemDto() when $default != null:
return $default(_that.uuid,_that.name,_that.description,_that.bookCount,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerSeriesListItemDto implements StorytellerSeriesListItemDto {
  const _StorytellerSeriesListItemDto({@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) this.uuid, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) this.bookCount, @JsonKey(name: 'books')  List<StorytellerSeriesBookRefDto> books = const <StorytellerSeriesBookRefDto>[]}): _books = books;
  factory _StorytellerSeriesListItemDto.fromJson(Map<String, dynamic> json) => _$StorytellerSeriesListItemDtoFromJson(json);

@override@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) final  String? uuid;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) final  int? bookCount;
 final  List<StorytellerSeriesBookRefDto> _books;
@override@JsonKey(name: 'books') List<StorytellerSeriesBookRefDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of StorytellerSeriesListItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerSeriesListItemDtoCopyWith<_StorytellerSeriesListItemDto> get copyWith => __$StorytellerSeriesListItemDtoCopyWithImpl<_StorytellerSeriesListItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerSeriesListItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerSeriesListItemDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.bookCount, bookCount) || other.bookCount == bookCount)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,description,bookCount,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'StorytellerSeriesListItemDto(uuid: $uuid, name: $name, description: $description, bookCount: $bookCount, books: $books)';
}


}

/// @nodoc
abstract mixin class _$StorytellerSeriesListItemDtoCopyWith<$Res> implements $StorytellerSeriesListItemDtoCopyWith<$Res> {
  factory _$StorytellerSeriesListItemDtoCopyWith(_StorytellerSeriesListItemDto value, $Res Function(_StorytellerSeriesListItemDto) _then) = __$StorytellerSeriesListItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? bookCount,@JsonKey(name: 'books') List<StorytellerSeriesBookRefDto> books
});




}
/// @nodoc
class __$StorytellerSeriesListItemDtoCopyWithImpl<$Res>
    implements _$StorytellerSeriesListItemDtoCopyWith<$Res> {
  __$StorytellerSeriesListItemDtoCopyWithImpl(this._self, this._then);

  final _StorytellerSeriesListItemDto _self;
  final $Res Function(_StorytellerSeriesListItemDto) _then;

/// Create a copy of StorytellerSeriesListItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = freezed,Object? description = freezed,Object? bookCount = freezed,Object? books = null,}) {
  return _then(_StorytellerSeriesListItemDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,bookCount: freezed == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<StorytellerSeriesBookRefDto>,
  ));
}


}

// dart format on
