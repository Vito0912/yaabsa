// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LibraryFacetValue {

 LibraryFacet get facet; String get key; String get name; bool get missing; int get bookCount;
/// Create a copy of LibraryFacetValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryFacetValueCopyWith<LibraryFacetValue> get copyWith => _$LibraryFacetValueCopyWithImpl<LibraryFacetValue>(this as LibraryFacetValue, _$identity);

  /// Serializes this LibraryFacetValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryFacetValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFacetValue&&(identical(other.facet, _this.facet) || other.facet == _this.facet)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.missing, _this.missing) || other.missing == _this.missing)&&(identical(other.bookCount, _this.bookCount) || other.bookCount == _this.bookCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryFacetValue;
  return Object.hash(runtimeType,_this.facet,_this.key,_this.name,_this.missing,_this.bookCount);
}

@override
String toString() {
  final _this = this as LibraryFacetValue;
  return 'LibraryFacetValue(facet: ${_this.facet}, key: ${_this.key}, name: ${_this.name}, missing: ${_this.missing}, bookCount: ${_this.bookCount})';
}


}

/// @nodoc
abstract mixin class $LibraryFacetValueCopyWith<$Res>  {
  factory $LibraryFacetValueCopyWith(LibraryFacetValue value, $Res Function(LibraryFacetValue) _then) = _$LibraryFacetValueCopyWithImpl;
@useResult
$Res call({
 LibraryFacet facet, String key, String name, bool missing, int bookCount
});




}
/// @nodoc
class _$LibraryFacetValueCopyWithImpl<$Res>
    implements $LibraryFacetValueCopyWith<$Res> {
  _$LibraryFacetValueCopyWithImpl(this._self, this._then);

  final LibraryFacetValue _self;
  final $Res Function(LibraryFacetValue) _then;

/// Create a copy of LibraryFacetValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? facet = null,Object? key = null,Object? name = null,Object? missing = null,Object? bookCount = null,}) {
  return _then(LibraryFacetValue(
facet: null == facet ? _self.facet : facet // ignore: cast_nullable_to_non_nullable
as LibraryFacet,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as bool,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryFacetValue].
extension LibraryFacetValuePatterns on LibraryFacetValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryFacetValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryFacetValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryFacetValue value)  $default,){
final _that = this;
switch (_that) {
case _LibraryFacetValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryFacetValue value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryFacetValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LibraryFacet facet,  String key,  String name,  bool missing,  int bookCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryFacetValue() when $default != null:
return $default(_that.facet,_that.key,_that.name,_that.missing,_that.bookCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LibraryFacet facet,  String key,  String name,  bool missing,  int bookCount)  $default,) {final _that = this;
switch (_that) {
case _LibraryFacetValue():
return $default(_that.facet,_that.key,_that.name,_that.missing,_that.bookCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LibraryFacet facet,  String key,  String name,  bool missing,  int bookCount)?  $default,) {final _that = this;
switch (_that) {
case _LibraryFacetValue() when $default != null:
return $default(_that.facet,_that.key,_that.name,_that.missing,_that.bookCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryFacetValue implements LibraryFacetValue {
  const _LibraryFacetValue({required this.facet, required this.key, required this.name, this.missing = false, this.bookCount = 0});
  factory _LibraryFacetValue.fromJson(Map<String, dynamic> json) => _$LibraryFacetValueFromJson(json);

@override final  LibraryFacet facet;
@override final  String key;
@override final  String name;
@override@JsonKey() final  bool missing;
@override@JsonKey() final  int bookCount;

/// Create a copy of LibraryFacetValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryFacetValueCopyWith<_LibraryFacetValue> get copyWith => __$LibraryFacetValueCopyWithImpl<_LibraryFacetValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryFacetValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryFacetValue&&(identical(other.facet, facet) || other.facet == facet)&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.missing, missing) || other.missing == missing)&&(identical(other.bookCount, bookCount) || other.bookCount == bookCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,facet,key,name,missing,bookCount);
}

@override
String toString() {
    return 'LibraryFacetValue(facet: $facet, key: $key, name: $name, missing: $missing, bookCount: $bookCount)';
}


}

/// @nodoc
abstract mixin class _$LibraryFacetValueCopyWith<$Res> implements $LibraryFacetValueCopyWith<$Res> {
  factory _$LibraryFacetValueCopyWith(_LibraryFacetValue value, $Res Function(_LibraryFacetValue) _then) = __$LibraryFacetValueCopyWithImpl;
@override @useResult
$Res call({
 LibraryFacet facet, String key, String name, bool missing, int bookCount
});




}
/// @nodoc
class __$LibraryFacetValueCopyWithImpl<$Res>
    implements _$LibraryFacetValueCopyWith<$Res> {
  __$LibraryFacetValueCopyWithImpl(this._self, this._then);

  final _LibraryFacetValue _self;
  final $Res Function(_LibraryFacetValue) _then;

/// Create a copy of LibraryFacetValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? facet = null,Object? key = null,Object? name = null,Object? missing = null,Object? bookCount = null,}) {
  return _then(_LibraryFacetValue(
facet: null == facet ? _self.facet : facet // ignore: cast_nullable_to_non_nullable
as LibraryFacet,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as bool,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

LibraryFilter _$LibraryFilterFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'byGenre':
          return GenreLibraryFilter.fromJson(
            json
          );
                case 'byTag':
          return TagLibraryFilter.fromJson(
            json
          );
                case 'byCreator':
          return CreatorLibraryFilter.fromJson(
            json
          );
                case 'bySeries':
          return SeriesLibraryFilter.fromJson(
            json
          );
                case 'byNarrator':
          return NarratorLibraryFilter.fromJson(
            json
          );
                case 'byLanguage':
          return LanguageLibraryFilter.fromJson(
            json
          );
                case 'byProgress':
          return ProgressLibraryFilter.fromJson(
            json
          );
                case 'byMissing':
          return MissingLibraryFilter.fromJson(
            json
          );
                case 'byTracks':
          return TracksLibraryFilter.fromJson(
            json
          );
                case 'feedOpen':
          return FeedOpenLibraryFilter.fromJson(
            json
          );
                case 'issues':
          return IssuesLibraryFilter.fromJson(
            json
          );
                case 'rawFallback':
          return RawFallbackLibraryFilter.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'LibraryFilter',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$LibraryFilter {



  /// Serializes this LibraryFilter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFilter);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LibraryFilter()';
}


}

/// @nodoc
class $LibraryFilterCopyWith<$Res>  {
$LibraryFilterCopyWith(LibraryFilter _, $Res Function(LibraryFilter) __);
}


/// Adds pattern-matching-related methods to [LibraryFilter].
extension LibraryFilterPatterns on LibraryFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GenreLibraryFilter value)?  byGenre,TResult Function( TagLibraryFilter value)?  byTag,TResult Function( CreatorLibraryFilter value)?  byCreator,TResult Function( SeriesLibraryFilter value)?  bySeries,TResult Function( NarratorLibraryFilter value)?  byNarrator,TResult Function( LanguageLibraryFilter value)?  byLanguage,TResult Function( ProgressLibraryFilter value)?  byProgress,TResult Function( MissingLibraryFilter value)?  byMissing,TResult Function( TracksLibraryFilter value)?  byTracks,TResult Function( FeedOpenLibraryFilter value)?  feedOpen,TResult Function( IssuesLibraryFilter value)?  issues,TResult Function( RawFallbackLibraryFilter value)?  rawFallback,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GenreLibraryFilter() when byGenre != null:
return byGenre(_that);case TagLibraryFilter() when byTag != null:
return byTag(_that);case CreatorLibraryFilter() when byCreator != null:
return byCreator(_that);case SeriesLibraryFilter() when bySeries != null:
return bySeries(_that);case NarratorLibraryFilter() when byNarrator != null:
return byNarrator(_that);case LanguageLibraryFilter() when byLanguage != null:
return byLanguage(_that);case ProgressLibraryFilter() when byProgress != null:
return byProgress(_that);case MissingLibraryFilter() when byMissing != null:
return byMissing(_that);case TracksLibraryFilter() when byTracks != null:
return byTracks(_that);case FeedOpenLibraryFilter() when feedOpen != null:
return feedOpen(_that);case IssuesLibraryFilter() when issues != null:
return issues(_that);case RawFallbackLibraryFilter() when rawFallback != null:
return rawFallback(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GenreLibraryFilter value)  byGenre,required TResult Function( TagLibraryFilter value)  byTag,required TResult Function( CreatorLibraryFilter value)  byCreator,required TResult Function( SeriesLibraryFilter value)  bySeries,required TResult Function( NarratorLibraryFilter value)  byNarrator,required TResult Function( LanguageLibraryFilter value)  byLanguage,required TResult Function( ProgressLibraryFilter value)  byProgress,required TResult Function( MissingLibraryFilter value)  byMissing,required TResult Function( TracksLibraryFilter value)  byTracks,required TResult Function( FeedOpenLibraryFilter value)  feedOpen,required TResult Function( IssuesLibraryFilter value)  issues,required TResult Function( RawFallbackLibraryFilter value)  rawFallback,}){
final _that = this;
switch (_that) {
case GenreLibraryFilter():
return byGenre(_that);case TagLibraryFilter():
return byTag(_that);case CreatorLibraryFilter():
return byCreator(_that);case SeriesLibraryFilter():
return bySeries(_that);case NarratorLibraryFilter():
return byNarrator(_that);case LanguageLibraryFilter():
return byLanguage(_that);case ProgressLibraryFilter():
return byProgress(_that);case MissingLibraryFilter():
return byMissing(_that);case TracksLibraryFilter():
return byTracks(_that);case FeedOpenLibraryFilter():
return feedOpen(_that);case IssuesLibraryFilter():
return issues(_that);case RawFallbackLibraryFilter():
return rawFallback(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GenreLibraryFilter value)?  byGenre,TResult? Function( TagLibraryFilter value)?  byTag,TResult? Function( CreatorLibraryFilter value)?  byCreator,TResult? Function( SeriesLibraryFilter value)?  bySeries,TResult? Function( NarratorLibraryFilter value)?  byNarrator,TResult? Function( LanguageLibraryFilter value)?  byLanguage,TResult? Function( ProgressLibraryFilter value)?  byProgress,TResult? Function( MissingLibraryFilter value)?  byMissing,TResult? Function( TracksLibraryFilter value)?  byTracks,TResult? Function( FeedOpenLibraryFilter value)?  feedOpen,TResult? Function( IssuesLibraryFilter value)?  issues,TResult? Function( RawFallbackLibraryFilter value)?  rawFallback,}){
final _that = this;
switch (_that) {
case GenreLibraryFilter() when byGenre != null:
return byGenre(_that);case TagLibraryFilter() when byTag != null:
return byTag(_that);case CreatorLibraryFilter() when byCreator != null:
return byCreator(_that);case SeriesLibraryFilter() when bySeries != null:
return bySeries(_that);case NarratorLibraryFilter() when byNarrator != null:
return byNarrator(_that);case LanguageLibraryFilter() when byLanguage != null:
return byLanguage(_that);case ProgressLibraryFilter() when byProgress != null:
return byProgress(_that);case MissingLibraryFilter() when byMissing != null:
return byMissing(_that);case TracksLibraryFilter() when byTracks != null:
return byTracks(_that);case FeedOpenLibraryFilter() when feedOpen != null:
return feedOpen(_that);case IssuesLibraryFilter() when issues != null:
return issues(_that);case RawFallbackLibraryFilter() when rawFallback != null:
return rawFallback(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String genre)?  byGenre,TResult Function( String tag)?  byTag,TResult Function( String creatorIdOrName)?  byCreator,TResult Function( String seriesIdOrName)?  bySeries,TResult Function( String narrator)?  byNarrator,TResult Function( String language)?  byLanguage,TResult Function( ProgressFilterValue progress)?  byProgress,TResult Function( LibraryMissingField field)?  byMissing,TResult Function( LibraryTracksMode mode)?  byTracks,TResult Function()?  feedOpen,TResult Function()?  issues,TResult Function( String rawExpression)?  rawFallback,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GenreLibraryFilter() when byGenre != null:
return byGenre(_that.genre);case TagLibraryFilter() when byTag != null:
return byTag(_that.tag);case CreatorLibraryFilter() when byCreator != null:
return byCreator(_that.creatorIdOrName);case SeriesLibraryFilter() when bySeries != null:
return bySeries(_that.seriesIdOrName);case NarratorLibraryFilter() when byNarrator != null:
return byNarrator(_that.narrator);case LanguageLibraryFilter() when byLanguage != null:
return byLanguage(_that.language);case ProgressLibraryFilter() when byProgress != null:
return byProgress(_that.progress);case MissingLibraryFilter() when byMissing != null:
return byMissing(_that.field);case TracksLibraryFilter() when byTracks != null:
return byTracks(_that.mode);case FeedOpenLibraryFilter() when feedOpen != null:
return feedOpen();case IssuesLibraryFilter() when issues != null:
return issues();case RawFallbackLibraryFilter() when rawFallback != null:
return rawFallback(_that.rawExpression);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String genre)  byGenre,required TResult Function( String tag)  byTag,required TResult Function( String creatorIdOrName)  byCreator,required TResult Function( String seriesIdOrName)  bySeries,required TResult Function( String narrator)  byNarrator,required TResult Function( String language)  byLanguage,required TResult Function( ProgressFilterValue progress)  byProgress,required TResult Function( LibraryMissingField field)  byMissing,required TResult Function( LibraryTracksMode mode)  byTracks,required TResult Function()  feedOpen,required TResult Function()  issues,required TResult Function( String rawExpression)  rawFallback,}) {final _that = this;
switch (_that) {
case GenreLibraryFilter():
return byGenre(_that.genre);case TagLibraryFilter():
return byTag(_that.tag);case CreatorLibraryFilter():
return byCreator(_that.creatorIdOrName);case SeriesLibraryFilter():
return bySeries(_that.seriesIdOrName);case NarratorLibraryFilter():
return byNarrator(_that.narrator);case LanguageLibraryFilter():
return byLanguage(_that.language);case ProgressLibraryFilter():
return byProgress(_that.progress);case MissingLibraryFilter():
return byMissing(_that.field);case TracksLibraryFilter():
return byTracks(_that.mode);case FeedOpenLibraryFilter():
return feedOpen();case IssuesLibraryFilter():
return issues();case RawFallbackLibraryFilter():
return rawFallback(_that.rawExpression);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String genre)?  byGenre,TResult? Function( String tag)?  byTag,TResult? Function( String creatorIdOrName)?  byCreator,TResult? Function( String seriesIdOrName)?  bySeries,TResult? Function( String narrator)?  byNarrator,TResult? Function( String language)?  byLanguage,TResult? Function( ProgressFilterValue progress)?  byProgress,TResult? Function( LibraryMissingField field)?  byMissing,TResult? Function( LibraryTracksMode mode)?  byTracks,TResult? Function()?  feedOpen,TResult? Function()?  issues,TResult? Function( String rawExpression)?  rawFallback,}) {final _that = this;
switch (_that) {
case GenreLibraryFilter() when byGenre != null:
return byGenre(_that.genre);case TagLibraryFilter() when byTag != null:
return byTag(_that.tag);case CreatorLibraryFilter() when byCreator != null:
return byCreator(_that.creatorIdOrName);case SeriesLibraryFilter() when bySeries != null:
return bySeries(_that.seriesIdOrName);case NarratorLibraryFilter() when byNarrator != null:
return byNarrator(_that.narrator);case LanguageLibraryFilter() when byLanguage != null:
return byLanguage(_that.language);case ProgressLibraryFilter() when byProgress != null:
return byProgress(_that.progress);case MissingLibraryFilter() when byMissing != null:
return byMissing(_that.field);case TracksLibraryFilter() when byTracks != null:
return byTracks(_that.mode);case FeedOpenLibraryFilter() when feedOpen != null:
return feedOpen();case IssuesLibraryFilter() when issues != null:
return issues();case RawFallbackLibraryFilter() when rawFallback != null:
return rawFallback(_that.rawExpression);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class GenreLibraryFilter implements LibraryFilter {
  const GenreLibraryFilter(this.genre, { String? $type}): $type = $type ?? 'byGenre';
  factory GenreLibraryFilter.fromJson(Map<String, dynamic> json) => _$GenreLibraryFilterFromJson(json);

 final  String genre;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenreLibraryFilterCopyWith<GenreLibraryFilter> get copyWith => _$GenreLibraryFilterCopyWithImpl<GenreLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenreLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GenreLibraryFilter&&(identical(other.genre, genre) || other.genre == genre));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,genre);
}

@override
String toString() {
    return 'LibraryFilter.byGenre(genre: $genre)';
}


}

