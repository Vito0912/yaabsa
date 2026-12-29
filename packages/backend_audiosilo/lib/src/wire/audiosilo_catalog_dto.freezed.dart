// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_catalog_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloPersonDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) int get books;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;
/// Create a copy of AudioSiloPersonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPersonDtoCopyWith<AudioSiloPersonDto> get copyWith => _$AudioSiloPersonDtoCopyWithImpl<AudioSiloPersonDto>(this as AudioSiloPersonDto, _$identity);

  /// Serializes this AudioSiloPersonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPersonDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPersonDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.books, _this.books) || other.books == _this.books)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPersonDto;
  return Object.hash(runtimeType,_this.name,_this.books,_this.duration);
}

@override
String toString() {
  final _this = this as AudioSiloPersonDto;
  return 'AudioSiloPersonDto(name: ${_this.name}, books: ${_this.books}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPersonDtoCopyWith<$Res>  {
  factory $AudioSiloPersonDtoCopyWith(AudioSiloPersonDto value, $Res Function(AudioSiloPersonDto) _then) = _$AudioSiloPersonDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) int books,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration
});




}
/// @nodoc
class _$AudioSiloPersonDtoCopyWithImpl<$Res>
    implements $AudioSiloPersonDtoCopyWith<$Res> {
  _$AudioSiloPersonDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPersonDto _self;
  final $Res Function(AudioSiloPersonDto) _then;

/// Create a copy of AudioSiloPersonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? books = null,Object? duration = null,}) {
  return _then(AudioSiloPersonDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloPersonDto].
extension AudioSiloPersonDtoPatterns on AudioSiloPersonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPersonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPersonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPersonDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPersonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPersonDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPersonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic)  int books, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPersonDto() when $default != null:
return $default(_that.name,_that.books,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic)  int books, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPersonDto():
return $default(_that.name,_that.books,_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic)  int books, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPersonDto() when $default != null:
return $default(_that.name,_that.books,_that.duration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPersonDto implements AudioSiloPersonDto {
  const _AudioSiloPersonDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) this.books = 0, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0});
  factory _AudioSiloPersonDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPersonDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) final  int books;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;

/// Create a copy of AudioSiloPersonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPersonDtoCopyWith<_AudioSiloPersonDto> get copyWith => __$AudioSiloPersonDtoCopyWithImpl<_AudioSiloPersonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPersonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPersonDto&&(identical(other.name, name) || other.name == name)&&(identical(other.books, books) || other.books == books)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,books,duration);
}

