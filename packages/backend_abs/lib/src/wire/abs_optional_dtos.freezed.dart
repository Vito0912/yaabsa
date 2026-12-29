// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_optional_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsAuthorSummaryDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? get addedAt;@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? get updatedAt;@JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic) String? get imagePath;@JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic) int get numBooks;
/// Create a copy of AbsAuthorSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsAuthorSummaryDtoCopyWith<AbsAuthorSummaryDto> get copyWith => _$AbsAuthorSummaryDtoCopyWithImpl<AbsAuthorSummaryDto>(this as AbsAuthorSummaryDto, _$identity);

  /// Serializes this AbsAuthorSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsAuthorSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsAuthorSummaryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsAuthorSummaryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.addedAt,_this.updatedAt,_this.imagePath,_this.numBooks);
}

@override
String toString() {
  final _this = this as AbsAuthorSummaryDto;
  return 'AbsAuthorSummaryDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, addedAt: ${_this.addedAt}, updatedAt: ${_this.updatedAt}, imagePath: ${_this.imagePath}, numBooks: ${_this.numBooks})';
}


}

/// @nodoc
abstract mixin class $AbsAuthorSummaryDtoCopyWith<$Res>  {
  factory $AbsAuthorSummaryDtoCopyWith(AbsAuthorSummaryDto value, $Res Function(AbsAuthorSummaryDto) _then) = _$AbsAuthorSummaryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,@JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic) String? imagePath,@JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic) int numBooks
});




}
/// @nodoc
class _$AbsAuthorSummaryDtoCopyWithImpl<$Res>
    implements $AbsAuthorSummaryDtoCopyWith<$Res> {
  _$AbsAuthorSummaryDtoCopyWithImpl(this._self, this._then);

  final AbsAuthorSummaryDto _self;
  final $Res Function(AbsAuthorSummaryDto) _then;

/// Create a copy of AbsAuthorSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? description = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? imagePath = freezed,Object? numBooks = null,}) {
  return _then(AbsAuthorSummaryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsAuthorSummaryDto].
extension AbsAuthorSummaryDtoPatterns on AbsAuthorSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsAuthorSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsAuthorSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsAuthorSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsAuthorSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsAuthorSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsAuthorSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic)  String? imagePath, @JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic)  int numBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsAuthorSummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.addedAt,_that.updatedAt,_that.imagePath,_that.numBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic)  String? imagePath, @JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic)  int numBooks)  $default,) {final _that = this;
switch (_that) {
case _AbsAuthorSummaryDto():
return $default(_that.id,_that.name,_that.description,_that.addedAt,_that.updatedAt,_that.imagePath,_that.numBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic)  String? imagePath, @JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic)  int numBooks)?  $default,) {final _that = this;
switch (_that) {
case _AbsAuthorSummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.addedAt,_that.updatedAt,_that.imagePath,_that.numBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsAuthorSummaryDto implements AbsAuthorSummaryDto {
  const _AbsAuthorSummaryDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) this.addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) this.updatedAt, @JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic) this.imagePath, @JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic) this.numBooks = 0});
  factory _AbsAuthorSummaryDto.fromJson(Map<String, dynamic> json) => _$AbsAuthorSummaryDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) final  int? addedAt;
@override@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) final  int? updatedAt;
@override@JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic) final  String? imagePath;
@override@JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic) final  int numBooks;

/// Create a copy of AbsAuthorSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsAuthorSummaryDtoCopyWith<_AbsAuthorSummaryDto> get copyWith => __$AbsAuthorSummaryDtoCopyWithImpl<_AbsAuthorSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsAuthorSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsAuthorSummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,addedAt,updatedAt,imagePath,numBooks);
}

@override
String toString() {
    return 'AbsAuthorSummaryDto(id: $id, name: $name, description: $description, addedAt: $addedAt, updatedAt: $updatedAt, imagePath: $imagePath, numBooks: $numBooks)';
}


}

/// @nodoc
abstract mixin class _$AbsAuthorSummaryDtoCopyWith<$Res> implements $AbsAuthorSummaryDtoCopyWith<$Res> {
  factory _$AbsAuthorSummaryDtoCopyWith(_AbsAuthorSummaryDto value, $Res Function(_AbsAuthorSummaryDto) _then) = __$AbsAuthorSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,@JsonKey(name: 'imagePath', fromJson: jsonStringFromDynamic) String? imagePath,@JsonKey(name: 'numBooks', fromJson: jsonIntRequiredFromDynamic) int numBooks
});




}
/// @nodoc
class __$AbsAuthorSummaryDtoCopyWithImpl<$Res>
    implements _$AbsAuthorSummaryDtoCopyWith<$Res> {
  __$AbsAuthorSummaryDtoCopyWithImpl(this._self, this._then);

  final _AbsAuthorSummaryDto _self;
  final $Res Function(_AbsAuthorSummaryDto) _then;

/// Create a copy of AbsAuthorSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? description = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? imagePath = freezed,Object? numBooks = null,}) {
  return _then(_AbsAuthorSummaryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,numBooks: null == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AbsAuthorsResponseDto {

 List<AbsAuthorSummaryDto> get results;@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? get total;@JsonKey(name: 'authors') List<AbsAuthorSummaryDto> get authors;
/// Create a copy of AbsAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsAuthorsResponseDtoCopyWith<AbsAuthorsResponseDto> get copyWith => _$AbsAuthorsResponseDtoCopyWithImpl<AbsAuthorsResponseDto>(this as AbsAuthorsResponseDto, _$identity);

  /// Serializes this AbsAuthorsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsAuthorsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsAuthorsResponseDto&&const DeepCollectionEquality().equals(other.results, _this.results)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.authors, _this.authors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsAuthorsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results),_this.total,const DeepCollectionEquality().hash(_this.authors));
}

@override
String toString() {
  final _this = this as AbsAuthorsResponseDto;
  return 'AbsAuthorsResponseDto(results: ${_this.results}, total: ${_this.total}, authors: ${_this.authors})';
}


}

/// @nodoc
abstract mixin class $AbsAuthorsResponseDtoCopyWith<$Res>  {
  factory $AbsAuthorsResponseDtoCopyWith(AbsAuthorsResponseDto value, $Res Function(AbsAuthorsResponseDto) _then) = _$AbsAuthorsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<AbsAuthorSummaryDto> results,@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'authors') List<AbsAuthorSummaryDto> authors
});




}
/// @nodoc
class _$AbsAuthorsResponseDtoCopyWithImpl<$Res>
    implements $AbsAuthorsResponseDtoCopyWith<$Res> {
  _$AbsAuthorsResponseDtoCopyWithImpl(this._self, this._then);

  final AbsAuthorsResponseDto _self;
  final $Res Function(AbsAuthorsResponseDto) _then;

/// Create a copy of AbsAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,Object? total = freezed,Object? authors = null,}) {
  return _then(AbsAuthorsResponseDto(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsAuthorsResponseDto].
extension AbsAuthorsResponseDtoPatterns on AbsAuthorsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsAuthorsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsAuthorsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsAuthorsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsAuthorsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsAuthorsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsAuthorsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AbsAuthorSummaryDto> results, @JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'authors')  List<AbsAuthorSummaryDto> authors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsAuthorsResponseDto() when $default != null:
return $default(_that.results,_that.total,_that.authors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AbsAuthorSummaryDto> results, @JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'authors')  List<AbsAuthorSummaryDto> authors)  $default,) {final _that = this;
switch (_that) {
case _AbsAuthorsResponseDto():
return $default(_that.results,_that.total,_that.authors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AbsAuthorSummaryDto> results, @JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'authors')  List<AbsAuthorSummaryDto> authors)?  $default,) {final _that = this;
switch (_that) {
case _AbsAuthorsResponseDto() when $default != null:
return $default(_that.results,_that.total,_that.authors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsAuthorsResponseDto implements AbsAuthorsResponseDto {
  const _AbsAuthorsResponseDto({ List<AbsAuthorSummaryDto> results = const <AbsAuthorSummaryDto>[], @JsonKey(name: 'total', fromJson: jsonIntFromDynamic) this.total, @JsonKey(name: 'authors')  List<AbsAuthorSummaryDto> authors = const <AbsAuthorSummaryDto>[]}): _results = results,_authors = authors;
  factory _AbsAuthorsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsAuthorsResponseDtoFromJson(json);

 final  List<AbsAuthorSummaryDto> _results;
@override@JsonKey() List<AbsAuthorSummaryDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) final  int? total;
 final  List<AbsAuthorSummaryDto> _authors;
@override@JsonKey(name: 'authors') List<AbsAuthorSummaryDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}


/// Create a copy of AbsAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsAuthorsResponseDtoCopyWith<_AbsAuthorsResponseDto> get copyWith => __$AbsAuthorsResponseDtoCopyWithImpl<_AbsAuthorsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsAuthorsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsAuthorsResponseDto&&const DeepCollectionEquality().equals(other.results, _results)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.authors, _authors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results),total,const DeepCollectionEquality().hash(_authors));
}

@override
String toString() {
    return 'AbsAuthorsResponseDto(results: $results, total: $total, authors: $authors)';
}


}

/// @nodoc
abstract mixin class _$AbsAuthorsResponseDtoCopyWith<$Res> implements $AbsAuthorsResponseDtoCopyWith<$Res> {
  factory _$AbsAuthorsResponseDtoCopyWith(_AbsAuthorsResponseDto value, $Res Function(_AbsAuthorsResponseDto) _then) = __$AbsAuthorsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AbsAuthorSummaryDto> results,@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'authors') List<AbsAuthorSummaryDto> authors
});




}
/// @nodoc
class __$AbsAuthorsResponseDtoCopyWithImpl<$Res>
    implements _$AbsAuthorsResponseDtoCopyWith<$Res> {
  __$AbsAuthorsResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsAuthorsResponseDto _self;
  final $Res Function(_AbsAuthorsResponseDto) _then;

/// Create a copy of AbsAuthorsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,Object? total = freezed,Object? authors = null,}) {
  return _then(_AbsAuthorsResponseDto(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,
  ));
}


}


/// @nodoc
mixin _$AbsSeriesSummaryDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? get addedAt;@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? get updatedAt;@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? get numBooks;@JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic) double? get totalDuration;@JsonKey(name: 'books') List<AbsLibraryItemDto> get books;
/// Create a copy of AbsSeriesSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSeriesSummaryDtoCopyWith<AbsSeriesSummaryDto> get copyWith => _$AbsSeriesSummaryDtoCopyWithImpl<AbsSeriesSummaryDto>(this as AbsSeriesSummaryDto, _$identity);

  /// Serializes this AbsSeriesSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSeriesSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSeriesSummaryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks)&&(identical(other.totalDuration, _this.totalDuration) || other.totalDuration == _this.totalDuration)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSeriesSummaryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.addedAt,_this.updatedAt,_this.numBooks,_this.totalDuration,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as AbsSeriesSummaryDto;
  return 'AbsSeriesSummaryDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, addedAt: ${_this.addedAt}, updatedAt: ${_this.updatedAt}, numBooks: ${_this.numBooks}, totalDuration: ${_this.totalDuration}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $AbsSeriesSummaryDtoCopyWith<$Res>  {
  factory $AbsSeriesSummaryDtoCopyWith(AbsSeriesSummaryDto value, $Res Function(AbsSeriesSummaryDto) _then) = _$AbsSeriesSummaryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,@JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic) double? totalDuration,@JsonKey(name: 'books') List<AbsLibraryItemDto> books
});




}
/// @nodoc
class _$AbsSeriesSummaryDtoCopyWithImpl<$Res>
    implements $AbsSeriesSummaryDtoCopyWith<$Res> {
  _$AbsSeriesSummaryDtoCopyWithImpl(this._self, this._then);

  final AbsSeriesSummaryDto _self;
  final $Res Function(AbsSeriesSummaryDto) _then;

/// Create a copy of AbsSeriesSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? description = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? numBooks = freezed,Object? totalDuration = freezed,Object? books = null,}) {
  return _then(AbsSeriesSummaryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,numBooks: freezed == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int?,totalDuration: freezed == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as double?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsSeriesSummaryDto].
extension AbsSeriesSummaryDtoPatterns on AbsSeriesSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSeriesSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSeriesSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSeriesSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSeriesSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSeriesSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSeriesSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks, @JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic)  double? totalDuration, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSeriesSummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.addedAt,_that.updatedAt,_that.numBooks,_that.totalDuration,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks, @JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic)  double? totalDuration, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books)  $default,) {final _that = this;
switch (_that) {
case _AbsSeriesSummaryDto():
return $default(_that.id,_that.name,_that.description,_that.addedAt,_that.updatedAt,_that.numBooks,_that.totalDuration,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks, @JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic)  double? totalDuration, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books)?  $default,) {final _that = this;
switch (_that) {
case _AbsSeriesSummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.addedAt,_that.updatedAt,_that.numBooks,_that.totalDuration,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSeriesSummaryDto implements AbsSeriesSummaryDto {
  const _AbsSeriesSummaryDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) this.addedAt, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) this.updatedAt, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) this.numBooks, @JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic) this.totalDuration, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books = const <AbsLibraryItemDto>[]}): _books = books;
  factory _AbsSeriesSummaryDto.fromJson(Map<String, dynamic> json) => _$AbsSeriesSummaryDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) final  int? addedAt;
