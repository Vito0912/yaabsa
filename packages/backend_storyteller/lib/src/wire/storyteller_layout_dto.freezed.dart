// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_layout_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerHomeSectionDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get uuid;@JsonKey(fromJson: jsonNonEmptyString) String? get shelfUuid;@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String get kind;@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool get enabled;@JsonKey(fromJson: jsonIntRequiredFromDynamic) int get position;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get description;@JsonKey(fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(fromJson: jsonNonEmptyString) String? get updatedAt;
/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerHomeSectionDtoCopyWith<StorytellerHomeSectionDto> get copyWith => _$StorytellerHomeSectionDtoCopyWithImpl<StorytellerHomeSectionDto>(this as StorytellerHomeSectionDto, _$identity);

  /// Serializes this StorytellerHomeSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerHomeSectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerHomeSectionDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.shelfUuid, _this.shelfUuid) || other.shelfUuid == _this.shelfUuid)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerHomeSectionDto;
  return Object.hash(runtimeType,_this.uuid,_this.shelfUuid,_this.kind,_this.enabled,_this.position,_this.name,_this.description,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as StorytellerHomeSectionDto;
  return 'StorytellerHomeSectionDto(uuid: ${_this.uuid}, shelfUuid: ${_this.shelfUuid}, kind: ${_this.kind}, enabled: ${_this.enabled}, position: ${_this.position}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $StorytellerHomeSectionDtoCopyWith<$Res>  {
  factory $StorytellerHomeSectionDtoCopyWith(StorytellerHomeSectionDto value, $Res Function(StorytellerHomeSectionDto) _then) = _$StorytellerHomeSectionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: jsonNonEmptyString) String? shelfUuid,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String kind,@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool enabled,@JsonKey(fromJson: jsonIntRequiredFromDynamic) int position,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(fromJson: jsonNonEmptyString) String? updatedAt
});




}
/// @nodoc
class _$StorytellerHomeSectionDtoCopyWithImpl<$Res>
    implements $StorytellerHomeSectionDtoCopyWith<$Res> {
  _$StorytellerHomeSectionDtoCopyWithImpl(this._self, this._then);

  final StorytellerHomeSectionDto _self;
  final $Res Function(StorytellerHomeSectionDto) _then;

/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? shelfUuid = freezed,Object? kind = null,Object? enabled = null,Object? position = null,Object? name = freezed,Object? description = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(StorytellerHomeSectionDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,shelfUuid: freezed == shelfUuid ? _self.shelfUuid : shelfUuid // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerHomeSectionDto].
extension StorytellerHomeSectionDtoPatterns on StorytellerHomeSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerHomeSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerHomeSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerHomeSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? shelfUuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool enabled, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(fromJson: jsonNonEmptyString)  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
return $default(_that.uuid,_that.shelfUuid,_that.kind,_that.enabled,_that.position,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? shelfUuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool enabled, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(fromJson: jsonNonEmptyString)  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto():
return $default(_that.uuid,_that.shelfUuid,_that.kind,_that.enabled,_that.position,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? shelfUuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool enabled, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(fromJson: jsonNonEmptyString)  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
return $default(_that.uuid,_that.shelfUuid,_that.kind,_that.enabled,_that.position,_that.name,_that.description,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerHomeSectionDto implements StorytellerHomeSectionDto {
  const _StorytellerHomeSectionDto({@JsonKey(fromJson: jsonNonEmptyString) this.uuid, @JsonKey(fromJson: jsonNonEmptyString) this.shelfUuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required this.kind, @JsonKey(fromJson: jsonBoolRequiredFromDynamic) required this.enabled, @JsonKey(fromJson: jsonIntRequiredFromDynamic) required this.position, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.description, @JsonKey(fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(fromJson: jsonNonEmptyString) this.updatedAt});
  factory _StorytellerHomeSectionDto.fromJson(Map<String, dynamic> json) => _$StorytellerHomeSectionDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? uuid;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? shelfUuid;
@override@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) final  String kind;
@override@JsonKey(fromJson: jsonBoolRequiredFromDynamic) final  bool enabled;
@override@JsonKey(fromJson: jsonIntRequiredFromDynamic) final  int position;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? updatedAt;

/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerHomeSectionDtoCopyWith<_StorytellerHomeSectionDto> get copyWith => __$StorytellerHomeSectionDtoCopyWithImpl<_StorytellerHomeSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerHomeSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerHomeSectionDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.shelfUuid, shelfUuid) || other.shelfUuid == shelfUuid)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.position, position) || other.position == position)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,shelfUuid,kind,enabled,position,name,description,createdAt,updatedAt);
}

