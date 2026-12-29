// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_collection_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloCollectionDto {

@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic) bool get owned;@JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic) int get itemCount;@JsonKey(name: 'preview') List<AudioSiloBookDto> get preview;@JsonKey(name: 'owner') AudioSiloShareUserDto? get owner;@JsonKey(name: 'shared_with') List<AudioSiloShareUserDto> get sharedWith;@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? get createdAt;@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? get updatedAt;
/// Create a copy of AudioSiloCollectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCollectionDtoCopyWith<AudioSiloCollectionDto> get copyWith => _$AudioSiloCollectionDtoCopyWithImpl<AudioSiloCollectionDto>(this as AudioSiloCollectionDto, _$identity);

  /// Serializes this AudioSiloCollectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCollectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCollectionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.owned, _this.owned) || other.owned == _this.owned)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&const DeepCollectionEquality().equals(other.preview, _this.preview)&&(identical(other.owner, _this.owner) || other.owner == _this.owner)&&const DeepCollectionEquality().equals(other.sharedWith, _this.sharedWith)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCollectionDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.owned,_this.itemCount,const DeepCollectionEquality().hash(_this.preview),_this.owner,const DeepCollectionEquality().hash(_this.sharedWith),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AudioSiloCollectionDto;
  return 'AudioSiloCollectionDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, owned: ${_this.owned}, itemCount: ${_this.itemCount}, preview: ${_this.preview}, owner: ${_this.owner}, sharedWith: ${_this.sharedWith}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCollectionDtoCopyWith<$Res>  {
  factory $AudioSiloCollectionDtoCopyWith(AudioSiloCollectionDto value, $Res Function(AudioSiloCollectionDto) _then) = _$AudioSiloCollectionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic) bool owned,@JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic) int itemCount,@JsonKey(name: 'preview') List<AudioSiloBookDto> preview,@JsonKey(name: 'owner') AudioSiloShareUserDto? owner,@JsonKey(name: 'shared_with') List<AudioSiloShareUserDto> sharedWith,@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? createdAt,@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? updatedAt
});


$AudioSiloShareUserDtoCopyWith<$Res>? get owner;

}
/// @nodoc
class _$AudioSiloCollectionDtoCopyWithImpl<$Res>
    implements $AudioSiloCollectionDtoCopyWith<$Res> {
  _$AudioSiloCollectionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCollectionDto _self;
  final $Res Function(AudioSiloCollectionDto) _then;

/// Create a copy of AudioSiloCollectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? description = freezed,Object? owned = null,Object? itemCount = null,Object? preview = null,Object? owner = freezed,Object? sharedWith = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(AudioSiloCollectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,owned: null == owned ? _self.owned : owned // ignore: cast_nullable_to_non_nullable
as bool,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,preview: null == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as AudioSiloShareUserDto?,sharedWith: null == sharedWith ? _self.sharedWith : sharedWith // ignore: cast_nullable_to_non_nullable
as List<AudioSiloShareUserDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloShareUserDtoCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $AudioSiloShareUserDtoCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloCollectionDto].
extension AudioSiloCollectionDtoPatterns on AudioSiloCollectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCollectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCollectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCollectionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCollectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic)  bool owned, @JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic)  int itemCount, @JsonKey(name: 'preview')  List<AudioSiloBookDto> preview, @JsonKey(name: 'owner')  AudioSiloShareUserDto? owner, @JsonKey(name: 'shared_with')  List<AudioSiloShareUserDto> sharedWith, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic)  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCollectionDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.owned,_that.itemCount,_that.preview,_that.owner,_that.sharedWith,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic)  bool owned, @JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic)  int itemCount, @JsonKey(name: 'preview')  List<AudioSiloBookDto> preview, @JsonKey(name: 'owner')  AudioSiloShareUserDto? owner, @JsonKey(name: 'shared_with')  List<AudioSiloShareUserDto> sharedWith, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic)  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionDto():
return $default(_that.id,_that.name,_that.description,_that.owned,_that.itemCount,_that.preview,_that.owner,_that.sharedWith,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic)  bool owned, @JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic)  int itemCount, @JsonKey(name: 'preview')  List<AudioSiloBookDto> preview, @JsonKey(name: 'owner')  AudioSiloShareUserDto? owner, @JsonKey(name: 'shared_with')  List<AudioSiloShareUserDto> sharedWith, @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic)  String? createdAt, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic)  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.owned,_that.itemCount,_that.preview,_that.owner,_that.sharedWith,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCollectionDto implements AudioSiloCollectionDto {
  const _AudioSiloCollectionDto({@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) required this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic) this.owned = false, @JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic) this.itemCount = 0, @JsonKey(name: 'preview')  List<AudioSiloBookDto> preview = const <AudioSiloBookDto>[], @JsonKey(name: 'owner') this.owner, @JsonKey(name: 'shared_with')  List<AudioSiloShareUserDto> sharedWith = const <AudioSiloShareUserDto>[], @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) this.createdAt, @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) this.updatedAt}): _preview = preview,_sharedWith = sharedWith;
  factory _AudioSiloCollectionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCollectionDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) final  int id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic) final  bool owned;
