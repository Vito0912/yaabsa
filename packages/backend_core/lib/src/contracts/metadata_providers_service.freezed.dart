// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'metadata_providers_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MetadataProviderConfig {

 bool get available; Map<String, String> get thresholds;
/// Create a copy of MetadataProviderConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetadataProviderConfigCopyWith<MetadataProviderConfig> get copyWith => _$MetadataProviderConfigCopyWithImpl<MetadataProviderConfig>(this as MetadataProviderConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MetadataProviderConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetadataProviderConfig&&(identical(other.available, _this.available) || other.available == _this.available)&&const DeepCollectionEquality().equals(other.thresholds, _this.thresholds));
}


@override
int get hashCode {
  final _this = this as MetadataProviderConfig;
  return Object.hash(runtimeType,_this.available,const DeepCollectionEquality().hash(_this.thresholds));
}

@override
String toString() {
  final _this = this as MetadataProviderConfig;
  return 'MetadataProviderConfig(available: ${_this.available}, thresholds: ${_this.thresholds})';
}


}

/// @nodoc
abstract mixin class $MetadataProviderConfigCopyWith<$Res>  {
  factory $MetadataProviderConfigCopyWith(MetadataProviderConfig value, $Res Function(MetadataProviderConfig) _then) = _$MetadataProviderConfigCopyWithImpl;
@useResult
$Res call({
 bool available, Map<String, String> thresholds
});




}
/// @nodoc
class _$MetadataProviderConfigCopyWithImpl<$Res>
    implements $MetadataProviderConfigCopyWith<$Res> {
  _$MetadataProviderConfigCopyWithImpl(this._self, this._then);

  final MetadataProviderConfig _self;
  final $Res Function(MetadataProviderConfig) _then;

/// Create a copy of MetadataProviderConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? available = null,Object? thresholds = null,}) {
  return _then(MetadataProviderConfig(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MetadataProviderConfig].
extension MetadataProviderConfigPatterns on MetadataProviderConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetadataProviderConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetadataProviderConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetadataProviderConfig value)  $default,){
final _that = this;
switch (_that) {
case _MetadataProviderConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetadataProviderConfig value)?  $default,){
final _that = this;
switch (_that) {
case _MetadataProviderConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool available,  Map<String, String> thresholds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetadataProviderConfig() when $default != null:
return $default(_that.available,_that.thresholds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool available,  Map<String, String> thresholds)  $default,) {final _that = this;
switch (_that) {
case _MetadataProviderConfig():
return $default(_that.available,_that.thresholds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool available,  Map<String, String> thresholds)?  $default,) {final _that = this;
switch (_that) {
case _MetadataProviderConfig() when $default != null:
return $default(_that.available,_that.thresholds);case _:
  return null;

}
}

}

/// @nodoc


class _MetadataProviderConfig implements MetadataProviderConfig {
  const _MetadataProviderConfig({this.available = false,  Map<String, String> thresholds = const <String, String>{}}): _thresholds = thresholds;
  

@override@JsonKey() final  bool available;
 final  Map<String, String> _thresholds;
@override@JsonKey() Map<String, String> get thresholds {
  if (_thresholds is EqualUnmodifiableMapView) return _thresholds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thresholds);
}


/// Create a copy of MetadataProviderConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetadataProviderConfigCopyWith<_MetadataProviderConfig> get copyWith => __$MetadataProviderConfigCopyWithImpl<_MetadataProviderConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetadataProviderConfig&&(identical(other.available, available) || other.available == available)&&const DeepCollectionEquality().equals(other.thresholds, _thresholds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,available,const DeepCollectionEquality().hash(_thresholds));
}

@override
String toString() {
    return 'MetadataProviderConfig(available: $available, thresholds: $thresholds)';
}


}