@override
String toString() {
    return 'StorytellerHomeSectionDto(uuid: $uuid, shelfUuid: $shelfUuid, kind: $kind, enabled: $enabled, position: $position, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$StorytellerHomeSectionDtoCopyWith<$Res> implements $StorytellerHomeSectionDtoCopyWith<$Res> {
  factory _$StorytellerHomeSectionDtoCopyWith(_StorytellerHomeSectionDto value, $Res Function(_StorytellerHomeSectionDto) _then) = __$StorytellerHomeSectionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: jsonNonEmptyString) String? shelfUuid,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String kind,@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool enabled,@JsonKey(fromJson: jsonIntRequiredFromDynamic) int position,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(fromJson: jsonNonEmptyString) String? updatedAt
});




}
/// @nodoc
class __$StorytellerHomeSectionDtoCopyWithImpl<$Res>
    implements _$StorytellerHomeSectionDtoCopyWith<$Res> {
  __$StorytellerHomeSectionDtoCopyWithImpl(this._self, this._then);

  final _StorytellerHomeSectionDto _self;
  final $Res Function(_StorytellerHomeSectionDto) _then;

/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? shelfUuid = freezed,Object? kind = null,Object? enabled = null,Object? position = null,Object? name = freezed,Object? description = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_StorytellerHomeSectionDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,shelfUuid: freezed == shelfUuid ? _self.shelfUuid : shelfUuid // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerSidebarItemDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get uuid;@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String get kind;@JsonKey(fromJson: jsonNonEmptyString) String? get builtinKey;@JsonKey(fromJson: jsonNonEmptyString) String? get collectionUuid;@JsonKey(fromJson: jsonNonEmptyString) String? get shelfUuid;@JsonKey(fromJson: jsonIntRequiredFromDynamic) int get position;@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool get hidden;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get icon;@JsonKey(fromJson: jsonNonEmptyString) String? get color;
/// Create a copy of StorytellerSidebarItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerSidebarItemDtoCopyWith<StorytellerSidebarItemDto> get copyWith => _$StorytellerSidebarItemDtoCopyWithImpl<StorytellerSidebarItemDto>(this as StorytellerSidebarItemDto, _$identity);

  /// Serializes this StorytellerSidebarItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerSidebarItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerSidebarItemDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.builtinKey, _this.builtinKey) || other.builtinKey == _this.builtinKey)&&(identical(other.collectionUuid, _this.collectionUuid) || other.collectionUuid == _this.collectionUuid)&&(identical(other.shelfUuid, _this.shelfUuid) || other.shelfUuid == _this.shelfUuid)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerSidebarItemDto;
  return Object.hash(runtimeType,_this.uuid,_this.kind,_this.builtinKey,_this.collectionUuid,_this.shelfUuid,_this.position,_this.hidden,_this.name,_this.icon,_this.color);
}

