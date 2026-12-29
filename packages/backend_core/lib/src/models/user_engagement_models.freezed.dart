// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_engagement_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExternalItemRating {

 String get id; String get source; double get rating; double get maxRating; int? get ratingCount; String? get url; int? get updatedAtEpochMs;
/// Create a copy of ExternalItemRating
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExternalItemRatingCopyWith<ExternalItemRating> get copyWith => _$ExternalItemRatingCopyWithImpl<ExternalItemRating>(this as ExternalItemRating, _$identity);

  /// Serializes this ExternalItemRating to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExternalItemRating;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExternalItemRating&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.maxRating, _this.maxRating) || other.maxRating == _this.maxRating)&&(identical(other.ratingCount, _this.ratingCount) || other.ratingCount == _this.ratingCount)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExternalItemRating;
  return Object.hash(runtimeType,_this.id,_this.source,_this.rating,_this.maxRating,_this.ratingCount,_this.url,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as ExternalItemRating;
  return 'ExternalItemRating(id: ${_this.id}, source: ${_this.source}, rating: ${_this.rating}, maxRating: ${_this.maxRating}, ratingCount: ${_this.ratingCount}, url: ${_this.url}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $ExternalItemRatingCopyWith<$Res>  {
  factory $ExternalItemRatingCopyWith(ExternalItemRating value, $Res Function(ExternalItemRating) _then) = _$ExternalItemRatingCopyWithImpl;
@useResult
$Res call({
 String id, String source, double rating, double maxRating, int? ratingCount, String? url, int? updatedAtEpochMs
});




}
/// @nodoc
class _$ExternalItemRatingCopyWithImpl<$Res>
    implements $ExternalItemRatingCopyWith<$Res> {
  _$ExternalItemRatingCopyWithImpl(this._self, this._then);

  final ExternalItemRating _self;
  final $Res Function(ExternalItemRating) _then;

/// Create a copy of ExternalItemRating
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? rating = null,Object? maxRating = null,Object? ratingCount = freezed,Object? url = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(ExternalItemRating(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,maxRating: null == maxRating ? _self.maxRating : maxRating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: freezed == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExternalItemRating].
extension ExternalItemRatingPatterns on ExternalItemRating {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExternalItemRating value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExternalItemRating() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExternalItemRating value)  $default,){
final _that = this;
switch (_that) {
case _ExternalItemRating():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExternalItemRating value)?  $default,){
final _that = this;
switch (_that) {
case _ExternalItemRating() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String source,  double rating,  double maxRating,  int? ratingCount,  String? url,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExternalItemRating() when $default != null:
return $default(_that.id,_that.source,_that.rating,_that.maxRating,_that.ratingCount,_that.url,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String source,  double rating,  double maxRating,  int? ratingCount,  String? url,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _ExternalItemRating():
return $default(_that.id,_that.source,_that.rating,_that.maxRating,_that.ratingCount,_that.url,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String source,  double rating,  double maxRating,  int? ratingCount,  String? url,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _ExternalItemRating() when $default != null:
return $default(_that.id,_that.source,_that.rating,_that.maxRating,_that.ratingCount,_that.url,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExternalItemRating implements ExternalItemRating {
  const _ExternalItemRating({required this.id, required this.source, required this.rating, this.maxRating = 5, this.ratingCount, this.url, this.updatedAtEpochMs});
  factory _ExternalItemRating.fromJson(Map<String, dynamic> json) => _$ExternalItemRatingFromJson(json);

@override final  String id;
@override final  String source;
@override final  double rating;
@override@JsonKey() final  double maxRating;
@override final  int? ratingCount;
@override final  String? url;
@override final  int? updatedAtEpochMs;

/// Create a copy of ExternalItemRating
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExternalItemRatingCopyWith<_ExternalItemRating> get copyWith => __$ExternalItemRatingCopyWithImpl<_ExternalItemRating>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExternalItemRatingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExternalItemRating&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.maxRating, maxRating) || other.maxRating == maxRating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.url, url) || other.url == url)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,source,rating,maxRating,ratingCount,url,updatedAtEpochMs);
}

@override
String toString() {
    return 'ExternalItemRating(id: $id, source: $source, rating: $rating, maxRating: $maxRating, ratingCount: $ratingCount, url: $url, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$ExternalItemRatingCopyWith<$Res> implements $ExternalItemRatingCopyWith<$Res> {
  factory _$ExternalItemRatingCopyWith(_ExternalItemRating value, $Res Function(_ExternalItemRating) _then) = __$ExternalItemRatingCopyWithImpl;
@override @useResult
$Res call({
 String id, String source, double rating, double maxRating, int? ratingCount, String? url, int? updatedAtEpochMs
});




}
/// @nodoc
class __$ExternalItemRatingCopyWithImpl<$Res>
    implements _$ExternalItemRatingCopyWith<$Res> {
  __$ExternalItemRatingCopyWithImpl(this._self, this._then);

  final _ExternalItemRating _self;
  final $Res Function(_ExternalItemRating) _then;

/// Create a copy of ExternalItemRating
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? rating = null,Object? maxRating = null,Object? ratingCount = freezed,Object? url = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(_ExternalItemRating(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,maxRating: null == maxRating ? _self.maxRating : maxRating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: freezed == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ItemRating {

 String get itemId; num? get rating; int get maxRating; String? get note; Map<String, double> get dimensions; List<ExternalItemRating> get externalRatings; int? get createdAtEpochMs; int? get updatedAtEpochMs; MediaItem? get item;
/// Create a copy of ItemRating
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemRatingCopyWith<ItemRating> get copyWith => _$ItemRatingCopyWithImpl<ItemRating>(this as ItemRating, _$identity);

  /// Serializes this ItemRating to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemRating;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemRating&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.maxRating, _this.maxRating) || other.maxRating == _this.maxRating)&&(identical(other.note, _this.note) || other.note == _this.note)&&const DeepCollectionEquality().equals(other.dimensions, _this.dimensions)&&const DeepCollectionEquality().equals(other.externalRatings, _this.externalRatings)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs)&&(identical(other.item, _this.item) || other.item == _this.item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemRating;
  return Object.hash(runtimeType,_this.itemId,_this.rating,_this.maxRating,_this.note,const DeepCollectionEquality().hash(_this.dimensions),const DeepCollectionEquality().hash(_this.externalRatings),_this.createdAtEpochMs,_this.updatedAtEpochMs,_this.item);
}

@override
String toString() {
  final _this = this as ItemRating;
  return 'ItemRating(itemId: ${_this.itemId}, rating: ${_this.rating}, maxRating: ${_this.maxRating}, note: ${_this.note}, dimensions: ${_this.dimensions}, externalRatings: ${_this.externalRatings}, createdAtEpochMs: ${_this.createdAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs}, item: ${_this.item})';
}


}

/// @nodoc
abstract mixin class $ItemRatingCopyWith<$Res>  {
  factory $ItemRatingCopyWith(ItemRating value, $Res Function(ItemRating) _then) = _$ItemRatingCopyWithImpl;
@useResult
$Res call({
 String itemId, num? rating, int maxRating, String? note, Map<String, double> dimensions, List<ExternalItemRating> externalRatings, int? createdAtEpochMs, int? updatedAtEpochMs, MediaItem? item
});


$MediaItemCopyWith<$Res>? get item;

}
/// @nodoc
class _$ItemRatingCopyWithImpl<$Res>
    implements $ItemRatingCopyWith<$Res> {
  _$ItemRatingCopyWithImpl(this._self, this._then);

  final ItemRating _self;
  final $Res Function(ItemRating) _then;

/// Create a copy of ItemRating
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? rating = freezed,Object? maxRating = null,Object? note = freezed,Object? dimensions = null,Object? externalRatings = null,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? item = freezed,}) {
  return _then(ItemRating(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as num?,maxRating: null == maxRating ? _self.maxRating : maxRating // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,dimensions: null == dimensions ? _self.dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as Map<String, double>,externalRatings: null == externalRatings ? _self.externalRatings : externalRatings // ignore: cast_nullable_to_non_nullable
as List<ExternalItemRating>,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,
  ));
}
/// Create a copy of ItemRating
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $MediaItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemRating].
extension ItemRatingPatterns on ItemRating {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemRating value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemRating() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemRating value)  $default,){
final _that = this;
switch (_that) {
case _ItemRating():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemRating value)?  $default,){
final _that = this;
switch (_that) {
case _ItemRating() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  num? rating,  int maxRating,  String? note,  Map<String, double> dimensions,  List<ExternalItemRating> externalRatings,  int? createdAtEpochMs,  int? updatedAtEpochMs,  MediaItem? item)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemRating() when $default != null:
return $default(_that.itemId,_that.rating,_that.maxRating,_that.note,_that.dimensions,_that.externalRatings,_that.createdAtEpochMs,_that.updatedAtEpochMs,_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  num? rating,  int maxRating,  String? note,  Map<String, double> dimensions,  List<ExternalItemRating> externalRatings,  int? createdAtEpochMs,  int? updatedAtEpochMs,  MediaItem? item)  $default,) {final _that = this;
switch (_that) {
case _ItemRating():
return $default(_that.itemId,_that.rating,_that.maxRating,_that.note,_that.dimensions,_that.externalRatings,_that.createdAtEpochMs,_that.updatedAtEpochMs,_that.item);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  num? rating,  int maxRating,  String? note,  Map<String, double> dimensions,  List<ExternalItemRating> externalRatings,  int? createdAtEpochMs,  int? updatedAtEpochMs,  MediaItem? item)?  $default,) {final _that = this;
switch (_that) {
case _ItemRating() when $default != null:
return $default(_that.itemId,_that.rating,_that.maxRating,_that.note,_that.dimensions,_that.externalRatings,_that.createdAtEpochMs,_that.updatedAtEpochMs,_that.item);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemRating implements ItemRating {
  const _ItemRating({required this.itemId, required this.rating, this.maxRating = 5, this.note,  Map<String, double> dimensions = const <String, double>{},  List<ExternalItemRating> externalRatings = const <ExternalItemRating>[], this.createdAtEpochMs, this.updatedAtEpochMs, this.item}): _dimensions = dimensions,_externalRatings = externalRatings;
  factory _ItemRating.fromJson(Map<String, dynamic> json) => _$ItemRatingFromJson(json);

@override final  String itemId;
@override final  num? rating;
@override@JsonKey() final  int maxRating;
@override final  String? note;
 final  Map<String, double> _dimensions;
@override@JsonKey() Map<String, double> get dimensions {
  if (_dimensions is EqualUnmodifiableMapView) return _dimensions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dimensions);
}

 final  List<ExternalItemRating> _externalRatings;
@override@JsonKey() List<ExternalItemRating> get externalRatings {
  if (_externalRatings is EqualUnmodifiableListView) return _externalRatings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_externalRatings);
}

@override final  int? createdAtEpochMs;
@override final  int? updatedAtEpochMs;
@override final  MediaItem? item;

/// Create a copy of ItemRating
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemRatingCopyWith<_ItemRating> get copyWith => __$ItemRatingCopyWithImpl<_ItemRating>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemRatingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemRating&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.maxRating, maxRating) || other.maxRating == maxRating)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.dimensions, _dimensions)&&const DeepCollectionEquality().equals(other.externalRatings, _externalRatings)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs)&&(identical(other.item, item) || other.item == item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,rating,maxRating,note,const DeepCollectionEquality().hash(_dimensions),const DeepCollectionEquality().hash(_externalRatings),createdAtEpochMs,updatedAtEpochMs,item);
}

