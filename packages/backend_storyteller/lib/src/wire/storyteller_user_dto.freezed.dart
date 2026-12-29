// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerServerUserDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get username;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get email;@JsonKey(fromJson: _parsePermissions) Map<String, bool> get permissions;
/// Create a copy of StorytellerServerUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerServerUserDtoCopyWith<StorytellerServerUserDto> get copyWith => _$StorytellerServerUserDtoCopyWithImpl<StorytellerServerUserDto>(this as StorytellerServerUserDto, _$identity);

  /// Serializes this StorytellerServerUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerServerUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerServerUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerServerUserDto;
  return Object.hash(runtimeType,_this.id,_this.username,_this.name,_this.email,const DeepCollectionEquality().hash(_this.permissions));
}

@override
String toString() {
  final _this = this as StorytellerServerUserDto;
  return 'StorytellerServerUserDto(id: ${_this.id}, username: ${_this.username}, name: ${_this.name}, email: ${_this.email}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $StorytellerServerUserDtoCopyWith<$Res>  {
  factory $StorytellerServerUserDtoCopyWith(StorytellerServerUserDto value, $Res Function(StorytellerServerUserDto) _then) = _$StorytellerServerUserDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? email,@JsonKey(fromJson: _parsePermissions) Map<String, bool> permissions
});




}
/// @nodoc
class _$StorytellerServerUserDtoCopyWithImpl<$Res>
    implements $StorytellerServerUserDtoCopyWith<$Res> {
  _$StorytellerServerUserDtoCopyWithImpl(this._self, this._then);

  final StorytellerServerUserDto _self;
  final $Res Function(StorytellerServerUserDto) _then;

/// Create a copy of StorytellerServerUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? username = freezed,Object? name = freezed,Object? email = freezed,Object? permissions = null,}) {
  return _then(StorytellerServerUserDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerServerUserDto].
extension StorytellerServerUserDtoPatterns on StorytellerServerUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerServerUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerServerUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerServerUserDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerServerUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerServerUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerServerUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? email, @JsonKey(fromJson: _parsePermissions)  Map<String, bool> permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerServerUserDto() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.email,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? email, @JsonKey(fromJson: _parsePermissions)  Map<String, bool> permissions)  $default,) {final _that = this;
switch (_that) {
case _StorytellerServerUserDto():
return $default(_that.id,_that.username,_that.name,_that.email,_that.permissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? email, @JsonKey(fromJson: _parsePermissions)  Map<String, bool> permissions)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerServerUserDto() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.email,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerServerUserDto implements StorytellerServerUserDto {
  const _StorytellerServerUserDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.username, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.email, @JsonKey(fromJson: _parsePermissions)  Map<String, bool> permissions = const <String, bool>{}}): _permissions = permissions;
  factory _StorytellerServerUserDto.fromJson(Map<String, dynamic> json) => _$StorytellerServerUserDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? username;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? email;
 final  Map<String, bool> _permissions;
@override@JsonKey(fromJson: _parsePermissions) Map<String, bool> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of StorytellerServerUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerServerUserDtoCopyWith<_StorytellerServerUserDto> get copyWith => __$StorytellerServerUserDtoCopyWithImpl<_StorytellerServerUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerServerUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerServerUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.permissions, _permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username,name,email,const DeepCollectionEquality().hash(_permissions));
}

@override
String toString() {
    return 'StorytellerServerUserDto(id: $id, username: $username, name: $name, email: $email, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$StorytellerServerUserDtoCopyWith<$Res> implements $StorytellerServerUserDtoCopyWith<$Res> {
  factory _$StorytellerServerUserDtoCopyWith(_StorytellerServerUserDto value, $Res Function(_StorytellerServerUserDto) _then) = __$StorytellerServerUserDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? email,@JsonKey(fromJson: _parsePermissions) Map<String, bool> permissions
});




}
/// @nodoc
class __$StorytellerServerUserDtoCopyWithImpl<$Res>
    implements _$StorytellerServerUserDtoCopyWith<$Res> {
  __$StorytellerServerUserDtoCopyWithImpl(this._self, this._then);

  final _StorytellerServerUserDto _self;
  final $Res Function(_StorytellerServerUserDto) _then;

/// Create a copy of StorytellerServerUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? username = freezed,Object? name = freezed,Object? email = freezed,Object? permissions = null,}) {
  return _then(_StorytellerServerUserDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}


}

// dart format on