@override
String toString() {
  final _this = this as StorytellerSidebarItemDto;
  return 'StorytellerSidebarItemDto(uuid: ${_this.uuid}, kind: ${_this.kind}, builtinKey: ${_this.builtinKey}, collectionUuid: ${_this.collectionUuid}, shelfUuid: ${_this.shelfUuid}, position: ${_this.position}, hidden: ${_this.hidden}, name: ${_this.name}, icon: ${_this.icon}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $StorytellerSidebarItemDtoCopyWith<$Res>  {
  factory $StorytellerSidebarItemDtoCopyWith(StorytellerSidebarItemDto value, $Res Function(StorytellerSidebarItemDto) _then) = _$StorytellerSidebarItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String kind,@JsonKey(fromJson: jsonNonEmptyString) String? builtinKey,@JsonKey(fromJson: jsonNonEmptyString) String? collectionUuid,@JsonKey(fromJson: jsonNonEmptyString) String? shelfUuid,@JsonKey(fromJson: jsonIntRequiredFromDynamic) int position,@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool hidden,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? icon,@JsonKey(fromJson: jsonNonEmptyString) String? color
});




}
/// @nodoc
class _$StorytellerSidebarItemDtoCopyWithImpl<$Res>
    implements $StorytellerSidebarItemDtoCopyWith<$Res> {
  _$StorytellerSidebarItemDtoCopyWithImpl(this._self, this._then);

  final StorytellerSidebarItemDto _self;
  final $Res Function(StorytellerSidebarItemDto) _then;

/// Create a copy of StorytellerSidebarItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? kind = null,Object? builtinKey = freezed,Object? collectionUuid = freezed,Object? shelfUuid = freezed,Object? position = null,Object? hidden = null,Object? name = freezed,Object? icon = freezed,Object? color = freezed,}) {
  return _then(StorytellerSidebarItemDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,builtinKey: freezed == builtinKey ? _self.builtinKey : builtinKey // ignore: cast_nullable_to_non_nullable
as String?,collectionUuid: freezed == collectionUuid ? _self.collectionUuid : collectionUuid // ignore: cast_nullable_to_non_nullable
as String?,shelfUuid: freezed == shelfUuid ? _self.shelfUuid : shelfUuid // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerSidebarItemDto].
extension StorytellerSidebarItemDtoPatterns on StorytellerSidebarItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerSidebarItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerSidebarItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerSidebarItemDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerSidebarItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerSidebarItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerSidebarItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonNonEmptyString)  String? builtinKey, @JsonKey(fromJson: jsonNonEmptyString)  String? collectionUuid, @JsonKey(fromJson: jsonNonEmptyString)  String? shelfUuid, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool hidden, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? icon, @JsonKey(fromJson: jsonNonEmptyString)  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerSidebarItemDto() when $default != null:
return $default(_that.uuid,_that.kind,_that.builtinKey,_that.collectionUuid,_that.shelfUuid,_that.position,_that.hidden,_that.name,_that.icon,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonNonEmptyString)  String? builtinKey, @JsonKey(fromJson: jsonNonEmptyString)  String? collectionUuid, @JsonKey(fromJson: jsonNonEmptyString)  String? shelfUuid, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool hidden, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? icon, @JsonKey(fromJson: jsonNonEmptyString)  String? color)  $default,) {final _that = this;
switch (_that) {
case _StorytellerSidebarItemDto():
return $default(_that.uuid,_that.kind,_that.builtinKey,_that.collectionUuid,_that.shelfUuid,_that.position,_that.hidden,_that.name,_that.icon,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonNonEmptyString)  String? builtinKey, @JsonKey(fromJson: jsonNonEmptyString)  String? collectionUuid, @JsonKey(fromJson: jsonNonEmptyString)  String? shelfUuid, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool hidden, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? icon, @JsonKey(fromJson: jsonNonEmptyString)  String? color)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerSidebarItemDto() when $default != null:
return $default(_that.uuid,_that.kind,_that.builtinKey,_that.collectionUuid,_that.shelfUuid,_that.position,_that.hidden,_that.name,_that.icon,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerSidebarItemDto implements StorytellerSidebarItemDto {
  const _StorytellerSidebarItemDto({@JsonKey(fromJson: jsonNonEmptyString) this.uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required this.kind, @JsonKey(fromJson: jsonNonEmptyString) this.builtinKey, @JsonKey(fromJson: jsonNonEmptyString) this.collectionUuid, @JsonKey(fromJson: jsonNonEmptyString) this.shelfUuid, @JsonKey(fromJson: jsonIntRequiredFromDynamic) required this.position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic) required this.hidden, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.icon, @JsonKey(fromJson: jsonNonEmptyString) this.color});
  factory _StorytellerSidebarItemDto.fromJson(Map<String, dynamic> json) => _$StorytellerSidebarItemDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? uuid;
@override@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) final  String kind;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? builtinKey;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? collectionUuid;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? shelfUuid;
@override@JsonKey(fromJson: jsonIntRequiredFromDynamic) final  int position;
@override@JsonKey(fromJson: jsonBoolRequiredFromDynamic) final  bool hidden;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? icon;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? color;

/// Create a copy of StorytellerSidebarItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerSidebarItemDtoCopyWith<_StorytellerSidebarItemDto> get copyWith => __$StorytellerSidebarItemDtoCopyWithImpl<_StorytellerSidebarItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerSidebarItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerSidebarItemDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.builtinKey, builtinKey) || other.builtinKey == builtinKey)&&(identical(other.collectionUuid, collectionUuid) || other.collectionUuid == collectionUuid)&&(identical(other.shelfUuid, shelfUuid) || other.shelfUuid == shelfUuid)&&(identical(other.position, position) || other.position == position)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,kind,builtinKey,collectionUuid,shelfUuid,position,hidden,name,icon,color);
}