/// @nodoc
abstract mixin class _$MetadataProviderConfigCopyWith<$Res> implements $MetadataProviderConfigCopyWith<$Res> {
  factory _$MetadataProviderConfigCopyWith(_MetadataProviderConfig value, $Res Function(_MetadataProviderConfig) _then) = __$MetadataProviderConfigCopyWithImpl;
@override @useResult
$Res call({
 bool available, Map<String, String> thresholds
});




}
/// @nodoc
class __$MetadataProviderConfigCopyWithImpl<$Res>
    implements _$MetadataProviderConfigCopyWith<$Res> {
  __$MetadataProviderConfigCopyWithImpl(this._self, this._then);

  final _MetadataProviderConfig _self;
  final $Res Function(_MetadataProviderConfig) _then;

/// Create a copy of MetadataProviderConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? available = null,Object? thresholds = null,}) {
  return _then(_MetadataProviderConfig(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,thresholds: null == thresholds ? _self._thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$MetadataSearchMatch {

 String get provider; String? get sourceId; String? get providerLabel; String? get publisher; bool? get explicit; bool? get abridged; List<String> get genres; List<String> get tags; String? get isbn; String? get asin; String? get publishedYear; Duration? get runtime; String? get title; String? get subtitle; String? get description; String? get language; String? get publicationDate; String? get releaseDate; List<String> get authors; List<String> get narrators; List<SeriesReference> get series; String? get coverUrl;
/// Create a copy of MetadataSearchMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetadataSearchMatchCopyWith<MetadataSearchMatch> get copyWith => _$MetadataSearchMatchCopyWithImpl<MetadataSearchMatch>(this as MetadataSearchMatch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MetadataSearchMatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetadataSearchMatch&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.providerLabel, _this.providerLabel) || other.providerLabel == _this.providerLabel)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.explicit, _this.explicit) || other.explicit == _this.explicit)&&(identical(other.abridged, _this.abridged) || other.abridged == _this.abridged)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.isbn, _this.isbn) || other.isbn == _this.isbn)&&(identical(other.asin, _this.asin) || other.asin == _this.asin)&&(identical(other.publishedYear, _this.publishedYear) || other.publishedYear == _this.publishedYear)&&(identical(other.runtime, _this.runtime) || other.runtime == _this.runtime)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.publicationDate, _this.publicationDate) || other.publicationDate == _this.publicationDate)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.series, _this.series)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl));
}


@override
int get hashCode {
  final _this = this as MetadataSearchMatch;
  return Object.hashAll([runtimeType,_this.provider,_this.sourceId,_this.providerLabel,_this.publisher,_this.explicit,_this.abridged,const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),_this.isbn,_this.asin,_this.publishedYear,_this.runtime,_this.title,_this.subtitle,_this.description,_this.language,_this.publicationDate,_this.releaseDate,const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.series),_this.coverUrl]);
}

@override
String toString() {
  final _this = this as MetadataSearchMatch;
  return 'MetadataSearchMatch(provider: ${_this.provider}, sourceId: ${_this.sourceId}, providerLabel: ${_this.providerLabel}, publisher: ${_this.publisher}, explicit: ${_this.explicit}, abridged: ${_this.abridged}, genres: ${_this.genres}, tags: ${_this.tags}, isbn: ${_this.isbn}, asin: ${_this.asin}, publishedYear: ${_this.publishedYear}, runtime: ${_this.runtime}, title: ${_this.title}, subtitle: ${_this.subtitle}, description: ${_this.description}, language: ${_this.language}, publicationDate: ${_this.publicationDate}, releaseDate: ${_this.releaseDate}, authors: ${_this.authors}, narrators: ${_this.narrators}, series: ${_this.series}, coverUrl: ${_this.coverUrl})';
}


}

