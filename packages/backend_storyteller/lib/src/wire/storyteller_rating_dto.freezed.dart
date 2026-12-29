// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_rating_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerRatingDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get bookUuid;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get rating; Map<String, double>? get dimensions;@JsonKey(fromJson: jsonNonEmptyString) String? get review;@JsonKey(fromJson: jsonNonEmptyString) String? get updatedAt;@JsonKey(fromJson: jsonNonEmptyString) String? get createdAt;
/// Create a copy of StorytellerRatingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerRatingDtoCopyWith<StorytellerRatingDto> get copyWith => _$StorytellerRatingDtoCopyWithImpl<StorytellerRatingDto>(this as StorytellerRatingDto, _$identity);

  /// Serializes this StorytellerRatingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerRatingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerRatingDto&&(identical(other.bookUuid, _this.bookUuid) || other.bookUuid == _this.bookUuid)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&const DeepCollectionEquality().equals(other.dimensions, _this.dimensions)&&(identical(other.review, _this.review) || other.review == _this.review)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerRatingDto;
  return Object.hash(runtimeType,_this.bookUuid,_this.rating,const DeepCollectionEquality().hash(_this.dimensions),_this.review,_this.updatedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as StorytellerRatingDto;
  return 'StorytellerRatingDto(bookUuid: ${_this.bookUuid}, rating: ${_this.rating}, dimensions: ${_this.dimensions}, review: ${_this.review}, updatedAt: ${_this.updatedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $StorytellerRatingDtoCopyWith<$Res>  {
  factory $StorytellerRatingDtoCopyWith(StorytellerRatingDto value, $Res Function(StorytellerRatingDto) _then) = _$StorytellerRatingDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? bookUuid,@JsonKey(fromJson: jsonDoubleFromDynamic) double? rating, Map<String, double>? dimensions,@JsonKey(fromJson: jsonNonEmptyString) String? review,@JsonKey(fromJson: jsonNonEmptyString) String? updatedAt,@JsonKey(fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class _$StorytellerRatingDtoCopyWithImpl<$Res>
    implements $StorytellerRatingDtoCopyWith<$Res> {
  _$StorytellerRatingDtoCopyWithImpl(this._self, this._then);

  final StorytellerRatingDto _self;
  final $Res Function(StorytellerRatingDto) _then;

/// Create a copy of StorytellerRatingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookUuid = freezed,Object? rating = freezed,Object? dimensions = freezed,Object? review = freezed,Object? updatedAt = freezed,Object? createdAt = freezed,}) {
  return _then(StorytellerRatingDto(
bookUuid: freezed == bookUuid ? _self.bookUuid : bookUuid // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,dimensions: freezed == dimensions ? _self.dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as Map<String, double>?,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerRatingDto].
extension StorytellerRatingDtoPatterns on StorytellerRatingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerRatingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerRatingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerRatingDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerRatingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerRatingDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerRatingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? bookUuid, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? rating,  Map<String, double>? dimensions, @JsonKey(fromJson: jsonNonEmptyString)  String? review, @JsonKey(fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerRatingDto() when $default != null:
return $default(_that.bookUuid,_that.rating,_that.dimensions,_that.review,_that.updatedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? bookUuid, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? rating,  Map<String, double>? dimensions, @JsonKey(fromJson: jsonNonEmptyString)  String? review, @JsonKey(fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _StorytellerRatingDto():
return $default(_that.bookUuid,_that.rating,_that.dimensions,_that.review,_that.updatedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? bookUuid, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? rating,  Map<String, double>? dimensions, @JsonKey(fromJson: jsonNonEmptyString)  String? review, @JsonKey(fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerRatingDto() when $default != null:
return $default(_that.bookUuid,_that.rating,_that.dimensions,_that.review,_that.updatedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerRatingDto implements StorytellerRatingDto {
  const _StorytellerRatingDto({@JsonKey(fromJson: jsonNonEmptyString) this.bookUuid, @JsonKey(fromJson: jsonDoubleFromDynamic) this.rating,  Map<String, double>? dimensions, @JsonKey(fromJson: jsonNonEmptyString) this.review, @JsonKey(fromJson: jsonNonEmptyString) this.updatedAt, @JsonKey(fromJson: jsonNonEmptyString) this.createdAt}): _dimensions = dimensions;
  factory _StorytellerRatingDto.fromJson(Map<String, dynamic> json) => _$StorytellerRatingDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? bookUuid;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? rating;
 final  Map<String, double>? _dimensions;
@override Map<String, double>? get dimensions {
  final value = _dimensions;
  if (value == null) return null;
  if (_dimensions is EqualUnmodifiableMapView) return _dimensions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? review;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? updatedAt;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? createdAt;

/// Create a copy of StorytellerRatingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerRatingDtoCopyWith<_StorytellerRatingDto> get copyWith => __$StorytellerRatingDtoCopyWithImpl<_StorytellerRatingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerRatingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerRatingDto&&(identical(other.bookUuid, bookUuid) || other.bookUuid == bookUuid)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other.dimensions, _dimensions)&&(identical(other.review, review) || other.review == review)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bookUuid,rating,const DeepCollectionEquality().hash(_dimensions),review,updatedAt,createdAt);
}

@override
String toString() {
    return 'StorytellerRatingDto(bookUuid: $bookUuid, rating: $rating, dimensions: $dimensions, review: $review, updatedAt: $updatedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$StorytellerRatingDtoCopyWith<$Res> implements $StorytellerRatingDtoCopyWith<$Res> {
  factory _$StorytellerRatingDtoCopyWith(_StorytellerRatingDto value, $Res Function(_StorytellerRatingDto) _then) = __$StorytellerRatingDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? bookUuid,@JsonKey(fromJson: jsonDoubleFromDynamic) double? rating, Map<String, double>? dimensions,@JsonKey(fromJson: jsonNonEmptyString) String? review,@JsonKey(fromJson: jsonNonEmptyString) String? updatedAt,@JsonKey(fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class __$StorytellerRatingDtoCopyWithImpl<$Res>
    implements _$StorytellerRatingDtoCopyWith<$Res> {
  __$StorytellerRatingDtoCopyWithImpl(this._self, this._then);

  final _StorytellerRatingDto _self;
  final $Res Function(_StorytellerRatingDto) _then;

/// Create a copy of StorytellerRatingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookUuid = freezed,Object? rating = freezed,Object? dimensions = freezed,Object? review = freezed,Object? updatedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_StorytellerRatingDto(
bookUuid: freezed == bookUuid ? _self.bookUuid : bookUuid // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,dimensions: freezed == dimensions ? _self._dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as Map<String, double>?,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerAxisDto {

 String get id; String get label;
/// Create a copy of StorytellerAxisDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAxisDtoCopyWith<StorytellerAxisDto> get copyWith => _$StorytellerAxisDtoCopyWithImpl<StorytellerAxisDto>(this as StorytellerAxisDto, _$identity);

  /// Serializes this StorytellerAxisDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAxisDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAxisDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAxisDto;
  return Object.hash(runtimeType,_this.id,_this.label);
}

@override
String toString() {
  final _this = this as StorytellerAxisDto;
  return 'StorytellerAxisDto(id: ${_this.id}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $StorytellerAxisDtoCopyWith<$Res>  {
  factory $StorytellerAxisDtoCopyWith(StorytellerAxisDto value, $Res Function(StorytellerAxisDto) _then) = _$StorytellerAxisDtoCopyWithImpl;
@useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class _$StorytellerAxisDtoCopyWithImpl<$Res>
    implements $StorytellerAxisDtoCopyWith<$Res> {
  _$StorytellerAxisDtoCopyWithImpl(this._self, this._then);

  final StorytellerAxisDto _self;
  final $Res Function(StorytellerAxisDto) _then;

/// Create a copy of StorytellerAxisDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,}) {
  return _then(StorytellerAxisDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAxisDto].
extension StorytellerAxisDtoPatterns on StorytellerAxisDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAxisDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAxisDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAxisDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAxisDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAxisDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAxisDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAxisDto() when $default != null:
return $default(_that.id,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAxisDto():
return $default(_that.id,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAxisDto() when $default != null:
return $default(_that.id,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAxisDto implements StorytellerAxisDto {
  const _StorytellerAxisDto({required this.id, required this.label});
  factory _StorytellerAxisDto.fromJson(Map<String, dynamic> json) => _$StorytellerAxisDtoFromJson(json);

@override final  String id;
@override final  String label;

/// Create a copy of StorytellerAxisDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAxisDtoCopyWith<_StorytellerAxisDto> get copyWith => __$StorytellerAxisDtoCopyWithImpl<_StorytellerAxisDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAxisDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAxisDto&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label);
}

@override
String toString() {
    return 'StorytellerAxisDto(id: $id, label: $label)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAxisDtoCopyWith<$Res> implements $StorytellerAxisDtoCopyWith<$Res> {
  factory _$StorytellerAxisDtoCopyWith(_StorytellerAxisDto value, $Res Function(_StorytellerAxisDto) _then) = __$StorytellerAxisDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class __$StorytellerAxisDtoCopyWithImpl<$Res>
    implements _$StorytellerAxisDtoCopyWith<$Res> {
  __$StorytellerAxisDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAxisDto _self;
  final $Res Function(_StorytellerAxisDto) _then;

/// Create a copy of StorytellerAxisDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,}) {
  return _then(_StorytellerAxisDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StorytellerRatingPreferencesDto {

 List<StorytellerAxisDto>? get ratingDimensions;
/// Create a copy of StorytellerRatingPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerRatingPreferencesDtoCopyWith<StorytellerRatingPreferencesDto> get copyWith => _$StorytellerRatingPreferencesDtoCopyWithImpl<StorytellerRatingPreferencesDto>(this as StorytellerRatingPreferencesDto, _$identity);

  /// Serializes this StorytellerRatingPreferencesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerRatingPreferencesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerRatingPreferencesDto&&const DeepCollectionEquality().equals(other.ratingDimensions, _this.ratingDimensions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerRatingPreferencesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.ratingDimensions));
}

@override
String toString() {
  final _this = this as StorytellerRatingPreferencesDto;
  return 'StorytellerRatingPreferencesDto(ratingDimensions: ${_this.ratingDimensions})';
}


}

/// @nodoc
abstract mixin class $StorytellerRatingPreferencesDtoCopyWith<$Res>  {
  factory $StorytellerRatingPreferencesDtoCopyWith(StorytellerRatingPreferencesDto value, $Res Function(StorytellerRatingPreferencesDto) _then) = _$StorytellerRatingPreferencesDtoCopyWithImpl;
@useResult
$Res call({
 List<StorytellerAxisDto>? ratingDimensions
});




}
/// @nodoc
class _$StorytellerRatingPreferencesDtoCopyWithImpl<$Res>
    implements $StorytellerRatingPreferencesDtoCopyWith<$Res> {
  _$StorytellerRatingPreferencesDtoCopyWithImpl(this._self, this._then);

  final StorytellerRatingPreferencesDto _self;
  final $Res Function(StorytellerRatingPreferencesDto) _then;

/// Create a copy of StorytellerRatingPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ratingDimensions = freezed,}) {
  return _then(StorytellerRatingPreferencesDto(
ratingDimensions: freezed == ratingDimensions ? _self.ratingDimensions : ratingDimensions // ignore: cast_nullable_to_non_nullable
as List<StorytellerAxisDto>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerRatingPreferencesDto].
extension StorytellerRatingPreferencesDtoPatterns on StorytellerRatingPreferencesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerRatingPreferencesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerRatingPreferencesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerRatingPreferencesDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerRatingPreferencesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerRatingPreferencesDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerRatingPreferencesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StorytellerAxisDto>? ratingDimensions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerRatingPreferencesDto() when $default != null:
return $default(_that.ratingDimensions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StorytellerAxisDto>? ratingDimensions)  $default,) {final _that = this;
switch (_that) {
case _StorytellerRatingPreferencesDto():
return $default(_that.ratingDimensions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StorytellerAxisDto>? ratingDimensions)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerRatingPreferencesDto() when $default != null:
return $default(_that.ratingDimensions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerRatingPreferencesDto implements StorytellerRatingPreferencesDto {
  const _StorytellerRatingPreferencesDto({ List<StorytellerAxisDto>? ratingDimensions}): _ratingDimensions = ratingDimensions;
  factory _StorytellerRatingPreferencesDto.fromJson(Map<String, dynamic> json) => _$StorytellerRatingPreferencesDtoFromJson(json);

 final  List<StorytellerAxisDto>? _ratingDimensions;
@override List<StorytellerAxisDto>? get ratingDimensions {
  final value = _ratingDimensions;
  if (value == null) return null;
  if (_ratingDimensions is EqualUnmodifiableListView) return _ratingDimensions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of StorytellerRatingPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerRatingPreferencesDtoCopyWith<_StorytellerRatingPreferencesDto> get copyWith => __$StorytellerRatingPreferencesDtoCopyWithImpl<_StorytellerRatingPreferencesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerRatingPreferencesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerRatingPreferencesDto&&const DeepCollectionEquality().equals(other.ratingDimensions, _ratingDimensions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_ratingDimensions));
}

@override
String toString() {
    return 'StorytellerRatingPreferencesDto(ratingDimensions: $ratingDimensions)';
}


}

/// @nodoc
abstract mixin class _$StorytellerRatingPreferencesDtoCopyWith<$Res> implements $StorytellerRatingPreferencesDtoCopyWith<$Res> {
  factory _$StorytellerRatingPreferencesDtoCopyWith(_StorytellerRatingPreferencesDto value, $Res Function(_StorytellerRatingPreferencesDto) _then) = __$StorytellerRatingPreferencesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<StorytellerAxisDto>? ratingDimensions
});




}
/// @nodoc
class __$StorytellerRatingPreferencesDtoCopyWithImpl<$Res>
    implements _$StorytellerRatingPreferencesDtoCopyWith<$Res> {
  __$StorytellerRatingPreferencesDtoCopyWithImpl(this._self, this._then);

  final _StorytellerRatingPreferencesDto _self;
  final $Res Function(_StorytellerRatingPreferencesDto) _then;

/// Create a copy of StorytellerRatingPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ratingDimensions = freezed,}) {
  return _then(_StorytellerRatingPreferencesDto(
ratingDimensions: freezed == ratingDimensions ? _self._ratingDimensions : ratingDimensions // ignore: cast_nullable_to_non_nullable
as List<StorytellerAxisDto>?,
  ));
}


}

// dart format on
