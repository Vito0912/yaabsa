// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_metadata_providers_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerMetadataProvidersConfigDto {

@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool get available;@JsonKey(fromJson: _parseThresholds) Map<String, String> get thresholds;
/// Create a copy of StorytellerMetadataProvidersConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerMetadataProvidersConfigDtoCopyWith<StorytellerMetadataProvidersConfigDto> get copyWith => _$StorytellerMetadataProvidersConfigDtoCopyWithImpl<StorytellerMetadataProvidersConfigDto>(this as StorytellerMetadataProvidersConfigDto, _$identity);

  /// Serializes this StorytellerMetadataProvidersConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerMetadataProvidersConfigDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerMetadataProvidersConfigDto&&(identical(other.available, _this.available) || other.available == _this.available)&&const DeepCollectionEquality().equals(other.thresholds, _this.thresholds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerMetadataProvidersConfigDto;
  return Object.hash(runtimeType,_this.available,const DeepCollectionEquality().hash(_this.thresholds));
}

@override
String toString() {
  final _this = this as StorytellerMetadataProvidersConfigDto;
  return 'StorytellerMetadataProvidersConfigDto(available: ${_this.available}, thresholds: ${_this.thresholds})';
}


}

/// @nodoc
abstract mixin class $StorytellerMetadataProvidersConfigDtoCopyWith<$Res>  {
  factory $StorytellerMetadataProvidersConfigDtoCopyWith(StorytellerMetadataProvidersConfigDto value, $Res Function(StorytellerMetadataProvidersConfigDto) _then) = _$StorytellerMetadataProvidersConfigDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool available,@JsonKey(fromJson: _parseThresholds) Map<String, String> thresholds
});




}
/// @nodoc
class _$StorytellerMetadataProvidersConfigDtoCopyWithImpl<$Res>
    implements $StorytellerMetadataProvidersConfigDtoCopyWith<$Res> {
  _$StorytellerMetadataProvidersConfigDtoCopyWithImpl(this._self, this._then);

  final StorytellerMetadataProvidersConfigDto _self;
  final $Res Function(StorytellerMetadataProvidersConfigDto) _then;

/// Create a copy of StorytellerMetadataProvidersConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? available = null,Object? thresholds = null,}) {
  return _then(StorytellerMetadataProvidersConfigDto(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,thresholds: null == thresholds ? _self.thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerMetadataProvidersConfigDto].
extension StorytellerMetadataProvidersConfigDtoPatterns on StorytellerMetadataProvidersConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerMetadataProvidersConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerMetadataProvidersConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerMetadataProvidersConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataProvidersConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerMetadataProvidersConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataProvidersConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool available, @JsonKey(fromJson: _parseThresholds)  Map<String, String> thresholds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerMetadataProvidersConfigDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool available, @JsonKey(fromJson: _parseThresholds)  Map<String, String> thresholds)  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataProvidersConfigDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool available, @JsonKey(fromJson: _parseThresholds)  Map<String, String> thresholds)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataProvidersConfigDto() when $default != null:
return $default(_that.available,_that.thresholds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerMetadataProvidersConfigDto implements StorytellerMetadataProvidersConfigDto {
  const _StorytellerMetadataProvidersConfigDto({@JsonKey(fromJson: jsonBoolRequiredFromDynamic) this.available = false, @JsonKey(fromJson: _parseThresholds)  Map<String, String> thresholds = const <String, String>{}}): _thresholds = thresholds;
  factory _StorytellerMetadataProvidersConfigDto.fromJson(Map<String, dynamic> json) => _$StorytellerMetadataProvidersConfigDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolRequiredFromDynamic) final  bool available;
 final  Map<String, String> _thresholds;
@override@JsonKey(fromJson: _parseThresholds) Map<String, String> get thresholds {
  if (_thresholds is EqualUnmodifiableMapView) return _thresholds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_thresholds);
}


/// Create a copy of StorytellerMetadataProvidersConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerMetadataProvidersConfigDtoCopyWith<_StorytellerMetadataProvidersConfigDto> get copyWith => __$StorytellerMetadataProvidersConfigDtoCopyWithImpl<_StorytellerMetadataProvidersConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerMetadataProvidersConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerMetadataProvidersConfigDto&&(identical(other.available, available) || other.available == available)&&const DeepCollectionEquality().equals(other.thresholds, _thresholds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,available,const DeepCollectionEquality().hash(_thresholds));
}