@override@JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic) final  int itemCount;
 final  List<AudioSiloBookDto> _preview;
@override@JsonKey(name: 'preview') List<AudioSiloBookDto> get preview {
  if (_preview is EqualUnmodifiableListView) return _preview;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preview);
}

@override@JsonKey(name: 'owner') final  AudioSiloShareUserDto? owner;
 final  List<AudioSiloShareUserDto> _sharedWith;
@override@JsonKey(name: 'shared_with') List<AudioSiloShareUserDto> get sharedWith {
  if (_sharedWith is EqualUnmodifiableListView) return _sharedWith;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sharedWith);
}

@override@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) final  String? createdAt;
@override@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) final  String? updatedAt;

/// Create a copy of AudioSiloCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCollectionDtoCopyWith<_AudioSiloCollectionDto> get copyWith => __$AudioSiloCollectionDtoCopyWithImpl<_AudioSiloCollectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCollectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCollectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.owned, owned) || other.owned == owned)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&const DeepCollectionEquality().equals(other.preview, _preview)&&(identical(other.owner, owner) || other.owner == owner)&&const DeepCollectionEquality().equals(other.sharedWith, _sharedWith)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,owned,itemCount,const DeepCollectionEquality().hash(_preview),owner,const DeepCollectionEquality().hash(_sharedWith),createdAt,updatedAt);
}

@override
String toString() {
    return 'AudioSiloCollectionDto(id: $id, name: $name, description: $description, owned: $owned, itemCount: $itemCount, preview: $preview, owner: $owner, sharedWith: $sharedWith, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCollectionDtoCopyWith<$Res> implements $AudioSiloCollectionDtoCopyWith<$Res> {
  factory _$AudioSiloCollectionDtoCopyWith(_AudioSiloCollectionDto value, $Res Function(_AudioSiloCollectionDto) _then) = __$AudioSiloCollectionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic) bool owned,@JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic) int itemCount,@JsonKey(name: 'preview') List<AudioSiloBookDto> preview,@JsonKey(name: 'owner') AudioSiloShareUserDto? owner,@JsonKey(name: 'shared_with') List<AudioSiloShareUserDto> sharedWith,@JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? createdAt,@JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? updatedAt
});


