// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ebook_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentLocatorLocations {

 List<String>? get fragments; double? get progression; int? get position; double? get totalProgression;
/// Create a copy of DocumentLocatorLocations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentLocatorLocationsCopyWith<DocumentLocatorLocations> get copyWith => _$DocumentLocatorLocationsCopyWithImpl<DocumentLocatorLocations>(this as DocumentLocatorLocations, _$identity);

  /// Serializes this DocumentLocatorLocations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DocumentLocatorLocations;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentLocatorLocations&&const DeepCollectionEquality().equals(other.fragments, _this.fragments)&&(identical(other.progression, _this.progression) || other.progression == _this.progression)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.totalProgression, _this.totalProgression) || other.totalProgression == _this.totalProgression));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DocumentLocatorLocations;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.fragments),_this.progression,_this.position,_this.totalProgression);
}

@override
String toString() {
  final _this = this as DocumentLocatorLocations;
  return 'DocumentLocatorLocations(fragments: ${_this.fragments}, progression: ${_this.progression}, position: ${_this.position}, totalProgression: ${_this.totalProgression})';
}


}

/// @nodoc
abstract mixin class $DocumentLocatorLocationsCopyWith<$Res>  {
  factory $DocumentLocatorLocationsCopyWith(DocumentLocatorLocations value, $Res Function(DocumentLocatorLocations) _then) = _$DocumentLocatorLocationsCopyWithImpl;
@useResult
$Res call({
 List<String>? fragments, double? progression, int? position, double? totalProgression
});




}
/// @nodoc
class _$DocumentLocatorLocationsCopyWithImpl<$Res>
    implements $DocumentLocatorLocationsCopyWith<$Res> {
  _$DocumentLocatorLocationsCopyWithImpl(this._self, this._then);

  final DocumentLocatorLocations _self;
  final $Res Function(DocumentLocatorLocations) _then;

/// Create a copy of DocumentLocatorLocations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fragments = freezed,Object? progression = freezed,Object? position = freezed,Object? totalProgression = freezed,}) {
  return _then(DocumentLocatorLocations(
fragments: freezed == fragments ? _self.fragments : fragments // ignore: cast_nullable_to_non_nullable
as List<String>?,progression: freezed == progression ? _self.progression : progression // ignore: cast_nullable_to_non_nullable
as double?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,totalProgression: freezed == totalProgression ? _self.totalProgression : totalProgression // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentLocatorLocations].
extension DocumentLocatorLocationsPatterns on DocumentLocatorLocations {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentLocatorLocations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentLocatorLocations() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentLocatorLocations value)  $default,){
final _that = this;
switch (_that) {
case _DocumentLocatorLocations():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentLocatorLocations value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentLocatorLocations() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String>? fragments,  double? progression,  int? position,  double? totalProgression)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentLocatorLocations() when $default != null:
return $default(_that.fragments,_that.progression,_that.position,_that.totalProgression);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String>? fragments,  double? progression,  int? position,  double? totalProgression)  $default,) {final _that = this;
switch (_that) {
case _DocumentLocatorLocations():
return $default(_that.fragments,_that.progression,_that.position,_that.totalProgression);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String>? fragments,  double? progression,  int? position,  double? totalProgression)?  $default,) {final _that = this;
switch (_that) {
case _DocumentLocatorLocations() when $default != null:
return $default(_that.fragments,_that.progression,_that.position,_that.totalProgression);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentLocatorLocations implements DocumentLocatorLocations {
  const _DocumentLocatorLocations({ List<String>? fragments, this.progression, this.position, this.totalProgression}): _fragments = fragments;
  factory _DocumentLocatorLocations.fromJson(Map<String, dynamic> json) => _$DocumentLocatorLocationsFromJson(json);

 final  List<String>? _fragments;
@override List<String>? get fragments {
  final value = _fragments;
  if (value == null) return null;
  if (_fragments is EqualUnmodifiableListView) return _fragments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  double? progression;
@override final  int? position;
@override final  double? totalProgression;

/// Create a copy of DocumentLocatorLocations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentLocatorLocationsCopyWith<_DocumentLocatorLocations> get copyWith => __$DocumentLocatorLocationsCopyWithImpl<_DocumentLocatorLocations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentLocatorLocationsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentLocatorLocations&&const DeepCollectionEquality().equals(other.fragments, _fragments)&&(identical(other.progression, progression) || other.progression == progression)&&(identical(other.position, position) || other.position == position)&&(identical(other.totalProgression, totalProgression) || other.totalProgression == totalProgression));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_fragments),progression,position,totalProgression);
}

@override
String toString() {
    return 'DocumentLocatorLocations(fragments: $fragments, progression: $progression, position: $position, totalProgression: $totalProgression)';
}


}

/// @nodoc
abstract mixin class _$DocumentLocatorLocationsCopyWith<$Res> implements $DocumentLocatorLocationsCopyWith<$Res> {
  factory _$DocumentLocatorLocationsCopyWith(_DocumentLocatorLocations value, $Res Function(_DocumentLocatorLocations) _then) = __$DocumentLocatorLocationsCopyWithImpl;
@override @useResult
$Res call({
 List<String>? fragments, double? progression, int? position, double? totalProgression
});




}
/// @nodoc
class __$DocumentLocatorLocationsCopyWithImpl<$Res>
    implements _$DocumentLocatorLocationsCopyWith<$Res> {
  __$DocumentLocatorLocationsCopyWithImpl(this._self, this._then);

  final _DocumentLocatorLocations _self;
  final $Res Function(_DocumentLocatorLocations) _then;

/// Create a copy of DocumentLocatorLocations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fragments = freezed,Object? progression = freezed,Object? position = freezed,Object? totalProgression = freezed,}) {
  return _then(_DocumentLocatorLocations(
fragments: freezed == fragments ? _self._fragments : fragments // ignore: cast_nullable_to_non_nullable
as List<String>?,progression: freezed == progression ? _self.progression : progression // ignore: cast_nullable_to_non_nullable
as double?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,totalProgression: freezed == totalProgression ? _self.totalProgression : totalProgression // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$DocumentLocator {

 String get href; String? get type; String? get title; DocumentLocatorLocations? get locations;
/// Create a copy of DocumentLocator
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentLocatorCopyWith<DocumentLocator> get copyWith => _$DocumentLocatorCopyWithImpl<DocumentLocator>(this as DocumentLocator, _$identity);

  /// Serializes this DocumentLocator to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DocumentLocator;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentLocator&&(identical(other.href, _this.href) || other.href == _this.href)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.locations, _this.locations) || other.locations == _this.locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DocumentLocator;
  return Object.hash(runtimeType,_this.href,_this.type,_this.title,_this.locations);
}

@override
String toString() {
  final _this = this as DocumentLocator;
  return 'DocumentLocator(href: ${_this.href}, type: ${_this.type}, title: ${_this.title}, locations: ${_this.locations})';
}


}

/// @nodoc
abstract mixin class $DocumentLocatorCopyWith<$Res>  {
  factory $DocumentLocatorCopyWith(DocumentLocator value, $Res Function(DocumentLocator) _then) = _$DocumentLocatorCopyWithImpl;
@useResult
$Res call({
 String href, String? type, String? title, DocumentLocatorLocations? locations
});


$DocumentLocatorLocationsCopyWith<$Res>? get locations;

}
/// @nodoc
class _$DocumentLocatorCopyWithImpl<$Res>
    implements $DocumentLocatorCopyWith<$Res> {
  _$DocumentLocatorCopyWithImpl(this._self, this._then);

  final DocumentLocator _self;
  final $Res Function(DocumentLocator) _then;

/// Create a copy of DocumentLocator
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? href = null,Object? type = freezed,Object? title = freezed,Object? locations = freezed,}) {
  return _then(DocumentLocator(
href: null == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,locations: freezed == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as DocumentLocatorLocations?,
  ));
}
/// Create a copy of DocumentLocator
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentLocatorLocationsCopyWith<$Res>? get locations {
    if (_self.locations == null) {
    return null;
  }

  return $DocumentLocatorLocationsCopyWith<$Res>(_self.locations!, (value) {
    return _then(_self.copyWith(locations: value));
  });
}
}


/// Adds pattern-matching-related methods to [DocumentLocator].
extension DocumentLocatorPatterns on DocumentLocator {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentLocator value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentLocator() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentLocator value)  $default,){
final _that = this;
switch (_that) {
case _DocumentLocator():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentLocator value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentLocator() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String href,  String? type,  String? title,  DocumentLocatorLocations? locations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentLocator() when $default != null:
return $default(_that.href,_that.type,_that.title,_that.locations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String href,  String? type,  String? title,  DocumentLocatorLocations? locations)  $default,) {final _that = this;
switch (_that) {
case _DocumentLocator():
return $default(_that.href,_that.type,_that.title,_that.locations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String href,  String? type,  String? title,  DocumentLocatorLocations? locations)?  $default,) {final _that = this;
switch (_that) {
case _DocumentLocator() when $default != null:
return $default(_that.href,_that.type,_that.title,_that.locations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentLocator implements DocumentLocator {
  const _DocumentLocator({required this.href, this.type, this.title, this.locations});
  factory _DocumentLocator.fromJson(Map<String, dynamic> json) => _$DocumentLocatorFromJson(json);

@override final  String href;
@override final  String? type;
@override final  String? title;
@override final  DocumentLocatorLocations? locations;

/// Create a copy of DocumentLocator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentLocatorCopyWith<_DocumentLocator> get copyWith => __$DocumentLocatorCopyWithImpl<_DocumentLocator>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentLocatorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentLocator&&(identical(other.href, href) || other.href == href)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.locations, locations) || other.locations == locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,href,type,title,locations);
}

@override
String toString() {
    return 'DocumentLocator(href: $href, type: $type, title: $title, locations: $locations)';
}


}

/// @nodoc
abstract mixin class _$DocumentLocatorCopyWith<$Res> implements $DocumentLocatorCopyWith<$Res> {
  factory _$DocumentLocatorCopyWith(_DocumentLocator value, $Res Function(_DocumentLocator) _then) = __$DocumentLocatorCopyWithImpl;
@override @useResult
$Res call({
 String href, String? type, String? title, DocumentLocatorLocations? locations
});


@override $DocumentLocatorLocationsCopyWith<$Res>? get locations;

}
/// @nodoc
class __$DocumentLocatorCopyWithImpl<$Res>
    implements _$DocumentLocatorCopyWith<$Res> {
  __$DocumentLocatorCopyWithImpl(this._self, this._then);

  final _DocumentLocator _self;
  final $Res Function(_DocumentLocator) _then;

/// Create a copy of DocumentLocator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? href = null,Object? type = freezed,Object? title = freezed,Object? locations = freezed,}) {
  return _then(_DocumentLocator(
href: null == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,locations: freezed == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as DocumentLocatorLocations?,
  ));
}

/// Create a copy of DocumentLocator
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentLocatorLocationsCopyWith<$Res>? get locations {
    if (_self.locations == null) {
    return null;
  }

  return $DocumentLocatorLocationsCopyWith<$Res>(_self.locations!, (value) {
    return _then(_self.copyWith(locations: value));
  });
}
}


/// @nodoc
mixin _$EbookAsset {

 String get downloadUri; Map<String, String> get headers; String get format; int? get sizeBytes; String? get fileId; String? get etag; bool get hasMediaOverlays;
/// Create a copy of EbookAsset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EbookAssetCopyWith<EbookAsset> get copyWith => _$EbookAssetCopyWithImpl<EbookAsset>(this as EbookAsset, _$identity);

  /// Serializes this EbookAsset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EbookAsset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EbookAsset&&(identical(other.downloadUri, _this.downloadUri) || other.downloadUri == _this.downloadUri)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId)&&(identical(other.etag, _this.etag) || other.etag == _this.etag)&&(identical(other.hasMediaOverlays, _this.hasMediaOverlays) || other.hasMediaOverlays == _this.hasMediaOverlays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EbookAsset;
  return Object.hash(runtimeType,_this.downloadUri,const DeepCollectionEquality().hash(_this.headers),_this.format,_this.sizeBytes,_this.fileId,_this.etag,_this.hasMediaOverlays);
}

@override
String toString() {
  final _this = this as EbookAsset;
  return 'EbookAsset(downloadUri: ${_this.downloadUri}, headers: ${_this.headers}, format: ${_this.format}, sizeBytes: ${_this.sizeBytes}, fileId: ${_this.fileId}, etag: ${_this.etag}, hasMediaOverlays: ${_this.hasMediaOverlays})';
}


}

/// @nodoc
abstract mixin class $EbookAssetCopyWith<$Res>  {
  factory $EbookAssetCopyWith(EbookAsset value, $Res Function(EbookAsset) _then) = _$EbookAssetCopyWithImpl;
@useResult
$Res call({
 String downloadUri, Map<String, String> headers, String format, int? sizeBytes, String? fileId, String? etag, bool hasMediaOverlays
});




}
/// @nodoc
class _$EbookAssetCopyWithImpl<$Res>
    implements $EbookAssetCopyWith<$Res> {
  _$EbookAssetCopyWithImpl(this._self, this._then);

  final EbookAsset _self;
  final $Res Function(EbookAsset) _then;

/// Create a copy of EbookAsset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? downloadUri = null,Object? headers = null,Object? format = null,Object? sizeBytes = freezed,Object? fileId = freezed,Object? etag = freezed,Object? hasMediaOverlays = null,}) {
  return _then(EbookAsset(
downloadUri: null == downloadUri ? _self.downloadUri : downloadUri // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,etag: freezed == etag ? _self.etag : etag // ignore: cast_nullable_to_non_nullable
as String?,hasMediaOverlays: null == hasMediaOverlays ? _self.hasMediaOverlays : hasMediaOverlays // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EbookAsset].
extension EbookAssetPatterns on EbookAsset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EbookAsset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EbookAsset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EbookAsset value)  $default,){
final _that = this;
switch (_that) {
case _EbookAsset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EbookAsset value)?  $default,){
final _that = this;
switch (_that) {
case _EbookAsset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String downloadUri,  Map<String, String> headers,  String format,  int? sizeBytes,  String? fileId,  String? etag,  bool hasMediaOverlays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EbookAsset() when $default != null:
return $default(_that.downloadUri,_that.headers,_that.format,_that.sizeBytes,_that.fileId,_that.etag,_that.hasMediaOverlays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String downloadUri,  Map<String, String> headers,  String format,  int? sizeBytes,  String? fileId,  String? etag,  bool hasMediaOverlays)  $default,) {final _that = this;
switch (_that) {
case _EbookAsset():
return $default(_that.downloadUri,_that.headers,_that.format,_that.sizeBytes,_that.fileId,_that.etag,_that.hasMediaOverlays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String downloadUri,  Map<String, String> headers,  String format,  int? sizeBytes,  String? fileId,  String? etag,  bool hasMediaOverlays)?  $default,) {final _that = this;
switch (_that) {
case _EbookAsset() when $default != null:
return $default(_that.downloadUri,_that.headers,_that.format,_that.sizeBytes,_that.fileId,_that.etag,_that.hasMediaOverlays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EbookAsset implements EbookAsset {
  const _EbookAsset({required this.downloadUri,  Map<String, String> headers = const <String, String>{}, required this.format, this.sizeBytes, this.fileId, this.etag, this.hasMediaOverlays = false}): _headers = headers;
  factory _EbookAsset.fromJson(Map<String, dynamic> json) => _$EbookAssetFromJson(json);

@override final  String downloadUri;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}

@override final  String format;
@override final  int? sizeBytes;
@override final  String? fileId;
@override final  String? etag;
@override@JsonKey() final  bool hasMediaOverlays;

/// Create a copy of EbookAsset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EbookAssetCopyWith<_EbookAsset> get copyWith => __$EbookAssetCopyWithImpl<_EbookAsset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EbookAssetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EbookAsset&&(identical(other.downloadUri, downloadUri) || other.downloadUri == downloadUri)&&const DeepCollectionEquality().equals(other.headers, _headers)&&(identical(other.format, format) || other.format == format)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.etag, etag) || other.etag == etag)&&(identical(other.hasMediaOverlays, hasMediaOverlays) || other.hasMediaOverlays == hasMediaOverlays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,downloadUri,const DeepCollectionEquality().hash(_headers),format,sizeBytes,fileId,etag,hasMediaOverlays);
}

@override
String toString() {
    return 'EbookAsset(downloadUri: $downloadUri, headers: $headers, format: $format, sizeBytes: $sizeBytes, fileId: $fileId, etag: $etag, hasMediaOverlays: $hasMediaOverlays)';
}


}

/// @nodoc
abstract mixin class _$EbookAssetCopyWith<$Res> implements $EbookAssetCopyWith<$Res> {
  factory _$EbookAssetCopyWith(_EbookAsset value, $Res Function(_EbookAsset) _then) = __$EbookAssetCopyWithImpl;
@override @useResult
$Res call({
 String downloadUri, Map<String, String> headers, String format, int? sizeBytes, String? fileId, String? etag, bool hasMediaOverlays
});




}
/// @nodoc
class __$EbookAssetCopyWithImpl<$Res>
    implements _$EbookAssetCopyWith<$Res> {
  __$EbookAssetCopyWithImpl(this._self, this._then);

  final _EbookAsset _self;
  final $Res Function(_EbookAsset) _then;

/// Create a copy of EbookAsset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? downloadUri = null,Object? headers = null,Object? format = null,Object? sizeBytes = freezed,Object? fileId = freezed,Object? etag = freezed,Object? hasMediaOverlays = null,}) {
  return _then(_EbookAsset(
downloadUri: null == downloadUri ? _self.downloadUri : downloadUri // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,etag: freezed == etag ? _self.etag : etag // ignore: cast_nullable_to_non_nullable
as String?,hasMediaOverlays: null == hasMediaOverlays ? _self.hasMediaOverlays : hasMediaOverlays // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$DocumentReadingProgress {

 String get itemId; String get location; double get progress; DocumentLocator? get locator; int? get version; String? get deviceId; String? get deviceName; int? get updatedAtEpochMs; String? get source;
/// Create a copy of DocumentReadingProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentReadingProgressCopyWith<DocumentReadingProgress> get copyWith => _$DocumentReadingProgressCopyWithImpl<DocumentReadingProgress>(this as DocumentReadingProgress, _$identity);

  /// Serializes this DocumentReadingProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DocumentReadingProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentReadingProgress&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.locator, _this.locator) || other.locator == _this.locator)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.deviceName, _this.deviceName) || other.deviceName == _this.deviceName)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DocumentReadingProgress;
  return Object.hash(runtimeType,_this.itemId,_this.location,_this.progress,_this.locator,_this.version,_this.deviceId,_this.deviceName,_this.updatedAtEpochMs,_this.source);
}

@override
String toString() {
  final _this = this as DocumentReadingProgress;
  return 'DocumentReadingProgress(itemId: ${_this.itemId}, location: ${_this.location}, progress: ${_this.progress}, locator: ${_this.locator}, version: ${_this.version}, deviceId: ${_this.deviceId}, deviceName: ${_this.deviceName}, updatedAtEpochMs: ${_this.updatedAtEpochMs}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $DocumentReadingProgressCopyWith<$Res>  {
  factory $DocumentReadingProgressCopyWith(DocumentReadingProgress value, $Res Function(DocumentReadingProgress) _then) = _$DocumentReadingProgressCopyWithImpl;
@useResult
$Res call({
 String itemId, String location, double progress, DocumentLocator? locator, int? version, String? deviceId, String? deviceName, int? updatedAtEpochMs, String? source
});


$DocumentLocatorCopyWith<$Res>? get locator;

}
/// @nodoc
class _$DocumentReadingProgressCopyWithImpl<$Res>
    implements $DocumentReadingProgressCopyWith<$Res> {
  _$DocumentReadingProgressCopyWithImpl(this._self, this._then);

  final DocumentReadingProgress _self;
  final $Res Function(DocumentReadingProgress) _then;

/// Create a copy of DocumentReadingProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? location = null,Object? progress = null,Object? locator = freezed,Object? version = freezed,Object? deviceId = freezed,Object? deviceName = freezed,Object? updatedAtEpochMs = freezed,Object? source = freezed,}) {
  return _then(DocumentReadingProgress(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,locator: freezed == locator ? _self.locator : locator // ignore: cast_nullable_to_non_nullable
as DocumentLocator?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DocumentReadingProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentLocatorCopyWith<$Res>? get locator {
    if (_self.locator == null) {
    return null;
  }

  return $DocumentLocatorCopyWith<$Res>(_self.locator!, (value) {
    return _then(_self.copyWith(locator: value));
  });
}
}


/// Adds pattern-matching-related methods to [DocumentReadingProgress].
extension DocumentReadingProgressPatterns on DocumentReadingProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentReadingProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentReadingProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentReadingProgress value)  $default,){
final _that = this;
switch (_that) {
case _DocumentReadingProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentReadingProgress value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentReadingProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String location,  double progress,  DocumentLocator? locator,  int? version,  String? deviceId,  String? deviceName,  int? updatedAtEpochMs,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentReadingProgress() when $default != null:
return $default(_that.itemId,_that.location,_that.progress,_that.locator,_that.version,_that.deviceId,_that.deviceName,_that.updatedAtEpochMs,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String location,  double progress,  DocumentLocator? locator,  int? version,  String? deviceId,  String? deviceName,  int? updatedAtEpochMs,  String? source)  $default,) {final _that = this;
switch (_that) {
case _DocumentReadingProgress():
return $default(_that.itemId,_that.location,_that.progress,_that.locator,_that.version,_that.deviceId,_that.deviceName,_that.updatedAtEpochMs,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String location,  double progress,  DocumentLocator? locator,  int? version,  String? deviceId,  String? deviceName,  int? updatedAtEpochMs,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _DocumentReadingProgress() when $default != null:
return $default(_that.itemId,_that.location,_that.progress,_that.locator,_that.version,_that.deviceId,_that.deviceName,_that.updatedAtEpochMs,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentReadingProgress implements DocumentReadingProgress {
  const _DocumentReadingProgress({required this.itemId, required this.location, this.progress = 0, this.locator, this.version, this.deviceId, this.deviceName, this.updatedAtEpochMs, this.source});
  factory _DocumentReadingProgress.fromJson(Map<String, dynamic> json) => _$DocumentReadingProgressFromJson(json);

@override final  String itemId;
@override final  String location;
@override@JsonKey() final  double progress;
@override final  DocumentLocator? locator;
@override final  int? version;
@override final  String? deviceId;
@override final  String? deviceName;
@override final  int? updatedAtEpochMs;
@override final  String? source;

/// Create a copy of DocumentReadingProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentReadingProgressCopyWith<_DocumentReadingProgress> get copyWith => __$DocumentReadingProgressCopyWithImpl<_DocumentReadingProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentReadingProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentReadingProgress&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.location, location) || other.location == location)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.locator, locator) || other.locator == locator)&&(identical(other.version, version) || other.version == version)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,location,progress,locator,version,deviceId,deviceName,updatedAtEpochMs,source);
}

@override
String toString() {
    return 'DocumentReadingProgress(itemId: $itemId, location: $location, progress: $progress, locator: $locator, version: $version, deviceId: $deviceId, deviceName: $deviceName, updatedAtEpochMs: $updatedAtEpochMs, source: $source)';
}


}

/// @nodoc
abstract mixin class _$DocumentReadingProgressCopyWith<$Res> implements $DocumentReadingProgressCopyWith<$Res> {
  factory _$DocumentReadingProgressCopyWith(_DocumentReadingProgress value, $Res Function(_DocumentReadingProgress) _then) = __$DocumentReadingProgressCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String location, double progress, DocumentLocator? locator, int? version, String? deviceId, String? deviceName, int? updatedAtEpochMs, String? source
});


@override $DocumentLocatorCopyWith<$Res>? get locator;

}
/// @nodoc
class __$DocumentReadingProgressCopyWithImpl<$Res>
    implements _$DocumentReadingProgressCopyWith<$Res> {
  __$DocumentReadingProgressCopyWithImpl(this._self, this._then);

  final _DocumentReadingProgress _self;
  final $Res Function(_DocumentReadingProgress) _then;

/// Create a copy of DocumentReadingProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? location = null,Object? progress = null,Object? locator = freezed,Object? version = freezed,Object? deviceId = freezed,Object? deviceName = freezed,Object? updatedAtEpochMs = freezed,Object? source = freezed,}) {
  return _then(_DocumentReadingProgress(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,locator: freezed == locator ? _self.locator : locator // ignore: cast_nullable_to_non_nullable
as DocumentLocator?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DocumentReadingProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentLocatorCopyWith<$Res>? get locator {
    if (_self.locator == null) {
    return null;
  }

  return $DocumentLocatorCopyWith<$Res>(_self.locator!, (value) {
    return _then(_self.copyWith(locator: value));
  });
}
}


/// @nodoc
mixin _$EreaderDevice {

 String get id; String get name; String get email; bool get isDefault; String? get availability;
/// Create a copy of EreaderDevice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EreaderDeviceCopyWith<EreaderDevice> get copyWith => _$EreaderDeviceCopyWithImpl<EreaderDevice>(this as EreaderDevice, _$identity);

  /// Serializes this EreaderDevice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EreaderDevice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EreaderDevice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&(identical(other.availability, _this.availability) || other.availability == _this.availability));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EreaderDevice;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.isDefault,_this.availability);
}

@override
String toString() {
  final _this = this as EreaderDevice;
  return 'EreaderDevice(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, isDefault: ${_this.isDefault}, availability: ${_this.availability})';
}


}

/// @nodoc
abstract mixin class $EreaderDeviceCopyWith<$Res>  {
  factory $EreaderDeviceCopyWith(EreaderDevice value, $Res Function(EreaderDevice) _then) = _$EreaderDeviceCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, bool isDefault, String? availability
});




}
/// @nodoc
class _$EreaderDeviceCopyWithImpl<$Res>
    implements $EreaderDeviceCopyWith<$Res> {
  _$EreaderDeviceCopyWithImpl(this._self, this._then);

  final EreaderDevice _self;
  final $Res Function(EreaderDevice) _then;

/// Create a copy of EreaderDevice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isDefault = null,Object? availability = freezed,}) {
  return _then(EreaderDevice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,availability: freezed == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EreaderDevice].
extension EreaderDevicePatterns on EreaderDevice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EreaderDevice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EreaderDevice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EreaderDevice value)  $default,){
final _that = this;
switch (_that) {
case _EreaderDevice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EreaderDevice value)?  $default,){
final _that = this;
switch (_that) {
case _EreaderDevice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isDefault,  String? availability)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EreaderDevice() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isDefault,_that.availability);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isDefault,  String? availability)  $default,) {final _that = this;
switch (_that) {
case _EreaderDevice():
return $default(_that.id,_that.name,_that.email,_that.isDefault,_that.availability);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  bool isDefault,  String? availability)?  $default,) {final _that = this;
switch (_that) {
case _EreaderDevice() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isDefault,_that.availability);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EreaderDevice implements EreaderDevice {
  const _EreaderDevice({required this.id, required this.name, required this.email, this.isDefault = false, this.availability});
  factory _EreaderDevice.fromJson(Map<String, dynamic> json) => _$EreaderDeviceFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override@JsonKey() final  bool isDefault;
@override final  String? availability;

/// Create a copy of EreaderDevice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EreaderDeviceCopyWith<_EreaderDevice> get copyWith => __$EreaderDeviceCopyWithImpl<_EreaderDevice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EreaderDeviceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EreaderDevice&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.availability, availability) || other.availability == availability));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,isDefault,availability);
}

@override
String toString() {
    return 'EreaderDevice(id: $id, name: $name, email: $email, isDefault: $isDefault, availability: $availability)';
}


}

/// @nodoc
abstract mixin class _$EreaderDeviceCopyWith<$Res> implements $EreaderDeviceCopyWith<$Res> {
  factory _$EreaderDeviceCopyWith(_EreaderDevice value, $Res Function(_EreaderDevice) _then) = __$EreaderDeviceCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, bool isDefault, String? availability
});




}
/// @nodoc
class __$EreaderDeviceCopyWithImpl<$Res>
    implements _$EreaderDeviceCopyWith<$Res> {
  __$EreaderDeviceCopyWithImpl(this._self, this._then);

  final _EreaderDevice _self;
  final $Res Function(_EreaderDevice) _then;

/// Create a copy of EreaderDevice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isDefault = null,Object? availability = freezed,}) {
  return _then(_EreaderDevice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,availability: freezed == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EreaderDeliveryResult {

 int get sentCount; int get skippedCount;
/// Create a copy of EreaderDeliveryResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EreaderDeliveryResultCopyWith<EreaderDeliveryResult> get copyWith => _$EreaderDeliveryResultCopyWithImpl<EreaderDeliveryResult>(this as EreaderDeliveryResult, _$identity);

  /// Serializes this EreaderDeliveryResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EreaderDeliveryResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EreaderDeliveryResult&&(identical(other.sentCount, _this.sentCount) || other.sentCount == _this.sentCount)&&(identical(other.skippedCount, _this.skippedCount) || other.skippedCount == _this.skippedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EreaderDeliveryResult;
  return Object.hash(runtimeType,_this.sentCount,_this.skippedCount);
}

@override
String toString() {
  final _this = this as EreaderDeliveryResult;
  return 'EreaderDeliveryResult(sentCount: ${_this.sentCount}, skippedCount: ${_this.skippedCount})';
}


}

/// @nodoc
abstract mixin class $EreaderDeliveryResultCopyWith<$Res>  {
  factory $EreaderDeliveryResultCopyWith(EreaderDeliveryResult value, $Res Function(EreaderDeliveryResult) _then) = _$EreaderDeliveryResultCopyWithImpl;
@useResult
$Res call({
 int sentCount, int skippedCount
});




}
/// @nodoc
class _$EreaderDeliveryResultCopyWithImpl<$Res>
    implements $EreaderDeliveryResultCopyWith<$Res> {
  _$EreaderDeliveryResultCopyWithImpl(this._self, this._then);

  final EreaderDeliveryResult _self;
  final $Res Function(EreaderDeliveryResult) _then;

/// Create a copy of EreaderDeliveryResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sentCount = null,Object? skippedCount = null,}) {
  return _then(EreaderDeliveryResult(
sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EreaderDeliveryResult].
extension EreaderDeliveryResultPatterns on EreaderDeliveryResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EreaderDeliveryResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EreaderDeliveryResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EreaderDeliveryResult value)  $default,){
final _that = this;
switch (_that) {
case _EreaderDeliveryResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EreaderDeliveryResult value)?  $default,){
final _that = this;
switch (_that) {
case _EreaderDeliveryResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sentCount,  int skippedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EreaderDeliveryResult() when $default != null:
return $default(_that.sentCount,_that.skippedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sentCount,  int skippedCount)  $default,) {final _that = this;
switch (_that) {
case _EreaderDeliveryResult():
return $default(_that.sentCount,_that.skippedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sentCount,  int skippedCount)?  $default,) {final _that = this;
switch (_that) {
case _EreaderDeliveryResult() when $default != null:
return $default(_that.sentCount,_that.skippedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EreaderDeliveryResult implements EreaderDeliveryResult {
  const _EreaderDeliveryResult({this.sentCount = 0, this.skippedCount = 0});
  factory _EreaderDeliveryResult.fromJson(Map<String, dynamic> json) => _$EreaderDeliveryResultFromJson(json);

@override@JsonKey() final  int sentCount;
@override@JsonKey() final  int skippedCount;

/// Create a copy of EreaderDeliveryResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EreaderDeliveryResultCopyWith<_EreaderDeliveryResult> get copyWith => __$EreaderDeliveryResultCopyWithImpl<_EreaderDeliveryResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EreaderDeliveryResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EreaderDeliveryResult&&(identical(other.sentCount, sentCount) || other.sentCount == sentCount)&&(identical(other.skippedCount, skippedCount) || other.skippedCount == skippedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sentCount,skippedCount);
}

@override
String toString() {
    return 'EreaderDeliveryResult(sentCount: $sentCount, skippedCount: $skippedCount)';
}


}

/// @nodoc
abstract mixin class _$EreaderDeliveryResultCopyWith<$Res> implements $EreaderDeliveryResultCopyWith<$Res> {
  factory _$EreaderDeliveryResultCopyWith(_EreaderDeliveryResult value, $Res Function(_EreaderDeliveryResult) _then) = __$EreaderDeliveryResultCopyWithImpl;
@override @useResult
$Res call({
 int sentCount, int skippedCount
});




}
/// @nodoc
class __$EreaderDeliveryResultCopyWithImpl<$Res>
    implements _$EreaderDeliveryResultCopyWith<$Res> {
  __$EreaderDeliveryResultCopyWithImpl(this._self, this._then);

  final _EreaderDeliveryResult _self;
  final $Res Function(_EreaderDeliveryResult) _then;

/// Create a copy of EreaderDeliveryResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sentCount = null,Object? skippedCount = null,}) {
  return _then(_EreaderDeliveryResult(
sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,skippedCount: null == skippedCount ? _self.skippedCount : skippedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EreaderDeliveryStatus {

 bool get isConfigured; List<EreaderDevice> get devices;
/// Create a copy of EreaderDeliveryStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EreaderDeliveryStatusCopyWith<EreaderDeliveryStatus> get copyWith => _$EreaderDeliveryStatusCopyWithImpl<EreaderDeliveryStatus>(this as EreaderDeliveryStatus, _$identity);

  /// Serializes this EreaderDeliveryStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EreaderDeliveryStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EreaderDeliveryStatus&&(identical(other.isConfigured, _this.isConfigured) || other.isConfigured == _this.isConfigured)&&const DeepCollectionEquality().equals(other.devices, _this.devices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EreaderDeliveryStatus;
  return Object.hash(runtimeType,_this.isConfigured,const DeepCollectionEquality().hash(_this.devices));
}

@override
String toString() {
  final _this = this as EreaderDeliveryStatus;
  return 'EreaderDeliveryStatus(isConfigured: ${_this.isConfigured}, devices: ${_this.devices})';
}


}

/// @nodoc
abstract mixin class $EreaderDeliveryStatusCopyWith<$Res>  {
  factory $EreaderDeliveryStatusCopyWith(EreaderDeliveryStatus value, $Res Function(EreaderDeliveryStatus) _then) = _$EreaderDeliveryStatusCopyWithImpl;
@useResult
$Res call({
 bool isConfigured, List<EreaderDevice> devices
});




}
/// @nodoc
class _$EreaderDeliveryStatusCopyWithImpl<$Res>
    implements $EreaderDeliveryStatusCopyWith<$Res> {
  _$EreaderDeliveryStatusCopyWithImpl(this._self, this._then);

  final EreaderDeliveryStatus _self;
  final $Res Function(EreaderDeliveryStatus) _then;

/// Create a copy of EreaderDeliveryStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isConfigured = null,Object? devices = null,}) {
  return _then(EreaderDeliveryStatus(
isConfigured: null == isConfigured ? _self.isConfigured : isConfigured // ignore: cast_nullable_to_non_nullable
as bool,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<EreaderDevice>,
  ));
}

}


/// Adds pattern-matching-related methods to [EreaderDeliveryStatus].
extension EreaderDeliveryStatusPatterns on EreaderDeliveryStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EreaderDeliveryStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EreaderDeliveryStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EreaderDeliveryStatus value)  $default,){
final _that = this;
switch (_that) {
case _EreaderDeliveryStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EreaderDeliveryStatus value)?  $default,){
final _that = this;
switch (_that) {
case _EreaderDeliveryStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isConfigured,  List<EreaderDevice> devices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EreaderDeliveryStatus() when $default != null:
return $default(_that.isConfigured,_that.devices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isConfigured,  List<EreaderDevice> devices)  $default,) {final _that = this;
switch (_that) {
case _EreaderDeliveryStatus():
return $default(_that.isConfigured,_that.devices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isConfigured,  List<EreaderDevice> devices)?  $default,) {final _that = this;
switch (_that) {
case _EreaderDeliveryStatus() when $default != null:
return $default(_that.isConfigured,_that.devices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EreaderDeliveryStatus implements EreaderDeliveryStatus {
  const _EreaderDeliveryStatus({this.isConfigured = false,  List<EreaderDevice> devices = const <EreaderDevice>[]}): _devices = devices;
  factory _EreaderDeliveryStatus.fromJson(Map<String, dynamic> json) => _$EreaderDeliveryStatusFromJson(json);

@override@JsonKey() final  bool isConfigured;
 final  List<EreaderDevice> _devices;
@override@JsonKey() List<EreaderDevice> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}


/// Create a copy of EreaderDeliveryStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EreaderDeliveryStatusCopyWith<_EreaderDeliveryStatus> get copyWith => __$EreaderDeliveryStatusCopyWithImpl<_EreaderDeliveryStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EreaderDeliveryStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EreaderDeliveryStatus&&(identical(other.isConfigured, isConfigured) || other.isConfigured == isConfigured)&&const DeepCollectionEquality().equals(other.devices, _devices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isConfigured,const DeepCollectionEquality().hash(_devices));
}

@override
String toString() {
    return 'EreaderDeliveryStatus(isConfigured: $isConfigured, devices: $devices)';
}


}

/// @nodoc
abstract mixin class _$EreaderDeliveryStatusCopyWith<$Res> implements $EreaderDeliveryStatusCopyWith<$Res> {
  factory _$EreaderDeliveryStatusCopyWith(_EreaderDeliveryStatus value, $Res Function(_EreaderDeliveryStatus) _then) = __$EreaderDeliveryStatusCopyWithImpl;
@override @useResult
$Res call({
 bool isConfigured, List<EreaderDevice> devices
});




}
/// @nodoc
class __$EreaderDeliveryStatusCopyWithImpl<$Res>
    implements _$EreaderDeliveryStatusCopyWith<$Res> {
  __$EreaderDeliveryStatusCopyWithImpl(this._self, this._then);

  final _EreaderDeliveryStatus _self;
  final $Res Function(_EreaderDeliveryStatus) _then;

/// Create a copy of EreaderDeliveryStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isConfigured = null,Object? devices = null,}) {
  return _then(_EreaderDeliveryStatus(
isConfigured: null == isConfigured ? _self.isConfigured : isConfigured // ignore: cast_nullable_to_non_nullable
as bool,devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<EreaderDevice>,
  ));
}


}


/// @nodoc
mixin _$ReadAlongAlignment {

 String get state; String? get reason; Map<String, Object?> get payload; String? get etag;
/// Create a copy of ReadAlongAlignment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadAlongAlignmentCopyWith<ReadAlongAlignment> get copyWith => _$ReadAlongAlignmentCopyWithImpl<ReadAlongAlignment>(this as ReadAlongAlignment, _$identity);

  /// Serializes this ReadAlongAlignment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadAlongAlignment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadAlongAlignment&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&const DeepCollectionEquality().equals(other.payload, _this.payload)&&(identical(other.etag, _this.etag) || other.etag == _this.etag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadAlongAlignment;
  return Object.hash(runtimeType,_this.state,_this.reason,const DeepCollectionEquality().hash(_this.payload),_this.etag);
}

@override
String toString() {
  final _this = this as ReadAlongAlignment;
  return 'ReadAlongAlignment(state: ${_this.state}, reason: ${_this.reason}, payload: ${_this.payload}, etag: ${_this.etag})';
}


}

/// @nodoc
abstract mixin class $ReadAlongAlignmentCopyWith<$Res>  {
  factory $ReadAlongAlignmentCopyWith(ReadAlongAlignment value, $Res Function(ReadAlongAlignment) _then) = _$ReadAlongAlignmentCopyWithImpl;
@useResult
$Res call({
 String state, String? reason, Map<String, Object?> payload, String? etag
});




}
/// @nodoc
class _$ReadAlongAlignmentCopyWithImpl<$Res>
    implements $ReadAlongAlignmentCopyWith<$Res> {
  _$ReadAlongAlignmentCopyWithImpl(this._self, this._then);

  final ReadAlongAlignment _self;
  final $Res Function(ReadAlongAlignment) _then;

/// Create a copy of ReadAlongAlignment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? reason = freezed,Object? payload = null,Object? etag = freezed,}) {
  return _then(ReadAlongAlignment(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,etag: freezed == etag ? _self.etag : etag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadAlongAlignment].
extension ReadAlongAlignmentPatterns on ReadAlongAlignment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadAlongAlignment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadAlongAlignment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadAlongAlignment value)  $default,){
final _that = this;
switch (_that) {
case _ReadAlongAlignment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadAlongAlignment value)?  $default,){
final _that = this;
switch (_that) {
case _ReadAlongAlignment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String state,  String? reason,  Map<String, Object?> payload,  String? etag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadAlongAlignment() when $default != null:
return $default(_that.state,_that.reason,_that.payload,_that.etag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String state,  String? reason,  Map<String, Object?> payload,  String? etag)  $default,) {final _that = this;
switch (_that) {
case _ReadAlongAlignment():
return $default(_that.state,_that.reason,_that.payload,_that.etag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String state,  String? reason,  Map<String, Object?> payload,  String? etag)?  $default,) {final _that = this;
switch (_that) {
case _ReadAlongAlignment() when $default != null:
return $default(_that.state,_that.reason,_that.payload,_that.etag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadAlongAlignment implements ReadAlongAlignment {
  const _ReadAlongAlignment({required this.state, this.reason,  Map<String, Object?> payload = const <String, Object?>{}, this.etag}): _payload = payload;
  factory _ReadAlongAlignment.fromJson(Map<String, dynamic> json) => _$ReadAlongAlignmentFromJson(json);

@override final  String state;
@override final  String? reason;
 final  Map<String, Object?> _payload;
@override@JsonKey() Map<String, Object?> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

@override final  String? etag;

/// Create a copy of ReadAlongAlignment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadAlongAlignmentCopyWith<_ReadAlongAlignment> get copyWith => __$ReadAlongAlignmentCopyWithImpl<_ReadAlongAlignment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadAlongAlignmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadAlongAlignment&&(identical(other.state, state) || other.state == state)&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other.payload, _payload)&&(identical(other.etag, etag) || other.etag == etag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,reason,const DeepCollectionEquality().hash(_payload),etag);
}

@override
String toString() {
    return 'ReadAlongAlignment(state: $state, reason: $reason, payload: $payload, etag: $etag)';
}


}

/// @nodoc
abstract mixin class _$ReadAlongAlignmentCopyWith<$Res> implements $ReadAlongAlignmentCopyWith<$Res> {
  factory _$ReadAlongAlignmentCopyWith(_ReadAlongAlignment value, $Res Function(_ReadAlongAlignment) _then) = __$ReadAlongAlignmentCopyWithImpl;
@override @useResult
$Res call({
 String state, String? reason, Map<String, Object?> payload, String? etag
});




}
/// @nodoc
class __$ReadAlongAlignmentCopyWithImpl<$Res>
    implements _$ReadAlongAlignmentCopyWith<$Res> {
  __$ReadAlongAlignmentCopyWithImpl(this._self, this._then);

  final _ReadAlongAlignment _self;
  final $Res Function(_ReadAlongAlignment) _then;

/// Create a copy of ReadAlongAlignment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? reason = freezed,Object? payload = null,Object? etag = freezed,}) {
  return _then(_ReadAlongAlignment(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,etag: freezed == etag ? _self.etag : etag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
