// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_library_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsLibraryStatsDto {

@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic) int? get totalItems;
/// Create a copy of AbsLibraryStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLibraryStatsDtoCopyWith<AbsLibraryStatsDto> get copyWith => _$AbsLibraryStatsDtoCopyWithImpl<AbsLibraryStatsDto>(this as AbsLibraryStatsDto, _$identity);

  /// Serializes this AbsLibraryStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLibraryStatsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLibraryStatsDto&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLibraryStatsDto;
  return Object.hash(runtimeType,_this.totalItems);
}

@override
String toString() {
  final _this = this as AbsLibraryStatsDto;
  return 'AbsLibraryStatsDto(totalItems: ${_this.totalItems})';
}


}

/// @nodoc
abstract mixin class $AbsLibraryStatsDtoCopyWith<$Res>  {
  factory $AbsLibraryStatsDtoCopyWith(AbsLibraryStatsDto value, $Res Function(AbsLibraryStatsDto) _then) = _$AbsLibraryStatsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic) int? totalItems
});




}
/// @nodoc
class _$AbsLibraryStatsDtoCopyWithImpl<$Res>
    implements $AbsLibraryStatsDtoCopyWith<$Res> {
  _$AbsLibraryStatsDtoCopyWithImpl(this._self, this._then);

  final AbsLibraryStatsDto _self;
  final $Res Function(AbsLibraryStatsDto) _then;

/// Create a copy of AbsLibraryStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalItems = freezed,}) {
  return _then(AbsLibraryStatsDto(
totalItems: freezed == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsLibraryStatsDto].
extension AbsLibraryStatsDtoPatterns on AbsLibraryStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLibraryStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLibraryStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLibraryStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLibraryStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic)  int? totalItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLibraryStatsDto() when $default != null:
return $default(_that.totalItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic)  int? totalItems)  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryStatsDto():
return $default(_that.totalItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic)  int? totalItems)?  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryStatsDto() when $default != null:
return $default(_that.totalItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLibraryStatsDto implements AbsLibraryStatsDto {
  const _AbsLibraryStatsDto({@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic) this.totalItems});
  factory _AbsLibraryStatsDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryStatsDtoFromJson(json);

@override@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic) final  int? totalItems;

/// Create a copy of AbsLibraryStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLibraryStatsDtoCopyWith<_AbsLibraryStatsDto> get copyWith => __$AbsLibraryStatsDtoCopyWithImpl<_AbsLibraryStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLibraryStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLibraryStatsDto&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalItems);
}

@override
String toString() {
    return 'AbsLibraryStatsDto(totalItems: $totalItems)';
}


}

/// @nodoc
abstract mixin class _$AbsLibraryStatsDtoCopyWith<$Res> implements $AbsLibraryStatsDtoCopyWith<$Res> {
  factory _$AbsLibraryStatsDtoCopyWith(_AbsLibraryStatsDto value, $Res Function(_AbsLibraryStatsDto) _then) = __$AbsLibraryStatsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic) int? totalItems
});




}
/// @nodoc
class __$AbsLibraryStatsDtoCopyWithImpl<$Res>
    implements _$AbsLibraryStatsDtoCopyWith<$Res> {
  __$AbsLibraryStatsDtoCopyWithImpl(this._self, this._then);

  final _AbsLibraryStatsDto _self;
  final $Res Function(_AbsLibraryStatsDto) _then;

/// Create a copy of AbsLibraryStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalItems = freezed,}) {
  return _then(_AbsLibraryStatsDto(
totalItems: freezed == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsLibraryDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic) int get displayOrder;@JsonKey(name: 'icon', fromJson: jsonStringFromDynamic) String? get icon;@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? get mediaType;@JsonKey(name: 'provider', fromJson: jsonStringFromDynamic) String? get provider;@JsonKey(name: 'settings') Map<String, dynamic>? get settings;@JsonKey(name: 'folders') List<Map<String, dynamic>>? get folders;@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? get createdAt;@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? get lastUpdate;@JsonKey(name: 'stats') AbsLibraryStatsDto? get stats;
/// Create a copy of AbsLibraryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLibraryDtoCopyWith<AbsLibraryDto> get copyWith => _$AbsLibraryDtoCopyWithImpl<AbsLibraryDto>(this as AbsLibraryDto, _$identity);

  /// Serializes this AbsLibraryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLibraryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLibraryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&const DeepCollectionEquality().equals(other.settings, _this.settings)&&const DeepCollectionEquality().equals(other.folders, _this.folders)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastUpdate, _this.lastUpdate) || other.lastUpdate == _this.lastUpdate)&&(identical(other.stats, _this.stats) || other.stats == _this.stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLibraryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.displayOrder,_this.icon,_this.mediaType,_this.provider,const DeepCollectionEquality().hash(_this.settings),const DeepCollectionEquality().hash(_this.folders),_this.createdAt,_this.lastUpdate,_this.stats);
}

@override
String toString() {
  final _this = this as AbsLibraryDto;
  return 'AbsLibraryDto(id: ${_this.id}, name: ${_this.name}, displayOrder: ${_this.displayOrder}, icon: ${_this.icon}, mediaType: ${_this.mediaType}, provider: ${_this.provider}, settings: ${_this.settings}, folders: ${_this.folders}, createdAt: ${_this.createdAt}, lastUpdate: ${_this.lastUpdate}, stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $AbsLibraryDtoCopyWith<$Res>  {
  factory $AbsLibraryDtoCopyWith(AbsLibraryDto value, $Res Function(AbsLibraryDto) _then) = _$AbsLibraryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic) int displayOrder,@JsonKey(name: 'icon', fromJson: jsonStringFromDynamic) String? icon,@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,@JsonKey(name: 'provider', fromJson: jsonStringFromDynamic) String? provider,@JsonKey(name: 'settings') Map<String, dynamic>? settings,@JsonKey(name: 'folders') List<Map<String, dynamic>>? folders,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,@JsonKey(name: 'stats') AbsLibraryStatsDto? stats
});