/// @nodoc
abstract mixin class $GenreLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $GenreLibraryFilterCopyWith(GenreLibraryFilter value, $Res Function(GenreLibraryFilter) _then) = _$GenreLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String genre
});




}
/// @nodoc
class _$GenreLibraryFilterCopyWithImpl<$Res>
    implements $GenreLibraryFilterCopyWith<$Res> {
  _$GenreLibraryFilterCopyWithImpl(this._self, this._then);

  final GenreLibraryFilter _self;
  final $Res Function(GenreLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? genre = null,}) {
  return _then(GenreLibraryFilter(
null == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class TagLibraryFilter implements LibraryFilter {
  const TagLibraryFilter(this.tag, { String? $type}): $type = $type ?? 'byTag';
  factory TagLibraryFilter.fromJson(Map<String, dynamic> json) => _$TagLibraryFilterFromJson(json);

 final  String tag;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagLibraryFilterCopyWith<TagLibraryFilter> get copyWith => _$TagLibraryFilterCopyWithImpl<TagLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TagLibraryFilter&&(identical(other.tag, tag) || other.tag == tag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tag);
}

@override
String toString() {
    return 'LibraryFilter.byTag(tag: $tag)';
}


}

/// @nodoc
abstract mixin class $TagLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $TagLibraryFilterCopyWith(TagLibraryFilter value, $Res Function(TagLibraryFilter) _then) = _$TagLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String tag
});




}
/// @nodoc
class _$TagLibraryFilterCopyWithImpl<$Res>
    implements $TagLibraryFilterCopyWith<$Res> {
  _$TagLibraryFilterCopyWithImpl(this._self, this._then);

  final TagLibraryFilter _self;
  final $Res Function(TagLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tag = null,}) {
  return _then(TagLibraryFilter(
null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CreatorLibraryFilter implements LibraryFilter {
  const CreatorLibraryFilter(this.creatorIdOrName, { String? $type}): $type = $type ?? 'byCreator';
  factory CreatorLibraryFilter.fromJson(Map<String, dynamic> json) => _$CreatorLibraryFilterFromJson(json);

 final  String creatorIdOrName;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorLibraryFilterCopyWith<CreatorLibraryFilter> get copyWith => _$CreatorLibraryFilterCopyWithImpl<CreatorLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorLibraryFilter&&(identical(other.creatorIdOrName, creatorIdOrName) || other.creatorIdOrName == creatorIdOrName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,creatorIdOrName);
}

@override
String toString() {
    return 'LibraryFilter.byCreator(creatorIdOrName: $creatorIdOrName)';
}


}

/// @nodoc
abstract mixin class $CreatorLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $CreatorLibraryFilterCopyWith(CreatorLibraryFilter value, $Res Function(CreatorLibraryFilter) _then) = _$CreatorLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String creatorIdOrName
});




}
/// @nodoc
class _$CreatorLibraryFilterCopyWithImpl<$Res>
    implements $CreatorLibraryFilterCopyWith<$Res> {
  _$CreatorLibraryFilterCopyWithImpl(this._self, this._then);

  final CreatorLibraryFilter _self;
  final $Res Function(CreatorLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? creatorIdOrName = null,}) {
  return _then(CreatorLibraryFilter(
null == creatorIdOrName ? _self.creatorIdOrName : creatorIdOrName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SeriesLibraryFilter implements LibraryFilter {
  const SeriesLibraryFilter(this.seriesIdOrName, { String? $type}): $type = $type ?? 'bySeries';
  factory SeriesLibraryFilter.fromJson(Map<String, dynamic> json) => _$SeriesLibraryFilterFromJson(json);

 final  String seriesIdOrName;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesLibraryFilterCopyWith<SeriesLibraryFilter> get copyWith => _$SeriesLibraryFilterCopyWithImpl<SeriesLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesLibraryFilter&&(identical(other.seriesIdOrName, seriesIdOrName) || other.seriesIdOrName == seriesIdOrName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,seriesIdOrName);
}

@override
String toString() {
    return 'LibraryFilter.bySeries(seriesIdOrName: $seriesIdOrName)';
}


}

/// @nodoc
abstract mixin class $SeriesLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $SeriesLibraryFilterCopyWith(SeriesLibraryFilter value, $Res Function(SeriesLibraryFilter) _then) = _$SeriesLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String seriesIdOrName
});




}
/// @nodoc
class _$SeriesLibraryFilterCopyWithImpl<$Res>
    implements $SeriesLibraryFilterCopyWith<$Res> {
  _$SeriesLibraryFilterCopyWithImpl(this._self, this._then);

  final SeriesLibraryFilter _self;
  final $Res Function(SeriesLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seriesIdOrName = null,}) {
  return _then(SeriesLibraryFilter(
null == seriesIdOrName ? _self.seriesIdOrName : seriesIdOrName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class NarratorLibraryFilter implements LibraryFilter {
  const NarratorLibraryFilter(this.narrator, { String? $type}): $type = $type ?? 'byNarrator';
  factory NarratorLibraryFilter.fromJson(Map<String, dynamic> json) => _$NarratorLibraryFilterFromJson(json);

 final  String narrator;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarratorLibraryFilterCopyWith<NarratorLibraryFilter> get copyWith => _$NarratorLibraryFilterCopyWithImpl<NarratorLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NarratorLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NarratorLibraryFilter&&(identical(other.narrator, narrator) || other.narrator == narrator));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,narrator);
}

@override
String toString() {
    return 'LibraryFilter.byNarrator(narrator: $narrator)';
}


}