@override
String toString() {
    return 'AudioSiloPersonDto(name: $name, books: $books, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPersonDtoCopyWith<$Res> implements $AudioSiloPersonDtoCopyWith<$Res> {
  factory _$AudioSiloPersonDtoCopyWith(_AudioSiloPersonDto value, $Res Function(_AudioSiloPersonDto) _then) = __$AudioSiloPersonDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) int books,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration
});




}
/// @nodoc
class __$AudioSiloPersonDtoCopyWithImpl<$Res>
    implements _$AudioSiloPersonDtoCopyWith<$Res> {
  __$AudioSiloPersonDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPersonDto _self;
  final $Res Function(_AudioSiloPersonDto) _then;

/// Create a copy of AudioSiloPersonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? books = null,Object? duration = null,}) {
  return _then(_AudioSiloPersonDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAuthorsResponseDto {

@JsonKey(name: 'authors') List<AudioSiloPersonDto> get authors;@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) int get unknown;@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? get totalBooks;
/// Create a copy of AudioSiloAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAuthorsResponseDtoCopyWith<AudioSiloAuthorsResponseDto> get copyWith => _$AudioSiloAuthorsResponseDtoCopyWithImpl<AudioSiloAuthorsResponseDto>(this as AudioSiloAuthorsResponseDto, _$identity);

  /// Serializes this AudioSiloAuthorsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAuthorsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAuthorsResponseDto&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.unknown, _this.unknown) || other.unknown == _this.unknown)&&(identical(other.totalBooks, _this.totalBooks) || other.totalBooks == _this.totalBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAuthorsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.authors),_this.unknown,_this.totalBooks);
}

@override
String toString() {
  final _this = this as AudioSiloAuthorsResponseDto;
  return 'AudioSiloAuthorsResponseDto(authors: ${_this.authors}, unknown: ${_this.unknown}, totalBooks: ${_this.totalBooks})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAuthorsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloAuthorsResponseDtoCopyWith(AudioSiloAuthorsResponseDto value, $Res Function(AudioSiloAuthorsResponseDto) _then) = _$AudioSiloAuthorsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'authors') List<AudioSiloPersonDto> authors,@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) int unknown,@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? totalBooks
});




}
/// @nodoc
class _$AudioSiloAuthorsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloAuthorsResponseDtoCopyWith<$Res> {
  _$AudioSiloAuthorsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAuthorsResponseDto _self;
  final $Res Function(AudioSiloAuthorsResponseDto) _then;

/// Create a copy of AudioSiloAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authors = null,Object? unknown = null,Object? totalBooks = freezed,}) {
  return _then(AudioSiloAuthorsResponseDto(
authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloPersonDto>,unknown: null == unknown ? _self.unknown : unknown // ignore: cast_nullable_to_non_nullable
as int,totalBooks: freezed == totalBooks ? _self.totalBooks : totalBooks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAuthorsResponseDto].
extension AudioSiloAuthorsResponseDtoPatterns on AudioSiloAuthorsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAuthorsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAuthorsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAuthorsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAuthorsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAuthorsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAuthorsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'authors')  List<AudioSiloPersonDto> authors, @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic)  int unknown, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic)  int? totalBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAuthorsResponseDto() when $default != null:
return $default(_that.authors,_that.unknown,_that.totalBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'authors')  List<AudioSiloPersonDto> authors, @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic)  int unknown, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic)  int? totalBooks)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAuthorsResponseDto():
return $default(_that.authors,_that.unknown,_that.totalBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'authors')  List<AudioSiloPersonDto> authors, @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic)  int unknown, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic)  int? totalBooks)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAuthorsResponseDto() when $default != null:
return $default(_that.authors,_that.unknown,_that.totalBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAuthorsResponseDto implements AudioSiloAuthorsResponseDto {
  const _AudioSiloAuthorsResponseDto({@JsonKey(name: 'authors')  List<AudioSiloPersonDto> authors = const <AudioSiloPersonDto>[], @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) this.unknown = 0, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) this.totalBooks}): _authors = authors;
  factory _AudioSiloAuthorsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAuthorsResponseDtoFromJson(json);

 final  List<AudioSiloPersonDto> _authors;
@override@JsonKey(name: 'authors') List<AudioSiloPersonDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) final  int unknown;
@override@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) final  int? totalBooks;

/// Create a copy of AudioSiloAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAuthorsResponseDtoCopyWith<_AudioSiloAuthorsResponseDto> get copyWith => __$AudioSiloAuthorsResponseDtoCopyWithImpl<_AudioSiloAuthorsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAuthorsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAuthorsResponseDto&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.unknown, unknown) || other.unknown == unknown)&&(identical(other.totalBooks, totalBooks) || other.totalBooks == totalBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_authors),unknown,totalBooks);
}

