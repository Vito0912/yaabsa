// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cover_asset.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoverAsset {

 String get uri; Map<String, String> get headers; CoverResizeStrategy get resizeStrategy; String? get cacheKey;
/// Create a copy of CoverAsset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<CoverAsset> get copyWith => _$CoverAssetCopyWithImpl<CoverAsset>(this as CoverAsset, _$identity);

  /// Serializes this CoverAsset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoverAsset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoverAsset&&(identical(other.uri, _this.uri) || other.uri == _this.uri)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&(identical(other.resizeStrategy, _this.resizeStrategy) || other.resizeStrategy == _this.resizeStrategy)&&(identical(other.cacheKey, _this.cacheKey) || other.cacheKey == _this.cacheKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoverAsset;
  return Object.hash(runtimeType,_this.uri,const DeepCollectionEquality().hash(_this.headers),_this.resizeStrategy,_this.cacheKey);
}

@override
String toString() {
  final _this = this as CoverAsset;
  return 'CoverAsset(uri: ${_this.uri}, headers: ${_this.headers}, resizeStrategy: ${_this.resizeStrategy}, cacheKey: ${_this.cacheKey})';
}


}

/// @nodoc
abstract mixin class $CoverAssetCopyWith<$Res>  {
  factory $CoverAssetCopyWith(CoverAsset value, $Res Function(CoverAsset) _then) = _$CoverAssetCopyWithImpl;
@useResult
$Res call({
 String uri, Map<String, String> headers, CoverResizeStrategy resizeStrategy, String? cacheKey
});




}
/// @nodoc
class _$CoverAssetCopyWithImpl<$Res>
    implements $CoverAssetCopyWith<$Res> {
  _$CoverAssetCopyWithImpl(this._self, this._then);

  final CoverAsset _self;
  final $Res Function(CoverAsset) _then;

/// Create a copy of CoverAsset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uri = null,Object? headers = null,Object? resizeStrategy = null,Object? cacheKey = freezed,}) {
  return _then(CoverAsset(
uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,resizeStrategy: null == resizeStrategy ? _self.resizeStrategy : resizeStrategy // ignore: cast_nullable_to_non_nullable
as CoverResizeStrategy,cacheKey: freezed == cacheKey ? _self.cacheKey : cacheKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoverAsset].
extension CoverAssetPatterns on CoverAsset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoverAsset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoverAsset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoverAsset value)  $default,){
final _that = this;
switch (_that) {
case _CoverAsset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoverAsset value)?  $default,){
final _that = this;
switch (_that) {
case _CoverAsset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uri,  Map<String, String> headers,  CoverResizeStrategy resizeStrategy,  String? cacheKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoverAsset() when $default != null:
return $default(_that.uri,_that.headers,_that.resizeStrategy,_that.cacheKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uri,  Map<String, String> headers,  CoverResizeStrategy resizeStrategy,  String? cacheKey)  $default,) {final _that = this;
switch (_that) {
case _CoverAsset():
return $default(_that.uri,_that.headers,_that.resizeStrategy,_that.cacheKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uri,  Map<String, String> headers,  CoverResizeStrategy resizeStrategy,  String? cacheKey)?  $default,) {final _that = this;
switch (_that) {
case _CoverAsset() when $default != null:
return $default(_that.uri,_that.headers,_that.resizeStrategy,_that.cacheKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoverAsset extends CoverAsset {
  const _CoverAsset({required this.uri,  Map<String, String> headers = const <String, String>{}, this.resizeStrategy = CoverResizeStrategy.none, this.cacheKey}): _headers = headers,super._();
  factory _CoverAsset.fromJson(Map<String, dynamic> json) => _$CoverAssetFromJson(json);

@override final  String uri;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}

@override@JsonKey() final  CoverResizeStrategy resizeStrategy;
@override final  String? cacheKey;

/// Create a copy of CoverAsset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverAssetCopyWith<_CoverAsset> get copyWith => __$CoverAssetCopyWithImpl<_CoverAsset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoverAssetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoverAsset&&(identical(other.uri, uri) || other.uri == uri)&&const DeepCollectionEquality().equals(other.headers, _headers)&&(identical(other.resizeStrategy, resizeStrategy) || other.resizeStrategy == resizeStrategy)&&(identical(other.cacheKey, cacheKey) || other.cacheKey == cacheKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uri,const DeepCollectionEquality().hash(_headers),resizeStrategy,cacheKey);
}

@override
String toString() {
    return 'CoverAsset(uri: $uri, headers: $headers, resizeStrategy: $resizeStrategy, cacheKey: $cacheKey)';
}


}

/// @nodoc
abstract mixin class _$CoverAssetCopyWith<$Res> implements $CoverAssetCopyWith<$Res> {
  factory _$CoverAssetCopyWith(_CoverAsset value, $Res Function(_CoverAsset) _then) = __$CoverAssetCopyWithImpl;
@override @useResult
$Res call({
 String uri, Map<String, String> headers, CoverResizeStrategy resizeStrategy, String? cacheKey
});




}
/// @nodoc
class __$CoverAssetCopyWithImpl<$Res>
    implements _$CoverAssetCopyWith<$Res> {
  __$CoverAssetCopyWithImpl(this._self, this._then);

  final _CoverAsset _self;
  final $Res Function(_CoverAsset) _then;

/// Create a copy of CoverAsset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uri = null,Object? headers = null,Object? resizeStrategy = null,Object? cacheKey = freezed,}) {
  return _then(_CoverAsset(
uri: null == uri ? _self.uri : uri // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,resizeStrategy: null == resizeStrategy ? _self.resizeStrategy : resizeStrategy // ignore: cast_nullable_to_non_nullable
as CoverResizeStrategy,cacheKey: freezed == cacheKey ? _self.cacheKey : cacheKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