/// @nodoc
abstract mixin class $NarratorLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $NarratorLibraryFilterCopyWith(NarratorLibraryFilter value, $Res Function(NarratorLibraryFilter) _then) = _$NarratorLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String narrator
});




}
/// @nodoc
class _$NarratorLibraryFilterCopyWithImpl<$Res>
    implements $NarratorLibraryFilterCopyWith<$Res> {
  _$NarratorLibraryFilterCopyWithImpl(this._self, this._then);

  final NarratorLibraryFilter _self;
  final $Res Function(NarratorLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? narrator = null,}) {
  return _then(NarratorLibraryFilter(
null == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class LanguageLibraryFilter implements LibraryFilter {
  const LanguageLibraryFilter(this.language, { String? $type}): $type = $type ?? 'byLanguage';
  factory LanguageLibraryFilter.fromJson(Map<String, dynamic> json) => _$LanguageLibraryFilterFromJson(json);

 final  String language;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageLibraryFilterCopyWith<LanguageLibraryFilter> get copyWith => _$LanguageLibraryFilterCopyWithImpl<LanguageLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageLibraryFilter&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,language);
}

@override
String toString() {
    return 'LibraryFilter.byLanguage(language: $language)';
}


}

/// @nodoc
abstract mixin class $LanguageLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $LanguageLibraryFilterCopyWith(LanguageLibraryFilter value, $Res Function(LanguageLibraryFilter) _then) = _$LanguageLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String language
});




}
/// @nodoc
class _$LanguageLibraryFilterCopyWithImpl<$Res>
    implements $LanguageLibraryFilterCopyWith<$Res> {
  _$LanguageLibraryFilterCopyWithImpl(this._self, this._then);

  final LanguageLibraryFilter _self;
  final $Res Function(LanguageLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? language = null,}) {
  return _then(LanguageLibraryFilter(
null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ProgressLibraryFilter implements LibraryFilter {
  const ProgressLibraryFilter(this.progress, { String? $type}): $type = $type ?? 'byProgress';
  factory ProgressLibraryFilter.fromJson(Map<String, dynamic> json) => _$ProgressLibraryFilterFromJson(json);

 final  ProgressFilterValue progress;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressLibraryFilterCopyWith<ProgressLibraryFilter> get copyWith => _$ProgressLibraryFilterCopyWithImpl<ProgressLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressLibraryFilter&&(identical(other.progress, progress) || other.progress == progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,progress);
}

@override
String toString() {
    return 'LibraryFilter.byProgress(progress: $progress)';
}


}

/// @nodoc
abstract mixin class $ProgressLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $ProgressLibraryFilterCopyWith(ProgressLibraryFilter value, $Res Function(ProgressLibraryFilter) _then) = _$ProgressLibraryFilterCopyWithImpl;
@useResult
$Res call({
 ProgressFilterValue progress
});




}
/// @nodoc
class _$ProgressLibraryFilterCopyWithImpl<$Res>
    implements $ProgressLibraryFilterCopyWith<$Res> {
  _$ProgressLibraryFilterCopyWithImpl(this._self, this._then);

  final ProgressLibraryFilter _self;
  final $Res Function(ProgressLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? progress = null,}) {
  return _then(ProgressLibraryFilter(
null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ProgressFilterValue,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MissingLibraryFilter implements LibraryFilter {
  const MissingLibraryFilter(this.field, { String? $type}): $type = $type ?? 'byMissing';
  factory MissingLibraryFilter.fromJson(Map<String, dynamic> json) => _$MissingLibraryFilterFromJson(json);

 final  LibraryMissingField field;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MissingLibraryFilterCopyWith<MissingLibraryFilter> get copyWith => _$MissingLibraryFilterCopyWithImpl<MissingLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MissingLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MissingLibraryFilter&&(identical(other.field, field) || other.field == field));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,field);
}

@override
String toString() {
    return 'LibraryFilter.byMissing(field: $field)';
}


}

/// @nodoc
abstract mixin class $MissingLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $MissingLibraryFilterCopyWith(MissingLibraryFilter value, $Res Function(MissingLibraryFilter) _then) = _$MissingLibraryFilterCopyWithImpl;
@useResult
$Res call({
 LibraryMissingField field
});




}
/// @nodoc
class _$MissingLibraryFilterCopyWithImpl<$Res>
    implements $MissingLibraryFilterCopyWith<$Res> {
  _$MissingLibraryFilterCopyWithImpl(this._self, this._then);

  final MissingLibraryFilter _self;
  final $Res Function(MissingLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,}) {
  return _then(MissingLibraryFilter(
null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as LibraryMissingField,
  ));
}


}