@override
String toString() {
    return 'StorytellerSidebarItemDto(uuid: $uuid, kind: $kind, builtinKey: $builtinKey, collectionUuid: $collectionUuid, shelfUuid: $shelfUuid, position: $position, hidden: $hidden, name: $name, icon: $icon, color: $color)';
}


}

/// @nodoc
abstract mixin class _$StorytellerSidebarItemDtoCopyWith<$Res> implements $StorytellerSidebarItemDtoCopyWith<$Res> {
  factory _$StorytellerSidebarItemDtoCopyWith(_StorytellerSidebarItemDto value, $Res Function(_StorytellerSidebarItemDto) _then) = __$StorytellerSidebarItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String kind,@JsonKey(fromJson: jsonNonEmptyString) String? builtinKey,@JsonKey(fromJson: jsonNonEmptyString) String? collectionUuid,@JsonKey(fromJson: jsonNonEmptyString) String? shelfUuid,@JsonKey(fromJson: jsonIntRequiredFromDynamic) int position,@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool hidden,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? icon,@JsonKey(fromJson: jsonNonEmptyString) String? color
});




}
/// @nodoc
class __$StorytellerSidebarItemDtoCopyWithImpl<$Res>
    implements _$StorytellerSidebarItemDtoCopyWith<$Res> {
  __$StorytellerSidebarItemDtoCopyWithImpl(this._self, this._then);

  final _StorytellerSidebarItemDto _self;
  final $Res Function(_StorytellerSidebarItemDto) _then;

/// Create a copy of StorytellerSidebarItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? kind = null,Object? builtinKey = freezed,Object? collectionUuid = freezed,Object? shelfUuid = freezed,Object? position = null,Object? hidden = null,Object? name = freezed,Object? icon = freezed,Object? color = freezed,}) {
  return _then(_StorytellerSidebarItemDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,builtinKey: freezed == builtinKey ? _self.builtinKey : builtinKey // ignore: cast_nullable_to_non_nullable
as String?,collectionUuid: freezed == collectionUuid ? _self.collectionUuid : collectionUuid // ignore: cast_nullable_to_non_nullable
as String?,shelfUuid: freezed == shelfUuid ? _self.shelfUuid : shelfUuid // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerSidebarSectionDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get uuid;@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String get name;@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String get kind;@JsonKey(fromJson: jsonIntRequiredFromDynamic) int get position;@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool get hidden;@JsonKey(fromJson: _parseSidebarItems) List<StorytellerSidebarItemDto> get items;
/// Create a copy of StorytellerSidebarSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerSidebarSectionDtoCopyWith<StorytellerSidebarSectionDto> get copyWith => _$StorytellerSidebarSectionDtoCopyWithImpl<StorytellerSidebarSectionDto>(this as StorytellerSidebarSectionDto, _$identity);

  /// Serializes this StorytellerSidebarSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerSidebarSectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerSidebarSectionDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerSidebarSectionDto;
  return Object.hash(runtimeType,_this.uuid,_this.name,_this.kind,_this.position,_this.hidden,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as StorytellerSidebarSectionDto;
  return 'StorytellerSidebarSectionDto(uuid: ${_this.uuid}, name: ${_this.name}, kind: ${_this.kind}, position: ${_this.position}, hidden: ${_this.hidden}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $StorytellerSidebarSectionDtoCopyWith<$Res>  {
  factory $StorytellerSidebarSectionDtoCopyWith(StorytellerSidebarSectionDto value, $Res Function(StorytellerSidebarSectionDto) _then) = _$StorytellerSidebarSectionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String name,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String kind,@JsonKey(fromJson: jsonIntRequiredFromDynamic) int position,@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool hidden,@JsonKey(fromJson: _parseSidebarItems) List<StorytellerSidebarItemDto> items
});




}
/// @nodoc
class _$StorytellerSidebarSectionDtoCopyWithImpl<$Res>
    implements $StorytellerSidebarSectionDtoCopyWith<$Res> {
  _$StorytellerSidebarSectionDtoCopyWithImpl(this._self, this._then);

  final StorytellerSidebarSectionDto _self;
  final $Res Function(StorytellerSidebarSectionDto) _then;

/// Create a copy of StorytellerSidebarSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = null,Object? kind = null,Object? position = null,Object? hidden = null,Object? items = null,}) {
  return _then(StorytellerSidebarSectionDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StorytellerSidebarItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerSidebarSectionDto].
extension StorytellerSidebarSectionDtoPatterns on StorytellerSidebarSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerSidebarSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerSidebarSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerSidebarSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerSidebarSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerSidebarSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerSidebarSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String name, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool hidden, @JsonKey(fromJson: _parseSidebarItems)  List<StorytellerSidebarItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerSidebarSectionDto() when $default != null:
return $default(_that.uuid,_that.name,_that.kind,_that.position,_that.hidden,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String name, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool hidden, @JsonKey(fromJson: _parseSidebarItems)  List<StorytellerSidebarItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _StorytellerSidebarSectionDto():
return $default(_that.uuid,_that.name,_that.kind,_that.position,_that.hidden,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String name, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty)  String kind, @JsonKey(fromJson: jsonIntRequiredFromDynamic)  int position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic)  bool hidden, @JsonKey(fromJson: _parseSidebarItems)  List<StorytellerSidebarItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerSidebarSectionDto() when $default != null:
return $default(_that.uuid,_that.name,_that.kind,_that.position,_that.hidden,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerSidebarSectionDto implements StorytellerSidebarSectionDto {
  const _StorytellerSidebarSectionDto({@JsonKey(fromJson: jsonNonEmptyString) this.uuid, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required this.name, @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required this.kind, @JsonKey(fromJson: jsonIntRequiredFromDynamic) required this.position, @JsonKey(fromJson: jsonBoolRequiredFromDynamic) required this.hidden, @JsonKey(fromJson: _parseSidebarItems)  List<StorytellerSidebarItemDto> items = const <StorytellerSidebarItemDto>[]}): _items = items;
  factory _StorytellerSidebarSectionDto.fromJson(Map<String, dynamic> json) => _$StorytellerSidebarSectionDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? uuid;
@override@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) final  String name;
@override@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) final  String kind;
@override@JsonKey(fromJson: jsonIntRequiredFromDynamic) final  int position;
@override@JsonKey(fromJson: jsonBoolRequiredFromDynamic) final  bool hidden;
 final  List<StorytellerSidebarItemDto> _items;
@override@JsonKey(fromJson: _parseSidebarItems) List<StorytellerSidebarItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of StorytellerSidebarSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerSidebarSectionDtoCopyWith<_StorytellerSidebarSectionDto> get copyWith => __$StorytellerSidebarSectionDtoCopyWithImpl<_StorytellerSidebarSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerSidebarSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerSidebarSectionDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.position, position) || other.position == position)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,kind,position,hidden,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'StorytellerSidebarSectionDto(uuid: $uuid, name: $name, kind: $kind, position: $position, hidden: $hidden, items: $items)';
}


}