@override@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) final  int? updatedAt;
@override@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) final  int? numBooks;
@override@JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic) final  double? totalDuration;
 final  List<AbsLibraryItemDto> _books;
@override@JsonKey(name: 'books') List<AbsLibraryItemDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of AbsSeriesSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSeriesSummaryDtoCopyWith<_AbsSeriesSummaryDto> get copyWith => __$AbsSeriesSummaryDtoCopyWithImpl<_AbsSeriesSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSeriesSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSeriesSummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,addedAt,updatedAt,numBooks,totalDuration,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'AbsSeriesSummaryDto(id: $id, name: $name, description: $description, addedAt: $addedAt, updatedAt: $updatedAt, numBooks: $numBooks, totalDuration: $totalDuration, books: $books)';
}


}

/// @nodoc
abstract mixin class _$AbsSeriesSummaryDtoCopyWith<$Res> implements $AbsSeriesSummaryDtoCopyWith<$Res> {
  factory _$AbsSeriesSummaryDtoCopyWith(_AbsSeriesSummaryDto value, $Res Function(_AbsSeriesSummaryDto) _then) = __$AbsSeriesSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,@JsonKey(name: 'totalDuration', fromJson: jsonDoubleFromDynamic) double? totalDuration,@JsonKey(name: 'books') List<AbsLibraryItemDto> books
});




}
/// @nodoc
class __$AbsSeriesSummaryDtoCopyWithImpl<$Res>
    implements _$AbsSeriesSummaryDtoCopyWith<$Res> {
  __$AbsSeriesSummaryDtoCopyWithImpl(this._self, this._then);

  final _AbsSeriesSummaryDto _self;
  final $Res Function(_AbsSeriesSummaryDto) _then;

/// Create a copy of AbsSeriesSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? description = freezed,Object? addedAt = freezed,Object? updatedAt = freezed,Object? numBooks = freezed,Object? totalDuration = freezed,Object? books = null,}) {
  return _then(_AbsSeriesSummaryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,numBooks: freezed == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int?,totalDuration: freezed == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as double?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,
  ));
}


}


/// @nodoc
mixin _$AbsSeriesResponseDto {

@JsonKey(name: 'results') List<AbsSeriesSummaryDto> get results;@JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic) int get total;@JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic) int get page;@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? get limit;
/// Create a copy of AbsSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSeriesResponseDtoCopyWith<AbsSeriesResponseDto> get copyWith => _$AbsSeriesResponseDtoCopyWithImpl<AbsSeriesResponseDto>(this as AbsSeriesResponseDto, _$identity);

  /// Serializes this AbsSeriesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSeriesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSeriesResponseDto&&const DeepCollectionEquality().equals(other.results, _this.results)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSeriesResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results),_this.total,_this.page,_this.limit);
}

@override
String toString() {
  final _this = this as AbsSeriesResponseDto;
  return 'AbsSeriesResponseDto(results: ${_this.results}, total: ${_this.total}, page: ${_this.page}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $AbsSeriesResponseDtoCopyWith<$Res>  {
  factory $AbsSeriesResponseDtoCopyWith(AbsSeriesResponseDto value, $Res Function(AbsSeriesResponseDto) _then) = _$AbsSeriesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'results') List<AbsSeriesSummaryDto> results,@JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic) int total,@JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic) int page,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit
});




}
/// @nodoc
class _$AbsSeriesResponseDtoCopyWithImpl<$Res>
    implements $AbsSeriesResponseDtoCopyWith<$Res> {
  _$AbsSeriesResponseDtoCopyWithImpl(this._self, this._then);

  final AbsSeriesResponseDto _self;
  final $Res Function(AbsSeriesResponseDto) _then;

/// Create a copy of AbsSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,Object? total = null,Object? page = null,Object? limit = freezed,}) {
  return _then(AbsSeriesResponseDto(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AbsSeriesSummaryDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsSeriesResponseDto].
extension AbsSeriesResponseDtoPatterns on AbsSeriesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSeriesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSeriesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSeriesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSeriesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSeriesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSeriesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'results')  List<AbsSeriesSummaryDto> results, @JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic)  int total, @JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic)  int page, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSeriesResponseDto() when $default != null:
return $default(_that.results,_that.total,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'results')  List<AbsSeriesSummaryDto> results, @JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic)  int total, @JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic)  int page, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit)  $default,) {final _that = this;
switch (_that) {
case _AbsSeriesResponseDto():
return $default(_that.results,_that.total,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'results')  List<AbsSeriesSummaryDto> results, @JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic)  int total, @JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic)  int page, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit)?  $default,) {final _that = this;
switch (_that) {
case _AbsSeriesResponseDto() when $default != null:
return $default(_that.results,_that.total,_that.page,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSeriesResponseDto implements AbsSeriesResponseDto {
  const _AbsSeriesResponseDto({@JsonKey(name: 'results')  List<AbsSeriesSummaryDto> results = const <AbsSeriesSummaryDto>[], @JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic) this.total = 0, @JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic) this.page = 0, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) this.limit}): _results = results;
  factory _AbsSeriesResponseDto.fromJson(Map<String, dynamic> json) => _$AbsSeriesResponseDtoFromJson(json);

 final  List<AbsSeriesSummaryDto> _results;
@override@JsonKey(name: 'results') List<AbsSeriesSummaryDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override@JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic) final  int total;
@override@JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic) final  int page;
@override@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) final  int? limit;

/// Create a copy of AbsSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSeriesResponseDtoCopyWith<_AbsSeriesResponseDto> get copyWith => __$AbsSeriesResponseDtoCopyWithImpl<_AbsSeriesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSeriesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSeriesResponseDto&&const DeepCollectionEquality().equals(other.results, _results)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results),total,page,limit);
}

@override
String toString() {
    return 'AbsSeriesResponseDto(results: $results, total: $total, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$AbsSeriesResponseDtoCopyWith<$Res> implements $AbsSeriesResponseDtoCopyWith<$Res> {
  factory _$AbsSeriesResponseDtoCopyWith(_AbsSeriesResponseDto value, $Res Function(_AbsSeriesResponseDto) _then) = __$AbsSeriesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'results') List<AbsSeriesSummaryDto> results,@JsonKey(name: 'total', fromJson: jsonIntRequiredFromDynamic) int total,@JsonKey(name: 'page', fromJson: jsonIntRequiredFromDynamic) int page,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit
});




}
/// @nodoc
class __$AbsSeriesResponseDtoCopyWithImpl<$Res>
    implements _$AbsSeriesResponseDtoCopyWith<$Res> {
  __$AbsSeriesResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsSeriesResponseDto _self;
  final $Res Function(_AbsSeriesResponseDto) _then;

/// Create a copy of AbsSeriesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,Object? total = null,Object? page = null,Object? limit = freezed,}) {
  return _then(_AbsSeriesResponseDto(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AbsSeriesSummaryDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsRecentEpisodeDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? get libraryItemId;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? get subtitle;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? get publishedAt;@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? get season;@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? get episode;
/// Create a copy of AbsRecentEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsRecentEpisodeDtoCopyWith<AbsRecentEpisodeDto> get copyWith => _$AbsRecentEpisodeDtoCopyWithImpl<AbsRecentEpisodeDto>(this as AbsRecentEpisodeDto, _$identity);

  /// Serializes this AbsRecentEpisodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsRecentEpisodeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsRecentEpisodeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episode, _this.episode) || other.episode == _this.episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsRecentEpisodeDto;
  return Object.hash(runtimeType,_this.id,_this.libraryItemId,_this.title,_this.subtitle,_this.description,_this.duration,_this.publishedAt,_this.season,_this.episode);
}

@override
String toString() {
  final _this = this as AbsRecentEpisodeDto;
  return 'AbsRecentEpisodeDto(id: ${_this.id}, libraryItemId: ${_this.libraryItemId}, title: ${_this.title}, subtitle: ${_this.subtitle}, description: ${_this.description}, duration: ${_this.duration}, publishedAt: ${_this.publishedAt}, season: ${_this.season}, episode: ${_this.episode})';
}


}

/// @nodoc
abstract mixin class $AbsRecentEpisodeDtoCopyWith<$Res>  {
  factory $AbsRecentEpisodeDtoCopyWith(AbsRecentEpisodeDto value, $Res Function(AbsRecentEpisodeDto) _then) = _$AbsRecentEpisodeDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? publishedAt,@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? season,@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? episode
});




}
/// @nodoc
class _$AbsRecentEpisodeDtoCopyWithImpl<$Res>
    implements $AbsRecentEpisodeDtoCopyWith<$Res> {
  _$AbsRecentEpisodeDtoCopyWithImpl(this._self, this._then);

  final AbsRecentEpisodeDto _self;
  final $Res Function(AbsRecentEpisodeDto) _then;

/// Create a copy of AbsRecentEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryItemId = freezed,Object? title = freezed,Object? subtitle = freezed,Object? description = freezed,Object? duration = freezed,Object? publishedAt = freezed,Object? season = freezed,Object? episode = freezed,}) {
  return _then(AbsRecentEpisodeDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as int?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsRecentEpisodeDto].
extension AbsRecentEpisodeDtoPatterns on AbsRecentEpisodeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsRecentEpisodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsRecentEpisodeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsRecentEpisodeDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsRecentEpisodeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsRecentEpisodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsRecentEpisodeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic)  int? publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic)  String? season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic)  String? episode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsRecentEpisodeDto() when $default != null:
return $default(_that.id,_that.libraryItemId,_that.title,_that.subtitle,_that.description,_that.duration,_that.publishedAt,_that.season,_that.episode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic)  int? publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic)  String? season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic)  String? episode)  $default,) {final _that = this;
switch (_that) {
case _AbsRecentEpisodeDto():
return $default(_that.id,_that.libraryItemId,_that.title,_that.subtitle,_that.description,_that.duration,_that.publishedAt,_that.season,_that.episode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic)  int? publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic)  String? season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic)  String? episode)?  $default,) {final _that = this;
switch (_that) {
case _AbsRecentEpisodeDto() when $default != null:
return $default(_that.id,_that.libraryItemId,_that.title,_that.subtitle,_that.description,_that.duration,_that.publishedAt,_that.season,_that.episode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsRecentEpisodeDto implements AbsRecentEpisodeDto {
  const _AbsRecentEpisodeDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) this.libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) this.subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) this.publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic) this.season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) this.episode});
  factory _AbsRecentEpisodeDto.fromJson(Map<String, dynamic> json) => _$AbsRecentEpisodeDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) final  String? libraryItemId;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) final  String? subtitle;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) final  int? publishedAt;
@override@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) final  String? season;
@override@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) final  String? episode;

/// Create a copy of AbsRecentEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsRecentEpisodeDtoCopyWith<_AbsRecentEpisodeDto> get copyWith => __$AbsRecentEpisodeDtoCopyWithImpl<_AbsRecentEpisodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsRecentEpisodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsRecentEpisodeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.season, season) || other.season == season)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryItemId,title,subtitle,description,duration,publishedAt,season,episode);
}