/// @nodoc
@JsonSerializable()

class TracksLibraryFilter implements LibraryFilter {
  const TracksLibraryFilter(this.mode, { String? $type}): $type = $type ?? 'byTracks';
  factory TracksLibraryFilter.fromJson(Map<String, dynamic> json) => _$TracksLibraryFilterFromJson(json);

 final  LibraryTracksMode mode;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TracksLibraryFilterCopyWith<TracksLibraryFilter> get copyWith => _$TracksLibraryFilterCopyWithImpl<TracksLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TracksLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TracksLibraryFilter&&(identical(other.mode, mode) || other.mode == mode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'LibraryFilter.byTracks(mode: $mode)';
}


}

/// @nodoc
abstract mixin class $TracksLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $TracksLibraryFilterCopyWith(TracksLibraryFilter value, $Res Function(TracksLibraryFilter) _then) = _$TracksLibraryFilterCopyWithImpl;
@useResult
$Res call({
 LibraryTracksMode mode
});




}
/// @nodoc
class _$TracksLibraryFilterCopyWithImpl<$Res>
    implements $TracksLibraryFilterCopyWith<$Res> {
  _$TracksLibraryFilterCopyWithImpl(this._self, this._then);

  final TracksLibraryFilter _self;
  final $Res Function(TracksLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(TracksLibraryFilter(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as LibraryTracksMode,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FeedOpenLibraryFilter implements LibraryFilter {
  const FeedOpenLibraryFilter({ String? $type}): $type = $type ?? 'feedOpen';
  factory FeedOpenLibraryFilter.fromJson(Map<String, dynamic> json) => _$FeedOpenLibraryFilterFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$FeedOpenLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedOpenLibraryFilter);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LibraryFilter.feedOpen()';
}


}




/// @nodoc
@JsonSerializable()

class IssuesLibraryFilter implements LibraryFilter {
  const IssuesLibraryFilter({ String? $type}): $type = $type ?? 'issues';
  factory IssuesLibraryFilter.fromJson(Map<String, dynamic> json) => _$IssuesLibraryFilterFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$IssuesLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IssuesLibraryFilter);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LibraryFilter.issues()';
}


}




/// @nodoc
@JsonSerializable()

class RawFallbackLibraryFilter implements LibraryFilter {
  const RawFallbackLibraryFilter(this.rawExpression, { String? $type}): $type = $type ?? 'rawFallback';
  factory RawFallbackLibraryFilter.fromJson(Map<String, dynamic> json) => _$RawFallbackLibraryFilterFromJson(json);

 final  String rawExpression;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RawFallbackLibraryFilterCopyWith<RawFallbackLibraryFilter> get copyWith => _$RawFallbackLibraryFilterCopyWithImpl<RawFallbackLibraryFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RawFallbackLibraryFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RawFallbackLibraryFilter&&(identical(other.rawExpression, rawExpression) || other.rawExpression == rawExpression));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rawExpression);
}

@override
String toString() {
    return 'LibraryFilter.rawFallback(rawExpression: $rawExpression)';
}


}

/// @nodoc
abstract mixin class $RawFallbackLibraryFilterCopyWith<$Res> implements $LibraryFilterCopyWith<$Res> {
  factory $RawFallbackLibraryFilterCopyWith(RawFallbackLibraryFilter value, $Res Function(RawFallbackLibraryFilter) _then) = _$RawFallbackLibraryFilterCopyWithImpl;
@useResult
$Res call({
 String rawExpression
});




}
/// @nodoc
class _$RawFallbackLibraryFilterCopyWithImpl<$Res>
    implements $RawFallbackLibraryFilterCopyWith<$Res> {
  _$RawFallbackLibraryFilterCopyWithImpl(this._self, this._then);

  final RawFallbackLibraryFilter _self;
  final $Res Function(RawFallbackLibraryFilter) _then;

/// Create a copy of LibraryFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rawExpression = null,}) {
  return _then(RawFallbackLibraryFilter(
null == rawExpression ? _self.rawExpression : rawExpression // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LibraryItemsQuery {

 String get libraryId; int get page; int get limit; String? get cursor; LibrarySortField? get sort; bool get descending; LibraryFilter? get filter; ShelfRuleNode? get rules; List<LibraryFacetValue> get facets; bool get collapseSeries; String? get searchQuery;
/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryItemsQueryCopyWith<LibraryItemsQuery> get copyWith => _$LibraryItemsQueryCopyWithImpl<LibraryItemsQuery>(this as LibraryItemsQuery, _$identity);

  /// Serializes this LibraryItemsQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryItemsQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryItemsQuery&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.descending, _this.descending) || other.descending == _this.descending)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.rules, _this.rules) || other.rules == _this.rules)&&const DeepCollectionEquality().equals(other.facets, _this.facets)&&(identical(other.collapseSeries, _this.collapseSeries) || other.collapseSeries == _this.collapseSeries)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryItemsQuery;
  return Object.hash(runtimeType,_this.libraryId,_this.page,_this.limit,_this.cursor,_this.sort,_this.descending,_this.filter,_this.rules,const DeepCollectionEquality().hash(_this.facets),_this.collapseSeries,_this.searchQuery);
}

@override
String toString() {
  final _this = this as LibraryItemsQuery;
  return 'LibraryItemsQuery(libraryId: ${_this.libraryId}, page: ${_this.page}, limit: ${_this.limit}, cursor: ${_this.cursor}, sort: ${_this.sort}, descending: ${_this.descending}, filter: ${_this.filter}, rules: ${_this.rules}, facets: ${_this.facets}, collapseSeries: ${_this.collapseSeries}, searchQuery: ${_this.searchQuery})';
}


}

/// @nodoc
abstract mixin class $LibraryItemsQueryCopyWith<$Res>  {
  factory $LibraryItemsQueryCopyWith(LibraryItemsQuery value, $Res Function(LibraryItemsQuery) _then) = _$LibraryItemsQueryCopyWithImpl;
@useResult
$Res call({
 String libraryId, int page, int limit, String? cursor, LibrarySortField? sort, bool descending, LibraryFilter? filter, ShelfRuleNode? rules, List<LibraryFacetValue> facets, bool collapseSeries, String? searchQuery
});


$LibraryFilterCopyWith<$Res>? get filter;$ShelfRuleNodeCopyWith<$Res>? get rules;

}
/// @nodoc
class _$LibraryItemsQueryCopyWithImpl<$Res>
    implements $LibraryItemsQueryCopyWith<$Res> {
  _$LibraryItemsQueryCopyWithImpl(this._self, this._then);

  final LibraryItemsQuery _self;
  final $Res Function(LibraryItemsQuery) _then;

/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = null,Object? page = null,Object? limit = null,Object? cursor = freezed,Object? sort = freezed,Object? descending = null,Object? filter = freezed,Object? rules = freezed,Object? facets = null,Object? collapseSeries = null,Object? searchQuery = freezed,}) {
  return _then(LibraryItemsQuery(
libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as LibrarySortField?,descending: null == descending ? _self.descending : descending // ignore: cast_nullable_to_non_nullable
as bool,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as LibraryFilter?,rules: freezed == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as ShelfRuleNode?,facets: null == facets ? _self.facets : facets // ignore: cast_nullable_to_non_nullable
as List<LibraryFacetValue>,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $LibraryFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfRuleNodeCopyWith<$Res>? get rules {
    if (_self.rules == null) {
    return null;
  }

  return $ShelfRuleNodeCopyWith<$Res>(_self.rules!, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryItemsQuery].
extension LibraryItemsQueryPatterns on LibraryItemsQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryItemsQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryItemsQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryItemsQuery value)  $default,){
final _that = this;
switch (_that) {
case _LibraryItemsQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryItemsQuery value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryItemsQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String libraryId,  int page,  int limit,  String? cursor,  LibrarySortField? sort,  bool descending,  LibraryFilter? filter,  ShelfRuleNode? rules,  List<LibraryFacetValue> facets,  bool collapseSeries,  String? searchQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryItemsQuery() when $default != null:
return $default(_that.libraryId,_that.page,_that.limit,_that.cursor,_that.sort,_that.descending,_that.filter,_that.rules,_that.facets,_that.collapseSeries,_that.searchQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String libraryId,  int page,  int limit,  String? cursor,  LibrarySortField? sort,  bool descending,  LibraryFilter? filter,  ShelfRuleNode? rules,  List<LibraryFacetValue> facets,  bool collapseSeries,  String? searchQuery)  $default,) {final _that = this;
switch (_that) {
case _LibraryItemsQuery():
return $default(_that.libraryId,_that.page,_that.limit,_that.cursor,_that.sort,_that.descending,_that.filter,_that.rules,_that.facets,_that.collapseSeries,_that.searchQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String libraryId,  int page,  int limit,  String? cursor,  LibrarySortField? sort,  bool descending,  LibraryFilter? filter,  ShelfRuleNode? rules,  List<LibraryFacetValue> facets,  bool collapseSeries,  String? searchQuery)?  $default,) {final _that = this;
switch (_that) {
case _LibraryItemsQuery() when $default != null:
return $default(_that.libraryId,_that.page,_that.limit,_that.cursor,_that.sort,_that.descending,_that.filter,_that.rules,_that.facets,_that.collapseSeries,_that.searchQuery);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryItemsQuery implements LibraryItemsQuery {
  const _LibraryItemsQuery({required this.libraryId, this.page = 0, this.limit = 50, this.cursor, this.sort, this.descending = false, this.filter, this.rules,  List<LibraryFacetValue> facets = const <LibraryFacetValue>[], this.collapseSeries = false, this.searchQuery}): _facets = facets;
  factory _LibraryItemsQuery.fromJson(Map<String, dynamic> json) => _$LibraryItemsQueryFromJson(json);

@override final  String libraryId;
@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;
@override final  String? cursor;
@override final  LibrarySortField? sort;
@override@JsonKey() final  bool descending;
@override final  LibraryFilter? filter;
@override final  ShelfRuleNode? rules;
 final  List<LibraryFacetValue> _facets;
@override@JsonKey() List<LibraryFacetValue> get facets {
  if (_facets is EqualUnmodifiableListView) return _facets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_facets);
}

@override@JsonKey() final  bool collapseSeries;
@override final  String? searchQuery;

/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryItemsQueryCopyWith<_LibraryItemsQuery> get copyWith => __$LibraryItemsQueryCopyWithImpl<_LibraryItemsQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryItemsQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryItemsQuery&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.cursor, cursor) || other.cursor == cursor)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.descending, descending) || other.descending == descending)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.rules, rules) || other.rules == rules)&&const DeepCollectionEquality().equals(other.facets, _facets)&&(identical(other.collapseSeries, collapseSeries) || other.collapseSeries == collapseSeries)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,page,limit,cursor,sort,descending,filter,rules,const DeepCollectionEquality().hash(_facets),collapseSeries,searchQuery);
}