@override
String toString() {
    return 'AudioSiloAuthorsResponseDto(authors: $authors, unknown: $unknown, totalBooks: $totalBooks)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAuthorsResponseDtoCopyWith<$Res> implements $AudioSiloAuthorsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloAuthorsResponseDtoCopyWith(_AudioSiloAuthorsResponseDto value, $Res Function(_AudioSiloAuthorsResponseDto) _then) = __$AudioSiloAuthorsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'authors') List<AudioSiloPersonDto> authors,@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) int unknown,@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? totalBooks
});




}
/// @nodoc
class __$AudioSiloAuthorsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloAuthorsResponseDtoCopyWith<$Res> {
  __$AudioSiloAuthorsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAuthorsResponseDto _self;
  final $Res Function(_AudioSiloAuthorsResponseDto) _then;

/// Create a copy of AudioSiloAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authors = null,Object? unknown = null,Object? totalBooks = freezed,}) {
  return _then(_AudioSiloAuthorsResponseDto(
authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloPersonDto>,unknown: null == unknown ? _self.unknown : unknown // ignore: cast_nullable_to_non_nullable
as int,totalBooks: freezed == totalBooks ? _self.totalBooks : totalBooks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloNarratorsResponseDto {

@JsonKey(name: 'narrators') List<AudioSiloPersonDto> get narrators;@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) int get unknown;@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? get totalBooks;
/// Create a copy of AudioSiloNarratorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloNarratorsResponseDtoCopyWith<AudioSiloNarratorsResponseDto> get copyWith => _$AudioSiloNarratorsResponseDtoCopyWithImpl<AudioSiloNarratorsResponseDto>(this as AudioSiloNarratorsResponseDto, _$identity);

  /// Serializes this AudioSiloNarratorsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloNarratorsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloNarratorsResponseDto&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&(identical(other.unknown, _this.unknown) || other.unknown == _this.unknown)&&(identical(other.totalBooks, _this.totalBooks) || other.totalBooks == _this.totalBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloNarratorsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.narrators),_this.unknown,_this.totalBooks);
}

@override
String toString() {
  final _this = this as AudioSiloNarratorsResponseDto;
  return 'AudioSiloNarratorsResponseDto(narrators: ${_this.narrators}, unknown: ${_this.unknown}, totalBooks: ${_this.totalBooks})';
}


}

/// @nodoc
abstract mixin class $AudioSiloNarratorsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloNarratorsResponseDtoCopyWith(AudioSiloNarratorsResponseDto value, $Res Function(AudioSiloNarratorsResponseDto) _then) = _$AudioSiloNarratorsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'narrators') List<AudioSiloPersonDto> narrators,@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) int unknown,@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? totalBooks
});




}
/// @nodoc
class _$AudioSiloNarratorsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloNarratorsResponseDtoCopyWith<$Res> {
  _$AudioSiloNarratorsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloNarratorsResponseDto _self;
  final $Res Function(AudioSiloNarratorsResponseDto) _then;

/// Create a copy of AudioSiloNarratorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? narrators = null,Object? unknown = null,Object? totalBooks = freezed,}) {
  return _then(AudioSiloNarratorsResponseDto(
narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<AudioSiloPersonDto>,unknown: null == unknown ? _self.unknown : unknown // ignore: cast_nullable_to_non_nullable
as int,totalBooks: freezed == totalBooks ? _self.totalBooks : totalBooks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloNarratorsResponseDto].
extension AudioSiloNarratorsResponseDtoPatterns on AudioSiloNarratorsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloNarratorsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloNarratorsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloNarratorsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNarratorsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloNarratorsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNarratorsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'narrators')  List<AudioSiloPersonDto> narrators, @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic)  int unknown, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic)  int? totalBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloNarratorsResponseDto() when $default != null:
return $default(_that.narrators,_that.unknown,_that.totalBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'narrators')  List<AudioSiloPersonDto> narrators, @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic)  int unknown, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic)  int? totalBooks)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNarratorsResponseDto():
return $default(_that.narrators,_that.unknown,_that.totalBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'narrators')  List<AudioSiloPersonDto> narrators, @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic)  int unknown, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic)  int? totalBooks)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNarratorsResponseDto() when $default != null:
return $default(_that.narrators,_that.unknown,_that.totalBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloNarratorsResponseDto implements AudioSiloNarratorsResponseDto {
  const _AudioSiloNarratorsResponseDto({@JsonKey(name: 'narrators')  List<AudioSiloPersonDto> narrators = const <AudioSiloPersonDto>[], @JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) this.unknown = 0, @JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) this.totalBooks}): _narrators = narrators;
  factory _AudioSiloNarratorsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNarratorsResponseDtoFromJson(json);

 final  List<AudioSiloPersonDto> _narrators;