@override $AudioSiloShareUserDtoCopyWith<$Res>? get owner;

}
/// @nodoc
class __$AudioSiloCollectionDtoCopyWithImpl<$Res>
    implements _$AudioSiloCollectionDtoCopyWith<$Res> {
  __$AudioSiloCollectionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCollectionDto _self;
  final $Res Function(_AudioSiloCollectionDto) _then;

/// Create a copy of AudioSiloCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? description = freezed,Object? owned = null,Object? itemCount = null,Object? preview = null,Object? owner = freezed,Object? sharedWith = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_AudioSiloCollectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,owned: null == owned ? _self.owned : owned // ignore: cast_nullable_to_non_nullable
as bool,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,preview: null == preview ? _self._preview : preview // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as AudioSiloShareUserDto?,sharedWith: null == sharedWith ? _self._sharedWith : sharedWith // ignore: cast_nullable_to_non_nullable
as List<AudioSiloShareUserDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloShareUserDtoCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $AudioSiloShareUserDtoCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloCollectionsResponseDto {

@JsonKey(name: 'collections') List<AudioSiloCollectionDto> get collections;
/// Create a copy of AudioSiloCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCollectionsResponseDtoCopyWith<AudioSiloCollectionsResponseDto> get copyWith => _$AudioSiloCollectionsResponseDtoCopyWithImpl<AudioSiloCollectionsResponseDto>(this as AudioSiloCollectionsResponseDto, _$identity);

  /// Serializes this AudioSiloCollectionsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCollectionsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCollectionsResponseDto&&const DeepCollectionEquality().equals(other.collections, _this.collections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCollectionsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.collections));
}

@override
String toString() {
  final _this = this as AudioSiloCollectionsResponseDto;
  return 'AudioSiloCollectionsResponseDto(collections: ${_this.collections})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCollectionsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloCollectionsResponseDtoCopyWith(AudioSiloCollectionsResponseDto value, $Res Function(AudioSiloCollectionsResponseDto) _then) = _$AudioSiloCollectionsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'collections') List<AudioSiloCollectionDto> collections
});




}
/// @nodoc
class _$AudioSiloCollectionsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloCollectionsResponseDtoCopyWith<$Res> {
  _$AudioSiloCollectionsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCollectionsResponseDto _self;
  final $Res Function(AudioSiloCollectionsResponseDto) _then;

/// Create a copy of AudioSiloCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? collections = null,}) {
  return _then(AudioSiloCollectionsResponseDto(
collections: null == collections ? _self.collections : collections // ignore: cast_nullable_to_non_nullable
as List<AudioSiloCollectionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloCollectionsResponseDto].
extension AudioSiloCollectionsResponseDtoPatterns on AudioSiloCollectionsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCollectionsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCollectionsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCollectionsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCollectionsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'collections')  List<AudioSiloCollectionDto> collections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCollectionsResponseDto() when $default != null:
return $default(_that.collections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'collections')  List<AudioSiloCollectionDto> collections)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionsResponseDto():
return $default(_that.collections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'collections')  List<AudioSiloCollectionDto> collections)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionsResponseDto() when $default != null:
return $default(_that.collections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCollectionsResponseDto implements AudioSiloCollectionsResponseDto {
  const _AudioSiloCollectionsResponseDto({@JsonKey(name: 'collections')  List<AudioSiloCollectionDto> collections = const <AudioSiloCollectionDto>[]}): _collections = collections;
  factory _AudioSiloCollectionsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCollectionsResponseDtoFromJson(json);

 final  List<AudioSiloCollectionDto> _collections;
@override@JsonKey(name: 'collections') List<AudioSiloCollectionDto> get collections {
  if (_collections is EqualUnmodifiableListView) return _collections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collections);
}


/// Create a copy of AudioSiloCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCollectionsResponseDtoCopyWith<_AudioSiloCollectionsResponseDto> get copyWith => __$AudioSiloCollectionsResponseDtoCopyWithImpl<_AudioSiloCollectionsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCollectionsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCollectionsResponseDto&&const DeepCollectionEquality().equals(other.collections, _collections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_collections));
}