@override
String toString() {
    return 'ItemRating(itemId: $itemId, rating: $rating, maxRating: $maxRating, note: $note, dimensions: $dimensions, externalRatings: $externalRatings, createdAtEpochMs: $createdAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs, item: $item)';
}


}

/// @nodoc
abstract mixin class _$ItemRatingCopyWith<$Res> implements $ItemRatingCopyWith<$Res> {
  factory _$ItemRatingCopyWith(_ItemRating value, $Res Function(_ItemRating) _then) = __$ItemRatingCopyWithImpl;
@override @useResult
$Res call({
 String itemId, num? rating, int maxRating, String? note, Map<String, double> dimensions, List<ExternalItemRating> externalRatings, int? createdAtEpochMs, int? updatedAtEpochMs, MediaItem? item
});


@override $MediaItemCopyWith<$Res>? get item;

}
/// @nodoc
class __$ItemRatingCopyWithImpl<$Res>
    implements _$ItemRatingCopyWith<$Res> {
  __$ItemRatingCopyWithImpl(this._self, this._then);

  final _ItemRating _self;
  final $Res Function(_ItemRating) _then;

/// Create a copy of ItemRating
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? rating = freezed,Object? maxRating = null,Object? note = freezed,Object? dimensions = null,Object? externalRatings = null,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? item = freezed,}) {
  return _then(_ItemRating(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as num?,maxRating: null == maxRating ? _self.maxRating : maxRating // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,dimensions: null == dimensions ? _self._dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as Map<String, double>,externalRatings: null == externalRatings ? _self._externalRatings : externalRatings // ignore: cast_nullable_to_non_nullable
as List<ExternalItemRating>,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,
  ));
}