@override@JsonKey(name: 'narrators') List<AudioSiloPersonDto> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

@override@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) final  int unknown;
@override@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) final  int? totalBooks;

/// Create a copy of AudioSiloNarratorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloNarratorsResponseDtoCopyWith<_AudioSiloNarratorsResponseDto> get copyWith => __$AudioSiloNarratorsResponseDtoCopyWithImpl<_AudioSiloNarratorsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloNarratorsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloNarratorsResponseDto&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&(identical(other.unknown, unknown) || other.unknown == unknown)&&(identical(other.totalBooks, totalBooks) || other.totalBooks == totalBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_narrators),unknown,totalBooks);
}

@override
String toString() {
    return 'AudioSiloNarratorsResponseDto(narrators: $narrators, unknown: $unknown, totalBooks: $totalBooks)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloNarratorsResponseDtoCopyWith<$Res> implements $AudioSiloNarratorsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloNarratorsResponseDtoCopyWith(_AudioSiloNarratorsResponseDto value, $Res Function(_AudioSiloNarratorsResponseDto) _then) = __$AudioSiloNarratorsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'narrators') List<AudioSiloPersonDto> narrators,@JsonKey(name: 'unknown', fromJson: jsonIntRequiredFromDynamic) int unknown,@JsonKey(name: 'total_books', fromJson: jsonIntFromDynamic) int? totalBooks
});




}
/// @nodoc
class __$AudioSiloNarratorsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloNarratorsResponseDtoCopyWith<$Res> {
  __$AudioSiloNarratorsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloNarratorsResponseDto _self;
  final $Res Function(_AudioSiloNarratorsResponseDto) _then;

/// Create a copy of AudioSiloNarratorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? narrators = null,Object? unknown = null,Object? totalBooks = freezed,}) {
  return _then(_AudioSiloNarratorsResponseDto(
narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<AudioSiloPersonDto>,unknown: null == unknown ? _self.unknown : unknown // ignore: cast_nullable_to_non_nullable
as int,totalBooks: freezed == totalBooks ? _self.totalBooks : totalBooks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSeriesEntryDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? get author;@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) int get books;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;@JsonKey(name: 'positions') List<double> get positions;@JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic) int get extraBooks;
/// Create a copy of AudioSiloSeriesEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSeriesEntryDtoCopyWith<AudioSiloSeriesEntryDto> get copyWith => _$AudioSiloSeriesEntryDtoCopyWithImpl<AudioSiloSeriesEntryDto>(this as AudioSiloSeriesEntryDto, _$identity);

  /// Serializes this AudioSiloSeriesEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSeriesEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSeriesEntryDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.books, _this.books) || other.books == _this.books)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&const DeepCollectionEquality().equals(other.positions, _this.positions)&&(identical(other.extraBooks, _this.extraBooks) || other.extraBooks == _this.extraBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSeriesEntryDto;
  return Object.hash(runtimeType,_this.name,_this.author,_this.books,_this.duration,const DeepCollectionEquality().hash(_this.positions),_this.extraBooks);
}