@override
String toString() {
    return 'AudioSiloCollectionsResponseDto(collections: $collections)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCollectionsResponseDtoCopyWith<$Res> implements $AudioSiloCollectionsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloCollectionsResponseDtoCopyWith(_AudioSiloCollectionsResponseDto value, $Res Function(_AudioSiloCollectionsResponseDto) _then) = __$AudioSiloCollectionsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'collections') List<AudioSiloCollectionDto> collections
});




}
/// @nodoc
class __$AudioSiloCollectionsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloCollectionsResponseDtoCopyWith<$Res> {
  __$AudioSiloCollectionsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCollectionsResponseDto _self;
  final $Res Function(_AudioSiloCollectionsResponseDto) _then;

/// Create a copy of AudioSiloCollectionsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? collections = null,}) {
  return _then(_AudioSiloCollectionsResponseDto(
collections: null == collections ? _self._collections : collections // ignore: cast_nullable_to_non_nullable
as List<AudioSiloCollectionDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloCollectionDetailDto {

 AudioSiloCollectionDto get collection; List<AudioSiloCollectionEntryDto> get items;
/// Create a copy of AudioSiloCollectionDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCollectionDetailDtoCopyWith<AudioSiloCollectionDetailDto> get copyWith => _$AudioSiloCollectionDetailDtoCopyWithImpl<AudioSiloCollectionDetailDto>(this as AudioSiloCollectionDetailDto, _$identity);

  /// Serializes this AudioSiloCollectionDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCollectionDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCollectionDetailDto&&(identical(other.collection, _this.collection) || other.collection == _this.collection)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCollectionDetailDto;
  return Object.hash(runtimeType,_this.collection,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as AudioSiloCollectionDetailDto;
  return 'AudioSiloCollectionDetailDto(collection: ${_this.collection}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCollectionDetailDtoCopyWith<$Res>  {
  factory $AudioSiloCollectionDetailDtoCopyWith(AudioSiloCollectionDetailDto value, $Res Function(AudioSiloCollectionDetailDto) _then) = _$AudioSiloCollectionDetailDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloCollectionDto collection, List<AudioSiloCollectionEntryDto> items
});


$AudioSiloCollectionDtoCopyWith<$Res> get collection;

}
/// @nodoc
class _$AudioSiloCollectionDetailDtoCopyWithImpl<$Res>
    implements $AudioSiloCollectionDetailDtoCopyWith<$Res> {
  _$AudioSiloCollectionDetailDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCollectionDetailDto _self;
  final $Res Function(AudioSiloCollectionDetailDto) _then;

/// Create a copy of AudioSiloCollectionDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? collection = null,Object? items = null,}) {
  return _then(AudioSiloCollectionDetailDto(
collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as AudioSiloCollectionDto,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AudioSiloCollectionEntryDto>,
  ));
}
/// Create a copy of AudioSiloCollectionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloCollectionDtoCopyWith<$Res> get collection {
  
  return $AudioSiloCollectionDtoCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloCollectionDetailDto].
extension AudioSiloCollectionDetailDtoPatterns on AudioSiloCollectionDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCollectionDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCollectionDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCollectionDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCollectionDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloCollectionDto collection,  List<AudioSiloCollectionEntryDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCollectionDetailDto() when $default != null:
return $default(_that.collection,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloCollectionDto collection,  List<AudioSiloCollectionEntryDto> items)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionDetailDto():
return $default(_that.collection,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloCollectionDto collection,  List<AudioSiloCollectionEntryDto> items)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionDetailDto() when $default != null:
return $default(_that.collection,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCollectionDetailDto implements AudioSiloCollectionDetailDto {
  const _AudioSiloCollectionDetailDto({required this.collection,  List<AudioSiloCollectionEntryDto> items = const <AudioSiloCollectionEntryDto>[]}): _items = items;
  factory _AudioSiloCollectionDetailDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCollectionDetailDtoFromJson(json);

@override final  AudioSiloCollectionDto collection;
 final  List<AudioSiloCollectionEntryDto> _items;
@override@JsonKey() List<AudioSiloCollectionEntryDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of AudioSiloCollectionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCollectionDetailDtoCopyWith<_AudioSiloCollectionDetailDto> get copyWith => __$AudioSiloCollectionDetailDtoCopyWithImpl<_AudioSiloCollectionDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCollectionDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCollectionDetailDto&&(identical(other.collection, collection) || other.collection == collection)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,collection,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'AudioSiloCollectionDetailDto(collection: $collection, items: $items)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCollectionDetailDtoCopyWith<$Res> implements $AudioSiloCollectionDetailDtoCopyWith<$Res> {
  factory _$AudioSiloCollectionDetailDtoCopyWith(_AudioSiloCollectionDetailDto value, $Res Function(_AudioSiloCollectionDetailDto) _then) = __$AudioSiloCollectionDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloCollectionDto collection, List<AudioSiloCollectionEntryDto> items
});


@override $AudioSiloCollectionDtoCopyWith<$Res> get collection;

}
/// @nodoc
class __$AudioSiloCollectionDetailDtoCopyWithImpl<$Res>
    implements _$AudioSiloCollectionDetailDtoCopyWith<$Res> {
  __$AudioSiloCollectionDetailDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCollectionDetailDto _self;
  final $Res Function(_AudioSiloCollectionDetailDto) _then;

/// Create a copy of AudioSiloCollectionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? collection = null,Object? items = null,}) {
  return _then(_AudioSiloCollectionDetailDto(
collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as AudioSiloCollectionDto,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AudioSiloCollectionEntryDto>,
  ));
}