@override
String toString() {
    return 'LibraryItemsQuery(libraryId: $libraryId, page: $page, limit: $limit, cursor: $cursor, sort: $sort, descending: $descending, filter: $filter, rules: $rules, facets: $facets, collapseSeries: $collapseSeries, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class _$LibraryItemsQueryCopyWith<$Res> implements $LibraryItemsQueryCopyWith<$Res> {
  factory _$LibraryItemsQueryCopyWith(_LibraryItemsQuery value, $Res Function(_LibraryItemsQuery) _then) = __$LibraryItemsQueryCopyWithImpl;
@override @useResult
$Res call({
 String libraryId, int page, int limit, String? cursor, LibrarySortField? sort, bool descending, LibraryFilter? filter, ShelfRuleNode? rules, List<LibraryFacetValue> facets, bool collapseSeries, String? searchQuery
});


@override $LibraryFilterCopyWith<$Res>? get filter;@override $ShelfRuleNodeCopyWith<$Res>? get rules;

}
/// @nodoc
class __$LibraryItemsQueryCopyWithImpl<$Res>
    implements _$LibraryItemsQueryCopyWith<$Res> {
  __$LibraryItemsQueryCopyWithImpl(this._self, this._then);

  final _LibraryItemsQuery _self;
  final $Res Function(_LibraryItemsQuery) _then;

/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = null,Object? page = null,Object? limit = null,Object? cursor = freezed,Object? sort = freezed,Object? descending = null,Object? filter = freezed,Object? rules = freezed,Object? facets = null,Object? collapseSeries = null,Object? searchQuery = freezed,}) {
  return _then(_LibraryItemsQuery(
libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as LibrarySortField?,descending: null == descending ? _self.descending : descending // ignore: cast_nullable_to_non_nullable
as bool,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as LibraryFilter?,rules: freezed == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as ShelfRuleNode?,facets: null == facets ? _self._facets : facets // ignore: cast_nullable_to_non_nullable
as List<LibraryFacetValue>,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryFilterCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $LibraryFilterCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of LibraryItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShelfRuleNodeCopyWith<$Res>? get rules {
    if (_self.rules == null) {
    return null;
  }

  return $ShelfRuleNodeCopyWith<$Res>(_self.rules!, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// @nodoc
mixin _$CatalogEntitySummary {

 String get id; String get name; CatalogEntityKind get kind; String? get description; int? get itemCount; double? get totalDurationSeconds; int? get finishedItemCount; double? get listenedDurationSeconds; int? get addedAtEpochMs; int? get updatedAtEpochMs; CoverAsset? get image; List<CoverAsset> get previewCovers; List<String> get previewItemIds;
/// Create a copy of CatalogEntitySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogEntitySummaryCopyWith<CatalogEntitySummary> get copyWith => _$CatalogEntitySummaryCopyWithImpl<CatalogEntitySummary>(this as CatalogEntitySummary, _$identity);

  /// Serializes this CatalogEntitySummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogEntitySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogEntitySummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.totalDurationSeconds, _this.totalDurationSeconds) || other.totalDurationSeconds == _this.totalDurationSeconds)&&(identical(other.finishedItemCount, _this.finishedItemCount) || other.finishedItemCount == _this.finishedItemCount)&&(identical(other.listenedDurationSeconds, _this.listenedDurationSeconds) || other.listenedDurationSeconds == _this.listenedDurationSeconds)&&(identical(other.addedAtEpochMs, _this.addedAtEpochMs) || other.addedAtEpochMs == _this.addedAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs)&&(identical(other.image, _this.image) || other.image == _this.image)&&const DeepCollectionEquality().equals(other.previewCovers, _this.previewCovers)&&const DeepCollectionEquality().equals(other.previewItemIds, _this.previewItemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogEntitySummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.kind,_this.description,_this.itemCount,_this.totalDurationSeconds,_this.finishedItemCount,_this.listenedDurationSeconds,_this.addedAtEpochMs,_this.updatedAtEpochMs,_this.image,const DeepCollectionEquality().hash(_this.previewCovers),const DeepCollectionEquality().hash(_this.previewItemIds));
}

@override
String toString() {
  final _this = this as CatalogEntitySummary;
  return 'CatalogEntitySummary(id: ${_this.id}, name: ${_this.name}, kind: ${_this.kind}, description: ${_this.description}, itemCount: ${_this.itemCount}, totalDurationSeconds: ${_this.totalDurationSeconds}, finishedItemCount: ${_this.finishedItemCount}, listenedDurationSeconds: ${_this.listenedDurationSeconds}, addedAtEpochMs: ${_this.addedAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs}, image: ${_this.image}, previewCovers: ${_this.previewCovers}, previewItemIds: ${_this.previewItemIds})';
}


}

/// @nodoc
abstract mixin class $CatalogEntitySummaryCopyWith<$Res>  {
  factory $CatalogEntitySummaryCopyWith(CatalogEntitySummary value, $Res Function(CatalogEntitySummary) _then) = _$CatalogEntitySummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, CatalogEntityKind kind, String? description, int? itemCount, double? totalDurationSeconds, int? finishedItemCount, double? listenedDurationSeconds, int? addedAtEpochMs, int? updatedAtEpochMs, CoverAsset? image, List<CoverAsset> previewCovers, List<String> previewItemIds
});


$CoverAssetCopyWith<$Res>? get image;

}
/// @nodoc
class _$CatalogEntitySummaryCopyWithImpl<$Res>
    implements $CatalogEntitySummaryCopyWith<$Res> {
  _$CatalogEntitySummaryCopyWithImpl(this._self, this._then);

  final CatalogEntitySummary _self;
  final $Res Function(CatalogEntitySummary) _then;

/// Create a copy of CatalogEntitySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? description = freezed,Object? itemCount = freezed,Object? totalDurationSeconds = freezed,Object? finishedItemCount = freezed,Object? listenedDurationSeconds = freezed,Object? addedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? image = freezed,Object? previewCovers = null,Object? previewItemIds = null,}) {
  return _then(CatalogEntitySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CatalogEntityKind,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,itemCount: freezed == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int?,totalDurationSeconds: freezed == totalDurationSeconds ? _self.totalDurationSeconds : totalDurationSeconds // ignore: cast_nullable_to_non_nullable
as double?,finishedItemCount: freezed == finishedItemCount ? _self.finishedItemCount : finishedItemCount // ignore: cast_nullable_to_non_nullable
as int?,listenedDurationSeconds: freezed == listenedDurationSeconds ? _self.listenedDurationSeconds : listenedDurationSeconds // ignore: cast_nullable_to_non_nullable
as double?,addedAtEpochMs: freezed == addedAtEpochMs ? _self.addedAtEpochMs : addedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as CoverAsset?,previewCovers: null == previewCovers ? _self.previewCovers : previewCovers // ignore: cast_nullable_to_non_nullable
as List<CoverAsset>,previewItemIds: null == previewItemIds ? _self.previewItemIds : previewItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of CatalogEntitySummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogEntitySummary].
extension CatalogEntitySummaryPatterns on CatalogEntitySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogEntitySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogEntitySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogEntitySummary value)  $default,){
final _that = this;
switch (_that) {
case _CatalogEntitySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogEntitySummary value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogEntitySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  CatalogEntityKind kind,  String? description,  int? itemCount,  double? totalDurationSeconds,  int? finishedItemCount,  double? listenedDurationSeconds,  int? addedAtEpochMs,  int? updatedAtEpochMs,  CoverAsset? image,  List<CoverAsset> previewCovers,  List<String> previewItemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogEntitySummary() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.description,_that.itemCount,_that.totalDurationSeconds,_that.finishedItemCount,_that.listenedDurationSeconds,_that.addedAtEpochMs,_that.updatedAtEpochMs,_that.image,_that.previewCovers,_that.previewItemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  CatalogEntityKind kind,  String? description,  int? itemCount,  double? totalDurationSeconds,  int? finishedItemCount,  double? listenedDurationSeconds,  int? addedAtEpochMs,  int? updatedAtEpochMs,  CoverAsset? image,  List<CoverAsset> previewCovers,  List<String> previewItemIds)  $default,) {final _that = this;
switch (_that) {
case _CatalogEntitySummary():
return $default(_that.id,_that.name,_that.kind,_that.description,_that.itemCount,_that.totalDurationSeconds,_that.finishedItemCount,_that.listenedDurationSeconds,_that.addedAtEpochMs,_that.updatedAtEpochMs,_that.image,_that.previewCovers,_that.previewItemIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  CatalogEntityKind kind,  String? description,  int? itemCount,  double? totalDurationSeconds,  int? finishedItemCount,  double? listenedDurationSeconds,  int? addedAtEpochMs,  int? updatedAtEpochMs,  CoverAsset? image,  List<CoverAsset> previewCovers,  List<String> previewItemIds)?  $default,) {final _that = this;
switch (_that) {
case _CatalogEntitySummary() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.description,_that.itemCount,_that.totalDurationSeconds,_that.finishedItemCount,_that.listenedDurationSeconds,_that.addedAtEpochMs,_that.updatedAtEpochMs,_that.image,_that.previewCovers,_that.previewItemIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogEntitySummary implements CatalogEntitySummary {
  const _CatalogEntitySummary({required this.id, required this.name, this.kind = CatalogEntityKind.author, this.description, this.itemCount, this.totalDurationSeconds, this.finishedItemCount, this.listenedDurationSeconds, this.addedAtEpochMs, this.updatedAtEpochMs, this.image,  List<CoverAsset> previewCovers = const <CoverAsset>[],  List<String> previewItemIds = const <String>[]}): _previewCovers = previewCovers,_previewItemIds = previewItemIds;
  factory _CatalogEntitySummary.fromJson(Map<String, dynamic> json) => _$CatalogEntitySummaryFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  CatalogEntityKind kind;
@override final  String? description;
@override final  int? itemCount;
@override final  double? totalDurationSeconds;
@override final  int? finishedItemCount;
@override final  double? listenedDurationSeconds;
@override final  int? addedAtEpochMs;
@override final  int? updatedAtEpochMs;
@override final  CoverAsset? image;
 final  List<CoverAsset> _previewCovers;
@override@JsonKey() List<CoverAsset> get previewCovers {
  if (_previewCovers is EqualUnmodifiableListView) return _previewCovers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_previewCovers);
}

 final  List<String> _previewItemIds;
@override@JsonKey() List<String> get previewItemIds {
  if (_previewItemIds is EqualUnmodifiableListView) return _previewItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_previewItemIds);
}


/// Create a copy of CatalogEntitySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogEntitySummaryCopyWith<_CatalogEntitySummary> get copyWith => __$CatalogEntitySummaryCopyWithImpl<_CatalogEntitySummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogEntitySummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEntitySummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.description, description) || other.description == description)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.totalDurationSeconds, totalDurationSeconds) || other.totalDurationSeconds == totalDurationSeconds)&&(identical(other.finishedItemCount, finishedItemCount) || other.finishedItemCount == finishedItemCount)&&(identical(other.listenedDurationSeconds, listenedDurationSeconds) || other.listenedDurationSeconds == listenedDurationSeconds)&&(identical(other.addedAtEpochMs, addedAtEpochMs) || other.addedAtEpochMs == addedAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs)&&(identical(other.image, image) || other.image == image)&&const DeepCollectionEquality().equals(other.previewCovers, _previewCovers)&&const DeepCollectionEquality().equals(other.previewItemIds, _previewItemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,kind,description,itemCount,totalDurationSeconds,finishedItemCount,listenedDurationSeconds,addedAtEpochMs,updatedAtEpochMs,image,const DeepCollectionEquality().hash(_previewCovers),const DeepCollectionEquality().hash(_previewItemIds));
}

@override
String toString() {
    return 'CatalogEntitySummary(id: $id, name: $name, kind: $kind, description: $description, itemCount: $itemCount, totalDurationSeconds: $totalDurationSeconds, finishedItemCount: $finishedItemCount, listenedDurationSeconds: $listenedDurationSeconds, addedAtEpochMs: $addedAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs, image: $image, previewCovers: $previewCovers, previewItemIds: $previewItemIds)';
}


}

/// @nodoc
abstract mixin class _$CatalogEntitySummaryCopyWith<$Res> implements $CatalogEntitySummaryCopyWith<$Res> {
  factory _$CatalogEntitySummaryCopyWith(_CatalogEntitySummary value, $Res Function(_CatalogEntitySummary) _then) = __$CatalogEntitySummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, CatalogEntityKind kind, String? description, int? itemCount, double? totalDurationSeconds, int? finishedItemCount, double? listenedDurationSeconds, int? addedAtEpochMs, int? updatedAtEpochMs, CoverAsset? image, List<CoverAsset> previewCovers, List<String> previewItemIds
});