$AbsLibraryStatsDtoCopyWith<$Res>? get stats;

}
/// @nodoc
class _$AbsLibraryDtoCopyWithImpl<$Res>
    implements $AbsLibraryDtoCopyWith<$Res> {
  _$AbsLibraryDtoCopyWithImpl(this._self, this._then);

  final AbsLibraryDto _self;
  final $Res Function(AbsLibraryDto) _then;

/// Create a copy of AbsLibraryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? displayOrder = null,Object? icon = freezed,Object? mediaType = freezed,Object? provider = freezed,Object? settings = freezed,Object? folders = freezed,Object? createdAt = freezed,Object? lastUpdate = freezed,Object? stats = freezed,}) {
  return _then(AbsLibraryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,folders: freezed == folders ? _self.folders : folders // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as AbsLibraryStatsDto?,
  ));
}
/// Create a copy of AbsLibraryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsLibraryStatsDtoCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $AbsLibraryStatsDtoCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsLibraryDto].
extension AbsLibraryDtoPatterns on AbsLibraryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLibraryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLibraryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLibraryDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLibraryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic)  int displayOrder, @JsonKey(name: 'icon', fromJson: jsonStringFromDynamic)  String? icon, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'provider', fromJson: jsonStringFromDynamic)  String? provider, @JsonKey(name: 'settings')  Map<String, dynamic>? settings, @JsonKey(name: 'folders')  List<Map<String, dynamic>>? folders, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate, @JsonKey(name: 'stats')  AbsLibraryStatsDto? stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLibraryDto() when $default != null:
return $default(_that.id,_that.name,_that.displayOrder,_that.icon,_that.mediaType,_that.provider,_that.settings,_that.folders,_that.createdAt,_that.lastUpdate,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic)  int displayOrder, @JsonKey(name: 'icon', fromJson: jsonStringFromDynamic)  String? icon, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'provider', fromJson: jsonStringFromDynamic)  String? provider, @JsonKey(name: 'settings')  Map<String, dynamic>? settings, @JsonKey(name: 'folders')  List<Map<String, dynamic>>? folders, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate, @JsonKey(name: 'stats')  AbsLibraryStatsDto? stats)  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryDto():
return $default(_that.id,_that.name,_that.displayOrder,_that.icon,_that.mediaType,_that.provider,_that.settings,_that.folders,_that.createdAt,_that.lastUpdate,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic)  int displayOrder, @JsonKey(name: 'icon', fromJson: jsonStringFromDynamic)  String? icon, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'provider', fromJson: jsonStringFromDynamic)  String? provider, @JsonKey(name: 'settings')  Map<String, dynamic>? settings, @JsonKey(name: 'folders')  List<Map<String, dynamic>>? folders, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic)  int? createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic)  int? lastUpdate, @JsonKey(name: 'stats')  AbsLibraryStatsDto? stats)?  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryDto() when $default != null:
return $default(_that.id,_that.name,_that.displayOrder,_that.icon,_that.mediaType,_that.provider,_that.settings,_that.folders,_that.createdAt,_that.lastUpdate,_that.stats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLibraryDto implements AbsLibraryDto {
  const _AbsLibraryDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic) this.displayOrder = 0, @JsonKey(name: 'icon', fromJson: jsonStringFromDynamic) this.icon, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) this.mediaType, @JsonKey(name: 'provider', fromJson: jsonStringFromDynamic) this.provider, @JsonKey(name: 'settings')  Map<String, dynamic>? settings, @JsonKey(name: 'folders')  List<Map<String, dynamic>>? folders, @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) this.createdAt, @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) this.lastUpdate, @JsonKey(name: 'stats') this.stats}): _settings = settings,_folders = folders;
  factory _AbsLibraryDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic) final  int displayOrder;