@override
String toString() {
  final _this = this as AudioSiloSeriesEntryDto;
  return 'AudioSiloSeriesEntryDto(name: ${_this.name}, author: ${_this.author}, books: ${_this.books}, duration: ${_this.duration}, positions: ${_this.positions}, extraBooks: ${_this.extraBooks})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSeriesEntryDtoCopyWith<$Res>  {
  factory $AudioSiloSeriesEntryDtoCopyWith(AudioSiloSeriesEntryDto value, $Res Function(AudioSiloSeriesEntryDto) _then) = _$AudioSiloSeriesEntryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) int books,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'positions') List<double> positions,@JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic) int extraBooks
});




}
/// @nodoc
class _$AudioSiloSeriesEntryDtoCopyWithImpl<$Res>
    implements $AudioSiloSeriesEntryDtoCopyWith<$Res> {
  _$AudioSiloSeriesEntryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSeriesEntryDto _self;
  final $Res Function(AudioSiloSeriesEntryDto) _then;

/// Create a copy of AudioSiloSeriesEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? author = freezed,Object? books = null,Object? duration = null,Object? positions = null,Object? extraBooks = null,}) {
  return _then(AudioSiloSeriesEntryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,positions: null == positions ? _self.positions : positions // ignore: cast_nullable_to_non_nullable
as List<double>,extraBooks: null == extraBooks ? _self.extraBooks : extraBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSeriesEntryDto].
extension AudioSiloSeriesEntryDtoPatterns on AudioSiloSeriesEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSeriesEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSeriesEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSeriesEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSeriesEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic)  int books, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'positions')  List<double> positions, @JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic)  int extraBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSeriesEntryDto() when $default != null:
return $default(_that.name,_that.author,_that.books,_that.duration,_that.positions,_that.extraBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic)  int books, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'positions')  List<double> positions, @JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic)  int extraBooks)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesEntryDto():
return $default(_that.name,_that.author,_that.books,_that.duration,_that.positions,_that.extraBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic)  int books, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'positions')  List<double> positions, @JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic)  int extraBooks)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesEntryDto() when $default != null:
return $default(_that.name,_that.author,_that.books,_that.duration,_that.positions,_that.extraBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSeriesEntryDto implements AudioSiloSeriesEntryDto {
  const _AudioSiloSeriesEntryDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) this.author, @JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) this.books = 0, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0, @JsonKey(name: 'positions')  List<double> positions = const <double>[], @JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic) this.extraBooks = 0}): _positions = positions;
  factory _AudioSiloSeriesEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesEntryDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) final  String? author;
@override@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) final  int books;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;
 final  List<double> _positions;
@override@JsonKey(name: 'positions') List<double> get positions {
  if (_positions is EqualUnmodifiableListView) return _positions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_positions);
}

@override@JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic) final  int extraBooks;

/// Create a copy of AudioSiloSeriesEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSeriesEntryDtoCopyWith<_AudioSiloSeriesEntryDto> get copyWith => __$AudioSiloSeriesEntryDtoCopyWithImpl<_AudioSiloSeriesEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSeriesEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSeriesEntryDto&&(identical(other.name, name) || other.name == name)&&(identical(other.author, author) || other.author == author)&&(identical(other.books, books) || other.books == books)&&(identical(other.duration, duration) || other.duration == duration)&&const DeepCollectionEquality().equals(other.positions, _positions)&&(identical(other.extraBooks, extraBooks) || other.extraBooks == extraBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,author,books,duration,const DeepCollectionEquality().hash(_positions),extraBooks);
}