@override
String toString() {
    return 'AbsRecentEpisodeDto(id: $id, libraryItemId: $libraryItemId, title: $title, subtitle: $subtitle, description: $description, duration: $duration, publishedAt: $publishedAt, season: $season, episode: $episode)';
}


}

/// @nodoc
abstract mixin class _$AbsRecentEpisodeDtoCopyWith<$Res> implements $AbsRecentEpisodeDtoCopyWith<$Res> {
  factory _$AbsRecentEpisodeDtoCopyWith(_AbsRecentEpisodeDto value, $Res Function(_AbsRecentEpisodeDto) _then) = __$AbsRecentEpisodeDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? publishedAt,@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? season,@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? episode
});




}
/// @nodoc
class __$AbsRecentEpisodeDtoCopyWithImpl<$Res>
    implements _$AbsRecentEpisodeDtoCopyWith<$Res> {
  __$AbsRecentEpisodeDtoCopyWithImpl(this._self, this._then);

  final _AbsRecentEpisodeDto _self;
  final $Res Function(_AbsRecentEpisodeDto) _then;

/// Create a copy of AbsRecentEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryItemId = freezed,Object? title = freezed,Object? subtitle = freezed,Object? description = freezed,Object? duration = freezed,Object? publishedAt = freezed,Object? season = freezed,Object? episode = freezed,}) {
  return _then(_AbsRecentEpisodeDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as int?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AbsRecentEpisodesResponseDto {

@JsonKey(name: 'episodes') List<AbsRecentEpisodeDto> get episodes;
/// Create a copy of AbsRecentEpisodesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsRecentEpisodesResponseDtoCopyWith<AbsRecentEpisodesResponseDto> get copyWith => _$AbsRecentEpisodesResponseDtoCopyWithImpl<AbsRecentEpisodesResponseDto>(this as AbsRecentEpisodesResponseDto, _$identity);

  /// Serializes this AbsRecentEpisodesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsRecentEpisodesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsRecentEpisodesResponseDto&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsRecentEpisodesResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as AbsRecentEpisodesResponseDto;
  return 'AbsRecentEpisodesResponseDto(episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $AbsRecentEpisodesResponseDtoCopyWith<$Res>  {
  factory $AbsRecentEpisodesResponseDtoCopyWith(AbsRecentEpisodesResponseDto value, $Res Function(AbsRecentEpisodesResponseDto) _then) = _$AbsRecentEpisodesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'episodes') List<AbsRecentEpisodeDto> episodes
});




}
/// @nodoc
class _$AbsRecentEpisodesResponseDtoCopyWithImpl<$Res>
    implements $AbsRecentEpisodesResponseDtoCopyWith<$Res> {
  _$AbsRecentEpisodesResponseDtoCopyWithImpl(this._self, this._then);

  final AbsRecentEpisodesResponseDto _self;
  final $Res Function(AbsRecentEpisodesResponseDto) _then;

/// Create a copy of AbsRecentEpisodesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodes = null,}) {
  return _then(AbsRecentEpisodesResponseDto(
episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<AbsRecentEpisodeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsRecentEpisodesResponseDto].
extension AbsRecentEpisodesResponseDtoPatterns on AbsRecentEpisodesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsRecentEpisodesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsRecentEpisodesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsRecentEpisodesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsRecentEpisodesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsRecentEpisodesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsRecentEpisodesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'episodes')  List<AbsRecentEpisodeDto> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsRecentEpisodesResponseDto() when $default != null:
return $default(_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'episodes')  List<AbsRecentEpisodeDto> episodes)  $default,) {final _that = this;
switch (_that) {
case _AbsRecentEpisodesResponseDto():
return $default(_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'episodes')  List<AbsRecentEpisodeDto> episodes)?  $default,) {final _that = this;
switch (_that) {
case _AbsRecentEpisodesResponseDto() when $default != null:
return $default(_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsRecentEpisodesResponseDto implements AbsRecentEpisodesResponseDto {
  const _AbsRecentEpisodesResponseDto({@JsonKey(name: 'episodes')  List<AbsRecentEpisodeDto> episodes = const <AbsRecentEpisodeDto>[]}): _episodes = episodes;
  factory _AbsRecentEpisodesResponseDto.fromJson(Map<String, dynamic> json) => _$AbsRecentEpisodesResponseDtoFromJson(json);

 final  List<AbsRecentEpisodeDto> _episodes;
@override@JsonKey(name: 'episodes') List<AbsRecentEpisodeDto> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of AbsRecentEpisodesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsRecentEpisodesResponseDtoCopyWith<_AbsRecentEpisodesResponseDto> get copyWith => __$AbsRecentEpisodesResponseDtoCopyWithImpl<_AbsRecentEpisodesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsRecentEpisodesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsRecentEpisodesResponseDto&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'AbsRecentEpisodesResponseDto(episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$AbsRecentEpisodesResponseDtoCopyWith<$Res> implements $AbsRecentEpisodesResponseDtoCopyWith<$Res> {
  factory _$AbsRecentEpisodesResponseDtoCopyWith(_AbsRecentEpisodesResponseDto value, $Res Function(_AbsRecentEpisodesResponseDto) _then) = __$AbsRecentEpisodesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'episodes') List<AbsRecentEpisodeDto> episodes
});




}
/// @nodoc
class __$AbsRecentEpisodesResponseDtoCopyWithImpl<$Res>
    implements _$AbsRecentEpisodesResponseDtoCopyWith<$Res> {
  __$AbsRecentEpisodesResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsRecentEpisodesResponseDto _self;
  final $Res Function(_AbsRecentEpisodesResponseDto) _then;

/// Create a copy of AbsRecentEpisodesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodes = null,}) {
  return _then(_AbsRecentEpisodesResponseDto(
episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<AbsRecentEpisodeDto>,
  ));
}


}


/// @nodoc
mixin _$AbsFilesystemDirDto {

@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic) String? get dirname;@JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic) int get level;
/// Create a copy of AbsFilesystemDirDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsFilesystemDirDtoCopyWith<AbsFilesystemDirDto> get copyWith => _$AbsFilesystemDirDtoCopyWithImpl<AbsFilesystemDirDto>(this as AbsFilesystemDirDto, _$identity);

  /// Serializes this AbsFilesystemDirDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsFilesystemDirDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsFilesystemDirDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.dirname, _this.dirname) || other.dirname == _this.dirname)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsFilesystemDirDto;
  return Object.hash(runtimeType,_this.path,_this.dirname,_this.level);
}

@override
String toString() {
  final _this = this as AbsFilesystemDirDto;
  return 'AbsFilesystemDirDto(path: ${_this.path}, dirname: ${_this.dirname}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $AbsFilesystemDirDtoCopyWith<$Res>  {
  factory $AbsFilesystemDirDtoCopyWith(AbsFilesystemDirDto value, $Res Function(AbsFilesystemDirDto) _then) = _$AbsFilesystemDirDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic) String? dirname,@JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic) int level
});




}
/// @nodoc
class _$AbsFilesystemDirDtoCopyWithImpl<$Res>
    implements $AbsFilesystemDirDtoCopyWith<$Res> {
  _$AbsFilesystemDirDtoCopyWithImpl(this._self, this._then);

  final AbsFilesystemDirDto _self;
  final $Res Function(AbsFilesystemDirDto) _then;

/// Create a copy of AbsFilesystemDirDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? dirname = freezed,Object? level = null,}) {
  return _then(AbsFilesystemDirDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,dirname: freezed == dirname ? _self.dirname : dirname // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsFilesystemDirDto].
extension AbsFilesystemDirDtoPatterns on AbsFilesystemDirDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsFilesystemDirDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsFilesystemDirDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsFilesystemDirDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsFilesystemDirDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsFilesystemDirDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsFilesystemDirDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic)  String? dirname, @JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic)  int level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsFilesystemDirDto() when $default != null:
return $default(_that.path,_that.dirname,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic)  String? dirname, @JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic)  int level)  $default,) {final _that = this;
switch (_that) {
case _AbsFilesystemDirDto():
return $default(_that.path,_that.dirname,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic)  String? dirname, @JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic)  int level)?  $default,) {final _that = this;
switch (_that) {
case _AbsFilesystemDirDto() when $default != null:
return $default(_that.path,_that.dirname,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsFilesystemDirDto implements AbsFilesystemDirDto {
  const _AbsFilesystemDirDto({@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic) this.dirname, @JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic) this.level = 0});
  factory _AbsFilesystemDirDto.fromJson(Map<String, dynamic> json) => _$AbsFilesystemDirDtoFromJson(json);

@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
@override@JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic) final  String? dirname;
@override@JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic) final  int level;

/// Create a copy of AbsFilesystemDirDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsFilesystemDirDtoCopyWith<_AbsFilesystemDirDto> get copyWith => __$AbsFilesystemDirDtoCopyWithImpl<_AbsFilesystemDirDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsFilesystemDirDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsFilesystemDirDto&&(identical(other.path, path) || other.path == path)&&(identical(other.dirname, dirname) || other.dirname == dirname)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,dirname,level);
}

@override
String toString() {
    return 'AbsFilesystemDirDto(path: $path, dirname: $dirname, level: $level)';
}


}

/// @nodoc
abstract mixin class _$AbsFilesystemDirDtoCopyWith<$Res> implements $AbsFilesystemDirDtoCopyWith<$Res> {
  factory _$AbsFilesystemDirDtoCopyWith(_AbsFilesystemDirDto value, $Res Function(_AbsFilesystemDirDto) _then) = __$AbsFilesystemDirDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'dirname', fromJson: jsonStringFromDynamic) String? dirname,@JsonKey(name: 'level', fromJson: jsonIntRequiredFromDynamic) int level
});




}
/// @nodoc
class __$AbsFilesystemDirDtoCopyWithImpl<$Res>
    implements _$AbsFilesystemDirDtoCopyWith<$Res> {
  __$AbsFilesystemDirDtoCopyWithImpl(this._self, this._then);

  final _AbsFilesystemDirDto _self;
  final $Res Function(_AbsFilesystemDirDto) _then;

/// Create a copy of AbsFilesystemDirDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? dirname = freezed,Object? level = null,}) {
  return _then(_AbsFilesystemDirDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,dirname: freezed == dirname ? _self.dirname : dirname // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AbsFilesystemResponseDto {

@JsonKey(name: 'directories') List<AbsFilesystemDirDto> get directories;
/// Create a copy of AbsFilesystemResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsFilesystemResponseDtoCopyWith<AbsFilesystemResponseDto> get copyWith => _$AbsFilesystemResponseDtoCopyWithImpl<AbsFilesystemResponseDto>(this as AbsFilesystemResponseDto, _$identity);

  /// Serializes this AbsFilesystemResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsFilesystemResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsFilesystemResponseDto&&const DeepCollectionEquality().equals(other.directories, _this.directories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsFilesystemResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.directories));
}

@override
String toString() {
  final _this = this as AbsFilesystemResponseDto;
  return 'AbsFilesystemResponseDto(directories: ${_this.directories})';
}


}