@override@JsonKey(name: 'icon', fromJson: jsonStringFromDynamic) final  String? icon;
@override@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) final  String? mediaType;
@override@JsonKey(name: 'provider', fromJson: jsonStringFromDynamic) final  String? provider;
 final  Map<String, dynamic>? _settings;
@override@JsonKey(name: 'settings') Map<String, dynamic>? get settings {
  final value = _settings;
  if (value == null) return null;
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<Map<String, dynamic>>? _folders;
@override@JsonKey(name: 'folders') List<Map<String, dynamic>>? get folders {
  final value = _folders;
  if (value == null) return null;
  if (_folders is EqualUnmodifiableListView) return _folders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) final  int? createdAt;
@override@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) final  int? lastUpdate;
@override@JsonKey(name: 'stats') final  AbsLibraryStatsDto? stats;

/// Create a copy of AbsLibraryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLibraryDtoCopyWith<_AbsLibraryDto> get copyWith => __$AbsLibraryDtoCopyWithImpl<_AbsLibraryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLibraryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLibraryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.provider, provider) || other.provider == provider)&&const DeepCollectionEquality().equals(other.settings, _settings)&&const DeepCollectionEquality().equals(other.folders, _folders)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUpdate, lastUpdate) || other.lastUpdate == lastUpdate)&&(identical(other.stats, stats) || other.stats == stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,displayOrder,icon,mediaType,provider,const DeepCollectionEquality().hash(_settings),const DeepCollectionEquality().hash(_folders),createdAt,lastUpdate,stats);
}

@override
String toString() {
    return 'AbsLibraryDto(id: $id, name: $name, displayOrder: $displayOrder, icon: $icon, mediaType: $mediaType, provider: $provider, settings: $settings, folders: $folders, createdAt: $createdAt, lastUpdate: $lastUpdate, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$AbsLibraryDtoCopyWith<$Res> implements $AbsLibraryDtoCopyWith<$Res> {
  factory _$AbsLibraryDtoCopyWith(_AbsLibraryDto value, $Res Function(_AbsLibraryDto) _then) = __$AbsLibraryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic) int displayOrder,@JsonKey(name: 'icon', fromJson: jsonStringFromDynamic) String? icon,@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,@JsonKey(name: 'provider', fromJson: jsonStringFromDynamic) String? provider,@JsonKey(name: 'settings') Map<String, dynamic>? settings,@JsonKey(name: 'folders') List<Map<String, dynamic>>? folders,@JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,@JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,@JsonKey(name: 'stats') AbsLibraryStatsDto? stats
});


@override $AbsLibraryStatsDtoCopyWith<$Res>? get stats;

}
/// @nodoc
class __$AbsLibraryDtoCopyWithImpl<$Res>
    implements _$AbsLibraryDtoCopyWith<$Res> {
  __$AbsLibraryDtoCopyWithImpl(this._self, this._then);

  final _AbsLibraryDto _self;
  final $Res Function(_AbsLibraryDto) _then;

/// Create a copy of AbsLibraryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? displayOrder = null,Object? icon = freezed,Object? mediaType = freezed,Object? provider = freezed,Object? settings = freezed,Object? folders = freezed,Object? createdAt = freezed,Object? lastUpdate = freezed,Object? stats = freezed,}) {
  return _then(_AbsLibraryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,settings: freezed == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,folders: freezed == folders ? _self._folders : folders // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,lastUpdate: freezed == lastUpdate ? _self.lastUpdate : lastUpdate // ignore: cast_nullable_to_non_nullable
as int?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as AbsLibraryStatsDto?,
  ));
}