@override
String toString() {
    return 'StorytellerMetadataProvidersConfigDto(available: $available, thresholds: $thresholds)';
}


}

/// @nodoc
abstract mixin class _$StorytellerMetadataProvidersConfigDtoCopyWith<$Res> implements $StorytellerMetadataProvidersConfigDtoCopyWith<$Res> {
  factory _$StorytellerMetadataProvidersConfigDtoCopyWith(_StorytellerMetadataProvidersConfigDto value, $Res Function(_StorytellerMetadataProvidersConfigDto) _then) = __$StorytellerMetadataProvidersConfigDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool available,@JsonKey(fromJson: _parseThresholds) Map<String, String> thresholds
});




}
/// @nodoc
class __$StorytellerMetadataProvidersConfigDtoCopyWithImpl<$Res>
    implements _$StorytellerMetadataProvidersConfigDtoCopyWith<$Res> {
  __$StorytellerMetadataProvidersConfigDtoCopyWithImpl(this._self, this._then);

  final _StorytellerMetadataProvidersConfigDto _self;
  final $Res Function(_StorytellerMetadataProvidersConfigDto) _then;

/// Create a copy of StorytellerMetadataProvidersConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? available = null,Object? thresholds = null,}) {
  return _then(_StorytellerMetadataProvidersConfigDto(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,thresholds: null == thresholds ? _self._thresholds : thresholds // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}


/// @nodoc
mixin _$StorytellerMetadataMatchDto {

 String get provider; String get id; String get title; String? get subtitle; String? get releaseDate; List<String> get authors; List<String> get narrators; String? get seriesName; String? get imageUrl;
/// Create a copy of StorytellerMetadataMatchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerMetadataMatchDtoCopyWith<StorytellerMetadataMatchDto> get copyWith => _$StorytellerMetadataMatchDtoCopyWithImpl<StorytellerMetadataMatchDto>(this as StorytellerMetadataMatchDto, _$identity);

  /// Serializes this StorytellerMetadataMatchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerMetadataMatchDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerMetadataMatchDto&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&(identical(other.seriesName, _this.seriesName) || other.seriesName == _this.seriesName)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerMetadataMatchDto;
  return Object.hash(runtimeType,_this.provider,_this.id,_this.title,_this.subtitle,_this.releaseDate,const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.narrators),_this.seriesName,_this.imageUrl);
}

@override
String toString() {
  final _this = this as StorytellerMetadataMatchDto;
  return 'StorytellerMetadataMatchDto(provider: ${_this.provider}, id: ${_this.id}, title: ${_this.title}, subtitle: ${_this.subtitle}, releaseDate: ${_this.releaseDate}, authors: ${_this.authors}, narrators: ${_this.narrators}, seriesName: ${_this.seriesName}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $StorytellerMetadataMatchDtoCopyWith<$Res>  {
  factory $StorytellerMetadataMatchDtoCopyWith(StorytellerMetadataMatchDto value, $Res Function(StorytellerMetadataMatchDto) _then) = _$StorytellerMetadataMatchDtoCopyWithImpl;
@useResult
$Res call({
 String provider, String id, String title, String? subtitle, String? releaseDate, List<String> authors, List<String> narrators, String? seriesName, String? imageUrl
});




}
/// @nodoc
class _$StorytellerMetadataMatchDtoCopyWithImpl<$Res>
    implements $StorytellerMetadataMatchDtoCopyWith<$Res> {
  _$StorytellerMetadataMatchDtoCopyWithImpl(this._self, this._then);

  final StorytellerMetadataMatchDto _self;
  final $Res Function(StorytellerMetadataMatchDto) _then;

/// Create a copy of StorytellerMetadataMatchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? id = null,Object? title = null,Object? subtitle = freezed,Object? releaseDate = freezed,Object? authors = null,Object? narrators = null,Object? seriesName = freezed,Object? imageUrl = freezed,}) {
  return _then(StorytellerMetadataMatchDto(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerMetadataMatchDto].
extension StorytellerMetadataMatchDtoPatterns on StorytellerMetadataMatchDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerMetadataMatchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerMetadataMatchDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerMetadataMatchDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataMatchDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerMetadataMatchDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataMatchDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  String id,  String title,  String? subtitle,  String? releaseDate,  List<String> authors,  List<String> narrators,  String? seriesName,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerMetadataMatchDto() when $default != null:
return $default(_that.provider,_that.id,_that.title,_that.subtitle,_that.releaseDate,_that.authors,_that.narrators,_that.seriesName,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  String id,  String title,  String? subtitle,  String? releaseDate,  List<String> authors,  List<String> narrators,  String? seriesName,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataMatchDto():
return $default(_that.provider,_that.id,_that.title,_that.subtitle,_that.releaseDate,_that.authors,_that.narrators,_that.seriesName,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  String id,  String title,  String? subtitle,  String? releaseDate,  List<String> authors,  List<String> narrators,  String? seriesName,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataMatchDto() when $default != null:
return $default(_that.provider,_that.id,_that.title,_that.subtitle,_that.releaseDate,_that.authors,_that.narrators,_that.seriesName,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerMetadataMatchDto implements StorytellerMetadataMatchDto {
  const _StorytellerMetadataMatchDto({required this.provider, required this.id, required this.title, this.subtitle, this.releaseDate, required  List<String> authors, required  List<String> narrators, this.seriesName, this.imageUrl}): _authors = authors,_narrators = narrators;
  factory _StorytellerMetadataMatchDto.fromJson(Map<String, dynamic> json) => _$StorytellerMetadataMatchDtoFromJson(json);

@override final  String provider;
@override final  String id;
@override final  String title;
@override final  String? subtitle;
@override final  String? releaseDate;
 final  List<String> _authors;
@override List<String> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<String> _narrators;
@override List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

@override final  String? seriesName;
@override final  String? imageUrl;

/// Create a copy of StorytellerMetadataMatchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerMetadataMatchDtoCopyWith<_StorytellerMetadataMatchDto> get copyWith => __$StorytellerMetadataMatchDtoCopyWithImpl<_StorytellerMetadataMatchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerMetadataMatchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerMetadataMatchDto&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&(identical(other.seriesName, seriesName) || other.seriesName == seriesName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,provider,id,title,subtitle,releaseDate,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_narrators),seriesName,imageUrl);
}

@override
String toString() {
    return 'StorytellerMetadataMatchDto(provider: $provider, id: $id, title: $title, subtitle: $subtitle, releaseDate: $releaseDate, authors: $authors, narrators: $narrators, seriesName: $seriesName, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$StorytellerMetadataMatchDtoCopyWith<$Res> implements $StorytellerMetadataMatchDtoCopyWith<$Res> {
  factory _$StorytellerMetadataMatchDtoCopyWith(_StorytellerMetadataMatchDto value, $Res Function(_StorytellerMetadataMatchDto) _then) = __$StorytellerMetadataMatchDtoCopyWithImpl;
@override @useResult
$Res call({
 String provider, String id, String title, String? subtitle, String? releaseDate, List<String> authors, List<String> narrators, String? seriesName, String? imageUrl
});




}
/// @nodoc
class __$StorytellerMetadataMatchDtoCopyWithImpl<$Res>
    implements _$StorytellerMetadataMatchDtoCopyWith<$Res> {
  __$StorytellerMetadataMatchDtoCopyWithImpl(this._self, this._then);

  final _StorytellerMetadataMatchDto _self;
  final $Res Function(_StorytellerMetadataMatchDto) _then;

/// Create a copy of StorytellerMetadataMatchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? id = null,Object? title = null,Object? subtitle = freezed,Object? releaseDate = freezed,Object? authors = null,Object? narrators = null,Object? seriesName = freezed,Object? imageUrl = freezed,}) {
  return _then(_StorytellerMetadataMatchDto(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerMetadataSeriesDto {

 String get name;
/// Create a copy of StorytellerMetadataSeriesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerMetadataSeriesDtoCopyWith<StorytellerMetadataSeriesDto> get copyWith => _$StorytellerMetadataSeriesDtoCopyWithImpl<StorytellerMetadataSeriesDto>(this as StorytellerMetadataSeriesDto, _$identity);

  /// Serializes this StorytellerMetadataSeriesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerMetadataSeriesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerMetadataSeriesDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerMetadataSeriesDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as StorytellerMetadataSeriesDto;
  return 'StorytellerMetadataSeriesDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $StorytellerMetadataSeriesDtoCopyWith<$Res>  {
  factory $StorytellerMetadataSeriesDtoCopyWith(StorytellerMetadataSeriesDto value, $Res Function(StorytellerMetadataSeriesDto) _then) = _$StorytellerMetadataSeriesDtoCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$StorytellerMetadataSeriesDtoCopyWithImpl<$Res>
    implements $StorytellerMetadataSeriesDtoCopyWith<$Res> {
  _$StorytellerMetadataSeriesDtoCopyWithImpl(this._self, this._then);

  final StorytellerMetadataSeriesDto _self;
  final $Res Function(StorytellerMetadataSeriesDto) _then;

/// Create a copy of StorytellerMetadataSeriesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(StorytellerMetadataSeriesDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerMetadataSeriesDto].
extension StorytellerMetadataSeriesDtoPatterns on StorytellerMetadataSeriesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerMetadataSeriesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerMetadataSeriesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerMetadataSeriesDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataSeriesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerMetadataSeriesDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataSeriesDto() when $default != null:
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
case _StorytellerMetadataSeriesDto() when $default != null:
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
case _StorytellerMetadataSeriesDto():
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
case _StorytellerMetadataSeriesDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerMetadataSeriesDto implements StorytellerMetadataSeriesDto {
  const _StorytellerMetadataSeriesDto({required this.name});
  factory _StorytellerMetadataSeriesDto.fromJson(Map<String, dynamic> json) => _$StorytellerMetadataSeriesDtoFromJson(json);

@override final  String name;

/// Create a copy of StorytellerMetadataSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerMetadataSeriesDtoCopyWith<_StorytellerMetadataSeriesDto> get copyWith => __$StorytellerMetadataSeriesDtoCopyWithImpl<_StorytellerMetadataSeriesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerMetadataSeriesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerMetadataSeriesDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'StorytellerMetadataSeriesDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$StorytellerMetadataSeriesDtoCopyWith<$Res> implements $StorytellerMetadataSeriesDtoCopyWith<$Res> {
  factory _$StorytellerMetadataSeriesDtoCopyWith(_StorytellerMetadataSeriesDto value, $Res Function(_StorytellerMetadataSeriesDto) _then) = __$StorytellerMetadataSeriesDtoCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$StorytellerMetadataSeriesDtoCopyWithImpl<$Res>
    implements _$StorytellerMetadataSeriesDtoCopyWith<$Res> {
  __$StorytellerMetadataSeriesDtoCopyWithImpl(this._self, this._then);

  final _StorytellerMetadataSeriesDto _self;
  final $Res Function(_StorytellerMetadataSeriesDto) _then;

/// Create a copy of StorytellerMetadataSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_StorytellerMetadataSeriesDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StorytellerMetadataCandidateDto {

 String get title; String? get subtitle; String? get description; String? get language; String? get releaseDate; List<String> get authors; List<String> get narrators; List<StorytellerMetadataSeriesDto> get series; String? get imageUrl;
/// Create a copy of StorytellerMetadataCandidateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerMetadataCandidateDtoCopyWith<StorytellerMetadataCandidateDto> get copyWith => _$StorytellerMetadataCandidateDtoCopyWithImpl<StorytellerMetadataCandidateDto>(this as StorytellerMetadataCandidateDto, _$identity);

  /// Serializes this StorytellerMetadataCandidateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerMetadataCandidateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerMetadataCandidateDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.series, _this.series)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerMetadataCandidateDto;
  return Object.hash(runtimeType,_this.title,_this.subtitle,_this.description,_this.language,_this.releaseDate,const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.series),_this.imageUrl);
}

@override
String toString() {
  final _this = this as StorytellerMetadataCandidateDto;
  return 'StorytellerMetadataCandidateDto(title: ${_this.title}, subtitle: ${_this.subtitle}, description: ${_this.description}, language: ${_this.language}, releaseDate: ${_this.releaseDate}, authors: ${_this.authors}, narrators: ${_this.narrators}, series: ${_this.series}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $StorytellerMetadataCandidateDtoCopyWith<$Res>  {
  factory $StorytellerMetadataCandidateDtoCopyWith(StorytellerMetadataCandidateDto value, $Res Function(StorytellerMetadataCandidateDto) _then) = _$StorytellerMetadataCandidateDtoCopyWithImpl;
@useResult
$Res call({
 String title, String? subtitle, String? description, String? language, String? releaseDate, List<String> authors, List<String> narrators, List<StorytellerMetadataSeriesDto> series, String? imageUrl
});




}
/// @nodoc
class _$StorytellerMetadataCandidateDtoCopyWithImpl<$Res>
    implements $StorytellerMetadataCandidateDtoCopyWith<$Res> {
  _$StorytellerMetadataCandidateDtoCopyWithImpl(this._self, this._then);

  final StorytellerMetadataCandidateDto _self;
  final $Res Function(StorytellerMetadataCandidateDto) _then;

/// Create a copy of StorytellerMetadataCandidateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = freezed,Object? description = freezed,Object? language = freezed,Object? releaseDate = freezed,Object? authors = null,Object? narrators = null,Object? series = null,Object? imageUrl = freezed,}) {
  return _then(StorytellerMetadataCandidateDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<StorytellerMetadataSeriesDto>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerMetadataCandidateDto].
extension StorytellerMetadataCandidateDtoPatterns on StorytellerMetadataCandidateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerMetadataCandidateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerMetadataCandidateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerMetadataCandidateDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataCandidateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerMetadataCandidateDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerMetadataCandidateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? subtitle,  String? description,  String? language,  String? releaseDate,  List<String> authors,  List<String> narrators,  List<StorytellerMetadataSeriesDto> series,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerMetadataCandidateDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.description,_that.language,_that.releaseDate,_that.authors,_that.narrators,_that.series,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? subtitle,  String? description,  String? language,  String? releaseDate,  List<String> authors,  List<String> narrators,  List<StorytellerMetadataSeriesDto> series,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataCandidateDto():
return $default(_that.title,_that.subtitle,_that.description,_that.language,_that.releaseDate,_that.authors,_that.narrators,_that.series,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? subtitle,  String? description,  String? language,  String? releaseDate,  List<String> authors,  List<String> narrators,  List<StorytellerMetadataSeriesDto> series,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerMetadataCandidateDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.description,_that.language,_that.releaseDate,_that.authors,_that.narrators,_that.series,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerMetadataCandidateDto implements StorytellerMetadataCandidateDto {
  const _StorytellerMetadataCandidateDto({required this.title, this.subtitle, this.description, this.language, this.releaseDate, required  List<String> authors, required  List<String> narrators, required  List<StorytellerMetadataSeriesDto> series, this.imageUrl}): _authors = authors,_narrators = narrators,_series = series;
  factory _StorytellerMetadataCandidateDto.fromJson(Map<String, dynamic> json) => _$StorytellerMetadataCandidateDtoFromJson(json);

@override final  String title;
@override final  String? subtitle;
@override final  String? description;
@override final  String? language;
@override final  String? releaseDate;
 final  List<String> _authors;
@override List<String> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<String> _narrators;
@override List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<StorytellerMetadataSeriesDto> _series;
@override List<StorytellerMetadataSeriesDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override final  String? imageUrl;

/// Create a copy of StorytellerMetadataCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerMetadataCandidateDtoCopyWith<_StorytellerMetadataCandidateDto> get copyWith => __$StorytellerMetadataCandidateDtoCopyWithImpl<_StorytellerMetadataCandidateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerMetadataCandidateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerMetadataCandidateDto&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.language, language) || other.language == language)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.series, _series)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subtitle,description,language,releaseDate,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_series),imageUrl);
}

@override
String toString() {
    return 'StorytellerMetadataCandidateDto(title: $title, subtitle: $subtitle, description: $description, language: $language, releaseDate: $releaseDate, authors: $authors, narrators: $narrators, series: $series, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$StorytellerMetadataCandidateDtoCopyWith<$Res> implements $StorytellerMetadataCandidateDtoCopyWith<$Res> {
  factory _$StorytellerMetadataCandidateDtoCopyWith(_StorytellerMetadataCandidateDto value, $Res Function(_StorytellerMetadataCandidateDto) _then) = __$StorytellerMetadataCandidateDtoCopyWithImpl;
@override @useResult
$Res call({
 String title, String? subtitle, String? description, String? language, String? releaseDate, List<String> authors, List<String> narrators, List<StorytellerMetadataSeriesDto> series, String? imageUrl
});




}
/// @nodoc
class __$StorytellerMetadataCandidateDtoCopyWithImpl<$Res>
    implements _$StorytellerMetadataCandidateDtoCopyWith<$Res> {
  __$StorytellerMetadataCandidateDtoCopyWithImpl(this._self, this._then);

  final _StorytellerMetadataCandidateDto _self;
  final $Res Function(_StorytellerMetadataCandidateDto) _then;

/// Create a copy of StorytellerMetadataCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subtitle = freezed,Object? description = freezed,Object? language = freezed,Object? releaseDate = freezed,Object? authors = null,Object? narrators = null,Object? series = null,Object? imageUrl = freezed,}) {
  return _then(_StorytellerMetadataCandidateDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<StorytellerMetadataSeriesDto>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