/// Create a copy of AudioSiloCollectionDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloCollectionDtoCopyWith<$Res> get collection {
  
  return $AudioSiloCollectionDtoCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloCollectionEntryDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId; String? get path; AudioSiloBookDto? get book;
/// Create a copy of AudioSiloCollectionEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCollectionEntryDtoCopyWith<AudioSiloCollectionEntryDto> get copyWith => _$AudioSiloCollectionEntryDtoCopyWithImpl<AudioSiloCollectionEntryDto>(this as AudioSiloCollectionEntryDto, _$identity);

  /// Serializes this AudioSiloCollectionEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCollectionEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCollectionEntryDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.book, _this.book) || other.book == _this.book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCollectionEntryDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.book);
}

@override
String toString() {
  final _this = this as AudioSiloCollectionEntryDto;
  return 'AudioSiloCollectionEntryDto(libraryId: ${_this.libraryId}, path: ${_this.path}, book: ${_this.book})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCollectionEntryDtoCopyWith<$Res>  {
  factory $AudioSiloCollectionEntryDtoCopyWith(AudioSiloCollectionEntryDto value, $Res Function(AudioSiloCollectionEntryDto) _then) = _$AudioSiloCollectionEntryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId, String? path, AudioSiloBookDto? book
});


$AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class _$AudioSiloCollectionEntryDtoCopyWithImpl<$Res>
    implements $AudioSiloCollectionEntryDtoCopyWith<$Res> {
  _$AudioSiloCollectionEntryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCollectionEntryDto _self;
  final $Res Function(AudioSiloCollectionEntryDto) _then;

/// Create a copy of AudioSiloCollectionEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? book = freezed,}) {
  return _then(AudioSiloCollectionEntryDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}
/// Create a copy of AudioSiloCollectionEntryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<$Res>? get book {
    if (_self.book == null) {
    return null;
  }

  return $AudioSiloBookDtoCopyWith<$Res>(_self.book!, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloCollectionEntryDto].
extension AudioSiloCollectionEntryDtoPatterns on AudioSiloCollectionEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCollectionEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCollectionEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCollectionEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCollectionEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCollectionEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId,  String? path,  AudioSiloBookDto? book)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCollectionEntryDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.book);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId,  String? path,  AudioSiloBookDto? book)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionEntryDto():
return $default(_that.libraryId,_that.path,_that.book);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId,  String? path,  AudioSiloBookDto? book)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCollectionEntryDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.book);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCollectionEntryDto implements AudioSiloCollectionEntryDto {
  const _AudioSiloCollectionEntryDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, this.path, this.book});
  factory _AudioSiloCollectionEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCollectionEntryDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override final  String? path;
@override final  AudioSiloBookDto? book;

/// Create a copy of AudioSiloCollectionEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCollectionEntryDtoCopyWith<_AudioSiloCollectionEntryDto> get copyWith => __$AudioSiloCollectionEntryDtoCopyWithImpl<_AudioSiloCollectionEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCollectionEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCollectionEntryDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.book, book) || other.book == book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,book);
}