/// @nodoc
abstract mixin class _$StorytellerSidebarSectionDtoCopyWith<$Res> implements $StorytellerSidebarSectionDtoCopyWith<$Res> {
  factory _$StorytellerSidebarSectionDtoCopyWith(_StorytellerSidebarSectionDto value, $Res Function(_StorytellerSidebarSectionDto) _then) = __$StorytellerSidebarSectionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String name,@JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) String kind,@JsonKey(fromJson: jsonIntRequiredFromDynamic) int position,@JsonKey(fromJson: jsonBoolRequiredFromDynamic) bool hidden,@JsonKey(fromJson: _parseSidebarItems) List<StorytellerSidebarItemDto> items
});




}
/// @nodoc
class __$StorytellerSidebarSectionDtoCopyWithImpl<$Res>
    implements _$StorytellerSidebarSectionDtoCopyWith<$Res> {
  __$StorytellerSidebarSectionDtoCopyWithImpl(this._self, this._then);

  final _StorytellerSidebarSectionDto _self;
  final $Res Function(_StorytellerSidebarSectionDto) _then;

/// Create a copy of StorytellerSidebarSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = null,Object? kind = null,Object? position = null,Object? hidden = null,Object? items = null,}) {
  return _then(_StorytellerSidebarSectionDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StorytellerSidebarItemDto>,
  ));
}


}

// dart format on
