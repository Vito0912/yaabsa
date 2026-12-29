// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_metadata_search_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsSearchSeriesDto {

 String get series;@JsonKey(fromJson: jsonNonEmptyString) String? get sequence;
/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSearchSeriesDtoCopyWith<AbsSearchSeriesDto> get copyWith => _$AbsSearchSeriesDtoCopyWithImpl<AbsSearchSeriesDto>(this as AbsSearchSeriesDto, _$identity);

  /// Serializes this AbsSearchSeriesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSearchSeriesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSearchSeriesDto&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSearchSeriesDto;
  return Object.hash(runtimeType,_this.series,_this.sequence);
}

@override
String toString() {
  final _this = this as AbsSearchSeriesDto;
  return 'AbsSearchSeriesDto(series: ${_this.series}, sequence: ${_this.sequence})';
}


}

/// @nodoc
abstract mixin class $AbsSearchSeriesDtoCopyWith<$Res>  {
  factory $AbsSearchSeriesDtoCopyWith(AbsSearchSeriesDto value, $Res Function(AbsSearchSeriesDto) _then) = _$AbsSearchSeriesDtoCopyWithImpl;
@useResult
$Res call({
 String series,@JsonKey(fromJson: jsonNonEmptyString) String? sequence
});




}
/// @nodoc
class _$AbsSearchSeriesDtoCopyWithImpl<$Res>
    implements $AbsSearchSeriesDtoCopyWith<$Res> {
  _$AbsSearchSeriesDtoCopyWithImpl(this._self, this._then);

  final AbsSearchSeriesDto _self;
  final $Res Function(AbsSearchSeriesDto) _then;

/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = null,Object? sequence = freezed,}) {
  return _then(AbsSearchSeriesDto(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsSearchSeriesDto].
extension AbsSearchSeriesDtoPatterns on AbsSearchSeriesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSearchSeriesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSearchSeriesDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSearchSeriesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSearchSeriesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String series, @JsonKey(fromJson: jsonNonEmptyString)  String? sequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
return $default(_that.series,_that.sequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String series, @JsonKey(fromJson: jsonNonEmptyString)  String? sequence)  $default,) {final _that = this;
switch (_that) {
case _AbsSearchSeriesDto():
return $default(_that.series,_that.sequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String series, @JsonKey(fromJson: jsonNonEmptyString)  String? sequence)?  $default,) {final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
return $default(_that.series,_that.sequence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSearchSeriesDto implements AbsSearchSeriesDto {
  const _AbsSearchSeriesDto({required this.series, @JsonKey(fromJson: jsonNonEmptyString) this.sequence});
  factory _AbsSearchSeriesDto.fromJson(Map<String, dynamic> json) => _$AbsSearchSeriesDtoFromJson(json);

@override final  String series;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? sequence;

/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSearchSeriesDtoCopyWith<_AbsSearchSeriesDto> get copyWith => __$AbsSearchSeriesDtoCopyWithImpl<_AbsSearchSeriesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSearchSeriesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSearchSeriesDto&&(identical(other.series, series) || other.series == series)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,series,sequence);
}

@override
String toString() {
    return 'AbsSearchSeriesDto(series: $series, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class _$AbsSearchSeriesDtoCopyWith<$Res> implements $AbsSearchSeriesDtoCopyWith<$Res> {
  factory _$AbsSearchSeriesDtoCopyWith(_AbsSearchSeriesDto value, $Res Function(_AbsSearchSeriesDto) _then) = __$AbsSearchSeriesDtoCopyWithImpl;
@override @useResult
$Res call({
 String series,@JsonKey(fromJson: jsonNonEmptyString) String? sequence
});




}
/// @nodoc
class __$AbsSearchSeriesDtoCopyWithImpl<$Res>
    implements _$AbsSearchSeriesDtoCopyWith<$Res> {
  __$AbsSearchSeriesDtoCopyWithImpl(this._self, this._then);

  final _AbsSearchSeriesDto _self;
  final $Res Function(_AbsSearchSeriesDto) _then;

/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = null,Object? sequence = freezed,}) {
  return _then(_AbsSearchSeriesDto(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AbsMetadataSearchDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get subtitle;@JsonKey(fromJson: jsonNonEmptyString) String? get author;@JsonKey(fromJson: jsonNonEmptyString) String? get artistName;@JsonKey(fromJson: jsonNonEmptyString) String? get narrator;@JsonKey(fromJson: jsonNonEmptyString) String? get publisher;@JsonKey(fromJson: jsonNonEmptyString) String? get description;@JsonKey(fromJson: jsonNonEmptyString) String? get publishedYear;@JsonKey(fromJson: jsonNonEmptyString) String? get cover;@JsonKey(fromJson: jsonNonEmptyString) String? get language;@JsonKey(fromJson: jsonNonEmptyString) String? get isbn;@JsonKey(fromJson: jsonNonEmptyString) String? get asin;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get duration; bool? get explicit; bool? get abridged; List<String> get genres; List<String> get tags; List<AbsSearchSeriesDto> get series;
/// Create a copy of AbsMetadataSearchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsMetadataSearchDtoCopyWith<AbsMetadataSearchDto> get copyWith => _$AbsMetadataSearchDtoCopyWithImpl<AbsMetadataSearchDto>(this as AbsMetadataSearchDto, _$identity);

  /// Serializes this AbsMetadataSearchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsMetadataSearchDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsMetadataSearchDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.artistName, _this.artistName) || other.artistName == _this.artistName)&&(identical(other.narrator, _this.narrator) || other.narrator == _this.narrator)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.publishedYear, _this.publishedYear) || other.publishedYear == _this.publishedYear)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.isbn, _this.isbn) || other.isbn == _this.isbn)&&(identical(other.asin, _this.asin) || other.asin == _this.asin)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.explicit, _this.explicit) || other.explicit == _this.explicit)&&(identical(other.abridged, _this.abridged) || other.abridged == _this.abridged)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.series, _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsMetadataSearchDto;
  return Object.hash(runtimeType,_this.title,_this.subtitle,_this.author,_this.artistName,_this.narrator,_this.publisher,_this.description,_this.publishedYear,_this.cover,_this.language,_this.isbn,_this.asin,_this.duration,_this.explicit,_this.abridged,const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as AbsMetadataSearchDto;
  return 'AbsMetadataSearchDto(title: ${_this.title}, subtitle: ${_this.subtitle}, author: ${_this.author}, artistName: ${_this.artistName}, narrator: ${_this.narrator}, publisher: ${_this.publisher}, description: ${_this.description}, publishedYear: ${_this.publishedYear}, cover: ${_this.cover}, language: ${_this.language}, isbn: ${_this.isbn}, asin: ${_this.asin}, duration: ${_this.duration}, explicit: ${_this.explicit}, abridged: ${_this.abridged}, genres: ${_this.genres}, tags: ${_this.tags}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $AbsMetadataSearchDtoCopyWith<$Res>  {
  factory $AbsMetadataSearchDtoCopyWith(AbsMetadataSearchDto value, $Res Function(AbsMetadataSearchDto) _then) = _$AbsMetadataSearchDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? subtitle,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? artistName,@JsonKey(fromJson: jsonNonEmptyString) String? narrator,@JsonKey(fromJson: jsonNonEmptyString) String? publisher,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(fromJson: jsonNonEmptyString) String? publishedYear,@JsonKey(fromJson: jsonNonEmptyString) String? cover,@JsonKey(fromJson: jsonNonEmptyString) String? language,@JsonKey(fromJson: jsonNonEmptyString) String? isbn,@JsonKey(fromJson: jsonNonEmptyString) String? asin,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration, bool? explicit, bool? abridged, List<String> genres, List<String> tags, List<AbsSearchSeriesDto> series
});




}
/// @nodoc
class _$AbsMetadataSearchDtoCopyWithImpl<$Res>
    implements $AbsMetadataSearchDtoCopyWith<$Res> {
  _$AbsMetadataSearchDtoCopyWithImpl(this._self, this._then);

  final AbsMetadataSearchDto _self;
  final $Res Function(AbsMetadataSearchDto) _then;

/// Create a copy of AbsMetadataSearchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? subtitle = freezed,Object? author = freezed,Object? artistName = freezed,Object? narrator = freezed,Object? publisher = freezed,Object? description = freezed,Object? publishedYear = freezed,Object? cover = freezed,Object? language = freezed,Object? isbn = freezed,Object? asin = freezed,Object? duration = freezed,Object? explicit = freezed,Object? abridged = freezed,Object? genres = null,Object? tags = null,Object? series = null,}) {
  return _then(AbsMetadataSearchDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,artistName: freezed == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String?,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,isbn: freezed == isbn ? _self.isbn : isbn // ignore: cast_nullable_to_non_nullable
as String?,asin: freezed == asin ? _self.asin : asin // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,explicit: freezed == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool?,abridged: freezed == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AbsSearchSeriesDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsMetadataSearchDto].
extension AbsMetadataSearchDtoPatterns on AbsMetadataSearchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsMetadataSearchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsMetadataSearchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsMetadataSearchDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsMetadataSearchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsMetadataSearchDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsMetadataSearchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? subtitle, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? artistName, @JsonKey(fromJson: jsonNonEmptyString)  String? narrator, @JsonKey(fromJson: jsonNonEmptyString)  String? publisher, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(fromJson: jsonNonEmptyString)  String? publishedYear, @JsonKey(fromJson: jsonNonEmptyString)  String? cover, @JsonKey(fromJson: jsonNonEmptyString)  String? language, @JsonKey(fromJson: jsonNonEmptyString)  String? isbn, @JsonKey(fromJson: jsonNonEmptyString)  String? asin, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration,  bool? explicit,  bool? abridged,  List<String> genres,  List<String> tags,  List<AbsSearchSeriesDto> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsMetadataSearchDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.author,_that.artistName,_that.narrator,_that.publisher,_that.description,_that.publishedYear,_that.cover,_that.language,_that.isbn,_that.asin,_that.duration,_that.explicit,_that.abridged,_that.genres,_that.tags,_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? subtitle, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? artistName, @JsonKey(fromJson: jsonNonEmptyString)  String? narrator, @JsonKey(fromJson: jsonNonEmptyString)  String? publisher, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(fromJson: jsonNonEmptyString)  String? publishedYear, @JsonKey(fromJson: jsonNonEmptyString)  String? cover, @JsonKey(fromJson: jsonNonEmptyString)  String? language, @JsonKey(fromJson: jsonNonEmptyString)  String? isbn, @JsonKey(fromJson: jsonNonEmptyString)  String? asin, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration,  bool? explicit,  bool? abridged,  List<String> genres,  List<String> tags,  List<AbsSearchSeriesDto> series)  $default,) {final _that = this;
switch (_that) {
case _AbsMetadataSearchDto():
return $default(_that.title,_that.subtitle,_that.author,_that.artistName,_that.narrator,_that.publisher,_that.description,_that.publishedYear,_that.cover,_that.language,_that.isbn,_that.asin,_that.duration,_that.explicit,_that.abridged,_that.genres,_that.tags,_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? subtitle, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? artistName, @JsonKey(fromJson: jsonNonEmptyString)  String? narrator, @JsonKey(fromJson: jsonNonEmptyString)  String? publisher, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(fromJson: jsonNonEmptyString)  String? publishedYear, @JsonKey(fromJson: jsonNonEmptyString)  String? cover, @JsonKey(fromJson: jsonNonEmptyString)  String? language, @JsonKey(fromJson: jsonNonEmptyString)  String? isbn, @JsonKey(fromJson: jsonNonEmptyString)  String? asin, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration,  bool? explicit,  bool? abridged,  List<String> genres,  List<String> tags,  List<AbsSearchSeriesDto> series)?  $default,) {final _that = this;
switch (_that) {
case _AbsMetadataSearchDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.author,_that.artistName,_that.narrator,_that.publisher,_that.description,_that.publishedYear,_that.cover,_that.language,_that.isbn,_that.asin,_that.duration,_that.explicit,_that.abridged,_that.genres,_that.tags,_that.series);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsMetadataSearchDto implements AbsMetadataSearchDto {
  const _AbsMetadataSearchDto({@JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.subtitle, @JsonKey(fromJson: jsonNonEmptyString) this.author, @JsonKey(fromJson: jsonNonEmptyString) this.artistName, @JsonKey(fromJson: jsonNonEmptyString) this.narrator, @JsonKey(fromJson: jsonNonEmptyString) this.publisher, @JsonKey(fromJson: jsonNonEmptyString) this.description, @JsonKey(fromJson: jsonNonEmptyString) this.publishedYear, @JsonKey(fromJson: jsonNonEmptyString) this.cover, @JsonKey(fromJson: jsonNonEmptyString) this.language, @JsonKey(fromJson: jsonNonEmptyString) this.isbn, @JsonKey(fromJson: jsonNonEmptyString) this.asin, @JsonKey(fromJson: jsonDoubleFromDynamic) this.duration, this.explicit, this.abridged,  List<String> genres = const <String>[],  List<String> tags = const <String>[],  List<AbsSearchSeriesDto> series = const <AbsSearchSeriesDto>[]}): _genres = genres,_tags = tags,_series = series;
  factory _AbsMetadataSearchDto.fromJson(Map<String, dynamic> json) => _$AbsMetadataSearchDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? subtitle;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? author;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? artistName;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? narrator;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? publisher;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? publishedYear;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? cover;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? language;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? isbn;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? asin;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? duration;
@override final  bool? explicit;
@override final  bool? abridged;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<AbsSearchSeriesDto> _series;
@override@JsonKey() List<AbsSearchSeriesDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of AbsMetadataSearchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsMetadataSearchDtoCopyWith<_AbsMetadataSearchDto> get copyWith => __$AbsMetadataSearchDtoCopyWithImpl<_AbsMetadataSearchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsMetadataSearchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsMetadataSearchDto&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.author, author) || other.author == author)&&(identical(other.artistName, artistName) || other.artistName == artistName)&&(identical(other.narrator, narrator) || other.narrator == narrator)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.description, description) || other.description == description)&&(identical(other.publishedYear, publishedYear) || other.publishedYear == publishedYear)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.language, language) || other.language == language)&&(identical(other.isbn, isbn) || other.isbn == isbn)&&(identical(other.asin, asin) || other.asin == asin)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.explicit, explicit) || other.explicit == explicit)&&(identical(other.abridged, abridged) || other.abridged == abridged)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.series, _series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subtitle,author,artistName,narrator,publisher,description,publishedYear,cover,language,isbn,asin,duration,explicit,abridged,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'AbsMetadataSearchDto(title: $title, subtitle: $subtitle, author: $author, artistName: $artistName, narrator: $narrator, publisher: $publisher, description: $description, publishedYear: $publishedYear, cover: $cover, language: $language, isbn: $isbn, asin: $asin, duration: $duration, explicit: $explicit, abridged: $abridged, genres: $genres, tags: $tags, series: $series)';
}


}