@override $CoverAssetCopyWith<$Res>? get image;

}
/// @nodoc
class __$CatalogEntitySummaryCopyWithImpl<$Res>
    implements _$CatalogEntitySummaryCopyWith<$Res> {
  __$CatalogEntitySummaryCopyWithImpl(this._self, this._then);

  final _CatalogEntitySummary _self;
  final $Res Function(_CatalogEntitySummary) _then;

/// Create a copy of CatalogEntitySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? description = freezed,Object? itemCount = freezed,Object? totalDurationSeconds = freezed,Object? finishedItemCount = freezed,Object? listenedDurationSeconds = freezed,Object? addedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? image = freezed,Object? previewCovers = null,Object? previewItemIds = null,}) {
  return _then(_CatalogEntitySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CatalogEntityKind,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,itemCount: freezed == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int?,totalDurationSeconds: freezed == totalDurationSeconds ? _self.totalDurationSeconds : totalDurationSeconds // ignore: cast_nullable_to_non_nullable
as double?,finishedItemCount: freezed == finishedItemCount ? _self.finishedItemCount : finishedItemCount // ignore: cast_nullable_to_non_nullable
as int?,listenedDurationSeconds: freezed == listenedDurationSeconds ? _self.listenedDurationSeconds : listenedDurationSeconds // ignore: cast_nullable_to_non_nullable
as double?,addedAtEpochMs: freezed == addedAtEpochMs ? _self.addedAtEpochMs : addedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as CoverAsset?,previewCovers: null == previewCovers ? _self._previewCovers : previewCovers // ignore: cast_nullable_to_non_nullable
as List<CoverAsset>,previewItemIds: null == previewItemIds ? _self._previewItemIds : previewItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of CatalogEntitySummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}
}