/// Create a copy of AbsLibraryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsLibraryStatsDtoCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $AbsLibraryStatsDtoCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// @nodoc
mixin _$AbsLibrariesResponseDto {

@JsonKey(name: 'libraries') List<AbsLibraryDto> get libraries;
/// Create a copy of AbsLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLibrariesResponseDtoCopyWith<AbsLibrariesResponseDto> get copyWith => _$AbsLibrariesResponseDtoCopyWithImpl<AbsLibrariesResponseDto>(this as AbsLibrariesResponseDto, _$identity);

  /// Serializes this AbsLibrariesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLibrariesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLibrariesResponseDto&&const DeepCollectionEquality().equals(other.libraries, _this.libraries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLibrariesResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.libraries));
}

@override
String toString() {
  final _this = this as AbsLibrariesResponseDto;
  return 'AbsLibrariesResponseDto(libraries: ${_this.libraries})';
}


}

/// @nodoc
abstract mixin class $AbsLibrariesResponseDtoCopyWith<$Res>  {
  factory $AbsLibrariesResponseDtoCopyWith(AbsLibrariesResponseDto value, $Res Function(AbsLibrariesResponseDto) _then) = _$AbsLibrariesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'libraries') List<AbsLibraryDto> libraries
});




}
/// @nodoc
class _$AbsLibrariesResponseDtoCopyWithImpl<$Res>
    implements $AbsLibrariesResponseDtoCopyWith<$Res> {
  _$AbsLibrariesResponseDtoCopyWithImpl(this._self, this._then);

  final AbsLibrariesResponseDto _self;
  final $Res Function(AbsLibrariesResponseDto) _then;

/// Create a copy of AbsLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraries = null,}) {
  return _then(AbsLibrariesResponseDto(
libraries: null == libraries ? _self.libraries : libraries // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsLibrariesResponseDto].
extension AbsLibrariesResponseDtoPatterns on AbsLibrariesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLibrariesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLibrariesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLibrariesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLibrariesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLibrariesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLibrariesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraries')  List<AbsLibraryDto> libraries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLibrariesResponseDto() when $default != null:
return $default(_that.libraries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraries')  List<AbsLibraryDto> libraries)  $default,) {final _that = this;
switch (_that) {
case _AbsLibrariesResponseDto():
return $default(_that.libraries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'libraries')  List<AbsLibraryDto> libraries)?  $default,) {final _that = this;
switch (_that) {
case _AbsLibrariesResponseDto() when $default != null:
return $default(_that.libraries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLibrariesResponseDto implements AbsLibrariesResponseDto {
  const _AbsLibrariesResponseDto({@JsonKey(name: 'libraries')  List<AbsLibraryDto> libraries = const <AbsLibraryDto>[]}): _libraries = libraries;
  factory _AbsLibrariesResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLibrariesResponseDtoFromJson(json);

 final  List<AbsLibraryDto> _libraries;
@override@JsonKey(name: 'libraries') List<AbsLibraryDto> get libraries {
  if (_libraries is EqualUnmodifiableListView) return _libraries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_libraries);
}


/// Create a copy of AbsLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLibrariesResponseDtoCopyWith<_AbsLibrariesResponseDto> get copyWith => __$AbsLibrariesResponseDtoCopyWithImpl<_AbsLibrariesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLibrariesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLibrariesResponseDto&&const DeepCollectionEquality().equals(other.libraries, _libraries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_libraries));
}

@override
String toString() {
    return 'AbsLibrariesResponseDto(libraries: $libraries)';
}


}

/// @nodoc
abstract mixin class _$AbsLibrariesResponseDtoCopyWith<$Res> implements $AbsLibrariesResponseDtoCopyWith<$Res> {
  factory _$AbsLibrariesResponseDtoCopyWith(_AbsLibrariesResponseDto value, $Res Function(_AbsLibrariesResponseDto) _then) = __$AbsLibrariesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'libraries') List<AbsLibraryDto> libraries
});




}
/// @nodoc
class __$AbsLibrariesResponseDtoCopyWithImpl<$Res>
    implements _$AbsLibrariesResponseDtoCopyWith<$Res> {
  __$AbsLibrariesResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsLibrariesResponseDto _self;
  final $Res Function(_AbsLibrariesResponseDto) _then;

/// Create a copy of AbsLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraries = null,}) {
  return _then(_AbsLibrariesResponseDto(
libraries: null == libraries ? _self._libraries : libraries // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryDto>,
  ));
}


}

// dart format on