/// @nodoc
abstract mixin class $AbsFilesystemResponseDtoCopyWith<$Res>  {
  factory $AbsFilesystemResponseDtoCopyWith(AbsFilesystemResponseDto value, $Res Function(AbsFilesystemResponseDto) _then) = _$AbsFilesystemResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'directories') List<AbsFilesystemDirDto> directories
});




}
/// @nodoc
class _$AbsFilesystemResponseDtoCopyWithImpl<$Res>
    implements $AbsFilesystemResponseDtoCopyWith<$Res> {
  _$AbsFilesystemResponseDtoCopyWithImpl(this._self, this._then);

  final AbsFilesystemResponseDto _self;
  final $Res Function(AbsFilesystemResponseDto) _then;

/// Create a copy of AbsFilesystemResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? directories = null,}) {
  return _then(AbsFilesystemResponseDto(
directories: null == directories ? _self.directories : directories // ignore: cast_nullable_to_non_nullable
as List<AbsFilesystemDirDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsFilesystemResponseDto].
extension AbsFilesystemResponseDtoPatterns on AbsFilesystemResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsFilesystemResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsFilesystemResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsFilesystemResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsFilesystemResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsFilesystemResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsFilesystemResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'directories')  List<AbsFilesystemDirDto> directories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsFilesystemResponseDto() when $default != null:
return $default(_that.directories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'directories')  List<AbsFilesystemDirDto> directories)  $default,) {final _that = this;
switch (_that) {
case _AbsFilesystemResponseDto():
return $default(_that.directories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'directories')  List<AbsFilesystemDirDto> directories)?  $default,) {final _that = this;
switch (_that) {
case _AbsFilesystemResponseDto() when $default != null:
return $default(_that.directories);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsFilesystemResponseDto implements AbsFilesystemResponseDto {
  const _AbsFilesystemResponseDto({@JsonKey(name: 'directories')  List<AbsFilesystemDirDto> directories = const <AbsFilesystemDirDto>[]}): _directories = directories;
  factory _AbsFilesystemResponseDto.fromJson(Map<String, dynamic> json) => _$AbsFilesystemResponseDtoFromJson(json);

 final  List<AbsFilesystemDirDto> _directories;
@override@JsonKey(name: 'directories') List<AbsFilesystemDirDto> get directories {
  if (_directories is EqualUnmodifiableListView) return _directories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_directories);
}


/// Create a copy of AbsFilesystemResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsFilesystemResponseDtoCopyWith<_AbsFilesystemResponseDto> get copyWith => __$AbsFilesystemResponseDtoCopyWithImpl<_AbsFilesystemResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsFilesystemResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsFilesystemResponseDto&&const DeepCollectionEquality().equals(other.directories, _directories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_directories));
}

@override
String toString() {
    return 'AbsFilesystemResponseDto(directories: $directories)';
}


}

/// @nodoc
abstract mixin class _$AbsFilesystemResponseDtoCopyWith<$Res> implements $AbsFilesystemResponseDtoCopyWith<$Res> {
  factory _$AbsFilesystemResponseDtoCopyWith(_AbsFilesystemResponseDto value, $Res Function(_AbsFilesystemResponseDto) _then) = __$AbsFilesystemResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'directories') List<AbsFilesystemDirDto> directories
});




}
/// @nodoc
class __$AbsFilesystemResponseDtoCopyWithImpl<$Res>
    implements _$AbsFilesystemResponseDtoCopyWith<$Res> {
  __$AbsFilesystemResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsFilesystemResponseDto _self;
  final $Res Function(_AbsFilesystemResponseDto) _then;

/// Create a copy of AbsFilesystemResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? directories = null,}) {
  return _then(_AbsFilesystemResponseDto(
directories: null == directories ? _self._directories : directories // ignore: cast_nullable_to_non_nullable
as List<AbsFilesystemDirDto>,
  ));
}


}


/// @nodoc
mixin _$AbsFilterDataDto {

 List<AbsAuthorSummaryDto> get authors; List<AbsAuthorSummaryDto> get series;@JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic) List<String> get publishedDecades;@JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic) int get numIssues;@JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic) int get bookCount;@JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic) int get podcastCount;@JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic) int get authorCount;@JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic) int get seriesCount;@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> get genres;@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> get tags;@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> get narrators;@JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic) List<String> get languages;@JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic) List<String> get publishers;
/// Create a copy of AbsFilterDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsFilterDataDtoCopyWith<AbsFilterDataDto> get copyWith => _$AbsFilterDataDtoCopyWithImpl<AbsFilterDataDto>(this as AbsFilterDataDto, _$identity);

  /// Serializes this AbsFilterDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsFilterDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsFilterDataDto&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.publishedDecades, _this.publishedDecades)&&(identical(other.numIssues, _this.numIssues) || other.numIssues == _this.numIssues)&&(identical(other.bookCount, _this.bookCount) || other.bookCount == _this.bookCount)&&(identical(other.podcastCount, _this.podcastCount) || other.podcastCount == _this.podcastCount)&&(identical(other.authorCount, _this.authorCount) || other.authorCount == _this.authorCount)&&(identical(other.seriesCount, _this.seriesCount) || other.seriesCount == _this.seriesCount)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.publishers, _this.publishers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsFilterDataDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.publishedDecades),_this.numIssues,_this.bookCount,_this.podcastCount,_this.authorCount,_this.seriesCount,const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.publishers));
}

@override
String toString() {
  final _this = this as AbsFilterDataDto;
  return 'AbsFilterDataDto(authors: ${_this.authors}, series: ${_this.series}, publishedDecades: ${_this.publishedDecades}, numIssues: ${_this.numIssues}, bookCount: ${_this.bookCount}, podcastCount: ${_this.podcastCount}, authorCount: ${_this.authorCount}, seriesCount: ${_this.seriesCount}, genres: ${_this.genres}, tags: ${_this.tags}, narrators: ${_this.narrators}, languages: ${_this.languages}, publishers: ${_this.publishers})';
}


}

/// @nodoc
abstract mixin class $AbsFilterDataDtoCopyWith<$Res>  {
  factory $AbsFilterDataDtoCopyWith(AbsFilterDataDto value, $Res Function(AbsFilterDataDto) _then) = _$AbsFilterDataDtoCopyWithImpl;
@useResult
$Res call({
 List<AbsAuthorSummaryDto> authors, List<AbsAuthorSummaryDto> series,@JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic) List<String> publishedDecades,@JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic) int numIssues,@JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic) int bookCount,@JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic) int podcastCount,@JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic) int authorCount,@JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic) int seriesCount,@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> genres,@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> tags,@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> narrators,@JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic) List<String> languages,@JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic) List<String> publishers
});




}
/// @nodoc
class _$AbsFilterDataDtoCopyWithImpl<$Res>
    implements $AbsFilterDataDtoCopyWith<$Res> {
  _$AbsFilterDataDtoCopyWithImpl(this._self, this._then);

  final AbsFilterDataDto _self;
  final $Res Function(AbsFilterDataDto) _then;

/// Create a copy of AbsFilterDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authors = null,Object? series = null,Object? publishedDecades = null,Object? numIssues = null,Object? bookCount = null,Object? podcastCount = null,Object? authorCount = null,Object? seriesCount = null,Object? genres = null,Object? tags = null,Object? narrators = null,Object? languages = null,Object? publishers = null,}) {
  return _then(AbsFilterDataDto(
authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,publishedDecades: null == publishedDecades ? _self.publishedDecades : publishedDecades // ignore: cast_nullable_to_non_nullable
as List<String>,numIssues: null == numIssues ? _self.numIssues : numIssues // ignore: cast_nullable_to_non_nullable
as int,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,podcastCount: null == podcastCount ? _self.podcastCount : podcastCount // ignore: cast_nullable_to_non_nullable
as int,authorCount: null == authorCount ? _self.authorCount : authorCount // ignore: cast_nullable_to_non_nullable
as int,seriesCount: null == seriesCount ? _self.seriesCount : seriesCount // ignore: cast_nullable_to_non_nullable
as int,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self.publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsFilterDataDto].
extension AbsFilterDataDtoPatterns on AbsFilterDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsFilterDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsFilterDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsFilterDataDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsFilterDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsFilterDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsFilterDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AbsAuthorSummaryDto> authors,  List<AbsAuthorSummaryDto> series, @JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic)  List<String> publishedDecades, @JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic)  int numIssues, @JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic)  int bookCount, @JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic)  int podcastCount, @JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic)  int authorCount, @JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic)  int seriesCount, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators, @JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic)  List<String> languages, @JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic)  List<String> publishers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsFilterDataDto() when $default != null:
return $default(_that.authors,_that.series,_that.publishedDecades,_that.numIssues,_that.bookCount,_that.podcastCount,_that.authorCount,_that.seriesCount,_that.genres,_that.tags,_that.narrators,_that.languages,_that.publishers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AbsAuthorSummaryDto> authors,  List<AbsAuthorSummaryDto> series, @JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic)  List<String> publishedDecades, @JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic)  int numIssues, @JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic)  int bookCount, @JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic)  int podcastCount, @JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic)  int authorCount, @JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic)  int seriesCount, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators, @JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic)  List<String> languages, @JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic)  List<String> publishers)  $default,) {final _that = this;
switch (_that) {
case _AbsFilterDataDto():
return $default(_that.authors,_that.series,_that.publishedDecades,_that.numIssues,_that.bookCount,_that.podcastCount,_that.authorCount,_that.seriesCount,_that.genres,_that.tags,_that.narrators,_that.languages,_that.publishers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AbsAuthorSummaryDto> authors,  List<AbsAuthorSummaryDto> series, @JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic)  List<String> publishedDecades, @JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic)  int numIssues, @JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic)  int bookCount, @JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic)  int podcastCount, @JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic)  int authorCount, @JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic)  int seriesCount, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators, @JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic)  List<String> languages, @JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic)  List<String> publishers)?  $default,) {final _that = this;
switch (_that) {
case _AbsFilterDataDto() when $default != null:
return $default(_that.authors,_that.series,_that.publishedDecades,_that.numIssues,_that.bookCount,_that.podcastCount,_that.authorCount,_that.seriesCount,_that.genres,_that.tags,_that.narrators,_that.languages,_that.publishers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsFilterDataDto implements AbsFilterDataDto {
  const _AbsFilterDataDto({ List<AbsAuthorSummaryDto> authors = const <AbsAuthorSummaryDto>[],  List<AbsAuthorSummaryDto> series = const <AbsAuthorSummaryDto>[], @JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic)  List<String> publishedDecades = const <String>[], @JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic) this.numIssues = 0, @JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic) this.bookCount = 0, @JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic) this.podcastCount = 0, @JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic) this.authorCount = 0, @JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic) this.seriesCount = 0, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres = const <String>[], @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags = const <String>[], @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators = const <String>[], @JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic)  List<String> languages = const <String>[], @JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic)  List<String> publishers = const <String>[]}): _authors = authors,_series = series,_publishedDecades = publishedDecades,_genres = genres,_tags = tags,_narrators = narrators,_languages = languages,_publishers = publishers;
  factory _AbsFilterDataDto.fromJson(Map<String, dynamic> json) => _$AbsFilterDataDtoFromJson(json);

 final  List<AbsAuthorSummaryDto> _authors;
@override@JsonKey() List<AbsAuthorSummaryDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<AbsAuthorSummaryDto> _series;
@override@JsonKey() List<AbsAuthorSummaryDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<String> _publishedDecades;
@override@JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic) List<String> get publishedDecades {
  if (_publishedDecades is EqualUnmodifiableListView) return _publishedDecades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_publishedDecades);
}

@override@JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic) final  int numIssues;
@override@JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic) final  int bookCount;
@override@JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic) final  int podcastCount;
@override@JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic) final  int authorCount;
@override@JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic) final  int seriesCount;
 final  List<String> _genres;
@override@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _tags;
@override@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<String> _narrators;
@override@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<String> _languages;
@override@JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic) List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<String> _publishers;
@override@JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic) List<String> get publishers {
  if (_publishers is EqualUnmodifiableListView) return _publishers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_publishers);
}


/// Create a copy of AbsFilterDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsFilterDataDtoCopyWith<_AbsFilterDataDto> get copyWith => __$AbsFilterDataDtoCopyWithImpl<_AbsFilterDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsFilterDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsFilterDataDto&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.publishedDecades, _publishedDecades)&&(identical(other.numIssues, numIssues) || other.numIssues == numIssues)&&(identical(other.bookCount, bookCount) || other.bookCount == bookCount)&&(identical(other.podcastCount, podcastCount) || other.podcastCount == podcastCount)&&(identical(other.authorCount, authorCount) || other.authorCount == authorCount)&&(identical(other.seriesCount, seriesCount) || other.seriesCount == seriesCount)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.publishers, _publishers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_publishedDecades),numIssues,bookCount,podcastCount,authorCount,seriesCount,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_publishers));
}

@override
String toString() {
    return 'AbsFilterDataDto(authors: $authors, series: $series, publishedDecades: $publishedDecades, numIssues: $numIssues, bookCount: $bookCount, podcastCount: $podcastCount, authorCount: $authorCount, seriesCount: $seriesCount, genres: $genres, tags: $tags, narrators: $narrators, languages: $languages, publishers: $publishers)';
}


}