/// @nodoc
mixin _$LibraryFilterMetadata {

 List<CatalogEntitySummary> get authors; List<CatalogEntitySummary> get series; List<String> get genres; List<String> get tags; List<String> get narrators; List<String> get languages; List<String> get publishers; List<String> get publishedDecades; int get bookCount; int get authorCount; int get seriesCount; int get podcastCount; int get numIssues;
/// Create a copy of LibraryFilterMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryFilterMetadataCopyWith<LibraryFilterMetadata> get copyWith => _$LibraryFilterMetadataCopyWithImpl<LibraryFilterMetadata>(this as LibraryFilterMetadata, _$identity);

  /// Serializes this LibraryFilterMetadata to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryFilterMetadata;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFilterMetadata&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.publishers, _this.publishers)&&const DeepCollectionEquality().equals(other.publishedDecades, _this.publishedDecades)&&(identical(other.bookCount, _this.bookCount) || other.bookCount == _this.bookCount)&&(identical(other.authorCount, _this.authorCount) || other.authorCount == _this.authorCount)&&(identical(other.seriesCount, _this.seriesCount) || other.seriesCount == _this.seriesCount)&&(identical(other.podcastCount, _this.podcastCount) || other.podcastCount == _this.podcastCount)&&(identical(other.numIssues, _this.numIssues) || other.numIssues == _this.numIssues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryFilterMetadata;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.publishers),const DeepCollectionEquality().hash(_this.publishedDecades),_this.bookCount,_this.authorCount,_this.seriesCount,_this.podcastCount,_this.numIssues);
}

@override
String toString() {
  final _this = this as LibraryFilterMetadata;
  return 'LibraryFilterMetadata(authors: ${_this.authors}, series: ${_this.series}, genres: ${_this.genres}, tags: ${_this.tags}, narrators: ${_this.narrators}, languages: ${_this.languages}, publishers: ${_this.publishers}, publishedDecades: ${_this.publishedDecades}, bookCount: ${_this.bookCount}, authorCount: ${_this.authorCount}, seriesCount: ${_this.seriesCount}, podcastCount: ${_this.podcastCount}, numIssues: ${_this.numIssues})';
}


}