@override
String toString() {
    return 'AudioSiloSeriesEntryDto(name: $name, author: $author, books: $books, duration: $duration, positions: $positions, extraBooks: $extraBooks)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSeriesEntryDtoCopyWith<$Res> implements $AudioSiloSeriesEntryDtoCopyWith<$Res> {
  factory _$AudioSiloSeriesEntryDtoCopyWith(_AudioSiloSeriesEntryDto value, $Res Function(_AudioSiloSeriesEntryDto) _then) = __$AudioSiloSeriesEntryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'books', fromJson: jsonIntRequiredFromDynamic) int books,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'positions') List<double> positions,@JsonKey(name: 'extra_books', fromJson: jsonIntRequiredFromDynamic) int extraBooks
});




}
/// @nodoc
class __$AudioSiloSeriesEntryDtoCopyWithImpl<$Res>
    implements _$AudioSiloSeriesEntryDtoCopyWith<$Res> {
  __$AudioSiloSeriesEntryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSeriesEntryDto _self;
  final $Res Function(_AudioSiloSeriesEntryDto) _then;

/// Create a copy of AudioSiloSeriesEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? author = freezed,Object? books = null,Object? duration = null,Object? positions = null,Object? extraBooks = null,}) {
  return _then(_AudioSiloSeriesEntryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,positions: null == positions ? _self._positions : positions // ignore: cast_nullable_to_non_nullable
as List<double>,extraBooks: null == extraBooks ? _self.extraBooks : extraBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSeriesResponseDto {

@JsonKey(name: 'series') List<AudioSiloSeriesEntryDto> get series;
/// Create a copy of AudioSiloSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSeriesResponseDtoCopyWith<AudioSiloSeriesResponseDto> get copyWith => _$AudioSiloSeriesResponseDtoCopyWithImpl<AudioSiloSeriesResponseDto>(this as AudioSiloSeriesResponseDto, _$identity);

  /// Serializes this AudioSiloSeriesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSeriesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSeriesResponseDto&&const DeepCollectionEquality().equals(other.series, _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSeriesResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as AudioSiloSeriesResponseDto;
  return 'AudioSiloSeriesResponseDto(series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSeriesResponseDtoCopyWith<$Res>  {
  factory $AudioSiloSeriesResponseDtoCopyWith(AudioSiloSeriesResponseDto value, $Res Function(AudioSiloSeriesResponseDto) _then) = _$AudioSiloSeriesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'series') List<AudioSiloSeriesEntryDto> series
});




}
/// @nodoc
class _$AudioSiloSeriesResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloSeriesResponseDtoCopyWith<$Res> {
  _$AudioSiloSeriesResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSeriesResponseDto _self;
  final $Res Function(AudioSiloSeriesResponseDto) _then;

/// Create a copy of AudioSiloSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = null,}) {
  return _then(AudioSiloSeriesResponseDto(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesEntryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSeriesResponseDto].
extension AudioSiloSeriesResponseDtoPatterns on AudioSiloSeriesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSeriesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSeriesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSeriesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSeriesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'series')  List<AudioSiloSeriesEntryDto> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSeriesResponseDto() when $default != null:
return $default(_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'series')  List<AudioSiloSeriesEntryDto> series)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesResponseDto():
return $default(_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'series')  List<AudioSiloSeriesEntryDto> series)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesResponseDto() when $default != null:
return $default(_that.series);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSeriesResponseDto implements AudioSiloSeriesResponseDto {
  const _AudioSiloSeriesResponseDto({@JsonKey(name: 'series')  List<AudioSiloSeriesEntryDto> series = const <AudioSiloSeriesEntryDto>[]}): _series = series;
  factory _AudioSiloSeriesResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesResponseDtoFromJson(json);

 final  List<AudioSiloSeriesEntryDto> _series;
@override@JsonKey(name: 'series') List<AudioSiloSeriesEntryDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of AudioSiloSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSeriesResponseDtoCopyWith<_AudioSiloSeriesResponseDto> get copyWith => __$AudioSiloSeriesResponseDtoCopyWithImpl<_AudioSiloSeriesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSeriesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSeriesResponseDto&&const DeepCollectionEquality().equals(other.series, _series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'AudioSiloSeriesResponseDto(series: $series)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSeriesResponseDtoCopyWith<$Res> implements $AudioSiloSeriesResponseDtoCopyWith<$Res> {
  factory _$AudioSiloSeriesResponseDtoCopyWith(_AudioSiloSeriesResponseDto value, $Res Function(_AudioSiloSeriesResponseDto) _then) = __$AudioSiloSeriesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'series') List<AudioSiloSeriesEntryDto> series
});




}
/// @nodoc
class __$AudioSiloSeriesResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloSeriesResponseDtoCopyWith<$Res> {
  __$AudioSiloSeriesResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSeriesResponseDto _self;
  final $Res Function(_AudioSiloSeriesResponseDto) _then;

/// Create a copy of AudioSiloSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = null,}) {
  return _then(_AudioSiloSeriesResponseDto(
series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesEntryDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSeriesBooksPageDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'books') List<AudioSiloBookDto> get books;
/// Create a copy of AudioSiloSeriesBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSeriesBooksPageDtoCopyWith<AudioSiloSeriesBooksPageDto> get copyWith => _$AudioSiloSeriesBooksPageDtoCopyWithImpl<AudioSiloSeriesBooksPageDto>(this as AudioSiloSeriesBooksPageDto, _$identity);

  /// Serializes this AudioSiloSeriesBooksPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSeriesBooksPageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSeriesBooksPageDto&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSeriesBooksPageDto;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as AudioSiloSeriesBooksPageDto;
  return 'AudioSiloSeriesBooksPageDto(name: ${_this.name}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSeriesBooksPageDtoCopyWith<$Res>  {
  factory $AudioSiloSeriesBooksPageDtoCopyWith(AudioSiloSeriesBooksPageDto value, $Res Function(AudioSiloSeriesBooksPageDto) _then) = _$AudioSiloSeriesBooksPageDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'books') List<AudioSiloBookDto> books
});




}
/// @nodoc
class _$AudioSiloSeriesBooksPageDtoCopyWithImpl<$Res>
    implements $AudioSiloSeriesBooksPageDtoCopyWith<$Res> {
  _$AudioSiloSeriesBooksPageDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSeriesBooksPageDto _self;
  final $Res Function(AudioSiloSeriesBooksPageDto) _then;

/// Create a copy of AudioSiloSeriesBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? books = null,}) {
  return _then(AudioSiloSeriesBooksPageDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSeriesBooksPageDto].
extension AudioSiloSeriesBooksPageDtoPatterns on AudioSiloSeriesBooksPageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSeriesBooksPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksPageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSeriesBooksPageDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksPageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSeriesBooksPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksPageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books')  List<AudioSiloBookDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksPageDto() when $default != null:
return $default(_that.name,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books')  List<AudioSiloBookDto> books)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksPageDto():
return $default(_that.name,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'books')  List<AudioSiloBookDto> books)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksPageDto() when $default != null:
return $default(_that.name,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSeriesBooksPageDto implements AudioSiloSeriesBooksPageDto {
  const _AudioSiloSeriesBooksPageDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'books')  List<AudioSiloBookDto> books = const <AudioSiloBookDto>[]}): _books = books;
  factory _AudioSiloSeriesBooksPageDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesBooksPageDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
 final  List<AudioSiloBookDto> _books;