/// @nodoc
abstract mixin class _$AbsFilterDataDtoCopyWith<$Res> implements $AbsFilterDataDtoCopyWith<$Res> {
  factory _$AbsFilterDataDtoCopyWith(_AbsFilterDataDto value, $Res Function(_AbsFilterDataDto) _then) = __$AbsFilterDataDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AbsAuthorSummaryDto> authors, List<AbsAuthorSummaryDto> series,@JsonKey(name: 'publishedDecades', fromJson: jsonStringListFromDynamic) List<String> publishedDecades,@JsonKey(name: 'numIssues', fromJson: jsonIntRequiredFromDynamic) int numIssues,@JsonKey(name: 'bookCount', fromJson: jsonIntRequiredFromDynamic) int bookCount,@JsonKey(name: 'podcastCount', fromJson: jsonIntRequiredFromDynamic) int podcastCount,@JsonKey(name: 'authorCount', fromJson: jsonIntRequiredFromDynamic) int authorCount,@JsonKey(name: 'seriesCount', fromJson: jsonIntRequiredFromDynamic) int seriesCount,@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> genres,@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> tags,@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> narrators,@JsonKey(name: 'languages', fromJson: jsonStringListFromDynamic) List<String> languages,@JsonKey(name: 'publishers', fromJson: jsonStringListFromDynamic) List<String> publishers
});




}
/// @nodoc
class __$AbsFilterDataDtoCopyWithImpl<$Res>
    implements _$AbsFilterDataDtoCopyWith<$Res> {
  __$AbsFilterDataDtoCopyWithImpl(this._self, this._then);

  final _AbsFilterDataDto _self;
  final $Res Function(_AbsFilterDataDto) _then;

/// Create a copy of AbsFilterDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authors = null,Object? series = null,Object? publishedDecades = null,Object? numIssues = null,Object? bookCount = null,Object? podcastCount = null,Object? authorCount = null,Object? seriesCount = null,Object? genres = null,Object? tags = null,Object? narrators = null,Object? languages = null,Object? publishers = null,}) {
  return _then(_AbsFilterDataDto(
authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AbsAuthorSummaryDto>,publishedDecades: null == publishedDecades ? _self._publishedDecades : publishedDecades // ignore: cast_nullable_to_non_nullable
as List<String>,numIssues: null == numIssues ? _self.numIssues : numIssues // ignore: cast_nullable_to_non_nullable
as int,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,podcastCount: null == podcastCount ? _self.podcastCount : podcastCount // ignore: cast_nullable_to_non_nullable
as int,authorCount: null == authorCount ? _self.authorCount : authorCount // ignore: cast_nullable_to_non_nullable
as int,seriesCount: null == seriesCount ? _self.seriesCount : seriesCount // ignore: cast_nullable_to_non_nullable
as int,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self._publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AbsLibraryFilterDetailsResponseDto {

@JsonKey(name: 'filterdata') AbsFilterDataDto? get filterData;
/// Create a copy of AbsLibraryFilterDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLibraryFilterDetailsResponseDtoCopyWith<AbsLibraryFilterDetailsResponseDto> get copyWith => _$AbsLibraryFilterDetailsResponseDtoCopyWithImpl<AbsLibraryFilterDetailsResponseDto>(this as AbsLibraryFilterDetailsResponseDto, _$identity);

  /// Serializes this AbsLibraryFilterDetailsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLibraryFilterDetailsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLibraryFilterDetailsResponseDto&&(identical(other.filterData, _this.filterData) || other.filterData == _this.filterData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLibraryFilterDetailsResponseDto;
  return Object.hash(runtimeType,_this.filterData);
}

@override
String toString() {
  final _this = this as AbsLibraryFilterDetailsResponseDto;
  return 'AbsLibraryFilterDetailsResponseDto(filterData: ${_this.filterData})';
}


}

/// @nodoc
abstract mixin class $AbsLibraryFilterDetailsResponseDtoCopyWith<$Res>  {
  factory $AbsLibraryFilterDetailsResponseDtoCopyWith(AbsLibraryFilterDetailsResponseDto value, $Res Function(AbsLibraryFilterDetailsResponseDto) _then) = _$AbsLibraryFilterDetailsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'filterdata') AbsFilterDataDto? filterData
});


$AbsFilterDataDtoCopyWith<$Res>? get filterData;

}
/// @nodoc
class _$AbsLibraryFilterDetailsResponseDtoCopyWithImpl<$Res>
    implements $AbsLibraryFilterDetailsResponseDtoCopyWith<$Res> {
  _$AbsLibraryFilterDetailsResponseDtoCopyWithImpl(this._self, this._then);

  final AbsLibraryFilterDetailsResponseDto _self;
  final $Res Function(AbsLibraryFilterDetailsResponseDto) _then;

/// Create a copy of AbsLibraryFilterDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filterData = freezed,}) {
  return _then(AbsLibraryFilterDetailsResponseDto(
filterData: freezed == filterData ? _self.filterData : filterData // ignore: cast_nullable_to_non_nullable
as AbsFilterDataDto?,
  ));
}
/// Create a copy of AbsLibraryFilterDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsFilterDataDtoCopyWith<$Res>? get filterData {
    if (_self.filterData == null) {
    return null;
  }

  return $AbsFilterDataDtoCopyWith<$Res>(_self.filterData!, (value) {
    return _then(_self.copyWith(filterData: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsLibraryFilterDetailsResponseDto].
extension AbsLibraryFilterDetailsResponseDtoPatterns on AbsLibraryFilterDetailsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLibraryFilterDetailsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLibraryFilterDetailsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLibraryFilterDetailsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryFilterDetailsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLibraryFilterDetailsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryFilterDetailsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'filterdata')  AbsFilterDataDto? filterData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLibraryFilterDetailsResponseDto() when $default != null:
return $default(_that.filterData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'filterdata')  AbsFilterDataDto? filterData)  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryFilterDetailsResponseDto():
return $default(_that.filterData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'filterdata')  AbsFilterDataDto? filterData)?  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryFilterDetailsResponseDto() when $default != null:
return $default(_that.filterData);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLibraryFilterDetailsResponseDto implements AbsLibraryFilterDetailsResponseDto {
  const _AbsLibraryFilterDetailsResponseDto({@JsonKey(name: 'filterdata') this.filterData});
  factory _AbsLibraryFilterDetailsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryFilterDetailsResponseDtoFromJson(json);

@override@JsonKey(name: 'filterdata') final  AbsFilterDataDto? filterData;

/// Create a copy of AbsLibraryFilterDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLibraryFilterDetailsResponseDtoCopyWith<_AbsLibraryFilterDetailsResponseDto> get copyWith => __$AbsLibraryFilterDetailsResponseDtoCopyWithImpl<_AbsLibraryFilterDetailsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLibraryFilterDetailsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLibraryFilterDetailsResponseDto&&(identical(other.filterData, filterData) || other.filterData == filterData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,filterData);
}

@override
String toString() {
    return 'AbsLibraryFilterDetailsResponseDto(filterData: $filterData)';
}


}

/// @nodoc
abstract mixin class _$AbsLibraryFilterDetailsResponseDtoCopyWith<$Res> implements $AbsLibraryFilterDetailsResponseDtoCopyWith<$Res> {
  factory _$AbsLibraryFilterDetailsResponseDtoCopyWith(_AbsLibraryFilterDetailsResponseDto value, $Res Function(_AbsLibraryFilterDetailsResponseDto) _then) = __$AbsLibraryFilterDetailsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'filterdata') AbsFilterDataDto? filterData
});


@override $AbsFilterDataDtoCopyWith<$Res>? get filterData;

}
/// @nodoc
class __$AbsLibraryFilterDetailsResponseDtoCopyWithImpl<$Res>
    implements _$AbsLibraryFilterDetailsResponseDtoCopyWith<$Res> {
  __$AbsLibraryFilterDetailsResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsLibraryFilterDetailsResponseDto _self;
  final $Res Function(_AbsLibraryFilterDetailsResponseDto) _then;

/// Create a copy of AbsLibraryFilterDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filterData = freezed,}) {
  return _then(_AbsLibraryFilterDetailsResponseDto(
filterData: freezed == filterData ? _self.filterData : filterData // ignore: cast_nullable_to_non_nullable
as AbsFilterDataDto?,
  ));
}

/// Create a copy of AbsLibraryFilterDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsFilterDataDtoCopyWith<$Res>? get filterData {
    if (_self.filterData == null) {
    return null;
  }

  return $AbsFilterDataDtoCopyWith<$Res>(_self.filterData!, (value) {
    return _then(_self.copyWith(filterData: value));
  });
}
}


/// @nodoc
mixin _$AbsCollectionDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'books') List<AbsLibraryItemDto> get books;@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? get createdAt;@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? get lastUpdate;
/// Create a copy of AbsCollectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsCollectionDtoCopyWith<AbsCollectionDto> get copyWith => _$AbsCollectionDtoCopyWithImpl<AbsCollectionDto>(this as AbsCollectionDto, _$identity);

  /// Serializes this AbsCollectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsCollectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsCollectionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.books, _this.books)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastUpdate, _this.lastUpdate) || other.lastUpdate == _this.lastUpdate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsCollectionDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.name,_this.description,const DeepCollectionEquality().hash(_this.books),_this.createdAt,_this.lastUpdate);
}

@override
String toString() {
  final _this = this as AbsCollectionDto;
  return 'AbsCollectionDto(id: ${_this.id}, libraryId: ${_this.libraryId}, name: ${_this.name}, description: ${_this.description}, books: ${_this.books}, createdAt: ${_this.createdAt}, lastUpdate: ${_this.lastUpdate})';
}


}

/// @nodoc
abstract mixin class $AbsCollectionDtoCopyWith<$Res>  {
  factory $AbsCollectionDtoCopyWith(AbsCollectionDto value, $Res Function(AbsCollectionDto) _then) = _$AbsCollectionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'books') List<AbsLibraryItemDto> books,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate
});




}
/// @nodoc
class _$AbsCollectionDtoCopyWithImpl<$Res>
    implements $AbsCollectionDtoCopyWith<$Res> {
  _$AbsCollectionDtoCopyWithImpl(this._self, this._then);

  final AbsCollectionDto _self;
  final $Res Function(AbsCollectionDto) _then;

/// Create a copy of AbsCollectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? name = freezed,Object? description = freezed,Object? books = null,Object? createdAt = freezed,Object? lastUpdate = freezed,}) {
  return _then(AbsCollectionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsCollectionDto].
extension AbsCollectionDtoPatterns on AbsCollectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsCollectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsCollectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsCollectionDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsCollectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsCollectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsCollectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsCollectionDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.books,_that.createdAt,_that.lastUpdate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate)  $default,) {final _that = this;
switch (_that) {
case _AbsCollectionDto():
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.books,_that.createdAt,_that.lastUpdate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate)?  $default,) {final _that = this;
switch (_that) {
case _AbsCollectionDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.name,_that.description,_that.books,_that.createdAt,_that.lastUpdate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsCollectionDto implements AbsCollectionDto {
  const _AbsCollectionDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books = const <AbsLibraryItemDto>[], @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) this.createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) this.lastUpdate}): _books = books;
  factory _AbsCollectionDto.fromJson(Map<String, dynamic> json) => _$AbsCollectionDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
 final  List<AbsLibraryItemDto> _books;
@override@JsonKey(name: 'books') List<AbsLibraryItemDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) final  int? createdAt;
@override@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) final  int? lastUpdate;

/// Create a copy of AbsCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsCollectionDtoCopyWith<_AbsCollectionDto> get copyWith => __$AbsCollectionDtoCopyWithImpl<_AbsCollectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsCollectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsCollectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.books, _books)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUpdate, lastUpdate) || other.lastUpdate == lastUpdate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,name,description,const DeepCollectionEquality().hash(_books),createdAt,lastUpdate);
}

@override
String toString() {
    return 'AbsCollectionDto(id: $id, libraryId: $libraryId, name: $name, description: $description, books: $books, createdAt: $createdAt, lastUpdate: $lastUpdate)';
}


}

