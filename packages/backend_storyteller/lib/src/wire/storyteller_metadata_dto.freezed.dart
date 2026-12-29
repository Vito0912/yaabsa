// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_metadata_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerBookTagDto {

 String get name;
/// Create a copy of StorytellerBookTagDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerBookTagDtoCopyWith<StorytellerBookTagDto> get copyWith => _$StorytellerBookTagDtoCopyWithImpl<StorytellerBookTagDto>(this as StorytellerBookTagDto, _$identity);

  /// Serializes this StorytellerBookTagDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerBookTagDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerBookTagDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerBookTagDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as StorytellerBookTagDto;
  return 'StorytellerBookTagDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $StorytellerBookTagDtoCopyWith<$Res>  {
  factory $StorytellerBookTagDtoCopyWith(StorytellerBookTagDto value, $Res Function(StorytellerBookTagDto) _then) = _$StorytellerBookTagDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$StorytellerBookTagDtoCopyWithImpl<$Res>
    implements $StorytellerBookTagDtoCopyWith<$Res> {
  _$StorytellerBookTagDtoCopyWithImpl(this._self, this._then);

  final StorytellerBookTagDto _self;
  final $Res Function(StorytellerBookTagDto) _then;

/// Create a copy of StorytellerBookTagDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(StorytellerBookTagDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerBookTagDto].
extension StorytellerBookTagDtoPatterns on StorytellerBookTagDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerBookTagDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerBookTagDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerBookTagDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerBookTagDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerBookTagDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerBookTagDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerBookTagDto() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _StorytellerBookTagDto():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerBookTagDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerBookTagDto implements StorytellerBookTagDto {
  const _StorytellerBookTagDto({required this.name});
  factory _StorytellerBookTagDto.fromJson(Map<String, dynamic> json) => _$StorytellerBookTagDtoFromJson(json);

@override final  String name;

/// Create a copy of StorytellerBookTagDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerBookTagDtoCopyWith<_StorytellerBookTagDto> get copyWith => __$StorytellerBookTagDtoCopyWithImpl<_StorytellerBookTagDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerBookTagDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerBookTagDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'StorytellerBookTagDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$StorytellerBookTagDtoCopyWith<$Res> implements $StorytellerBookTagDtoCopyWith<$Res> {
  factory _$StorytellerBookTagDtoCopyWith(_StorytellerBookTagDto value, $Res Function(_StorytellerBookTagDto) _then) = __$StorytellerBookTagDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$StorytellerBookTagDtoCopyWithImpl<$Res>
    implements _$StorytellerBookTagDtoCopyWith<$Res> {
  __$StorytellerBookTagDtoCopyWithImpl(this._self, this._then);

  final _StorytellerBookTagDto _self;
  final $Res Function(_StorytellerBookTagDto) _then;

/// Create a copy of StorytellerBookTagDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_StorytellerBookTagDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StorytellerMetadataDto {

 String get title; String? get subtitle; String? get language; String? get description; String? get publicationDate; String? get releaseDate; int? get pageCount; List<StorytellerBookTagDto> get tags;
/// Create a copy of StorytellerMetadataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerMetadataDtoCopyWith<StorytellerMetadataDto> get copyWith => _$StorytellerMetadataDtoCopyWithImpl<StorytellerMetadataDto>(this as StorytellerMetadataDto, _$identity);

  /// Serializes this StorytellerMetadataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerMetadataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerMetadataDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.publicationDate, _this.publicationDate) || other.publicationDate == _this.publicationDate)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.pageCount, _this.pageCount) || other.pageCount == _this.pageCount)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerMetadataDto;
  return Object.hash(runtimeType,_this.title,_this.subtitle,_this.language,_this.description,_this.publicationDate,_this.releaseDate,_this.pageCount,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as StorytellerMetadataDto;
  return 'StorytellerMetadataDto(title: ${_this.title}, subtitle: ${_this.subtitle}, language: ${_this.language}, description: ${_this.description}, publicationDate: ${_this.publicationDate}, releaseDate: ${_this.releaseDate}, pageCount: ${_this.pageCount}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $StorytellerMetadataDtoCopyWith<$Res>  {
  factory $StorytellerMetadataDtoCopyWith(StorytellerMetadataDto value, $Res Function(StorytellerMetadataDto) _then) = _$StorytellerMetadataDtoCopyWithImpl;
@useResult
$Res call({
 String title, String? subtitle, String? language, String? description, String? publicationDate, String? releaseDate, int? pageCount, List<StorytellerBookTagDto> tags
});




}
/// @nodoc
class _$StorytellerMetadataDtoCopyWithImpl<$Res>
    implements $StorytellerMetadataDtoCopyWith<$Res> {
  _$StorytellerMetadataDtoCopyWithImpl(this._self, this._then);

  final StorytellerMetadataDto _self;
  final $Res Function(StorytellerMetadataDto) _then;

/// Create a copy of StorytellerMetadataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = freezed,Object? language = freezed,Object? description = freezed,Object? publicationDate = freezed,Object? releaseDate = freezed,Object? pageCount = freezed,Object? tags = null,}) {
  return _then(StorytellerMetadataDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,pageCount: freezed == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<StorytellerBookTagDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerMetadataDto].
extension StorytellerMetadataDtoPatterns on StorytellerMetadataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerMetadataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerMetadataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerMetadataDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerMetadataDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? subtitle,  String? language,  String? description,  String? publicationDate,  String? releaseDate,  int? pageCount,  List<StorytellerBookTagDto> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerMetadataDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.language,_that.description,_that.publicationDate,_that.releaseDate,_that.pageCount,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? subtitle,  String? language,  String? description,  String? publicationDate,  String? releaseDate,  int? pageCount,  List<StorytellerBookTagDto> tags)  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataDto():
return $default(_that.title,_that.subtitle,_that.language,_that.description,_that.publicationDate,_that.releaseDate,_that.pageCount,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? subtitle,  String? language,  String? description,  String? publicationDate,  String? releaseDate,  int? pageCount,  List<StorytellerBookTagDto> tags)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.language,_that.description,_that.publicationDate,_that.releaseDate,_that.pageCount,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerMetadataDto implements StorytellerMetadataDto {
  const _StorytellerMetadataDto({required this.title, this.subtitle, this.language, this.description, this.publicationDate, this.releaseDate, this.pageCount, required  List<StorytellerBookTagDto> tags}): _tags = tags;
  factory _StorytellerMetadataDto.fromJson(Map<String, dynamic> json) => _$StorytellerMetadataDtoFromJson(json);

@override final  String title;
@override final  String? subtitle;
@override final  String? language;
@override final  String? description;
@override final  String? publicationDate;
@override final  String? releaseDate;
@override final  int? pageCount;
 final  List<StorytellerBookTagDto> _tags;
@override List<StorytellerBookTagDto> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of StorytellerMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerMetadataDtoCopyWith<_StorytellerMetadataDto> get copyWith => __$StorytellerMetadataDtoCopyWithImpl<_StorytellerMetadataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerMetadataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerMetadataDto&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.language, language) || other.language == language)&&(identical(other.description, description) || other.description == description)&&(identical(other.publicationDate, publicationDate) || other.publicationDate == publicationDate)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subtitle,language,description,publicationDate,releaseDate,pageCount,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'StorytellerMetadataDto(title: $title, subtitle: $subtitle, language: $language, description: $description, publicationDate: $publicationDate, releaseDate: $releaseDate, pageCount: $pageCount, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$StorytellerMetadataDtoCopyWith<$Res> implements $StorytellerMetadataDtoCopyWith<$Res> {
  factory _$StorytellerMetadataDtoCopyWith(_StorytellerMetadataDto value, $Res Function(_StorytellerMetadataDto) _then) = __$StorytellerMetadataDtoCopyWithImpl;
@override @useResult
$Res call({
 String title, String? subtitle, String? language, String? description, String? publicationDate, String? releaseDate, int? pageCount, List<StorytellerBookTagDto> tags
});




}
/// @nodoc
class __$StorytellerMetadataDtoCopyWithImpl<$Res>
    implements _$StorytellerMetadataDtoCopyWith<$Res> {
  __$StorytellerMetadataDtoCopyWithImpl(this._self, this._then);

  final _StorytellerMetadataDto _self;
  final $Res Function(_StorytellerMetadataDto) _then;

/// Create a copy of StorytellerMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subtitle = freezed,Object? language = freezed,Object? description = freezed,Object? publicationDate = freezed,Object? releaseDate = freezed,Object? pageCount = freezed,Object? tags = null,}) {
  return _then(_StorytellerMetadataDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,pageCount: freezed == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<StorytellerBookTagDto>,
  ));
}


}

// dart format on