@override
String toString() {
    return 'AudioSiloCollectionEntryDto(libraryId: $libraryId, path: $path, book: $book)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCollectionEntryDtoCopyWith<$Res> implements $AudioSiloCollectionEntryDtoCopyWith<$Res> {
  factory _$AudioSiloCollectionEntryDtoCopyWith(_AudioSiloCollectionEntryDto value, $Res Function(_AudioSiloCollectionEntryDto) _then) = __$AudioSiloCollectionEntryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId, String? path, AudioSiloBookDto? book
});


@override $AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class __$AudioSiloCollectionEntryDtoCopyWithImpl<$Res>
    implements _$AudioSiloCollectionEntryDtoCopyWith<$Res> {
  __$AudioSiloCollectionEntryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCollectionEntryDto _self;
  final $Res Function(_AudioSiloCollectionEntryDto) _then;

/// Create a copy of AudioSiloCollectionEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? book = freezed,}) {
  return _then(_AudioSiloCollectionEntryDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}

/// Create a copy of AudioSiloCollectionEntryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<$Res>? get book {
    if (_self.book == null) {
    return null;
  }

  return $AudioSiloBookDtoCopyWith<$Res>(_self.book!, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloShareUserDto {

@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int get id;@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? get username;
/// Create a copy of AudioSiloShareUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloShareUserDtoCopyWith<AudioSiloShareUserDto> get copyWith => _$AudioSiloShareUserDtoCopyWithImpl<AudioSiloShareUserDto>(this as AudioSiloShareUserDto, _$identity);

  /// Serializes this AudioSiloShareUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloShareUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloShareUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloShareUserDto;
  return Object.hash(runtimeType,_this.id,_this.username);
}

@override
String toString() {
  final _this = this as AudioSiloShareUserDto;
  return 'AudioSiloShareUserDto(id: ${_this.id}, username: ${_this.username})';
}


}

/// @nodoc
abstract mixin class $AudioSiloShareUserDtoCopyWith<$Res>  {
  factory $AudioSiloShareUserDtoCopyWith(AudioSiloShareUserDto value, $Res Function(AudioSiloShareUserDto) _then) = _$AudioSiloShareUserDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int id,@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username
});




}
/// @nodoc
class _$AudioSiloShareUserDtoCopyWithImpl<$Res>
    implements $AudioSiloShareUserDtoCopyWith<$Res> {
  _$AudioSiloShareUserDtoCopyWithImpl(this._self, this._then);

  final AudioSiloShareUserDto _self;
  final $Res Function(AudioSiloShareUserDto) _then;

/// Create a copy of AudioSiloShareUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = freezed,}) {
  return _then(AudioSiloShareUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloShareUserDto].
extension AudioSiloShareUserDtoPatterns on AudioSiloShareUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloShareUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloShareUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloShareUserDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShareUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloShareUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShareUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloShareUserDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShareUserDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic)  int id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShareUserDto() when $default != null:
return $default(_that.id,_that.username);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloShareUserDto implements AudioSiloShareUserDto {
  const _AudioSiloShareUserDto({@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) required this.id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic) this.username});
  factory _AudioSiloShareUserDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShareUserDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) final  int id;
@override@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) final  String? username;

/// Create a copy of AudioSiloShareUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloShareUserDtoCopyWith<_AudioSiloShareUserDto> get copyWith => __$AudioSiloShareUserDtoCopyWithImpl<_AudioSiloShareUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloShareUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloShareUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username);
}