/// Create a copy of ItemRating
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $MediaItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$PlayQueueEntry {

 int get position; String get itemId; MediaItem? get item;
/// Create a copy of PlayQueueEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayQueueEntryCopyWith<PlayQueueEntry> get copyWith => _$PlayQueueEntryCopyWithImpl<PlayQueueEntry>(this as PlayQueueEntry, _$identity);

  /// Serializes this PlayQueueEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayQueueEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayQueueEntry&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.item, _this.item) || other.item == _this.item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayQueueEntry;
  return Object.hash(runtimeType,_this.position,_this.itemId,_this.item);
}

@override
String toString() {
  final _this = this as PlayQueueEntry;
  return 'PlayQueueEntry(position: ${_this.position}, itemId: ${_this.itemId}, item: ${_this.item})';
}


}

/// @nodoc
abstract mixin class $PlayQueueEntryCopyWith<$Res>  {
  factory $PlayQueueEntryCopyWith(PlayQueueEntry value, $Res Function(PlayQueueEntry) _then) = _$PlayQueueEntryCopyWithImpl;
@useResult
$Res call({
 int position, String itemId, MediaItem? item
});


$MediaItemCopyWith<$Res>? get item;

}
/// @nodoc
class _$PlayQueueEntryCopyWithImpl<$Res>
    implements $PlayQueueEntryCopyWith<$Res> {
  _$PlayQueueEntryCopyWithImpl(this._self, this._then);

  final PlayQueueEntry _self;
  final $Res Function(PlayQueueEntry) _then;

/// Create a copy of PlayQueueEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? itemId = null,Object? item = freezed,}) {
  return _then(PlayQueueEntry(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,
  ));
}
/// Create a copy of PlayQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $MediaItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlayQueueEntry].
extension PlayQueueEntryPatterns on PlayQueueEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayQueueEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayQueueEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayQueueEntry value)  $default,){
final _that = this;
switch (_that) {
case _PlayQueueEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayQueueEntry value)?  $default,){
final _that = this;
switch (_that) {
case _PlayQueueEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int position,  String itemId,  MediaItem? item)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayQueueEntry() when $default != null:
return $default(_that.position,_that.itemId,_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int position,  String itemId,  MediaItem? item)  $default,) {final _that = this;
switch (_that) {
case _PlayQueueEntry():
return $default(_that.position,_that.itemId,_that.item);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int position,  String itemId,  MediaItem? item)?  $default,) {final _that = this;
switch (_that) {
case _PlayQueueEntry() when $default != null:
return $default(_that.position,_that.itemId,_that.item);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayQueueEntry implements PlayQueueEntry {
  const _PlayQueueEntry({required this.position, required this.itemId, this.item});
  factory _PlayQueueEntry.fromJson(Map<String, dynamic> json) => _$PlayQueueEntryFromJson(json);

@override final  int position;
@override final  String itemId;
@override final  MediaItem? item;

/// Create a copy of PlayQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayQueueEntryCopyWith<_PlayQueueEntry> get copyWith => __$PlayQueueEntryCopyWithImpl<_PlayQueueEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayQueueEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayQueueEntry&&(identical(other.position, position) || other.position == position)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.item, item) || other.item == item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,position,itemId,item);
}

@override
String toString() {
    return 'PlayQueueEntry(position: $position, itemId: $itemId, item: $item)';
}


}

/// @nodoc
abstract mixin class _$PlayQueueEntryCopyWith<$Res> implements $PlayQueueEntryCopyWith<$Res> {
  factory _$PlayQueueEntryCopyWith(_PlayQueueEntry value, $Res Function(_PlayQueueEntry) _then) = __$PlayQueueEntryCopyWithImpl;
@override @useResult
$Res call({
 int position, String itemId, MediaItem? item
});


@override $MediaItemCopyWith<$Res>? get item;

}
/// @nodoc
class __$PlayQueueEntryCopyWithImpl<$Res>
    implements _$PlayQueueEntryCopyWith<$Res> {
  __$PlayQueueEntryCopyWithImpl(this._self, this._then);

  final _PlayQueueEntry _self;
  final $Res Function(_PlayQueueEntry) _then;

/// Create a copy of PlayQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? itemId = null,Object? item = freezed,}) {
  return _then(_PlayQueueEntry(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,
  ));
}

/// Create a copy of PlayQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $MediaItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$NextItemRecommendation {

 String get source; String? get itemId; MediaItem? get item; String? get workTitle; String? get seriesName; String? get seriesPosition;
/// Create a copy of NextItemRecommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NextItemRecommendationCopyWith<NextItemRecommendation> get copyWith => _$NextItemRecommendationCopyWithImpl<NextItemRecommendation>(this as NextItemRecommendation, _$identity);

  /// Serializes this NextItemRecommendation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NextItemRecommendation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NextItemRecommendation&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.workTitle, _this.workTitle) || other.workTitle == _this.workTitle)&&(identical(other.seriesName, _this.seriesName) || other.seriesName == _this.seriesName)&&(identical(other.seriesPosition, _this.seriesPosition) || other.seriesPosition == _this.seriesPosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NextItemRecommendation;
  return Object.hash(runtimeType,_this.source,_this.itemId,_this.item,_this.workTitle,_this.seriesName,_this.seriesPosition);
}