/// @nodoc
abstract mixin class $MetadataSearchMatchCopyWith<$Res>  {
  factory $MetadataSearchMatchCopyWith(MetadataSearchMatch value, $Res Function(MetadataSearchMatch) _then) = _$MetadataSearchMatchCopyWithImpl;
@useResult
$Res call({
 String provider, String? sourceId, String? providerLabel, String? publisher, bool? explicit, bool? abridged, List<String> genres, List<String> tags, String? isbn, String? asin, String? publishedYear, Duration? runtime, String? title, String? subtitle, String? description, String? language, String? publicationDate, String? releaseDate, List<String> authors, List<String> narrators, List<SeriesReference> series, String? coverUrl
});




}
/// @nodoc
class _$MetadataSearchMatchCopyWithImpl<$Res>
    implements $MetadataSearchMatchCopyWith<$Res> {
  _$MetadataSearchMatchCopyWithImpl(this._self, this._then);

  final MetadataSearchMatch _self;
  final $Res Function(MetadataSearchMatch) _then;

/// Create a copy of MetadataSearchMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? sourceId = freezed,Object? providerLabel = freezed,Object? publisher = freezed,Object? explicit = freezed,Object? abridged = freezed,Object? genres = null,Object? tags = null,Object? isbn = freezed,Object? asin = freezed,Object? publishedYear = freezed,Object? runtime = freezed,Object? title = freezed,Object? subtitle = freezed,Object? description = freezed,Object? language = freezed,Object? publicationDate = freezed,Object? releaseDate = freezed,Object? authors = null,Object? narrators = null,Object? series = null,Object? coverUrl = freezed,}) {
  return _then(MetadataSearchMatch(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,providerLabel: freezed == providerLabel ? _self.providerLabel : providerLabel // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,explicit: freezed == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool?,abridged: freezed == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isbn: freezed == isbn ? _self.isbn : isbn // ignore: cast_nullable_to_non_nullable
as String?,asin: freezed == asin ? _self.asin : asin // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,runtime: freezed == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as Duration?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesReference>,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MetadataSearchMatch].
extension MetadataSearchMatchPatterns on MetadataSearchMatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetadataSearchMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetadataSearchMatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetadataSearchMatch value)  $default,){
final _that = this;
switch (_that) {
case _MetadataSearchMatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetadataSearchMatch value)?  $default,){
final _that = this;
switch (_that) {
case _MetadataSearchMatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  String? sourceId,  String? providerLabel,  String? publisher,  bool? explicit,  bool? abridged,  List<String> genres,  List<String> tags,  String? isbn,  String? asin,  String? publishedYear,  Duration? runtime,  String? title,  String? subtitle,  String? description,  String? language,  String? publicationDate,  String? releaseDate,  List<String> authors,  List<String> narrators,  List<SeriesReference> series,  String? coverUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetadataSearchMatch() when $default != null:
return $default(_that.provider,_that.sourceId,_that.providerLabel,_that.publisher,_that.explicit,_that.abridged,_that.genres,_that.tags,_that.isbn,_that.asin,_that.publishedYear,_that.runtime,_that.title,_that.subtitle,_that.description,_that.language,_that.publicationDate,_that.releaseDate,_that.authors,_that.narrators,_that.series,_that.coverUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  String? sourceId,  String? providerLabel,  String? publisher,  bool? explicit,  bool? abridged,  List<String> genres,  List<String> tags,  String? isbn,  String? asin,  String? publishedYear,  Duration? runtime,  String? title,  String? subtitle,  String? description,  String? language,  String? publicationDate,  String? releaseDate,  List<String> authors,  List<String> narrators,  List<SeriesReference> series,  String? coverUrl)  $default,) {final _that = this;
switch (_that) {
case _MetadataSearchMatch():
return $default(_that.provider,_that.sourceId,_that.providerLabel,_that.publisher,_that.explicit,_that.abridged,_that.genres,_that.tags,_that.isbn,_that.asin,_that.publishedYear,_that.runtime,_that.title,_that.subtitle,_that.description,_that.language,_that.publicationDate,_that.releaseDate,_that.authors,_that.narrators,_that.series,_that.coverUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  String? sourceId,  String? providerLabel,  String? publisher,  bool? explicit,  bool? abridged,  List<String> genres,  List<String> tags,  String? isbn,  String? asin,  String? publishedYear,  Duration? runtime,  String? title,  String? subtitle,  String? description,  String? language,  String? publicationDate,  String? releaseDate,  List<String> authors,  List<String> narrators,  List<SeriesReference> series,  String? coverUrl)?  $default,) {final _that = this;
switch (_that) {
case _MetadataSearchMatch() when $default != null:
return $default(_that.provider,_that.sourceId,_that.providerLabel,_that.publisher,_that.explicit,_that.abridged,_that.genres,_that.tags,_that.isbn,_that.asin,_that.publishedYear,_that.runtime,_that.title,_that.subtitle,_that.description,_that.language,_that.publicationDate,_that.releaseDate,_that.authors,_that.narrators,_that.series,_that.coverUrl);case _:
  return null;

}
}

}

/// @nodoc


class _MetadataSearchMatch implements MetadataSearchMatch {
  const _MetadataSearchMatch({required this.provider, this.sourceId, this.providerLabel, this.publisher, this.explicit, this.abridged,  List<String> genres = const <String>[],  List<String> tags = const <String>[], this.isbn, this.asin, this.publishedYear, this.runtime, this.title, this.subtitle, this.description, this.language, this.publicationDate, this.releaseDate,  List<String> authors = const <String>[],  List<String> narrators = const <String>[],  List<SeriesReference> series = const <SeriesReference>[], this.coverUrl}): _genres = genres,_tags = tags,_authors = authors,_narrators = narrators,_series = series;
  

@override final  String provider;
@override final  String? sourceId;
@override final  String? providerLabel;
@override final  String? publisher;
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

@override final  String? isbn;
@override final  String? asin;
@override final  String? publishedYear;
@override final  Duration? runtime;
@override final  String? title;
@override final  String? subtitle;
@override final  String? description;
@override final  String? language;
@override final  String? publicationDate;
@override final  String? releaseDate;
 final  List<String> _authors;
@override@JsonKey() List<String> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<String> _narrators;
@override@JsonKey() List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<SeriesReference> _series;
@override@JsonKey() List<SeriesReference> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override final  String? coverUrl;

/// Create a copy of MetadataSearchMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetadataSearchMatchCopyWith<_MetadataSearchMatch> get copyWith => __$MetadataSearchMatchCopyWithImpl<_MetadataSearchMatch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetadataSearchMatch&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.providerLabel, providerLabel) || other.providerLabel == providerLabel)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.explicit, explicit) || other.explicit == explicit)&&(identical(other.abridged, abridged) || other.abridged == abridged)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.isbn, isbn) || other.isbn == isbn)&&(identical(other.asin, asin) || other.asin == asin)&&(identical(other.publishedYear, publishedYear) || other.publishedYear == publishedYear)&&(identical(other.runtime, runtime) || other.runtime == runtime)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.language, language) || other.language == language)&&(identical(other.publicationDate, publicationDate) || other.publicationDate == publicationDate)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.series, _series)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,provider,sourceId,providerLabel,publisher,explicit,abridged,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),isbn,asin,publishedYear,runtime,title,subtitle,description,language,publicationDate,releaseDate,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_series),coverUrl]);
}

@override
String toString() {
    return 'MetadataSearchMatch(provider: $provider, sourceId: $sourceId, providerLabel: $providerLabel, publisher: $publisher, explicit: $explicit, abridged: $abridged, genres: $genres, tags: $tags, isbn: $isbn, asin: $asin, publishedYear: $publishedYear, runtime: $runtime, title: $title, subtitle: $subtitle, description: $description, language: $language, publicationDate: $publicationDate, releaseDate: $releaseDate, authors: $authors, narrators: $narrators, series: $series, coverUrl: $coverUrl)';
}


}

/// @nodoc
abstract mixin class _$MetadataSearchMatchCopyWith<$Res> implements $MetadataSearchMatchCopyWith<$Res> {
  factory _$MetadataSearchMatchCopyWith(_MetadataSearchMatch value, $Res Function(_MetadataSearchMatch) _then) = __$MetadataSearchMatchCopyWithImpl;
@override @useResult
$Res call({
 String provider, String? sourceId, String? providerLabel, String? publisher, bool? explicit, bool? abridged, List<String> genres, List<String> tags, String? isbn, String? asin, String? publishedYear, Duration? runtime, String? title, String? subtitle, String? description, String? language, String? publicationDate, String? releaseDate, List<String> authors, List<String> narrators, List<SeriesReference> series, String? coverUrl
});




}
/// @nodoc
class __$MetadataSearchMatchCopyWithImpl<$Res>
    implements _$MetadataSearchMatchCopyWith<$Res> {
  __$MetadataSearchMatchCopyWithImpl(this._self, this._then);

  final _MetadataSearchMatch _self;
  final $Res Function(_MetadataSearchMatch) _then;

/// Create a copy of MetadataSearchMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? sourceId = freezed,Object? providerLabel = freezed,Object? publisher = freezed,Object? explicit = freezed,Object? abridged = freezed,Object? genres = null,Object? tags = null,Object? isbn = freezed,Object? asin = freezed,Object? publishedYear = freezed,Object? runtime = freezed,Object? title = freezed,Object? subtitle = freezed,Object? description = freezed,Object? language = freezed,Object? publicationDate = freezed,Object? releaseDate = freezed,Object? authors = null,Object? narrators = null,Object? series = null,Object? coverUrl = freezed,}) {
  return _then(_MetadataSearchMatch(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,providerLabel: freezed == providerLabel ? _self.providerLabel : providerLabel // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,explicit: freezed == explicit ? _self.explicit : explicit // ignore: cast_nullable_to_non_nullable
as bool?,abridged: freezed == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isbn: freezed == isbn ? _self.isbn : isbn // ignore: cast_nullable_to_non_nullable
as String?,asin: freezed == asin ? _self.asin : asin // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,runtime: freezed == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as Duration?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,publicationDate: freezed == publicationDate ? _self.publicationDate : publicationDate // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesReference>,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