@override@JsonKey(name: 'books') List<AudioSiloBookDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of AudioSiloSeriesBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSeriesBooksPageDtoCopyWith<_AudioSiloSeriesBooksPageDto> get copyWith => __$AudioSiloSeriesBooksPageDtoCopyWithImpl<_AudioSiloSeriesBooksPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSeriesBooksPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSeriesBooksPageDto&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'AudioSiloSeriesBooksPageDto(name: $name, books: $books)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSeriesBooksPageDtoCopyWith<$Res> implements $AudioSiloSeriesBooksPageDtoCopyWith<$Res> {
  factory _$AudioSiloSeriesBooksPageDtoCopyWith(_AudioSiloSeriesBooksPageDto value, $Res Function(_AudioSiloSeriesBooksPageDto) _then) = __$AudioSiloSeriesBooksPageDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'books') List<AudioSiloBookDto> books
});




}
/// @nodoc
class __$AudioSiloSeriesBooksPageDtoCopyWithImpl<$Res>
    implements _$AudioSiloSeriesBooksPageDtoCopyWith<$Res> {
  __$AudioSiloSeriesBooksPageDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSeriesBooksPageDto _self;
  final $Res Function(_AudioSiloSeriesBooksPageDto) _then;

/// Create a copy of AudioSiloSeriesBooksPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? books = null,}) {
  return _then(_AudioSiloSeriesBooksPageDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSeriesBooksResponseDto {

@JsonKey(name: 'series') List<AudioSiloSeriesBooksPageDto> get series;
/// Create a copy of AudioSiloSeriesBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSeriesBooksResponseDtoCopyWith<AudioSiloSeriesBooksResponseDto> get copyWith => _$AudioSiloSeriesBooksResponseDtoCopyWithImpl<AudioSiloSeriesBooksResponseDto>(this as AudioSiloSeriesBooksResponseDto, _$identity);

  /// Serializes this AudioSiloSeriesBooksResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSeriesBooksResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSeriesBooksResponseDto&&const DeepCollectionEquality().equals(other.series, _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSeriesBooksResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as AudioSiloSeriesBooksResponseDto;
  return 'AudioSiloSeriesBooksResponseDto(series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSeriesBooksResponseDtoCopyWith<$Res>  {
  factory $AudioSiloSeriesBooksResponseDtoCopyWith(AudioSiloSeriesBooksResponseDto value, $Res Function(AudioSiloSeriesBooksResponseDto) _then) = _$AudioSiloSeriesBooksResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'series') List<AudioSiloSeriesBooksPageDto> series
});




}
/// @nodoc
class _$AudioSiloSeriesBooksResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloSeriesBooksResponseDtoCopyWith<$Res> {
  _$AudioSiloSeriesBooksResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSeriesBooksResponseDto _self;
  final $Res Function(AudioSiloSeriesBooksResponseDto) _then;

/// Create a copy of AudioSiloSeriesBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = null,}) {
  return _then(AudioSiloSeriesBooksResponseDto(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesBooksPageDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSeriesBooksResponseDto].
extension AudioSiloSeriesBooksResponseDtoPatterns on AudioSiloSeriesBooksResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSeriesBooksResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSeriesBooksResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSeriesBooksResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'series')  List<AudioSiloSeriesBooksPageDto> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksResponseDto() when $default != null:
return $default(_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'series')  List<AudioSiloSeriesBooksPageDto> series)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksResponseDto():
return $default(_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'series')  List<AudioSiloSeriesBooksPageDto> series)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesBooksResponseDto() when $default != null:
return $default(_that.series);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSeriesBooksResponseDto implements AudioSiloSeriesBooksResponseDto {
  const _AudioSiloSeriesBooksResponseDto({@JsonKey(name: 'series')  List<AudioSiloSeriesBooksPageDto> series = const <AudioSiloSeriesBooksPageDto>[]}): _series = series;
  factory _AudioSiloSeriesBooksResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesBooksResponseDtoFromJson(json);

 final  List<AudioSiloSeriesBooksPageDto> _series;
@override@JsonKey(name: 'series') List<AudioSiloSeriesBooksPageDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of AudioSiloSeriesBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSeriesBooksResponseDtoCopyWith<_AudioSiloSeriesBooksResponseDto> get copyWith => __$AudioSiloSeriesBooksResponseDtoCopyWithImpl<_AudioSiloSeriesBooksResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSeriesBooksResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSeriesBooksResponseDto&&const DeepCollectionEquality().equals(other.series, _series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'AudioSiloSeriesBooksResponseDto(series: $series)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSeriesBooksResponseDtoCopyWith<$Res> implements $AudioSiloSeriesBooksResponseDtoCopyWith<$Res> {
  factory _$AudioSiloSeriesBooksResponseDtoCopyWith(_AudioSiloSeriesBooksResponseDto value, $Res Function(_AudioSiloSeriesBooksResponseDto) _then) = __$AudioSiloSeriesBooksResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'series') List<AudioSiloSeriesBooksPageDto> series
});




}
/// @nodoc
class __$AudioSiloSeriesBooksResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloSeriesBooksResponseDtoCopyWith<$Res> {
  __$AudioSiloSeriesBooksResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSeriesBooksResponseDto _self;
  final $Res Function(_AudioSiloSeriesBooksResponseDto) _then;

/// Create a copy of AudioSiloSeriesBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = null,}) {
  return _then(_AudioSiloSeriesBooksResponseDto(
series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesBooksPageDto>,
  ));
}


}

// dart format on