@override
String toString() {
  final _this = this as NextItemRecommendation;
  return 'NextItemRecommendation(source: ${_this.source}, itemId: ${_this.itemId}, item: ${_this.item}, workTitle: ${_this.workTitle}, seriesName: ${_this.seriesName}, seriesPosition: ${_this.seriesPosition})';
}


}

/// @nodoc
abstract mixin class $NextItemRecommendationCopyWith<$Res>  {
  factory $NextItemRecommendationCopyWith(NextItemRecommendation value, $Res Function(NextItemRecommendation) _then) = _$NextItemRecommendationCopyWithImpl;
@useResult
$Res call({
 String source, String? itemId, MediaItem? item, String? workTitle, String? seriesName, String? seriesPosition
});


$MediaItemCopyWith<$Res>? get item;

}
/// @nodoc
class _$NextItemRecommendationCopyWithImpl<$Res>
    implements $NextItemRecommendationCopyWith<$Res> {
  _$NextItemRecommendationCopyWithImpl(this._self, this._then);

  final NextItemRecommendation _self;
  final $Res Function(NextItemRecommendation) _then;

/// Create a copy of NextItemRecommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? itemId = freezed,Object? item = freezed,Object? workTitle = freezed,Object? seriesName = freezed,Object? seriesPosition = freezed,}) {
  return _then(NextItemRecommendation(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,workTitle: freezed == workTitle ? _self.workTitle : workTitle // ignore: cast_nullable_to_non_nullable
as String?,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,seriesPosition: freezed == seriesPosition ? _self.seriesPosition : seriesPosition // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of NextItemRecommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $MediaItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [NextItemRecommendation].
extension NextItemRecommendationPatterns on NextItemRecommendation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NextItemRecommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NextItemRecommendation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NextItemRecommendation value)  $default,){
final _that = this;
switch (_that) {
case _NextItemRecommendation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NextItemRecommendation value)?  $default,){
final _that = this;
switch (_that) {
case _NextItemRecommendation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String? itemId,  MediaItem? item,  String? workTitle,  String? seriesName,  String? seriesPosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NextItemRecommendation() when $default != null:
return $default(_that.source,_that.itemId,_that.item,_that.workTitle,_that.seriesName,_that.seriesPosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String? itemId,  MediaItem? item,  String? workTitle,  String? seriesName,  String? seriesPosition)  $default,) {final _that = this;
switch (_that) {
case _NextItemRecommendation():
return $default(_that.source,_that.itemId,_that.item,_that.workTitle,_that.seriesName,_that.seriesPosition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String? itemId,  MediaItem? item,  String? workTitle,  String? seriesName,  String? seriesPosition)?  $default,) {final _that = this;
switch (_that) {
case _NextItemRecommendation() when $default != null:
return $default(_that.source,_that.itemId,_that.item,_that.workTitle,_that.seriesName,_that.seriesPosition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NextItemRecommendation implements NextItemRecommendation {
  const _NextItemRecommendation({required this.source, this.itemId, this.item, this.workTitle, this.seriesName, this.seriesPosition});
  factory _NextItemRecommendation.fromJson(Map<String, dynamic> json) => _$NextItemRecommendationFromJson(json);

@override final  String source;
@override final  String? itemId;
@override final  MediaItem? item;
@override final  String? workTitle;
@override final  String? seriesName;
@override final  String? seriesPosition;

/// Create a copy of NextItemRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NextItemRecommendationCopyWith<_NextItemRecommendation> get copyWith => __$NextItemRecommendationCopyWithImpl<_NextItemRecommendation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NextItemRecommendationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextItemRecommendation&&(identical(other.source, source) || other.source == source)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.item, item) || other.item == item)&&(identical(other.workTitle, workTitle) || other.workTitle == workTitle)&&(identical(other.seriesName, seriesName) || other.seriesName == seriesName)&&(identical(other.seriesPosition, seriesPosition) || other.seriesPosition == seriesPosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,itemId,item,workTitle,seriesName,seriesPosition);
}

@override
String toString() {
    return 'NextItemRecommendation(source: $source, itemId: $itemId, item: $item, workTitle: $workTitle, seriesName: $seriesName, seriesPosition: $seriesPosition)';
}


}

/// @nodoc
abstract mixin class _$NextItemRecommendationCopyWith<$Res> implements $NextItemRecommendationCopyWith<$Res> {
  factory _$NextItemRecommendationCopyWith(_NextItemRecommendation value, $Res Function(_NextItemRecommendation) _then) = __$NextItemRecommendationCopyWithImpl;
@override @useResult
$Res call({
 String source, String? itemId, MediaItem? item, String? workTitle, String? seriesName, String? seriesPosition
});


@override $MediaItemCopyWith<$Res>? get item;

}
/// @nodoc
class __$NextItemRecommendationCopyWithImpl<$Res>
    implements _$NextItemRecommendationCopyWith<$Res> {
  __$NextItemRecommendationCopyWithImpl(this._self, this._then);

  final _NextItemRecommendation _self;
  final $Res Function(_NextItemRecommendation) _then;

/// Create a copy of NextItemRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? itemId = freezed,Object? item = freezed,Object? workTitle = freezed,Object? seriesName = freezed,Object? seriesPosition = freezed,}) {
  return _then(_NextItemRecommendation(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,workTitle: freezed == workTitle ? _self.workTitle : workTitle // ignore: cast_nullable_to_non_nullable
as String?,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,seriesPosition: freezed == seriesPosition ? _self.seriesPosition : seriesPosition // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of NextItemRecommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $MediaItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$UpcomingRelease {

 String get id; String get kind; String get title; List<String> get authors; String? get seriesName; String? get seriesPosition; String? get releaseDate; CoverAsset? get cover; String? get webUrl; String? get libraryId;
/// Create a copy of UpcomingRelease
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingReleaseCopyWith<UpcomingRelease> get copyWith => _$UpcomingReleaseCopyWithImpl<UpcomingRelease>(this as UpcomingRelease, _$identity);

  /// Serializes this UpcomingRelease to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpcomingRelease;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingRelease&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.seriesName, _this.seriesName) || other.seriesName == _this.seriesName)&&(identical(other.seriesPosition, _this.seriesPosition) || other.seriesPosition == _this.seriesPosition)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.webUrl, _this.webUrl) || other.webUrl == _this.webUrl)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpcomingRelease;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.title,const DeepCollectionEquality().hash(_this.authors),_this.seriesName,_this.seriesPosition,_this.releaseDate,_this.cover,_this.webUrl,_this.libraryId);
}

@override
String toString() {
  final _this = this as UpcomingRelease;
  return 'UpcomingRelease(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, authors: ${_this.authors}, seriesName: ${_this.seriesName}, seriesPosition: ${_this.seriesPosition}, releaseDate: ${_this.releaseDate}, cover: ${_this.cover}, webUrl: ${_this.webUrl}, libraryId: ${_this.libraryId})';
}


}

/// @nodoc
abstract mixin class $UpcomingReleaseCopyWith<$Res>  {
  factory $UpcomingReleaseCopyWith(UpcomingRelease value, $Res Function(UpcomingRelease) _then) = _$UpcomingReleaseCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String title, List<String> authors, String? seriesName, String? seriesPosition, String? releaseDate, CoverAsset? cover, String? webUrl, String? libraryId
});


$CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class _$UpcomingReleaseCopyWithImpl<$Res>
    implements $UpcomingReleaseCopyWith<$Res> {
  _$UpcomingReleaseCopyWithImpl(this._self, this._then);

  final UpcomingRelease _self;
  final $Res Function(UpcomingRelease) _then;

/// Create a copy of UpcomingRelease
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? authors = null,Object? seriesName = freezed,Object? seriesPosition = freezed,Object? releaseDate = freezed,Object? cover = freezed,Object? webUrl = freezed,Object? libraryId = freezed,}) {
  return _then(UpcomingRelease(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,seriesPosition: freezed == seriesPosition ? _self.seriesPosition : seriesPosition // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of UpcomingRelease
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpcomingRelease].
extension UpcomingReleasePatterns on UpcomingRelease {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingRelease value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingRelease() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingRelease value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingRelease():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingRelease value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingRelease() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String title,  List<String> authors,  String? seriesName,  String? seriesPosition,  String? releaseDate,  CoverAsset? cover,  String? webUrl,  String? libraryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingRelease() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.authors,_that.seriesName,_that.seriesPosition,_that.releaseDate,_that.cover,_that.webUrl,_that.libraryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String title,  List<String> authors,  String? seriesName,  String? seriesPosition,  String? releaseDate,  CoverAsset? cover,  String? webUrl,  String? libraryId)  $default,) {final _that = this;
switch (_that) {
case _UpcomingRelease():
return $default(_that.id,_that.kind,_that.title,_that.authors,_that.seriesName,_that.seriesPosition,_that.releaseDate,_that.cover,_that.webUrl,_that.libraryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String title,  List<String> authors,  String? seriesName,  String? seriesPosition,  String? releaseDate,  CoverAsset? cover,  String? webUrl,  String? libraryId)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingRelease() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.authors,_that.seriesName,_that.seriesPosition,_that.releaseDate,_that.cover,_that.webUrl,_that.libraryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpcomingRelease implements UpcomingRelease {
  const _UpcomingRelease({required this.id, required this.kind, required this.title,  List<String> authors = const <String>[], this.seriesName, this.seriesPosition, this.releaseDate, this.cover, this.webUrl, this.libraryId}): _authors = authors;
  factory _UpcomingRelease.fromJson(Map<String, dynamic> json) => _$UpcomingReleaseFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String title;
 final  List<String> _authors;
@override@JsonKey() List<String> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override final  String? seriesName;
@override final  String? seriesPosition;
@override final  String? releaseDate;
@override final  CoverAsset? cover;
@override final  String? webUrl;
@override final  String? libraryId;

/// Create a copy of UpcomingRelease
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingReleaseCopyWith<_UpcomingRelease> get copyWith => __$UpcomingReleaseCopyWithImpl<_UpcomingRelease>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpcomingReleaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingRelease&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.seriesName, seriesName) || other.seriesName == seriesName)&&(identical(other.seriesPosition, seriesPosition) || other.seriesPosition == seriesPosition)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.webUrl, webUrl) || other.webUrl == webUrl)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,title,const DeepCollectionEquality().hash(_authors),seriesName,seriesPosition,releaseDate,cover,webUrl,libraryId);
}

@override
String toString() {
    return 'UpcomingRelease(id: $id, kind: $kind, title: $title, authors: $authors, seriesName: $seriesName, seriesPosition: $seriesPosition, releaseDate: $releaseDate, cover: $cover, webUrl: $webUrl, libraryId: $libraryId)';
}


}

/// @nodoc
abstract mixin class _$UpcomingReleaseCopyWith<$Res> implements $UpcomingReleaseCopyWith<$Res> {
  factory _$UpcomingReleaseCopyWith(_UpcomingRelease value, $Res Function(_UpcomingRelease) _then) = __$UpcomingReleaseCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String title, List<String> authors, String? seriesName, String? seriesPosition, String? releaseDate, CoverAsset? cover, String? webUrl, String? libraryId
});


