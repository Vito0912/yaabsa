// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShareTargetUser {

 String get id; String get username;
/// Create a copy of ShareTargetUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareTargetUserCopyWith<ShareTargetUser> get copyWith => _$ShareTargetUserCopyWithImpl<ShareTargetUser>(this as ShareTargetUser, _$identity);

  /// Serializes this ShareTargetUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShareTargetUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareTargetUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShareTargetUser;
  return Object.hash(runtimeType,_this.id,_this.username);
}

@override
String toString() {
  final _this = this as ShareTargetUser;
  return 'ShareTargetUser(id: ${_this.id}, username: ${_this.username})';
}


}

/// @nodoc
abstract mixin class $ShareTargetUserCopyWith<$Res>  {
  factory $ShareTargetUserCopyWith(ShareTargetUser value, $Res Function(ShareTargetUser) _then) = _$ShareTargetUserCopyWithImpl;
@useResult
$Res call({
 String id, String username
});




}
/// @nodoc
class _$ShareTargetUserCopyWithImpl<$Res>
    implements $ShareTargetUserCopyWith<$Res> {
  _$ShareTargetUserCopyWithImpl(this._self, this._then);

  final ShareTargetUser _self;
  final $Res Function(ShareTargetUser) _then;

/// Create a copy of ShareTargetUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,}) {
  return _then(ShareTargetUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShareTargetUser].
extension ShareTargetUserPatterns on ShareTargetUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShareTargetUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShareTargetUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShareTargetUser value)  $default,){
final _that = this;
switch (_that) {
case _ShareTargetUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShareTargetUser value)?  $default,){
final _that = this;
switch (_that) {
case _ShareTargetUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShareTargetUser() when $default != null:
return $default(_that.id,_that.username);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username)  $default,) {final _that = this;
switch (_that) {
case _ShareTargetUser():
return $default(_that.id,_that.username);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username)?  $default,) {final _that = this;
switch (_that) {
case _ShareTargetUser() when $default != null:
return $default(_that.id,_that.username);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShareTargetUser implements ShareTargetUser {
  const _ShareTargetUser({required this.id, required this.username});
  factory _ShareTargetUser.fromJson(Map<String, dynamic> json) => _$ShareTargetUserFromJson(json);

@override final  String id;
@override final  String username;

/// Create a copy of ShareTargetUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareTargetUserCopyWith<_ShareTargetUser> get copyWith => __$ShareTargetUserCopyWithImpl<_ShareTargetUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShareTargetUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareTargetUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username);
}

@override
String toString() {
    return 'ShareTargetUser(id: $id, username: $username)';
}


}

/// @nodoc
abstract mixin class _$ShareTargetUserCopyWith<$Res> implements $ShareTargetUserCopyWith<$Res> {
  factory _$ShareTargetUserCopyWith(_ShareTargetUser value, $Res Function(_ShareTargetUser) _then) = __$ShareTargetUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String username
});




}
/// @nodoc
class __$ShareTargetUserCopyWithImpl<$Res>
    implements _$ShareTargetUserCopyWith<$Res> {
  __$ShareTargetUserCopyWithImpl(this._self, this._then);

  final _ShareTargetUser _self;
  final $Res Function(_ShareTargetUser) _then;

/// Create a copy of ShareTargetUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,}) {
  return _then(_ShareTargetUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MediaCollection {

 String get id; String get name; String? get libraryId; String? get description; int get itemCount; List<CoverAsset> get previewCovers; List<String> get previewItemIds; bool get isOwned; ShareTargetUser? get owner; List<ShareTargetUser> get sharedWith; int? get createdAtEpochMs; int? get updatedAtEpochMs;
/// Create a copy of MediaCollection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaCollectionCopyWith<MediaCollection> get copyWith => _$MediaCollectionCopyWithImpl<MediaCollection>(this as MediaCollection, _$identity);

  /// Serializes this MediaCollection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaCollection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaCollection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&const DeepCollectionEquality().equals(other.previewCovers, _this.previewCovers)&&const DeepCollectionEquality().equals(other.previewItemIds, _this.previewItemIds)&&(identical(other.isOwned, _this.isOwned) || other.isOwned == _this.isOwned)&&(identical(other.owner, _this.owner) || other.owner == _this.owner)&&const DeepCollectionEquality().equals(other.sharedWith, _this.sharedWith)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaCollection;
  return Object.hash(runtimeType,_this.id,_this.name,_this.libraryId,_this.description,_this.itemCount,const DeepCollectionEquality().hash(_this.previewCovers),const DeepCollectionEquality().hash(_this.previewItemIds),_this.isOwned,_this.owner,const DeepCollectionEquality().hash(_this.sharedWith),_this.createdAtEpochMs,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as MediaCollection;
  return 'MediaCollection(id: ${_this.id}, name: ${_this.name}, libraryId: ${_this.libraryId}, description: ${_this.description}, itemCount: ${_this.itemCount}, previewCovers: ${_this.previewCovers}, previewItemIds: ${_this.previewItemIds}, isOwned: ${_this.isOwned}, owner: ${_this.owner}, sharedWith: ${_this.sharedWith}, createdAtEpochMs: ${_this.createdAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $MediaCollectionCopyWith<$Res>  {
  factory $MediaCollectionCopyWith(MediaCollection value, $Res Function(MediaCollection) _then) = _$MediaCollectionCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? libraryId, String? description, int itemCount, List<CoverAsset> previewCovers, List<String> previewItemIds, bool isOwned, ShareTargetUser? owner, List<ShareTargetUser> sharedWith, int? createdAtEpochMs, int? updatedAtEpochMs
});


$ShareTargetUserCopyWith<$Res>? get owner;

}
/// @nodoc
class _$MediaCollectionCopyWithImpl<$Res>
    implements $MediaCollectionCopyWith<$Res> {
  _$MediaCollectionCopyWithImpl(this._self, this._then);

  final MediaCollection _self;
  final $Res Function(MediaCollection) _then;

/// Create a copy of MediaCollection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? libraryId = freezed,Object? description = freezed,Object? itemCount = null,Object? previewCovers = null,Object? previewItemIds = null,Object? isOwned = null,Object? owner = freezed,Object? sharedWith = null,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(MediaCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,previewCovers: null == previewCovers ? _self.previewCovers : previewCovers // ignore: cast_nullable_to_non_nullable
as List<CoverAsset>,previewItemIds: null == previewItemIds ? _self.previewItemIds : previewItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,isOwned: null == isOwned ? _self.isOwned : isOwned // ignore: cast_nullable_to_non_nullable
as bool,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as ShareTargetUser?,sharedWith: null == sharedWith ? _self.sharedWith : sharedWith // ignore: cast_nullable_to_non_nullable
as List<ShareTargetUser>,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of MediaCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShareTargetUserCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $ShareTargetUserCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// Adds pattern-matching-related methods to [MediaCollection].
extension MediaCollectionPatterns on MediaCollection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaCollection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaCollection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaCollection value)  $default,){
final _that = this;
switch (_that) {
case _MediaCollection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaCollection value)?  $default,){
final _that = this;
switch (_that) {
case _MediaCollection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? libraryId,  String? description,  int itemCount,  List<CoverAsset> previewCovers,  List<String> previewItemIds,  bool isOwned,  ShareTargetUser? owner,  List<ShareTargetUser> sharedWith,  int? createdAtEpochMs,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaCollection() when $default != null:
return $default(_that.id,_that.name,_that.libraryId,_that.description,_that.itemCount,_that.previewCovers,_that.previewItemIds,_that.isOwned,_that.owner,_that.sharedWith,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? libraryId,  String? description,  int itemCount,  List<CoverAsset> previewCovers,  List<String> previewItemIds,  bool isOwned,  ShareTargetUser? owner,  List<ShareTargetUser> sharedWith,  int? createdAtEpochMs,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _MediaCollection():
return $default(_that.id,_that.name,_that.libraryId,_that.description,_that.itemCount,_that.previewCovers,_that.previewItemIds,_that.isOwned,_that.owner,_that.sharedWith,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? libraryId,  String? description,  int itemCount,  List<CoverAsset> previewCovers,  List<String> previewItemIds,  bool isOwned,  ShareTargetUser? owner,  List<ShareTargetUser> sharedWith,  int? createdAtEpochMs,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _MediaCollection() when $default != null:
return $default(_that.id,_that.name,_that.libraryId,_that.description,_that.itemCount,_that.previewCovers,_that.previewItemIds,_that.isOwned,_that.owner,_that.sharedWith,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaCollection implements MediaCollection {
  const _MediaCollection({required this.id, required this.name, this.libraryId, this.description, this.itemCount = 0,  List<CoverAsset> previewCovers = const <CoverAsset>[],  List<String> previewItemIds = const <String>[], this.isOwned = true, this.owner,  List<ShareTargetUser> sharedWith = const <ShareTargetUser>[], this.createdAtEpochMs, this.updatedAtEpochMs}): _previewCovers = previewCovers,_previewItemIds = previewItemIds,_sharedWith = sharedWith;
  factory _MediaCollection.fromJson(Map<String, dynamic> json) => _$MediaCollectionFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? libraryId;
@override final  String? description;
@override@JsonKey() final  int itemCount;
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

@override@JsonKey() final  bool isOwned;
@override final  ShareTargetUser? owner;
 final  List<ShareTargetUser> _sharedWith;
@override@JsonKey() List<ShareTargetUser> get sharedWith {
  if (_sharedWith is EqualUnmodifiableListView) return _sharedWith;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sharedWith);
}

@override final  int? createdAtEpochMs;
@override final  int? updatedAtEpochMs;

/// Create a copy of MediaCollection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaCollectionCopyWith<_MediaCollection> get copyWith => __$MediaCollectionCopyWithImpl<_MediaCollection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaCollectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaCollection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.description, description) || other.description == description)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&const DeepCollectionEquality().equals(other.previewCovers, _previewCovers)&&const DeepCollectionEquality().equals(other.previewItemIds, _previewItemIds)&&(identical(other.isOwned, isOwned) || other.isOwned == isOwned)&&(identical(other.owner, owner) || other.owner == owner)&&const DeepCollectionEquality().equals(other.sharedWith, _sharedWith)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,libraryId,description,itemCount,const DeepCollectionEquality().hash(_previewCovers),const DeepCollectionEquality().hash(_previewItemIds),isOwned,owner,const DeepCollectionEquality().hash(_sharedWith),createdAtEpochMs,updatedAtEpochMs);
}

@override
String toString() {
    return 'MediaCollection(id: $id, name: $name, libraryId: $libraryId, description: $description, itemCount: $itemCount, previewCovers: $previewCovers, previewItemIds: $previewItemIds, isOwned: $isOwned, owner: $owner, sharedWith: $sharedWith, createdAtEpochMs: $createdAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$MediaCollectionCopyWith<$Res> implements $MediaCollectionCopyWith<$Res> {
  factory _$MediaCollectionCopyWith(_MediaCollection value, $Res Function(_MediaCollection) _then) = __$MediaCollectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? libraryId, String? description, int itemCount, List<CoverAsset> previewCovers, List<String> previewItemIds, bool isOwned, ShareTargetUser? owner, List<ShareTargetUser> sharedWith, int? createdAtEpochMs, int? updatedAtEpochMs
});


@override $ShareTargetUserCopyWith<$Res>? get owner;

}
/// @nodoc
class __$MediaCollectionCopyWithImpl<$Res>
    implements _$MediaCollectionCopyWith<$Res> {
  __$MediaCollectionCopyWithImpl(this._self, this._then);

  final _MediaCollection _self;
  final $Res Function(_MediaCollection) _then;

/// Create a copy of MediaCollection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? libraryId = freezed,Object? description = freezed,Object? itemCount = null,Object? previewCovers = null,Object? previewItemIds = null,Object? isOwned = null,Object? owner = freezed,Object? sharedWith = null,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(_MediaCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,previewCovers: null == previewCovers ? _self._previewCovers : previewCovers // ignore: cast_nullable_to_non_nullable
as List<CoverAsset>,previewItemIds: null == previewItemIds ? _self._previewItemIds : previewItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,isOwned: null == isOwned ? _self.isOwned : isOwned // ignore: cast_nullable_to_non_nullable
as bool,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as ShareTargetUser?,sharedWith: null == sharedWith ? _self._sharedWith : sharedWith // ignore: cast_nullable_to_non_nullable
as List<ShareTargetUser>,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of MediaCollection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShareTargetUserCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $ShareTargetUserCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// @nodoc
mixin _$MediaPlaylist {

 String get id; String get name; String? get libraryId; String? get description; String? get ownerId; int get itemCount; List<CoverAsset> get previewCovers; List<String> get previewItemIds; int? get createdAtEpochMs; int? get updatedAtEpochMs;
/// Create a copy of MediaPlaylist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaPlaylistCopyWith<MediaPlaylist> get copyWith => _$MediaPlaylistCopyWithImpl<MediaPlaylist>(this as MediaPlaylist, _$identity);

  /// Serializes this MediaPlaylist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaPlaylist;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaPlaylist&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&const DeepCollectionEquality().equals(other.previewCovers, _this.previewCovers)&&const DeepCollectionEquality().equals(other.previewItemIds, _this.previewItemIds)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaPlaylist;
  return Object.hash(runtimeType,_this.id,_this.name,_this.libraryId,_this.description,_this.ownerId,_this.itemCount,const DeepCollectionEquality().hash(_this.previewCovers),const DeepCollectionEquality().hash(_this.previewItemIds),_this.createdAtEpochMs,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as MediaPlaylist;
  return 'MediaPlaylist(id: ${_this.id}, name: ${_this.name}, libraryId: ${_this.libraryId}, description: ${_this.description}, ownerId: ${_this.ownerId}, itemCount: ${_this.itemCount}, previewCovers: ${_this.previewCovers}, previewItemIds: ${_this.previewItemIds}, createdAtEpochMs: ${_this.createdAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $MediaPlaylistCopyWith<$Res>  {
  factory $MediaPlaylistCopyWith(MediaPlaylist value, $Res Function(MediaPlaylist) _then) = _$MediaPlaylistCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? libraryId, String? description, String? ownerId, int itemCount, List<CoverAsset> previewCovers, List<String> previewItemIds, int? createdAtEpochMs, int? updatedAtEpochMs
});




}
/// @nodoc
class _$MediaPlaylistCopyWithImpl<$Res>
    implements $MediaPlaylistCopyWith<$Res> {
  _$MediaPlaylistCopyWithImpl(this._self, this._then);

  final MediaPlaylist _self;
  final $Res Function(MediaPlaylist) _then;

/// Create a copy of MediaPlaylist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? libraryId = freezed,Object? description = freezed,Object? ownerId = freezed,Object? itemCount = null,Object? previewCovers = null,Object? previewItemIds = null,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(MediaPlaylist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,ownerId: freezed == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,previewCovers: null == previewCovers ? _self.previewCovers : previewCovers // ignore: cast_nullable_to_non_nullable
as List<CoverAsset>,previewItemIds: null == previewItemIds ? _self.previewItemIds : previewItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaPlaylist].
extension MediaPlaylistPatterns on MediaPlaylist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaPlaylist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaPlaylist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaPlaylist value)  $default,){
final _that = this;
switch (_that) {
case _MediaPlaylist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaPlaylist value)?  $default,){
final _that = this;
switch (_that) {
case _MediaPlaylist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? libraryId,  String? description,  String? ownerId,  int itemCount,  List<CoverAsset> previewCovers,  List<String> previewItemIds,  int? createdAtEpochMs,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaPlaylist() when $default != null:
return $default(_that.id,_that.name,_that.libraryId,_that.description,_that.ownerId,_that.itemCount,_that.previewCovers,_that.previewItemIds,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? libraryId,  String? description,  String? ownerId,  int itemCount,  List<CoverAsset> previewCovers,  List<String> previewItemIds,  int? createdAtEpochMs,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _MediaPlaylist():
return $default(_that.id,_that.name,_that.libraryId,_that.description,_that.ownerId,_that.itemCount,_that.previewCovers,_that.previewItemIds,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? libraryId,  String? description,  String? ownerId,  int itemCount,  List<CoverAsset> previewCovers,  List<String> previewItemIds,  int? createdAtEpochMs,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _MediaPlaylist() when $default != null:
return $default(_that.id,_that.name,_that.libraryId,_that.description,_that.ownerId,_that.itemCount,_that.previewCovers,_that.previewItemIds,_that.createdAtEpochMs,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaPlaylist implements MediaPlaylist {
  const _MediaPlaylist({required this.id, required this.name, this.libraryId, this.description, this.ownerId, this.itemCount = 0,  List<CoverAsset> previewCovers = const <CoverAsset>[],  List<String> previewItemIds = const <String>[], this.createdAtEpochMs, this.updatedAtEpochMs}): _previewCovers = previewCovers,_previewItemIds = previewItemIds;
  factory _MediaPlaylist.fromJson(Map<String, dynamic> json) => _$MediaPlaylistFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? libraryId;
@override final  String? description;
@override final  String? ownerId;
@override@JsonKey() final  int itemCount;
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

@override final  int? createdAtEpochMs;
@override final  int? updatedAtEpochMs;

/// Create a copy of MediaPlaylist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaPlaylistCopyWith<_MediaPlaylist> get copyWith => __$MediaPlaylistCopyWithImpl<_MediaPlaylist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaPlaylistToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaPlaylist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.description, description) || other.description == description)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&const DeepCollectionEquality().equals(other.previewCovers, _previewCovers)&&const DeepCollectionEquality().equals(other.previewItemIds, _previewItemIds)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,libraryId,description,ownerId,itemCount,const DeepCollectionEquality().hash(_previewCovers),const DeepCollectionEquality().hash(_previewItemIds),createdAtEpochMs,updatedAtEpochMs);
}

@override
String toString() {
    return 'MediaPlaylist(id: $id, name: $name, libraryId: $libraryId, description: $description, ownerId: $ownerId, itemCount: $itemCount, previewCovers: $previewCovers, previewItemIds: $previewItemIds, createdAtEpochMs: $createdAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$MediaPlaylistCopyWith<$Res> implements $MediaPlaylistCopyWith<$Res> {
  factory _$MediaPlaylistCopyWith(_MediaPlaylist value, $Res Function(_MediaPlaylist) _then) = __$MediaPlaylistCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? libraryId, String? description, String? ownerId, int itemCount, List<CoverAsset> previewCovers, List<String> previewItemIds, int? createdAtEpochMs, int? updatedAtEpochMs
});




}
/// @nodoc
class __$MediaPlaylistCopyWithImpl<$Res>
    implements _$MediaPlaylistCopyWith<$Res> {
  __$MediaPlaylistCopyWithImpl(this._self, this._then);

  final _MediaPlaylist _self;
  final $Res Function(_MediaPlaylist) _then;

/// Create a copy of MediaPlaylist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? libraryId = freezed,Object? description = freezed,Object? ownerId = freezed,Object? itemCount = null,Object? previewCovers = null,Object? previewItemIds = null,Object? createdAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(_MediaPlaylist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,ownerId: freezed == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,previewCovers: null == previewCovers ? _self._previewCovers : previewCovers // ignore: cast_nullable_to_non_nullable
as List<CoverAsset>,previewItemIds: null == previewItemIds ? _self._previewItemIds : previewItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MediaPlaylistEntry {

 int get position; String get itemId; String? get episodeId; MediaItem? get item; PodcastEpisodeItem? get episode;
/// Create a copy of MediaPlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaPlaylistEntryCopyWith<MediaPlaylistEntry> get copyWith => _$MediaPlaylistEntryCopyWithImpl<MediaPlaylistEntry>(this as MediaPlaylistEntry, _$identity);

  /// Serializes this MediaPlaylistEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaPlaylistEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaPlaylistEntry&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.episode, _this.episode) || other.episode == _this.episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaPlaylistEntry;
  return Object.hash(runtimeType,_this.position,_this.itemId,_this.episodeId,_this.item,_this.episode);
}

@override
String toString() {
  final _this = this as MediaPlaylistEntry;
  return 'MediaPlaylistEntry(position: ${_this.position}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, item: ${_this.item}, episode: ${_this.episode})';
}


}

/// @nodoc
abstract mixin class $MediaPlaylistEntryCopyWith<$Res>  {
  factory $MediaPlaylistEntryCopyWith(MediaPlaylistEntry value, $Res Function(MediaPlaylistEntry) _then) = _$MediaPlaylistEntryCopyWithImpl;
@useResult
$Res call({
 int position, String itemId, String? episodeId, MediaItem? item, PodcastEpisodeItem? episode
});


$MediaItemCopyWith<$Res>? get item;$PodcastEpisodeItemCopyWith<$Res>? get episode;

}
/// @nodoc
class _$MediaPlaylistEntryCopyWithImpl<$Res>
    implements $MediaPlaylistEntryCopyWith<$Res> {
  _$MediaPlaylistEntryCopyWithImpl(this._self, this._then);

  final MediaPlaylistEntry _self;
  final $Res Function(MediaPlaylistEntry) _then;

/// Create a copy of MediaPlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? itemId = null,Object? episodeId = freezed,Object? item = freezed,Object? episode = freezed,}) {
  return _then(MediaPlaylistEntry(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as PodcastEpisodeItem?,
  ));
}
/// Create a copy of MediaPlaylistEntry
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
}/// Create a copy of MediaPlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PodcastEpisodeItemCopyWith<$Res>? get episode {
    if (_self.episode == null) {
    return null;
  }

  return $PodcastEpisodeItemCopyWith<$Res>(_self.episode!, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}


/// Adds pattern-matching-related methods to [MediaPlaylistEntry].
extension MediaPlaylistEntryPatterns on MediaPlaylistEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaPlaylistEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaPlaylistEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaPlaylistEntry value)  $default,){
final _that = this;
switch (_that) {
case _MediaPlaylistEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaPlaylistEntry value)?  $default,){
final _that = this;
switch (_that) {
case _MediaPlaylistEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int position,  String itemId,  String? episodeId,  MediaItem? item,  PodcastEpisodeItem? episode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaPlaylistEntry() when $default != null:
return $default(_that.position,_that.itemId,_that.episodeId,_that.item,_that.episode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int position,  String itemId,  String? episodeId,  MediaItem? item,  PodcastEpisodeItem? episode)  $default,) {final _that = this;
switch (_that) {
case _MediaPlaylistEntry():
return $default(_that.position,_that.itemId,_that.episodeId,_that.item,_that.episode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int position,  String itemId,  String? episodeId,  MediaItem? item,  PodcastEpisodeItem? episode)?  $default,) {final _that = this;
switch (_that) {
case _MediaPlaylistEntry() when $default != null:
return $default(_that.position,_that.itemId,_that.episodeId,_that.item,_that.episode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaPlaylistEntry implements MediaPlaylistEntry {
  const _MediaPlaylistEntry({required this.position, required this.itemId, this.episodeId, this.item, this.episode});
  factory _MediaPlaylistEntry.fromJson(Map<String, dynamic> json) => _$MediaPlaylistEntryFromJson(json);

@override final  int position;
@override final  String itemId;
@override final  String? episodeId;
@override final  MediaItem? item;
@override final  PodcastEpisodeItem? episode;

/// Create a copy of MediaPlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaPlaylistEntryCopyWith<_MediaPlaylistEntry> get copyWith => __$MediaPlaylistEntryCopyWithImpl<_MediaPlaylistEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaPlaylistEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaPlaylistEntry&&(identical(other.position, position) || other.position == position)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.item, item) || other.item == item)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,position,itemId,episodeId,item,episode);
}

@override
String toString() {
    return 'MediaPlaylistEntry(position: $position, itemId: $itemId, episodeId: $episodeId, item: $item, episode: $episode)';
}


}

/// @nodoc
abstract mixin class _$MediaPlaylistEntryCopyWith<$Res> implements $MediaPlaylistEntryCopyWith<$Res> {
  factory _$MediaPlaylistEntryCopyWith(_MediaPlaylistEntry value, $Res Function(_MediaPlaylistEntry) _then) = __$MediaPlaylistEntryCopyWithImpl;
@override @useResult
$Res call({
 int position, String itemId, String? episodeId, MediaItem? item, PodcastEpisodeItem? episode
});


@override $MediaItemCopyWith<$Res>? get item;@override $PodcastEpisodeItemCopyWith<$Res>? get episode;

}
/// @nodoc
class __$MediaPlaylistEntryCopyWithImpl<$Res>
    implements _$MediaPlaylistEntryCopyWith<$Res> {
  __$MediaPlaylistEntryCopyWithImpl(this._self, this._then);

  final _MediaPlaylistEntry _self;
  final $Res Function(_MediaPlaylistEntry) _then;

/// Create a copy of MediaPlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? itemId = null,Object? episodeId = freezed,Object? item = freezed,Object? episode = freezed,}) {
  return _then(_MediaPlaylistEntry(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MediaItem?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as PodcastEpisodeItem?,
  ));
}

/// Create a copy of MediaPlaylistEntry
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
}/// Create a copy of MediaPlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PodcastEpisodeItemCopyWith<$Res>? get episode {
    if (_self.episode == null) {
    return null;
  }

  return $PodcastEpisodeItemCopyWith<$Res>(_self.episode!, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}

// dart format on