/// @nodoc
abstract mixin class _$AbsCollectionDtoCopyWith<$Res> implements $AbsCollectionDtoCopyWith<$Res> {
  factory _$AbsCollectionDtoCopyWith(_AbsCollectionDto value, $Res Function(_AbsCollectionDto) _then) = __$AbsCollectionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'books') List<AbsLibraryItemDto> books,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate
});




}
/// @nodoc
class __$AbsCollectionDtoCopyWithImpl<$Res>
    implements _$AbsCollectionDtoCopyWith<$Res> {
  __$AbsCollectionDtoCopyWithImpl(this._self, this._then);

  final _AbsCollectionDto _self;
  final $Res Function(_AbsCollectionDto) _then;

/// Create a copy of AbsCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? name = freezed,Object? description = freezed,Object? books = null,Object? createdAt = freezed,Object? lastUpdate = freezed,}) {
  return _then(_AbsCollectionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsCollectionsResponseDto {

@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? get total;@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? get limit;@JsonKey(name: 'results') List<AbsCollectionDto> get results;@JsonKey(name: 'collections') List<AbsCollectionDto> get collections;
/// Create a copy of AbsCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsCollectionsResponseDtoCopyWith<AbsCollectionsResponseDto> get copyWith => _$AbsCollectionsResponseDtoCopyWithImpl<AbsCollectionsResponseDto>(this as AbsCollectionsResponseDto, _$identity);

  /// Serializes this AbsCollectionsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsCollectionsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsCollectionsResponseDto&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&const DeepCollectionEquality().equals(other.results, _this.results)&&const DeepCollectionEquality().equals(other.collections, _this.collections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsCollectionsResponseDto;
  return Object.hash(runtimeType,_this.total,_this.limit,const DeepCollectionEquality().hash(_this.results),const DeepCollectionEquality().hash(_this.collections));
}

@override
String toString() {
  final _this = this as AbsCollectionsResponseDto;
  return 'AbsCollectionsResponseDto(total: ${_this.total}, limit: ${_this.limit}, results: ${_this.results}, collections: ${_this.collections})';
}


}

/// @nodoc
abstract mixin class $AbsCollectionsResponseDtoCopyWith<$Res>  {
  factory $AbsCollectionsResponseDtoCopyWith(AbsCollectionsResponseDto value, $Res Function(AbsCollectionsResponseDto) _then) = _$AbsCollectionsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,@JsonKey(name: 'results') List<AbsCollectionDto> results,@JsonKey(name: 'collections') List<AbsCollectionDto> collections
});




}
/// @nodoc
class _$AbsCollectionsResponseDtoCopyWithImpl<$Res>
    implements $AbsCollectionsResponseDtoCopyWith<$Res> {
  _$AbsCollectionsResponseDtoCopyWithImpl(this._self, this._then);

  final AbsCollectionsResponseDto _self;
  final $Res Function(AbsCollectionsResponseDto) _then;

/// Create a copy of AbsCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? limit = freezed,Object? results = null,Object? collections = null,}) {
  return _then(AbsCollectionsResponseDto(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AbsCollectionDto>,collections: null == collections ? _self.collections : collections // ignore: cast_nullable_to_non_nullable
as List<AbsCollectionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsCollectionsResponseDto].
extension AbsCollectionsResponseDtoPatterns on AbsCollectionsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsCollectionsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsCollectionsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsCollectionsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsCollectionsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsCollectionsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsCollectionsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'results')  List<AbsCollectionDto> results, @JsonKey(name: 'collections')  List<AbsCollectionDto> collections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsCollectionsResponseDto() when $default != null:
return $default(_that.total,_that.limit,_that.results,_that.collections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'results')  List<AbsCollectionDto> results, @JsonKey(name: 'collections')  List<AbsCollectionDto> collections)  $default,) {final _that = this;
switch (_that) {
case _AbsCollectionsResponseDto():
return $default(_that.total,_that.limit,_that.results,_that.collections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'results')  List<AbsCollectionDto> results, @JsonKey(name: 'collections')  List<AbsCollectionDto> collections)?  $default,) {final _that = this;
switch (_that) {
case _AbsCollectionsResponseDto() when $default != null:
return $default(_that.total,_that.limit,_that.results,_that.collections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsCollectionsResponseDto implements AbsCollectionsResponseDto {
  const _AbsCollectionsResponseDto({@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) this.total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) this.limit, @JsonKey(name: 'results')  List<AbsCollectionDto> results = const <AbsCollectionDto>[], @JsonKey(name: 'collections')  List<AbsCollectionDto> collections = const <AbsCollectionDto>[]}): _results = results,_collections = collections;
  factory _AbsCollectionsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsCollectionsResponseDtoFromJson(json);

@override@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) final  int? total;
@override@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) final  int? limit;
 final  List<AbsCollectionDto> _results;
@override@JsonKey(name: 'results') List<AbsCollectionDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

 final  List<AbsCollectionDto> _collections;
@override@JsonKey(name: 'collections') List<AbsCollectionDto> get collections {
  if (_collections is EqualUnmodifiableListView) return _collections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collections);
}


/// Create a copy of AbsCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsCollectionsResponseDtoCopyWith<_AbsCollectionsResponseDto> get copyWith => __$AbsCollectionsResponseDtoCopyWithImpl<_AbsCollectionsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsCollectionsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsCollectionsResponseDto&&(identical(other.total, total) || other.total == total)&&(identical(other.limit, limit) || other.limit == limit)&&const DeepCollectionEquality().equals(other.results, _results)&&const DeepCollectionEquality().equals(other.collections, _collections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,limit,const DeepCollectionEquality().hash(_results),const DeepCollectionEquality().hash(_collections));
}

@override
String toString() {
    return 'AbsCollectionsResponseDto(total: $total, limit: $limit, results: $results, collections: $collections)';
}


}

/// @nodoc
abstract mixin class _$AbsCollectionsResponseDtoCopyWith<$Res> implements $AbsCollectionsResponseDtoCopyWith<$Res> {
  factory _$AbsCollectionsResponseDtoCopyWith(_AbsCollectionsResponseDto value, $Res Function(_AbsCollectionsResponseDto) _then) = __$AbsCollectionsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,@JsonKey(name: 'results') List<AbsCollectionDto> results,@JsonKey(name: 'collections') List<AbsCollectionDto> collections
});




}
/// @nodoc
class __$AbsCollectionsResponseDtoCopyWithImpl<$Res>
    implements _$AbsCollectionsResponseDtoCopyWith<$Res> {
  __$AbsCollectionsResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsCollectionsResponseDto _self;
  final $Res Function(_AbsCollectionsResponseDto) _then;

/// Create a copy of AbsCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? limit = freezed,Object? results = null,Object? collections = null,}) {
  return _then(_AbsCollectionsResponseDto(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AbsCollectionDto>,collections: null == collections ? _self._collections : collections // ignore: cast_nullable_to_non_nullable
as List<AbsCollectionDto>,
  ));
}


}


/// @nodoc
mixin _$AbsPlaylistItemDto {

@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? get itemId;@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? get episodeId; AbsLibraryItemDto? get libraryItem; AbsEpisodeDto? get episode;
/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsPlaylistItemDtoCopyWith<AbsPlaylistItemDto> get copyWith => _$AbsPlaylistItemDtoCopyWithImpl<AbsPlaylistItemDto>(this as AbsPlaylistItemDto, _$identity);

  /// Serializes this AbsPlaylistItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsPlaylistItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsPlaylistItemDto&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.libraryItem, _this.libraryItem) || other.libraryItem == _this.libraryItem)&&(identical(other.episode, _this.episode) || other.episode == _this.episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsPlaylistItemDto;
  return Object.hash(runtimeType,_this.itemId,_this.episodeId,_this.libraryItem,_this.episode);
}

@override
String toString() {
  final _this = this as AbsPlaylistItemDto;
  return 'AbsPlaylistItemDto(itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, libraryItem: ${_this.libraryItem}, episode: ${_this.episode})';
}


}

/// @nodoc
abstract mixin class $AbsPlaylistItemDtoCopyWith<$Res>  {
  factory $AbsPlaylistItemDtoCopyWith(AbsPlaylistItemDto value, $Res Function(AbsPlaylistItemDto) _then) = _$AbsPlaylistItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? itemId,@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId, AbsLibraryItemDto? libraryItem, AbsEpisodeDto? episode
});


$AbsLibraryItemDtoCopyWith<$Res>? get libraryItem;$AbsEpisodeDtoCopyWith<$Res>? get episode;

}
/// @nodoc
class _$AbsPlaylistItemDtoCopyWithImpl<$Res>
    implements $AbsPlaylistItemDtoCopyWith<$Res> {
  _$AbsPlaylistItemDtoCopyWithImpl(this._self, this._then);

  final AbsPlaylistItemDto _self;
  final $Res Function(AbsPlaylistItemDto) _then;

/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = freezed,Object? episodeId = freezed,Object? libraryItem = freezed,Object? episode = freezed,}) {
  return _then(AbsPlaylistItemDto(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,libraryItem: freezed == libraryItem ? _self.libraryItem : libraryItem // ignore: cast_nullable_to_non_nullable
as AbsLibraryItemDto?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as AbsEpisodeDto?,
  ));
}
/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsLibraryItemDtoCopyWith<$Res>? get libraryItem {
    if (_self.libraryItem == null) {
    return null;
  }

  return $AbsLibraryItemDtoCopyWith<$Res>(_self.libraryItem!, (value) {
    return _then(_self.copyWith(libraryItem: value));
  });
}/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsEpisodeDtoCopyWith<$Res>? get episode {
    if (_self.episode == null) {
    return null;
  }

  return $AbsEpisodeDtoCopyWith<$Res>(_self.episode!, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsPlaylistItemDto].
extension AbsPlaylistItemDtoPatterns on AbsPlaylistItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsPlaylistItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsPlaylistItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsPlaylistItemDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsPlaylistItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsPlaylistItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsPlaylistItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId,  AbsLibraryItemDto? libraryItem,  AbsEpisodeDto? episode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsPlaylistItemDto() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.libraryItem,_that.episode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId,  AbsLibraryItemDto? libraryItem,  AbsEpisodeDto? episode)  $default,) {final _that = this;
switch (_that) {
case _AbsPlaylistItemDto():
return $default(_that.itemId,_that.episodeId,_that.libraryItem,_that.episode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic)  String? episodeId,  AbsLibraryItemDto? libraryItem,  AbsEpisodeDto? episode)?  $default,) {final _that = this;
switch (_that) {
case _AbsPlaylistItemDto() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.libraryItem,_that.episode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsPlaylistItemDto implements AbsPlaylistItemDto {
  const _AbsPlaylistItemDto({@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) this.itemId, @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) this.episodeId, this.libraryItem, this.episode});
  factory _AbsPlaylistItemDto.fromJson(Map<String, dynamic> json) => _$AbsPlaylistItemDtoFromJson(json);

@override@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) final  String? itemId;
@override@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) final  String? episodeId;
@override final  AbsLibraryItemDto? libraryItem;
@override final  AbsEpisodeDto? episode;

/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsPlaylistItemDtoCopyWith<_AbsPlaylistItemDto> get copyWith => __$AbsPlaylistItemDtoCopyWithImpl<_AbsPlaylistItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsPlaylistItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsPlaylistItemDto&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.libraryItem, libraryItem) || other.libraryItem == libraryItem)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,episodeId,libraryItem,episode);
}

@override
String toString() {
    return 'AbsPlaylistItemDto(itemId: $itemId, episodeId: $episodeId, libraryItem: $libraryItem, episode: $episode)';
}


}

/// @nodoc
abstract mixin class _$AbsPlaylistItemDtoCopyWith<$Res> implements $AbsPlaylistItemDtoCopyWith<$Res> {
  factory _$AbsPlaylistItemDtoCopyWith(_AbsPlaylistItemDto value, $Res Function(_AbsPlaylistItemDto) _then) = __$AbsPlaylistItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? itemId,@JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId, AbsLibraryItemDto? libraryItem, AbsEpisodeDto? episode
});


