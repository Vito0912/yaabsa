// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_library.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaLibrary {

 String get id; String get backendType; String get name; int get displayOrder; String? get iconHint; MediaKind get primaryKind; Set<MediaKind> get supportedKinds; int? get itemCount; Map<String, Object?> get extras;
/// Create a copy of MediaLibrary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaLibraryCopyWith<MediaLibrary> get copyWith => _$MediaLibraryCopyWithImpl<MediaLibrary>(this as MediaLibrary, _$identity);

  /// Serializes this MediaLibrary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaLibrary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaLibrary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.backendType, _this.backendType) || other.backendType == _this.backendType)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.iconHint, _this.iconHint) || other.iconHint == _this.iconHint)&&(identical(other.primaryKind, _this.primaryKind) || other.primaryKind == _this.primaryKind)&&const DeepCollectionEquality().equals(other.supportedKinds, _this.supportedKinds)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&const DeepCollectionEquality().equals(other.extras, _this.extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaLibrary;
  return Object.hash(runtimeType,_this.id,_this.backendType,_this.name,_this.displayOrder,_this.iconHint,_this.primaryKind,const DeepCollectionEquality().hash(_this.supportedKinds),_this.itemCount,const DeepCollectionEquality().hash(_this.extras));
}

@override
String toString() {
  final _this = this as MediaLibrary;
  return 'MediaLibrary(id: ${_this.id}, backendType: ${_this.backendType}, name: ${_this.name}, displayOrder: ${_this.displayOrder}, iconHint: ${_this.iconHint}, primaryKind: ${_this.primaryKind}, supportedKinds: ${_this.supportedKinds}, itemCount: ${_this.itemCount}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $MediaLibraryCopyWith<$Res>  {
  factory $MediaLibraryCopyWith(MediaLibrary value, $Res Function(MediaLibrary) _then) = _$MediaLibraryCopyWithImpl;
@useResult
$Res call({
 String id, String backendType, String name, int displayOrder, String? iconHint, MediaKind primaryKind, Set<MediaKind> supportedKinds, int? itemCount, Map<String, Object?> extras
});




}
/// @nodoc
class _$MediaLibraryCopyWithImpl<$Res>
    implements $MediaLibraryCopyWith<$Res> {
  _$MediaLibraryCopyWithImpl(this._self, this._then);

  final MediaLibrary _self;
  final $Res Function(MediaLibrary) _then;

/// Create a copy of MediaLibrary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? backendType = null,Object? name = null,Object? displayOrder = null,Object? iconHint = freezed,Object? primaryKind = null,Object? supportedKinds = null,Object? itemCount = freezed,Object? extras = null,}) {
  return _then(MediaLibrary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,iconHint: freezed == iconHint ? _self.iconHint : iconHint // ignore: cast_nullable_to_non_nullable
as String?,primaryKind: null == primaryKind ? _self.primaryKind : primaryKind // ignore: cast_nullable_to_non_nullable
as MediaKind,supportedKinds: null == supportedKinds ? _self.supportedKinds : supportedKinds // ignore: cast_nullable_to_non_nullable
as Set<MediaKind>,itemCount: freezed == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int?,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaLibrary].
extension MediaLibraryPatterns on MediaLibrary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaLibrary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaLibrary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaLibrary value)  $default,){
final _that = this;
switch (_that) {
case _MediaLibrary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaLibrary value)?  $default,){
final _that = this;
switch (_that) {
case _MediaLibrary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String backendType,  String name,  int displayOrder,  String? iconHint,  MediaKind primaryKind,  Set<MediaKind> supportedKinds,  int? itemCount,  Map<String, Object?> extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaLibrary() when $default != null:
return $default(_that.id,_that.backendType,_that.name,_that.displayOrder,_that.iconHint,_that.primaryKind,_that.supportedKinds,_that.itemCount,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String backendType,  String name,  int displayOrder,  String? iconHint,  MediaKind primaryKind,  Set<MediaKind> supportedKinds,  int? itemCount,  Map<String, Object?> extras)  $default,) {final _that = this;
switch (_that) {
case _MediaLibrary():
return $default(_that.id,_that.backendType,_that.name,_that.displayOrder,_that.iconHint,_that.primaryKind,_that.supportedKinds,_that.itemCount,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String backendType,  String name,  int displayOrder,  String? iconHint,  MediaKind primaryKind,  Set<MediaKind> supportedKinds,  int? itemCount,  Map<String, Object?> extras)?  $default,) {final _that = this;
switch (_that) {
case _MediaLibrary() when $default != null:
return $default(_that.id,_that.backendType,_that.name,_that.displayOrder,_that.iconHint,_that.primaryKind,_that.supportedKinds,_that.itemCount,_that.extras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaLibrary extends MediaLibrary {
  const _MediaLibrary({required this.id, required this.backendType, required this.name, this.displayOrder = 0, this.iconHint, required this.primaryKind,  Set<MediaKind> supportedKinds = const <MediaKind>{}, this.itemCount,  Map<String, Object?> extras = const <String, Object?>{}}): _supportedKinds = supportedKinds,_extras = extras,super._();
  factory _MediaLibrary.fromJson(Map<String, dynamic> json) => _$MediaLibraryFromJson(json);

@override final  String id;
@override final  String backendType;
@override final  String name;
@override@JsonKey() final  int displayOrder;
@override final  String? iconHint;
@override final  MediaKind primaryKind;
 final  Set<MediaKind> _supportedKinds;
@override@JsonKey() Set<MediaKind> get supportedKinds {
  if (_supportedKinds is EqualUnmodifiableSetView) return _supportedKinds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_supportedKinds);
}

@override final  int? itemCount;
 final  Map<String, Object?> _extras;
@override@JsonKey() Map<String, Object?> get extras {
  if (_extras is EqualUnmodifiableMapView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extras);
}


/// Create a copy of MediaLibrary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaLibraryCopyWith<_MediaLibrary> get copyWith => __$MediaLibraryCopyWithImpl<_MediaLibrary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaLibraryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaLibrary&&(identical(other.id, id) || other.id == id)&&(identical(other.backendType, backendType) || other.backendType == backendType)&&(identical(other.name, name) || other.name == name)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.iconHint, iconHint) || other.iconHint == iconHint)&&(identical(other.primaryKind, primaryKind) || other.primaryKind == primaryKind)&&const DeepCollectionEquality().equals(other.supportedKinds, _supportedKinds)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&const DeepCollectionEquality().equals(other.extras, _extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,backendType,name,displayOrder,iconHint,primaryKind,const DeepCollectionEquality().hash(_supportedKinds),itemCount,const DeepCollectionEquality().hash(_extras));
}

@override
String toString() {
    return 'MediaLibrary(id: $id, backendType: $backendType, name: $name, displayOrder: $displayOrder, iconHint: $iconHint, primaryKind: $primaryKind, supportedKinds: $supportedKinds, itemCount: $itemCount, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$MediaLibraryCopyWith<$Res> implements $MediaLibraryCopyWith<$Res> {
  factory _$MediaLibraryCopyWith(_MediaLibrary value, $Res Function(_MediaLibrary) _then) = __$MediaLibraryCopyWithImpl;
@override @useResult
$Res call({
 String id, String backendType, String name, int displayOrder, String? iconHint, MediaKind primaryKind, Set<MediaKind> supportedKinds, int? itemCount, Map<String, Object?> extras
});




}
/// @nodoc
class __$MediaLibraryCopyWithImpl<$Res>
    implements _$MediaLibraryCopyWith<$Res> {
  __$MediaLibraryCopyWithImpl(this._self, this._then);

  final _MediaLibrary _self;
  final $Res Function(_MediaLibrary) _then;

/// Create a copy of MediaLibrary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? backendType = null,Object? name = null,Object? displayOrder = null,Object? iconHint = freezed,Object? primaryKind = null,Object? supportedKinds = null,Object? itemCount = freezed,Object? extras = null,}) {
  return _then(_MediaLibrary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,iconHint: freezed == iconHint ? _self.iconHint : iconHint // ignore: cast_nullable_to_non_nullable
as String?,primaryKind: null == primaryKind ? _self.primaryKind : primaryKind // ignore: cast_nullable_to_non_nullable
as MediaKind,supportedKinds: null == supportedKinds ? _self._supportedKinds : supportedKinds // ignore: cast_nullable_to_non_nullable
as Set<MediaKind>,itemCount: freezed == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int?,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}

// dart format on