@override $CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class __$UpcomingReleaseCopyWithImpl<$Res>
    implements _$UpcomingReleaseCopyWith<$Res> {
  __$UpcomingReleaseCopyWithImpl(this._self, this._then);

  final _UpcomingRelease _self;
  final $Res Function(_UpcomingRelease) _then;

/// Create a copy of UpcomingRelease
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? authors = null,Object? seriesName = freezed,Object? seriesPosition = freezed,Object? releaseDate = freezed,Object? cover = freezed,Object? webUrl = freezed,Object? libraryId = freezed,}) {
  return _then(_UpcomingRelease(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,seriesPosition: freezed == seriesPosition ? _self.seriesPosition : seriesPosition // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of UpcomingRelease
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$CalendarFeedStatus {

 bool get active; int? get createdAtEpochMs; String? get feedPath;
/// Create a copy of CalendarFeedStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarFeedStatusCopyWith<CalendarFeedStatus> get copyWith => _$CalendarFeedStatusCopyWithImpl<CalendarFeedStatus>(this as CalendarFeedStatus, _$identity);

  /// Serializes this CalendarFeedStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarFeedStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarFeedStatus&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.feedPath, _this.feedPath) || other.feedPath == _this.feedPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarFeedStatus;
  return Object.hash(runtimeType,_this.active,_this.createdAtEpochMs,_this.feedPath);
}

@override
String toString() {
  final _this = this as CalendarFeedStatus;
  return 'CalendarFeedStatus(active: ${_this.active}, createdAtEpochMs: ${_this.createdAtEpochMs}, feedPath: ${_this.feedPath})';
}


}

/// @nodoc
abstract mixin class $CalendarFeedStatusCopyWith<$Res>  {
  factory $CalendarFeedStatusCopyWith(CalendarFeedStatus value, $Res Function(CalendarFeedStatus) _then) = _$CalendarFeedStatusCopyWithImpl;
@useResult
$Res call({
 bool active, int? createdAtEpochMs, String? feedPath
});




}
/// @nodoc
class _$CalendarFeedStatusCopyWithImpl<$Res>
    implements $CalendarFeedStatusCopyWith<$Res> {
  _$CalendarFeedStatusCopyWithImpl(this._self, this._then);

  final CalendarFeedStatus _self;
  final $Res Function(CalendarFeedStatus) _then;

/// Create a copy of CalendarFeedStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? createdAtEpochMs = freezed,Object? feedPath = freezed,}) {
  return _then(CalendarFeedStatus(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,feedPath: freezed == feedPath ? _self.feedPath : feedPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarFeedStatus].
extension CalendarFeedStatusPatterns on CalendarFeedStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarFeedStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarFeedStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarFeedStatus value)  $default,){
final _that = this;
switch (_that) {
case _CalendarFeedStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarFeedStatus value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarFeedStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  int? createdAtEpochMs,  String? feedPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarFeedStatus() when $default != null:
return $default(_that.active,_that.createdAtEpochMs,_that.feedPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  int? createdAtEpochMs,  String? feedPath)  $default,) {final _that = this;
switch (_that) {
case _CalendarFeedStatus():
return $default(_that.active,_that.createdAtEpochMs,_that.feedPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  int? createdAtEpochMs,  String? feedPath)?  $default,) {final _that = this;
switch (_that) {
case _CalendarFeedStatus() when $default != null:
return $default(_that.active,_that.createdAtEpochMs,_that.feedPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarFeedStatus implements CalendarFeedStatus {
  const _CalendarFeedStatus({this.active = false, this.createdAtEpochMs, this.feedPath});
  factory _CalendarFeedStatus.fromJson(Map<String, dynamic> json) => _$CalendarFeedStatusFromJson(json);

@override@JsonKey() final  bool active;
@override final  int? createdAtEpochMs;
@override final  String? feedPath;

/// Create a copy of CalendarFeedStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarFeedStatusCopyWith<_CalendarFeedStatus> get copyWith => __$CalendarFeedStatusCopyWithImpl<_CalendarFeedStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarFeedStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarFeedStatus&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.feedPath, feedPath) || other.feedPath == feedPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,createdAtEpochMs,feedPath);
}

@override
String toString() {
    return 'CalendarFeedStatus(active: $active, createdAtEpochMs: $createdAtEpochMs, feedPath: $feedPath)';
}


}

/// @nodoc
abstract mixin class _$CalendarFeedStatusCopyWith<$Res> implements $CalendarFeedStatusCopyWith<$Res> {
  factory _$CalendarFeedStatusCopyWith(_CalendarFeedStatus value, $Res Function(_CalendarFeedStatus) _then) = __$CalendarFeedStatusCopyWithImpl;
@override @useResult
$Res call({
 bool active, int? createdAtEpochMs, String? feedPath
});




}
/// @nodoc
class __$CalendarFeedStatusCopyWithImpl<$Res>
    implements _$CalendarFeedStatusCopyWith<$Res> {
  __$CalendarFeedStatusCopyWithImpl(this._self, this._then);

  final _CalendarFeedStatus _self;
  final $Res Function(_CalendarFeedStatus) _then;

/// Create a copy of CalendarFeedStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? createdAtEpochMs = freezed,Object? feedPath = freezed,}) {
  return _then(_CalendarFeedStatus(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,feedPath: freezed == feedPath ? _self.feedPath : feedPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