@override
String toString() {
    return 'AudioSiloShareUserDto(id: $id, username: $username)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloShareUserDtoCopyWith<$Res> implements $AudioSiloShareUserDtoCopyWith<$Res> {
  factory _$AudioSiloShareUserDtoCopyWith(_AudioSiloShareUserDto value, $Res Function(_AudioSiloShareUserDto) _then) = __$AudioSiloShareUserDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) int id,@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username
});




}
/// @nodoc
class __$AudioSiloShareUserDtoCopyWithImpl<$Res>
    implements _$AudioSiloShareUserDtoCopyWith<$Res> {
  __$AudioSiloShareUserDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloShareUserDto _self;
  final $Res Function(_AudioSiloShareUserDto) _then;

/// Create a copy of AudioSiloShareUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = freezed,}) {
  return _then(_AudioSiloShareUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloShareTargetsResponseDto {

@JsonKey(name: 'users') List<AudioSiloShareUserDto> get users;
/// Create a copy of AudioSiloShareTargetsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloShareTargetsResponseDtoCopyWith<AudioSiloShareTargetsResponseDto> get copyWith => _$AudioSiloShareTargetsResponseDtoCopyWithImpl<AudioSiloShareTargetsResponseDto>(this as AudioSiloShareTargetsResponseDto, _$identity);

  /// Serializes this AudioSiloShareTargetsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloShareTargetsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloShareTargetsResponseDto&&const DeepCollectionEquality().equals(other.users, _this.users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloShareTargetsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.users));
}

@override
String toString() {
  final _this = this as AudioSiloShareTargetsResponseDto;
  return 'AudioSiloShareTargetsResponseDto(users: ${_this.users})';
}


}

/// @nodoc
abstract mixin class $AudioSiloShareTargetsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloShareTargetsResponseDtoCopyWith(AudioSiloShareTargetsResponseDto value, $Res Function(AudioSiloShareTargetsResponseDto) _then) = _$AudioSiloShareTargetsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'users') List<AudioSiloShareUserDto> users
});




}
/// @nodoc
class _$AudioSiloShareTargetsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloShareTargetsResponseDtoCopyWith<$Res> {
  _$AudioSiloShareTargetsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloShareTargetsResponseDto _self;
  final $Res Function(AudioSiloShareTargetsResponseDto) _then;

/// Create a copy of AudioSiloShareTargetsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? users = null,}) {
  return _then(AudioSiloShareTargetsResponseDto(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<AudioSiloShareUserDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloShareTargetsResponseDto].
extension AudioSiloShareTargetsResponseDtoPatterns on AudioSiloShareTargetsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloShareTargetsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloShareTargetsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloShareTargetsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShareTargetsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloShareTargetsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloShareTargetsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'users')  List<AudioSiloShareUserDto> users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloShareTargetsResponseDto() when $default != null:
return $default(_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'users')  List<AudioSiloShareUserDto> users)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShareTargetsResponseDto():
return $default(_that.users);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'users')  List<AudioSiloShareUserDto> users)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloShareTargetsResponseDto() when $default != null:
return $default(_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloShareTargetsResponseDto implements AudioSiloShareTargetsResponseDto {
  const _AudioSiloShareTargetsResponseDto({@JsonKey(name: 'users')  List<AudioSiloShareUserDto> users = const <AudioSiloShareUserDto>[]}): _users = users;
  factory _AudioSiloShareTargetsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShareTargetsResponseDtoFromJson(json);

 final  List<AudioSiloShareUserDto> _users;
@override@JsonKey(name: 'users') List<AudioSiloShareUserDto> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}


/// Create a copy of AudioSiloShareTargetsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloShareTargetsResponseDtoCopyWith<_AudioSiloShareTargetsResponseDto> get copyWith => __$AudioSiloShareTargetsResponseDtoCopyWithImpl<_AudioSiloShareTargetsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloShareTargetsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloShareTargetsResponseDto&&const DeepCollectionEquality().equals(other.users, _users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_users));
}

@override
String toString() {
    return 'AudioSiloShareTargetsResponseDto(users: $users)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloShareTargetsResponseDtoCopyWith<$Res> implements $AudioSiloShareTargetsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloShareTargetsResponseDtoCopyWith(_AudioSiloShareTargetsResponseDto value, $Res Function(_AudioSiloShareTargetsResponseDto) _then) = __$AudioSiloShareTargetsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'users') List<AudioSiloShareUserDto> users
});




}
/// @nodoc
class __$AudioSiloShareTargetsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloShareTargetsResponseDtoCopyWith<$Res> {
  __$AudioSiloShareTargetsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloShareTargetsResponseDto _self;
  final $Res Function(_AudioSiloShareTargetsResponseDto) _then;

/// Create a copy of AudioSiloShareTargetsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? users = null,}) {
  return _then(_AudioSiloShareTargetsResponseDto(
users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<AudioSiloShareUserDto>,
  ));
}


}

// dart format on