/// @nodoc
abstract mixin class $LibraryFilterMetadataCopyWith<$Res>  {
  factory $LibraryFilterMetadataCopyWith(LibraryFilterMetadata value, $Res Function(LibraryFilterMetadata) _then) = _$LibraryFilterMetadataCopyWithImpl;
@useResult
$Res call({
 List<CatalogEntitySummary> authors, List<CatalogEntitySummary> series, List<String> genres, List<String> tags, List<String> narrators, List<String> languages, List<String> publishers, List<String> publishedDecades, int bookCount, int authorCount, int seriesCount, int podcastCount, int numIssues
});




}
/// @nodoc
class _$LibraryFilterMetadataCopyWithImpl<$Res>
    implements $LibraryFilterMetadataCopyWith<$Res> {
  _$LibraryFilterMetadataCopyWithImpl(this._self, this._then);

  final LibraryFilterMetadata _self;
  final $Res Function(LibraryFilterMetadata) _then;

/// Create a copy of LibraryFilterMetadata
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authors = null,Object? series = null,Object? genres = null,Object? tags = null,Object? narrators = null,Object? languages = null,Object? publishers = null,Object? publishedDecades = null,Object? bookCount = null,Object? authorCount = null,Object? seriesCount = null,Object? podcastCount = null,Object? numIssues = null,}) {
  return _then(LibraryFilterMetadata(
authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self.publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,publishedDecades: null == publishedDecades ? _self.publishedDecades : publishedDecades // ignore: cast_nullable_to_non_nullable
as List<String>,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,authorCount: null == authorCount ? _self.authorCount : authorCount // ignore: cast_nullable_to_non_nullable
as int,seriesCount: null == seriesCount ? _self.seriesCount : seriesCount // ignore: cast_nullable_to_non_nullable
as int,podcastCount: null == podcastCount ? _self.podcastCount : podcastCount // ignore: cast_nullable_to_non_nullable
as int,numIssues: null == numIssues ? _self.numIssues : numIssues // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryFilterMetadata].
extension LibraryFilterMetadataPatterns on LibraryFilterMetadata {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryFilterMetadata value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryFilterMetadata() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryFilterMetadata value)  $default,){
final _that = this;
switch (_that) {
case _LibraryFilterMetadata():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryFilterMetadata value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryFilterMetadata() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CatalogEntitySummary> authors,  List<CatalogEntitySummary> series,  List<String> genres,  List<String> tags,  List<String> narrators,  List<String> languages,  List<String> publishers,  List<String> publishedDecades,  int bookCount,  int authorCount,  int seriesCount,  int podcastCount,  int numIssues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryFilterMetadata() when $default != null:
return $default(_that.authors,_that.series,_that.genres,_that.tags,_that.narrators,_that.languages,_that.publishers,_that.publishedDecades,_that.bookCount,_that.authorCount,_that.seriesCount,_that.podcastCount,_that.numIssues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CatalogEntitySummary> authors,  List<CatalogEntitySummary> series,  List<String> genres,  List<String> tags,  List<String> narrators,  List<String> languages,  List<String> publishers,  List<String> publishedDecades,  int bookCount,  int authorCount,  int seriesCount,  int podcastCount,  int numIssues)  $default,) {final _that = this;
switch (_that) {
case _LibraryFilterMetadata():
return $default(_that.authors,_that.series,_that.genres,_that.tags,_that.narrators,_that.languages,_that.publishers,_that.publishedDecades,_that.bookCount,_that.authorCount,_that.seriesCount,_that.podcastCount,_that.numIssues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CatalogEntitySummary> authors,  List<CatalogEntitySummary> series,  List<String> genres,  List<String> tags,  List<String> narrators,  List<String> languages,  List<String> publishers,  List<String> publishedDecades,  int bookCount,  int authorCount,  int seriesCount,  int podcastCount,  int numIssues)?  $default,) {final _that = this;
switch (_that) {
case _LibraryFilterMetadata() when $default != null:
return $default(_that.authors,_that.series,_that.genres,_that.tags,_that.narrators,_that.languages,_that.publishers,_that.publishedDecades,_that.bookCount,_that.authorCount,_that.seriesCount,_that.podcastCount,_that.numIssues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryFilterMetadata implements LibraryFilterMetadata {
  const _LibraryFilterMetadata({ List<CatalogEntitySummary> authors = const <CatalogEntitySummary>[],  List<CatalogEntitySummary> series = const <CatalogEntitySummary>[],  List<String> genres = const <String>[],  List<String> tags = const <String>[],  List<String> narrators = const <String>[],  List<String> languages = const <String>[],  List<String> publishers = const <String>[],  List<String> publishedDecades = const <String>[], this.bookCount = 0, this.authorCount = 0, this.seriesCount = 0, this.podcastCount = 0, this.numIssues = 0}): _authors = authors,_series = series,_genres = genres,_tags = tags,_narrators = narrators,_languages = languages,_publishers = publishers,_publishedDecades = publishedDecades;
  factory _LibraryFilterMetadata.fromJson(Map<String, dynamic> json) => _$LibraryFilterMetadataFromJson(json);

 final  List<CatalogEntitySummary> _authors;
@override@JsonKey() List<CatalogEntitySummary> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<CatalogEntitySummary> _series;
@override@JsonKey() List<CatalogEntitySummary> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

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

 final  List<String> _narrators;
@override@JsonKey() List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<String> _languages;
@override@JsonKey() List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<String> _publishers;
@override@JsonKey() List<String> get publishers {
  if (_publishers is EqualUnmodifiableListView) return _publishers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_publishers);
}

 final  List<String> _publishedDecades;
@override@JsonKey() List<String> get publishedDecades {
  if (_publishedDecades is EqualUnmodifiableListView) return _publishedDecades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_publishedDecades);
}

@override@JsonKey() final  int bookCount;
@override@JsonKey() final  int authorCount;
@override@JsonKey() final  int seriesCount;
@override@JsonKey() final  int podcastCount;
@override@JsonKey() final  int numIssues;

/// Create a copy of LibraryFilterMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryFilterMetadataCopyWith<_LibraryFilterMetadata> get copyWith => __$LibraryFilterMetadataCopyWithImpl<_LibraryFilterMetadata>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryFilterMetadataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryFilterMetadata&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.publishers, _publishers)&&const DeepCollectionEquality().equals(other.publishedDecades, _publishedDecades)&&(identical(other.bookCount, bookCount) || other.bookCount == bookCount)&&(identical(other.authorCount, authorCount) || other.authorCount == authorCount)&&(identical(other.seriesCount, seriesCount) || other.seriesCount == seriesCount)&&(identical(other.podcastCount, podcastCount) || other.podcastCount == podcastCount)&&(identical(other.numIssues, numIssues) || other.numIssues == numIssues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_publishers),const DeepCollectionEquality().hash(_publishedDecades),bookCount,authorCount,seriesCount,podcastCount,numIssues);
}

@override
String toString() {
    return 'LibraryFilterMetadata(authors: $authors, series: $series, genres: $genres, tags: $tags, narrators: $narrators, languages: $languages, publishers: $publishers, publishedDecades: $publishedDecades, bookCount: $bookCount, authorCount: $authorCount, seriesCount: $seriesCount, podcastCount: $podcastCount, numIssues: $numIssues)';
}


}

/// @nodoc
abstract mixin class _$LibraryFilterMetadataCopyWith<$Res> implements $LibraryFilterMetadataCopyWith<$Res> {
  factory _$LibraryFilterMetadataCopyWith(_LibraryFilterMetadata value, $Res Function(_LibraryFilterMetadata) _then) = __$LibraryFilterMetadataCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogEntitySummary> authors, List<CatalogEntitySummary> series, List<String> genres, List<String> tags, List<String> narrators, List<String> languages, List<String> publishers, List<String> publishedDecades, int bookCount, int authorCount, int seriesCount, int podcastCount, int numIssues
});




}
/// @nodoc
class __$LibraryFilterMetadataCopyWithImpl<$Res>
    implements _$LibraryFilterMetadataCopyWith<$Res> {
  __$LibraryFilterMetadataCopyWithImpl(this._self, this._then);

  final _LibraryFilterMetadata _self;
  final $Res Function(_LibraryFilterMetadata) _then;

/// Create a copy of LibraryFilterMetadata
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authors = null,Object? series = null,Object? genres = null,Object? tags = null,Object? narrators = null,Object? languages = null,Object? publishers = null,Object? publishedDecades = null,Object? bookCount = null,Object? authorCount = null,Object? seriesCount = null,Object? podcastCount = null,Object? numIssues = null,}) {
  return _then(_LibraryFilterMetadata(
authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self._publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,publishedDecades: null == publishedDecades ? _self._publishedDecades : publishedDecades // ignore: cast_nullable_to_non_nullable
as List<String>,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,authorCount: null == authorCount ? _self.authorCount : authorCount // ignore: cast_nullable_to_non_nullable
as int,seriesCount: null == seriesCount ? _self.seriesCount : seriesCount // ignore: cast_nullable_to_non_nullable
as int,podcastCount: null == podcastCount ? _self.podcastCount : podcastCount // ignore: cast_nullable_to_non_nullable
as int,numIssues: null == numIssues ? _self.numIssues : numIssues // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LibrarySearchResult {

 List<MediaItem> get items; List<CatalogEntitySummary> get authors; List<CatalogEntitySummary> get series; List<CatalogEntitySummary> get narrators; List<CatalogEntitySummary> get entities; List<PodcastEpisodeItem> get episodes;
/// Create a copy of LibrarySearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibrarySearchResultCopyWith<LibrarySearchResult> get copyWith => _$LibrarySearchResultCopyWithImpl<LibrarySearchResult>(this as LibrarySearchResult, _$identity);

  /// Serializes this LibrarySearchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibrarySearchResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibrarySearchResult&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.entities, _this.entities)&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibrarySearchResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.entities),const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as LibrarySearchResult;
  return 'LibrarySearchResult(items: ${_this.items}, authors: ${_this.authors}, series: ${_this.series}, narrators: ${_this.narrators}, entities: ${_this.entities}, episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $LibrarySearchResultCopyWith<$Res>  {
  factory $LibrarySearchResultCopyWith(LibrarySearchResult value, $Res Function(LibrarySearchResult) _then) = _$LibrarySearchResultCopyWithImpl;
@useResult
$Res call({
 List<MediaItem> items, List<CatalogEntitySummary> authors, List<CatalogEntitySummary> series, List<CatalogEntitySummary> narrators, List<CatalogEntitySummary> entities, List<PodcastEpisodeItem> episodes
});




}
/// @nodoc
class _$LibrarySearchResultCopyWithImpl<$Res>
    implements $LibrarySearchResultCopyWith<$Res> {
  _$LibrarySearchResultCopyWithImpl(this._self, this._then);

  final LibrarySearchResult _self;
  final $Res Function(LibrarySearchResult) _then;

/// Create a copy of LibrarySearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? authors = null,Object? series = null,Object? narrators = null,Object? entities = null,Object? episodes = null,}) {
  return _then(LibrarySearchResult(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,entities: null == entities ? _self.entities : entities // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisodeItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [LibrarySearchResult].
extension LibrarySearchResultPatterns on LibrarySearchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibrarySearchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibrarySearchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibrarySearchResult value)  $default,){
final _that = this;
switch (_that) {
case _LibrarySearchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibrarySearchResult value)?  $default,){
final _that = this;
switch (_that) {
case _LibrarySearchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MediaItem> items,  List<CatalogEntitySummary> authors,  List<CatalogEntitySummary> series,  List<CatalogEntitySummary> narrators,  List<CatalogEntitySummary> entities,  List<PodcastEpisodeItem> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibrarySearchResult() when $default != null:
return $default(_that.items,_that.authors,_that.series,_that.narrators,_that.entities,_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MediaItem> items,  List<CatalogEntitySummary> authors,  List<CatalogEntitySummary> series,  List<CatalogEntitySummary> narrators,  List<CatalogEntitySummary> entities,  List<PodcastEpisodeItem> episodes)  $default,) {final _that = this;
switch (_that) {
case _LibrarySearchResult():
return $default(_that.items,_that.authors,_that.series,_that.narrators,_that.entities,_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MediaItem> items,  List<CatalogEntitySummary> authors,  List<CatalogEntitySummary> series,  List<CatalogEntitySummary> narrators,  List<CatalogEntitySummary> entities,  List<PodcastEpisodeItem> episodes)?  $default,) {final _that = this;
switch (_that) {
case _LibrarySearchResult() when $default != null:
return $default(_that.items,_that.authors,_that.series,_that.narrators,_that.entities,_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibrarySearchResult implements LibrarySearchResult {
  const _LibrarySearchResult({ List<MediaItem> items = const <MediaItem>[],  List<CatalogEntitySummary> authors = const <CatalogEntitySummary>[],  List<CatalogEntitySummary> series = const <CatalogEntitySummary>[],  List<CatalogEntitySummary> narrators = const <CatalogEntitySummary>[],  List<CatalogEntitySummary> entities = const <CatalogEntitySummary>[],  List<PodcastEpisodeItem> episodes = const <PodcastEpisodeItem>[]}): _items = items,_authors = authors,_series = series,_narrators = narrators,_entities = entities,_episodes = episodes;
  factory _LibrarySearchResult.fromJson(Map<String, dynamic> json) => _$LibrarySearchResultFromJson(json);

 final  List<MediaItem> _items;
@override@JsonKey() List<MediaItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<CatalogEntitySummary> _authors;
@override@JsonKey() List<CatalogEntitySummary> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<CatalogEntitySummary> _series;
@override@JsonKey() List<CatalogEntitySummary> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<CatalogEntitySummary> _narrators;
@override@JsonKey() List<CatalogEntitySummary> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<CatalogEntitySummary> _entities;
@override@JsonKey() List<CatalogEntitySummary> get entities {
  if (_entities is EqualUnmodifiableListView) return _entities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entities);
}

 final  List<PodcastEpisodeItem> _episodes;
@override@JsonKey() List<PodcastEpisodeItem> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of LibrarySearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibrarySearchResultCopyWith<_LibrarySearchResult> get copyWith => __$LibrarySearchResultCopyWithImpl<_LibrarySearchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibrarySearchResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibrarySearchResult&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.entities, _entities)&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_entities),const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'LibrarySearchResult(items: $items, authors: $authors, series: $series, narrators: $narrators, entities: $entities, episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$LibrarySearchResultCopyWith<$Res> implements $LibrarySearchResultCopyWith<$Res> {
  factory _$LibrarySearchResultCopyWith(_LibrarySearchResult value, $Res Function(_LibrarySearchResult) _then) = __$LibrarySearchResultCopyWithImpl;
@override @useResult
$Res call({
 List<MediaItem> items, List<CatalogEntitySummary> authors, List<CatalogEntitySummary> series, List<CatalogEntitySummary> narrators, List<CatalogEntitySummary> entities, List<PodcastEpisodeItem> episodes
});




}
/// @nodoc
class __$LibrarySearchResultCopyWithImpl<$Res>
    implements _$LibrarySearchResultCopyWith<$Res> {
  __$LibrarySearchResultCopyWithImpl(this._self, this._then);

  final _LibrarySearchResult _self;
  final $Res Function(_LibrarySearchResult) _then;

/// Create a copy of LibrarySearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? authors = null,Object? series = null,Object? narrators = null,Object? entities = null,Object? episodes = null,}) {
  return _then(_LibrarySearchResult(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,entities: null == entities ? _self._entities : entities // ignore: cast_nullable_to_non_nullable
as List<CatalogEntitySummary>,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisodeItem>,
  ));
}


}

// dart format on