/// @nodoc
abstract mixin class _$AbsMetadataSearchDtoCopyWith<$Res> implements $AbsMetadataSearchDtoCopyWith<$Res> {
  factory _$AbsMetadataSearchDtoCopyWith(_AbsMetadataSearchDto value, $Res Function(_AbsMetadataSearchDto) _then) = __$AbsMetadataSearchDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? subtitle,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? artistName,@JsonKey(fromJson: jsonNonEmptyString) String? narrator,@JsonKey(fromJson: jsonNonEmptyString) String? publisher,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(fromJson: jsonNonEmptyString) String? publishedYear,@JsonKey(fromJson: jsonNonEmptyString) String? cover,@JsonKey(fromJson: jsonNonEmptyString) String? language,@JsonKey(fromJson: jsonNonEmptyString) String? isbn,@JsonKey(fromJson: jsonNonEmptyString) String? asin,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration, bool? explicit, bool? abridged, List<String> genres, List<String> tags, List<AbsSearchSeriesDto> series
});




}
/// @nodoc
class __$AbsMetadataSearchDtoCopyWithImpl<$Res>
    implements _$AbsMetadataSearchDtoCopyWith<$Res> {
  __$AbsMetadataSearchDtoCopyWithImpl(this._self, this._then);

  final _AbsMetadataSearchDto _self;
  final $Res Function(_AbsMetadataSearchDto) _then;

/// Create a copy of AbsMetadataSearchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? subtitle = freezed,Object? author = freezed,Object? artistName = freezed,Object? narrator = freezed,Object? publisher = freezed,Object? description = freezed,Object? publishedYear = freezed,Object? cover = freezed,Object? language = freezed,Object? isbn = freezed,Object? asin = freezed,Object? duration = freezed,Object? explicit = freezed,Object? abridged = freezed,Object? genres = null,Object? tags = null,Object? series = null,}) {
  return _then(_AbsMetadataSearchDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,artistName: freezed == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String?,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,isbn: freezed == isbn ? _self.isbn : isbn // ignore: cast_nullable_to_non_nullable
as String?,asin: freezed == asin ? _self.asin : asin // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,explicit: freezed == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool?,abridged: freezed == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AbsSearchSeriesDto>,
  ));
}


}

// dart format on