@override $AbsLibraryItemDtoCopyWith<$Res>? get libraryItem;@override $AbsEpisodeDtoCopyWith<$Res>? get episode;

}
/// @nodoc
class __$AbsPlaylistItemDtoCopyWithImpl<$Res>
    implements _$AbsPlaylistItemDtoCopyWith<$Res> {
  __$AbsPlaylistItemDtoCopyWithImpl(this._self, this._then);

  final _AbsPlaylistItemDto _self;
  final $Res Function(_AbsPlaylistItemDto) _then;

/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = freezed,Object? episodeId = freezed,Object? libraryItem = freezed,Object? episode = freezed,}) {
  return _then(_AbsPlaylistItemDto(
itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,libraryItem: freezed == libraryItem ? _self.libraryItem : libraryItem // ignore: cast_nullable_to_non_nullable
as AbsLibraryItemDto?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as AbsEpisodeDto?,
  ));
}

/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsLibraryItemDtoCopyWith<$Res>? get libraryItem {
    if (_self.libraryItem == null) {
    return null;
  }

  return $AbsLibraryItemDtoCopyWith<$Res>(_self.libraryItem!, (value) {
    return _then(_self.copyWith(libraryItem: value));
  });
}/// Create a copy of AbsPlaylistItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsEpisodeDtoCopyWith<$Res>? get episode {
    if (_self.episode == null) {
    return null;
  }

  return $AbsEpisodeDtoCopyWith<$Res>(_self.episode!, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}


/// @nodoc
mixin _$AbsPlaylistDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'userId', fromJson: jsonStringFromDynamic) String? get userId;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'items') List<AbsPlaylistItemDto> get items;@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? get createdAt;@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? get lastUpdate;
/// Create a copy of AbsPlaylistDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsPlaylistDtoCopyWith<AbsPlaylistDto> get copyWith => _$AbsPlaylistDtoCopyWithImpl<AbsPlaylistDto>(this as AbsPlaylistDto, _$identity);

  /// Serializes this AbsPlaylistDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsPlaylistDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsPlaylistDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastUpdate, _this.lastUpdate) || other.lastUpdate == _this.lastUpdate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsPlaylistDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.userId,_this.name,_this.description,const DeepCollectionEquality().hash(_this.items),_this.createdAt,_this.lastUpdate);
}

@override
String toString() {
  final _this = this as AbsPlaylistDto;
  return 'AbsPlaylistDto(id: ${_this.id}, libraryId: ${_this.libraryId}, userId: ${_this.userId}, name: ${_this.name}, description: ${_this.description}, items: ${_this.items}, createdAt: ${_this.createdAt}, lastUpdate: ${_this.lastUpdate})';
}


}

/// @nodoc
abstract mixin class $AbsPlaylistDtoCopyWith<$Res>  {
  factory $AbsPlaylistDtoCopyWith(AbsPlaylistDto value, $Res Function(AbsPlaylistDto) _then) = _$AbsPlaylistDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'userId', fromJson: jsonStringFromDynamic) String? userId,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'items') List<AbsPlaylistItemDto> items,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate
});




}
/// @nodoc
class _$AbsPlaylistDtoCopyWithImpl<$Res>
    implements $AbsPlaylistDtoCopyWith<$Res> {
  _$AbsPlaylistDtoCopyWithImpl(this._self, this._then);

  final AbsPlaylistDto _self;
  final $Res Function(AbsPlaylistDto) _then;

/// Create a copy of AbsPlaylistDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? userId = freezed,Object? name = freezed,Object? description = freezed,Object? items = null,Object? createdAt = freezed,Object? lastUpdate = freezed,}) {
  return _then(AbsPlaylistDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AbsPlaylistItemDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsPlaylistDto].
extension AbsPlaylistDtoPatterns on AbsPlaylistDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsPlaylistDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsPlaylistDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsPlaylistDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsPlaylistDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsPlaylistDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsPlaylistDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'userId', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'items')  List<AbsPlaylistItemDto> items, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsPlaylistDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.userId,_that.name,_that.description,_that.items,_that.createdAt,_that.lastUpdate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'userId', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'items')  List<AbsPlaylistItemDto> items, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate)  $default,) {final _that = this;
switch (_that) {
case _AbsPlaylistDto():
return $default(_that.id,_that.libraryId,_that.userId,_that.name,_that.description,_that.items,_that.createdAt,_that.lastUpdate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'userId', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'items')  List<AbsPlaylistItemDto> items, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate)?  $default,) {final _that = this;
switch (_that) {
case _AbsPlaylistDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.userId,_that.name,_that.description,_that.items,_that.createdAt,_that.lastUpdate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsPlaylistDto implements AbsPlaylistDto {
  const _AbsPlaylistDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'userId', fromJson: jsonStringFromDynamic) this.userId, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'items')  List<AbsPlaylistItemDto> items = const <AbsPlaylistItemDto>[], @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) this.createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) this.lastUpdate}): _items = items;
  factory _AbsPlaylistDto.fromJson(Map<String, dynamic> json) => _$AbsPlaylistDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'userId', fromJson: jsonStringFromDynamic) final  String? userId;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
 final  List<AbsPlaylistItemDto> _items;
@override@JsonKey(name: 'items') List<AbsPlaylistItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) final  int? createdAt;
@override@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) final  int? lastUpdate;

/// Create a copy of AbsPlaylistDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsPlaylistDtoCopyWith<_AbsPlaylistDto> get copyWith => __$AbsPlaylistDtoCopyWithImpl<_AbsPlaylistDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsPlaylistDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsPlaylistDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUpdate, lastUpdate) || other.lastUpdate == lastUpdate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,userId,name,description,const DeepCollectionEquality().hash(_items),createdAt,lastUpdate);
}

@override
String toString() {
    return 'AbsPlaylistDto(id: $id, libraryId: $libraryId, userId: $userId, name: $name, description: $description, items: $items, createdAt: $createdAt, lastUpdate: $lastUpdate)';
}


}

/// @nodoc
abstract mixin class _$AbsPlaylistDtoCopyWith<$Res> implements $AbsPlaylistDtoCopyWith<$Res> {
  factory _$AbsPlaylistDtoCopyWith(_AbsPlaylistDto value, $Res Function(_AbsPlaylistDto) _then) = __$AbsPlaylistDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'userId', fromJson: jsonStringFromDynamic) String? userId,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'items') List<AbsPlaylistItemDto> items,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate
});




}
/// @nodoc
class __$AbsPlaylistDtoCopyWithImpl<$Res>
    implements _$AbsPlaylistDtoCopyWith<$Res> {
  __$AbsPlaylistDtoCopyWithImpl(this._self, this._then);

  final _AbsPlaylistDto _self;
  final $Res Function(_AbsPlaylistDto) _then;

/// Create a copy of AbsPlaylistDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? userId = freezed,Object? name = freezed,Object? description = freezed,Object? items = null,Object? createdAt = freezed,Object? lastUpdate = freezed,}) {
  return _then(_AbsPlaylistDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AbsPlaylistItemDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsPlaylistsResponseDto {

@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? get total;@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? get limit;@JsonKey(name: 'results') List<AbsPlaylistDto> get results;@JsonKey(name: 'playlists') List<AbsPlaylistDto> get playlists;
/// Create a copy of AbsPlaylistsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsPlaylistsResponseDtoCopyWith<AbsPlaylistsResponseDto> get copyWith => _$AbsPlaylistsResponseDtoCopyWithImpl<AbsPlaylistsResponseDto>(this as AbsPlaylistsResponseDto, _$identity);

  /// Serializes this AbsPlaylistsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsPlaylistsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsPlaylistsResponseDto&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&const DeepCollectionEquality().equals(other.results, _this.results)&&const DeepCollectionEquality().equals(other.playlists, _this.playlists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsPlaylistsResponseDto;
  return Object.hash(runtimeType,_this.total,_this.limit,const DeepCollectionEquality().hash(_this.results),const DeepCollectionEquality().hash(_this.playlists));
}

@override
String toString() {
  final _this = this as AbsPlaylistsResponseDto;
  return 'AbsPlaylistsResponseDto(total: ${_this.total}, limit: ${_this.limit}, results: ${_this.results}, playlists: ${_this.playlists})';
}


}

/// @nodoc
abstract mixin class $AbsPlaylistsResponseDtoCopyWith<$Res>  {
  factory $AbsPlaylistsResponseDtoCopyWith(AbsPlaylistsResponseDto value, $Res Function(AbsPlaylistsResponseDto) _then) = _$AbsPlaylistsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,@JsonKey(name: 'results') List<AbsPlaylistDto> results,@JsonKey(name: 'playlists') List<AbsPlaylistDto> playlists
});




}
/// @nodoc
class _$AbsPlaylistsResponseDtoCopyWithImpl<$Res>
    implements $AbsPlaylistsResponseDtoCopyWith<$Res> {
  _$AbsPlaylistsResponseDtoCopyWithImpl(this._self, this._then);

  final AbsPlaylistsResponseDto _self;
  final $Res Function(AbsPlaylistsResponseDto) _then;

/// Create a copy of AbsPlaylistsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? limit = freezed,Object? results = null,Object? playlists = null,}) {
  return _then(AbsPlaylistsResponseDto(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AbsPlaylistDto>,playlists: null == playlists ? _self.playlists : playlists // ignore: cast_nullable_to_non_nullable
as List<AbsPlaylistDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsPlaylistsResponseDto].
extension AbsPlaylistsResponseDtoPatterns on AbsPlaylistsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsPlaylistsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsPlaylistsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsPlaylistsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsPlaylistsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsPlaylistsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsPlaylistsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'results')  List<AbsPlaylistDto> results, @JsonKey(name: 'playlists')  List<AbsPlaylistDto> playlists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsPlaylistsResponseDto() when $default != null:
return $default(_that.total,_that.limit,_that.results,_that.playlists);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'results')  List<AbsPlaylistDto> results, @JsonKey(name: 'playlists')  List<AbsPlaylistDto> playlists)  $default,) {final _that = this;
switch (_that) {
case _AbsPlaylistsResponseDto():
return $default(_that.total,_that.limit,_that.results,_that.playlists);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'results')  List<AbsPlaylistDto> results, @JsonKey(name: 'playlists')  List<AbsPlaylistDto> playlists)?  $default,) {final _that = this;
switch (_that) {
case _AbsPlaylistsResponseDto() when $default != null:
return $default(_that.total,_that.limit,_that.results,_that.playlists);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsPlaylistsResponseDto implements AbsPlaylistsResponseDto {
  const _AbsPlaylistsResponseDto({@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) this.total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) this.limit, @JsonKey(name: 'results')  List<AbsPlaylistDto> results = const <AbsPlaylistDto>[], @JsonKey(name: 'playlists')  List<AbsPlaylistDto> playlists = const <AbsPlaylistDto>[]}): _results = results,_playlists = playlists;
  factory _AbsPlaylistsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsPlaylistsResponseDtoFromJson(json);

@override@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) final  int? total;
@override@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) final  int? limit;
 final  List<AbsPlaylistDto> _results;
@override@JsonKey(name: 'results') List<AbsPlaylistDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

 final  List<AbsPlaylistDto> _playlists;
@override@JsonKey(name: 'playlists') List<AbsPlaylistDto> get playlists {
  if (_playlists is EqualUnmodifiableListView) return _playlists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playlists);
}


/// Create a copy of AbsPlaylistsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsPlaylistsResponseDtoCopyWith<_AbsPlaylistsResponseDto> get copyWith => __$AbsPlaylistsResponseDtoCopyWithImpl<_AbsPlaylistsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsPlaylistsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsPlaylistsResponseDto&&(identical(other.total, total) || other.total == total)&&(identical(other.limit, limit) || other.limit == limit)&&const DeepCollectionEquality().equals(other.results, _results)&&const DeepCollectionEquality().equals(other.playlists, _playlists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,total,limit,const DeepCollectionEquality().hash(_results),const DeepCollectionEquality().hash(_playlists));
}

@override
String toString() {
    return 'AbsPlaylistsResponseDto(total: $total, limit: $limit, results: $results, playlists: $playlists)';
}


}

/// @nodoc
abstract mixin class _$AbsPlaylistsResponseDtoCopyWith<$Res> implements $AbsPlaylistsResponseDtoCopyWith<$Res> {
  factory _$AbsPlaylistsResponseDtoCopyWith(_AbsPlaylistsResponseDto value, $Res Function(_AbsPlaylistsResponseDto) _then) = __$AbsPlaylistsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,@JsonKey(name: 'results') List<AbsPlaylistDto> results,@JsonKey(name: 'playlists') List<AbsPlaylistDto> playlists
});




}
/// @nodoc
class __$AbsPlaylistsResponseDtoCopyWithImpl<$Res>
    implements _$AbsPlaylistsResponseDtoCopyWith<$Res> {
  __$AbsPlaylistsResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsPlaylistsResponseDto _self;
  final $Res Function(_AbsPlaylistsResponseDto) _then;

/// Create a copy of AbsPlaylistsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? limit = freezed,Object? results = null,Object? playlists = null,}) {
  return _then(_AbsPlaylistsResponseDto(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AbsPlaylistDto>,playlists: null == playlists ? _self._playlists : playlists // ignore: cast_nullable_to_non_nullable
as List<AbsPlaylistDto>,
  ));
}


}


/// @nodoc
mixin _$AbsListeningStatsDto {

@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic) double get totalTime;@JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic) double get today;@JsonKey(name: 'items') Map<String, dynamic> get items;@JsonKey(name: 'days') Map<String, dynamic> get days;@JsonKey(name: 'dayOfWeek') Map<String, dynamic> get dayOfWeek;
/// Create a copy of AbsListeningStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsListeningStatsDtoCopyWith<AbsListeningStatsDto> get copyWith => _$AbsListeningStatsDtoCopyWithImpl<AbsListeningStatsDto>(this as AbsListeningStatsDto, _$identity);

  /// Serializes this AbsListeningStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsListeningStatsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsListeningStatsDto&&(identical(other.totalTime, _this.totalTime) || other.totalTime == _this.totalTime)&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.dayOfWeek, _this.dayOfWeek));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsListeningStatsDto;
  return Object.hash(runtimeType,_this.totalTime,_this.today,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.dayOfWeek));
}

@override
String toString() {
  final _this = this as AbsListeningStatsDto;
  return 'AbsListeningStatsDto(totalTime: ${_this.totalTime}, today: ${_this.today}, items: ${_this.items}, days: ${_this.days}, dayOfWeek: ${_this.dayOfWeek})';
}


}

/// @nodoc
abstract mixin class $AbsListeningStatsDtoCopyWith<$Res>  {
  factory $AbsListeningStatsDtoCopyWith(AbsListeningStatsDto value, $Res Function(AbsListeningStatsDto) _then) = _$AbsListeningStatsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic) double totalTime,@JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic) double today,@JsonKey(name: 'items') Map<String, dynamic> items,@JsonKey(name: 'days') Map<String, dynamic> days,@JsonKey(name: 'dayOfWeek') Map<String, dynamic> dayOfWeek
});




}
/// @nodoc
class _$AbsListeningStatsDtoCopyWithImpl<$Res>
    implements $AbsListeningStatsDtoCopyWith<$Res> {
  _$AbsListeningStatsDtoCopyWithImpl(this._self, this._then);

  final AbsListeningStatsDto _self;
  final $Res Function(AbsListeningStatsDto) _then;

/// Create a copy of AbsListeningStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTime = null,Object? today = null,Object? items = null,Object? days = null,Object? dayOfWeek = null,}) {
  return _then(AbsListeningStatsDto(
totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as double,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as double,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsListeningStatsDto].
extension AbsListeningStatsDtoPatterns on AbsListeningStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsListeningStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsListeningStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsListeningStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsListeningStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsListeningStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsListeningStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic)  double totalTime, @JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic)  double today, @JsonKey(name: 'items')  Map<String, dynamic> items, @JsonKey(name: 'days')  Map<String, dynamic> days, @JsonKey(name: 'dayOfWeek')  Map<String, dynamic> dayOfWeek)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsListeningStatsDto() when $default != null:
return $default(_that.totalTime,_that.today,_that.items,_that.days,_that.dayOfWeek);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic)  double totalTime, @JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic)  double today, @JsonKey(name: 'items')  Map<String, dynamic> items, @JsonKey(name: 'days')  Map<String, dynamic> days, @JsonKey(name: 'dayOfWeek')  Map<String, dynamic> dayOfWeek)  $default,) {final _that = this;
switch (_that) {
case _AbsListeningStatsDto():
return $default(_that.totalTime,_that.today,_that.items,_that.days,_that.dayOfWeek);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic)  double totalTime, @JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic)  double today, @JsonKey(name: 'items')  Map<String, dynamic> items, @JsonKey(name: 'days')  Map<String, dynamic> days, @JsonKey(name: 'dayOfWeek')  Map<String, dynamic> dayOfWeek)?  $default,) {final _that = this;
switch (_that) {
case _AbsListeningStatsDto() when $default != null:
return $default(_that.totalTime,_that.today,_that.items,_that.days,_that.dayOfWeek);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsListeningStatsDto implements AbsListeningStatsDto {
  const _AbsListeningStatsDto({@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic) this.totalTime = 0, @JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic) this.today = 0, @JsonKey(name: 'items')  Map<String, dynamic> items = const <String, dynamic>{}, @JsonKey(name: 'days')  Map<String, dynamic> days = const <String, dynamic>{}, @JsonKey(name: 'dayOfWeek')  Map<String, dynamic> dayOfWeek = const <String, dynamic>{}}): _items = items,_days = days,_dayOfWeek = dayOfWeek;
  factory _AbsListeningStatsDto.fromJson(Map<String, dynamic> json) => _$AbsListeningStatsDtoFromJson(json);

@override@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic) final  double totalTime;
@override@JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic) final  double today;
 final  Map<String, dynamic> _items;
@override@JsonKey(name: 'items') Map<String, dynamic> get items {
  if (_items is EqualUnmodifiableMapView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_items);
}

 final  Map<String, dynamic> _days;
@override@JsonKey(name: 'days') Map<String, dynamic> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}

 final  Map<String, dynamic> _dayOfWeek;
@override@JsonKey(name: 'dayOfWeek') Map<String, dynamic> get dayOfWeek {
  if (_dayOfWeek is EqualUnmodifiableMapView) return _dayOfWeek;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dayOfWeek);
}


/// Create a copy of AbsListeningStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsListeningStatsDtoCopyWith<_AbsListeningStatsDto> get copyWith => __$AbsListeningStatsDtoCopyWithImpl<_AbsListeningStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsListeningStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsListeningStatsDto&&(identical(other.totalTime, totalTime) || other.totalTime == totalTime)&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.dayOfWeek, _dayOfWeek));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalTime,today,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_dayOfWeek));
}

@override
String toString() {
    return 'AbsListeningStatsDto(totalTime: $totalTime, today: $today, items: $items, days: $days, dayOfWeek: $dayOfWeek)';
}


}

/// @nodoc
abstract mixin class _$AbsListeningStatsDtoCopyWith<$Res> implements $AbsListeningStatsDtoCopyWith<$Res> {
  factory _$AbsListeningStatsDtoCopyWith(_AbsListeningStatsDto value, $Res Function(_AbsListeningStatsDto) _then) = __$AbsListeningStatsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'totalTime', fromJson: jsonDoubleRequiredFromDynamic) double totalTime,@JsonKey(name: 'today', fromJson: jsonDoubleRequiredFromDynamic) double today,@JsonKey(name: 'items') Map<String, dynamic> items,@JsonKey(name: 'days') Map<String, dynamic> days,@JsonKey(name: 'dayOfWeek') Map<String, dynamic> dayOfWeek
});




}
/// @nodoc
class __$AbsListeningStatsDtoCopyWithImpl<$Res>
    implements _$AbsListeningStatsDtoCopyWith<$Res> {
  __$AbsListeningStatsDtoCopyWithImpl(this._self, this._then);

  final _AbsListeningStatsDto _self;
  final $Res Function(_AbsListeningStatsDto) _then;

/// Create a copy of AbsListeningStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTime = null,Object? today = null,Object? items = null,Object? days = null,Object? dayOfWeek = null,}) {
  return _then(_AbsListeningStatsDto(
totalTime: null == totalTime ? _self.totalTime : totalTime // ignore: cast_nullable_to_non_nullable
as double,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as double,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,dayOfWeek: null == dayOfWeek ? _self._dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$AbsShelfDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? get label;@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? get type;@JsonKey(name: 'entities') List<dynamic> get entities;
/// Create a copy of AbsShelfDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsShelfDtoCopyWith<AbsShelfDto> get copyWith => _$AbsShelfDtoCopyWithImpl<AbsShelfDto>(this as AbsShelfDto, _$identity);

  /// Serializes this AbsShelfDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsShelfDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsShelfDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.entities, _this.entities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsShelfDto;
  return Object.hash(runtimeType,_this.id,_this.label,_this.type,const DeepCollectionEquality().hash(_this.entities));
}

@override
String toString() {
  final _this = this as AbsShelfDto;
  return 'AbsShelfDto(id: ${_this.id}, label: ${_this.label}, type: ${_this.type}, entities: ${_this.entities})';
}


}

/// @nodoc
abstract mixin class $AbsShelfDtoCopyWith<$Res>  {
  factory $AbsShelfDtoCopyWith(AbsShelfDto value, $Res Function(AbsShelfDto) _then) = _$AbsShelfDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? label,@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? type,@JsonKey(name: 'entities') List<dynamic> entities
});




}
/// @nodoc
class _$AbsShelfDtoCopyWithImpl<$Res>
    implements $AbsShelfDtoCopyWith<$Res> {
  _$AbsShelfDtoCopyWithImpl(this._self, this._then);

  final AbsShelfDto _self;
  final $Res Function(AbsShelfDto) _then;

/// Create a copy of AbsShelfDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? label = freezed,Object? type = freezed,Object? entities = null,}) {
  return _then(AbsShelfDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,entities: null == entities ? _self.entities : entities // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsShelfDto].
extension AbsShelfDtoPatterns on AbsShelfDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsShelfDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsShelfDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsShelfDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsShelfDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsShelfDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsShelfDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic)  String? label, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic)  String? type, @JsonKey(name: 'entities')  List<dynamic> entities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsShelfDto() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.entities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic)  String? label, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic)  String? type, @JsonKey(name: 'entities')  List<dynamic> entities)  $default,) {final _that = this;
switch (_that) {
case _AbsShelfDto():
return $default(_that.id,_that.label,_that.type,_that.entities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic)  String? label, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic)  String? type, @JsonKey(name: 'entities')  List<dynamic> entities)?  $default,) {final _that = this;
switch (_that) {
case _AbsShelfDto() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.entities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsShelfDto implements AbsShelfDto {
  const _AbsShelfDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'label', fromJson: jsonStringFromDynamic) this.label, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic) this.type, @JsonKey(name: 'entities')  List<dynamic> entities = const <dynamic>[]}): _entities = entities;
  factory _AbsShelfDto.fromJson(Map<String, dynamic> json) => _$AbsShelfDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) final  String? label;
@override@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) final  String? type;
 final  List<dynamic> _entities;
@override@JsonKey(name: 'entities') List<dynamic> get entities {
  if (_entities is EqualUnmodifiableListView) return _entities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entities);
}


/// Create a copy of AbsShelfDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsShelfDtoCopyWith<_AbsShelfDto> get copyWith => __$AbsShelfDtoCopyWithImpl<_AbsShelfDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsShelfDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsShelfDto&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.entities, _entities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,type,const DeepCollectionEquality().hash(_entities));
}

@override
String toString() {
    return 'AbsShelfDto(id: $id, label: $label, type: $type, entities: $entities)';
}


}

/// @nodoc
abstract mixin class _$AbsShelfDtoCopyWith<$Res> implements $AbsShelfDtoCopyWith<$Res> {
  factory _$AbsShelfDtoCopyWith(_AbsShelfDto value, $Res Function(_AbsShelfDto) _then) = __$AbsShelfDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? label,@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? type,@JsonKey(name: 'entities') List<dynamic> entities
});




}
/// @nodoc
class __$AbsShelfDtoCopyWithImpl<$Res>
    implements _$AbsShelfDtoCopyWith<$Res> {
  __$AbsShelfDtoCopyWithImpl(this._self, this._then);

  final _AbsShelfDto _self;
  final $Res Function(_AbsShelfDto) _then;

/// Create a copy of AbsShelfDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? label = freezed,Object? type = freezed,Object? entities = null,}) {
  return _then(_AbsShelfDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,entities: null == entities ? _self._entities : entities // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}

// dart format on
