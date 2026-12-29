// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_account_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerPermissionsDto {

@JsonKey(fromJson: jsonBoolFromDynamic) bool? get userList;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get settingsUpdate;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get bookDownload;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get bookUpdate;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get bookDelete;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get bookCreate;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get bookProcess;
/// Create a copy of StorytellerPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerPermissionsDtoCopyWith<StorytellerPermissionsDto> get copyWith => _$StorytellerPermissionsDtoCopyWithImpl<StorytellerPermissionsDto>(this as StorytellerPermissionsDto, _$identity);

  /// Serializes this StorytellerPermissionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerPermissionsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerPermissionsDto&&(identical(other.userList, _this.userList) || other.userList == _this.userList)&&(identical(other.settingsUpdate, _this.settingsUpdate) || other.settingsUpdate == _this.settingsUpdate)&&(identical(other.bookDownload, _this.bookDownload) || other.bookDownload == _this.bookDownload)&&(identical(other.bookUpdate, _this.bookUpdate) || other.bookUpdate == _this.bookUpdate)&&(identical(other.bookDelete, _this.bookDelete) || other.bookDelete == _this.bookDelete)&&(identical(other.bookCreate, _this.bookCreate) || other.bookCreate == _this.bookCreate)&&(identical(other.bookProcess, _this.bookProcess) || other.bookProcess == _this.bookProcess));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerPermissionsDto;
  return Object.hash(runtimeType,_this.userList,_this.settingsUpdate,_this.bookDownload,_this.bookUpdate,_this.bookDelete,_this.bookCreate,_this.bookProcess);
}

@override
String toString() {
  final _this = this as StorytellerPermissionsDto;
  return 'StorytellerPermissionsDto(userList: ${_this.userList}, settingsUpdate: ${_this.settingsUpdate}, bookDownload: ${_this.bookDownload}, bookUpdate: ${_this.bookUpdate}, bookDelete: ${_this.bookDelete}, bookCreate: ${_this.bookCreate}, bookProcess: ${_this.bookProcess})';
}


}

/// @nodoc
abstract mixin class $StorytellerPermissionsDtoCopyWith<$Res>  {
  factory $StorytellerPermissionsDtoCopyWith(StorytellerPermissionsDto value, $Res Function(StorytellerPermissionsDto) _then) = _$StorytellerPermissionsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? userList,@JsonKey(fromJson: jsonBoolFromDynamic) bool? settingsUpdate,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookDownload,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookUpdate,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookDelete,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookCreate,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookProcess
});




}
/// @nodoc
class _$StorytellerPermissionsDtoCopyWithImpl<$Res>
    implements $StorytellerPermissionsDtoCopyWith<$Res> {
  _$StorytellerPermissionsDtoCopyWithImpl(this._self, this._then);

  final StorytellerPermissionsDto _self;
  final $Res Function(StorytellerPermissionsDto) _then;

/// Create a copy of StorytellerPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userList = freezed,Object? settingsUpdate = freezed,Object? bookDownload = freezed,Object? bookUpdate = freezed,Object? bookDelete = freezed,Object? bookCreate = freezed,Object? bookProcess = freezed,}) {
  return _then(StorytellerPermissionsDto(
userList: freezed == userList ? _self.userList : userList // ignore: cast_nullable_to_non_nullable
as bool?,settingsUpdate: freezed == settingsUpdate ? _self.settingsUpdate : settingsUpdate // ignore: cast_nullable_to_non_nullable
as bool?,bookDownload: freezed == bookDownload ? _self.bookDownload : bookDownload // ignore: cast_nullable_to_non_nullable
as bool?,bookUpdate: freezed == bookUpdate ? _self.bookUpdate : bookUpdate // ignore: cast_nullable_to_non_nullable
as bool?,bookDelete: freezed == bookDelete ? _self.bookDelete : bookDelete // ignore: cast_nullable_to_non_nullable
as bool?,bookCreate: freezed == bookCreate ? _self.bookCreate : bookCreate // ignore: cast_nullable_to_non_nullable
as bool?,bookProcess: freezed == bookProcess ? _self.bookProcess : bookProcess // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerPermissionsDto].
extension StorytellerPermissionsDtoPatterns on StorytellerPermissionsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerPermissionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerPermissionsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerPermissionsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerPermissionsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerPermissionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerPermissionsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? userList, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? settingsUpdate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookDownload, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookUpdate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookDelete, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookCreate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookProcess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerPermissionsDto() when $default != null:
return $default(_that.userList,_that.settingsUpdate,_that.bookDownload,_that.bookUpdate,_that.bookDelete,_that.bookCreate,_that.bookProcess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? userList, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? settingsUpdate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookDownload, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookUpdate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookDelete, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookCreate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookProcess)  $default,) {final _that = this;
switch (_that) {
case _StorytellerPermissionsDto():
return $default(_that.userList,_that.settingsUpdate,_that.bookDownload,_that.bookUpdate,_that.bookDelete,_that.bookCreate,_that.bookProcess);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? userList, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? settingsUpdate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookDownload, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookUpdate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookDelete, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookCreate, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? bookProcess)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerPermissionsDto() when $default != null:
return $default(_that.userList,_that.settingsUpdate,_that.bookDownload,_that.bookUpdate,_that.bookDelete,_that.bookCreate,_that.bookProcess);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerPermissionsDto implements StorytellerPermissionsDto {
  const _StorytellerPermissionsDto({@JsonKey(fromJson: jsonBoolFromDynamic) this.userList, @JsonKey(fromJson: jsonBoolFromDynamic) this.settingsUpdate, @JsonKey(fromJson: jsonBoolFromDynamic) this.bookDownload, @JsonKey(fromJson: jsonBoolFromDynamic) this.bookUpdate, @JsonKey(fromJson: jsonBoolFromDynamic) this.bookDelete, @JsonKey(fromJson: jsonBoolFromDynamic) this.bookCreate, @JsonKey(fromJson: jsonBoolFromDynamic) this.bookProcess});
  factory _StorytellerPermissionsDto.fromJson(Map<String, dynamic> json) => _$StorytellerPermissionsDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? userList;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? settingsUpdate;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? bookDownload;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? bookUpdate;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? bookDelete;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? bookCreate;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? bookProcess;

/// Create a copy of StorytellerPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerPermissionsDtoCopyWith<_StorytellerPermissionsDto> get copyWith => __$StorytellerPermissionsDtoCopyWithImpl<_StorytellerPermissionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerPermissionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerPermissionsDto&&(identical(other.userList, userList) || other.userList == userList)&&(identical(other.settingsUpdate, settingsUpdate) || other.settingsUpdate == settingsUpdate)&&(identical(other.bookDownload, bookDownload) || other.bookDownload == bookDownload)&&(identical(other.bookUpdate, bookUpdate) || other.bookUpdate == bookUpdate)&&(identical(other.bookDelete, bookDelete) || other.bookDelete == bookDelete)&&(identical(other.bookCreate, bookCreate) || other.bookCreate == bookCreate)&&(identical(other.bookProcess, bookProcess) || other.bookProcess == bookProcess));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userList,settingsUpdate,bookDownload,bookUpdate,bookDelete,bookCreate,bookProcess);
}

@override
String toString() {
    return 'StorytellerPermissionsDto(userList: $userList, settingsUpdate: $settingsUpdate, bookDownload: $bookDownload, bookUpdate: $bookUpdate, bookDelete: $bookDelete, bookCreate: $bookCreate, bookProcess: $bookProcess)';
}


}

/// @nodoc
abstract mixin class _$StorytellerPermissionsDtoCopyWith<$Res> implements $StorytellerPermissionsDtoCopyWith<$Res> {
  factory _$StorytellerPermissionsDtoCopyWith(_StorytellerPermissionsDto value, $Res Function(_StorytellerPermissionsDto) _then) = __$StorytellerPermissionsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? userList,@JsonKey(fromJson: jsonBoolFromDynamic) bool? settingsUpdate,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookDownload,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookUpdate,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookDelete,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookCreate,@JsonKey(fromJson: jsonBoolFromDynamic) bool? bookProcess
});




}
/// @nodoc
class __$StorytellerPermissionsDtoCopyWithImpl<$Res>
    implements _$StorytellerPermissionsDtoCopyWith<$Res> {
  __$StorytellerPermissionsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerPermissionsDto _self;
  final $Res Function(_StorytellerPermissionsDto) _then;

/// Create a copy of StorytellerPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userList = freezed,Object? settingsUpdate = freezed,Object? bookDownload = freezed,Object? bookUpdate = freezed,Object? bookDelete = freezed,Object? bookCreate = freezed,Object? bookProcess = freezed,}) {
  return _then(_StorytellerPermissionsDto(
userList: freezed == userList ? _self.userList : userList // ignore: cast_nullable_to_non_nullable
as bool?,settingsUpdate: freezed == settingsUpdate ? _self.settingsUpdate : settingsUpdate // ignore: cast_nullable_to_non_nullable
as bool?,bookDownload: freezed == bookDownload ? _self.bookDownload : bookDownload // ignore: cast_nullable_to_non_nullable
as bool?,bookUpdate: freezed == bookUpdate ? _self.bookUpdate : bookUpdate // ignore: cast_nullable_to_non_nullable
as bool?,bookDelete: freezed == bookDelete ? _self.bookDelete : bookDelete // ignore: cast_nullable_to_non_nullable
as bool?,bookCreate: freezed == bookCreate ? _self.bookCreate : bookCreate // ignore: cast_nullable_to_non_nullable
as bool?,bookProcess: freezed == bookProcess ? _self.bookProcess : bookProcess // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$StorytellerProfileDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get username;@JsonKey(fromJson: jsonNonEmptyString) String? get email; StorytellerPermissionsDto? get permissions;
/// Create a copy of StorytellerProfileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerProfileDtoCopyWith<StorytellerProfileDto> get copyWith => _$StorytellerProfileDtoCopyWithImpl<StorytellerProfileDto>(this as StorytellerProfileDto, _$identity);

  /// Serializes this StorytellerProfileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerProfileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerProfileDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.permissions, _this.permissions) || other.permissions == _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerProfileDto;
  return Object.hash(runtimeType,_this.id,_this.username,_this.email,_this.permissions);
}

@override
String toString() {
  final _this = this as StorytellerProfileDto;
  return 'StorytellerProfileDto(id: ${_this.id}, username: ${_this.username}, email: ${_this.email}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $StorytellerProfileDtoCopyWith<$Res>  {
  factory $StorytellerProfileDtoCopyWith(StorytellerProfileDto value, $Res Function(StorytellerProfileDto) _then) = _$StorytellerProfileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(fromJson: jsonNonEmptyString) String? email, StorytellerPermissionsDto? permissions
});


$StorytellerPermissionsDtoCopyWith<$Res>? get permissions;

}
/// @nodoc
class _$StorytellerProfileDtoCopyWithImpl<$Res>
    implements $StorytellerProfileDtoCopyWith<$Res> {
  _$StorytellerProfileDtoCopyWithImpl(this._self, this._then);

  final StorytellerProfileDto _self;
  final $Res Function(StorytellerProfileDto) _then;

/// Create a copy of StorytellerProfileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? username = freezed,Object? email = freezed,Object? permissions = freezed,}) {
  return _then(StorytellerProfileDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as StorytellerPermissionsDto?,
  ));
}
/// Create a copy of StorytellerProfileDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerPermissionsDtoCopyWith<$Res>? get permissions {
    if (_self.permissions == null) {
    return null;
  }

  return $StorytellerPermissionsDtoCopyWith<$Res>(_self.permissions!, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerProfileDto].
extension StorytellerProfileDtoPatterns on StorytellerProfileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerProfileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerProfileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerProfileDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerProfileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerProfileDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerProfileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? email,  StorytellerPermissionsDto? permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerProfileDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? email,  StorytellerPermissionsDto? permissions)  $default,) {final _that = this;
switch (_that) {
case _StorytellerProfileDto():
return $default(_that.id,_that.username,_that.email,_that.permissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? email,  StorytellerPermissionsDto? permissions)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerProfileDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerProfileDto implements StorytellerProfileDto {
  const _StorytellerProfileDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.username, @JsonKey(fromJson: jsonNonEmptyString) this.email, this.permissions});
  factory _StorytellerProfileDto.fromJson(Map<String, dynamic> json) => _$StorytellerProfileDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? username;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? email;
@override final  StorytellerPermissionsDto? permissions;

/// Create a copy of StorytellerProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerProfileDtoCopyWith<_StorytellerProfileDto> get copyWith => __$StorytellerProfileDtoCopyWithImpl<_StorytellerProfileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerProfileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerProfileDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username,email,permissions);
}

@override
String toString() {
    return 'StorytellerProfileDto(id: $id, username: $username, email: $email, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$StorytellerProfileDtoCopyWith<$Res> implements $StorytellerProfileDtoCopyWith<$Res> {
  factory _$StorytellerProfileDtoCopyWith(_StorytellerProfileDto value, $Res Function(_StorytellerProfileDto) _then) = __$StorytellerProfileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(fromJson: jsonNonEmptyString) String? email, StorytellerPermissionsDto? permissions
});


@override $StorytellerPermissionsDtoCopyWith<$Res>? get permissions;

}
/// @nodoc
class __$StorytellerProfileDtoCopyWithImpl<$Res>
    implements _$StorytellerProfileDtoCopyWith<$Res> {
  __$StorytellerProfileDtoCopyWithImpl(this._self, this._then);

  final _StorytellerProfileDto _self;
  final $Res Function(_StorytellerProfileDto) _then;

/// Create a copy of StorytellerProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? username = freezed,Object? email = freezed,Object? permissions = freezed,}) {
  return _then(_StorytellerProfileDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as StorytellerPermissionsDto?,
  ));
}

/// Create a copy of StorytellerProfileDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerPermissionsDtoCopyWith<$Res>? get permissions {
    if (_self.permissions == null) {
    return null;
  }

  return $StorytellerPermissionsDtoCopyWith<$Res>(_self.permissions!, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// @nodoc
mixin _$StorytellerApiTokenDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get token;
/// Create a copy of StorytellerApiTokenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerApiTokenDtoCopyWith<StorytellerApiTokenDto> get copyWith => _$StorytellerApiTokenDtoCopyWithImpl<StorytellerApiTokenDto>(this as StorytellerApiTokenDto, _$identity);

  /// Serializes this StorytellerApiTokenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerApiTokenDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerApiTokenDto&&(identical(other.token, _this.token) || other.token == _this.token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerApiTokenDto;
  return Object.hash(runtimeType,_this.token);
}

@override
String toString() {
  final _this = this as StorytellerApiTokenDto;
  return 'StorytellerApiTokenDto(token: ${_this.token})';
}


}

/// @nodoc
abstract mixin class $StorytellerApiTokenDtoCopyWith<$Res>  {
  factory $StorytellerApiTokenDtoCopyWith(StorytellerApiTokenDto value, $Res Function(StorytellerApiTokenDto) _then) = _$StorytellerApiTokenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? token
});




}
/// @nodoc
class _$StorytellerApiTokenDtoCopyWithImpl<$Res>
    implements $StorytellerApiTokenDtoCopyWith<$Res> {
  _$StorytellerApiTokenDtoCopyWithImpl(this._self, this._then);

  final StorytellerApiTokenDto _self;
  final $Res Function(StorytellerApiTokenDto) _then;

/// Create a copy of StorytellerApiTokenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,}) {
  return _then(StorytellerApiTokenDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerApiTokenDto].
extension StorytellerApiTokenDtoPatterns on StorytellerApiTokenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerApiTokenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerApiTokenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerApiTokenDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerApiTokenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerApiTokenDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerApiTokenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerApiTokenDto() when $default != null:
return $default(_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token)  $default,) {final _that = this;
switch (_that) {
case _StorytellerApiTokenDto():
return $default(_that.token);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? token)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerApiTokenDto() when $default != null:
return $default(_that.token);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerApiTokenDto implements StorytellerApiTokenDto {
  const _StorytellerApiTokenDto({@JsonKey(fromJson: jsonNonEmptyString) this.token});
  factory _StorytellerApiTokenDto.fromJson(Map<String, dynamic> json) => _$StorytellerApiTokenDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? token;

/// Create a copy of StorytellerApiTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerApiTokenDtoCopyWith<_StorytellerApiTokenDto> get copyWith => __$StorytellerApiTokenDtoCopyWithImpl<_StorytellerApiTokenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerApiTokenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerApiTokenDto&&(identical(other.token, token) || other.token == token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token);
}

@override
String toString() {
    return 'StorytellerApiTokenDto(token: $token)';
}


}

/// @nodoc
abstract mixin class _$StorytellerApiTokenDtoCopyWith<$Res> implements $StorytellerApiTokenDtoCopyWith<$Res> {
  factory _$StorytellerApiTokenDtoCopyWith(_StorytellerApiTokenDto value, $Res Function(_StorytellerApiTokenDto) _then) = __$StorytellerApiTokenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? token
});




}
/// @nodoc
class __$StorytellerApiTokenDtoCopyWithImpl<$Res>
    implements _$StorytellerApiTokenDtoCopyWith<$Res> {
  __$StorytellerApiTokenDtoCopyWithImpl(this._self, this._then);

  final _StorytellerApiTokenDto _self;
  final $Res Function(_StorytellerApiTokenDto) _then;

/// Create a copy of StorytellerApiTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,}) {
  return _then(_StorytellerApiTokenDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerInviteDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get key;@JsonKey(fromJson: jsonNonEmptyString) String? get email;
/// Create a copy of StorytellerInviteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerInviteDtoCopyWith<StorytellerInviteDto> get copyWith => _$StorytellerInviteDtoCopyWithImpl<StorytellerInviteDto>(this as StorytellerInviteDto, _$identity);

  /// Serializes this StorytellerInviteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerInviteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerInviteDto&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerInviteDto;
  return Object.hash(runtimeType,_this.key,_this.email);
}

@override
String toString() {
  final _this = this as StorytellerInviteDto;
  return 'StorytellerInviteDto(key: ${_this.key}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $StorytellerInviteDtoCopyWith<$Res>  {
  factory $StorytellerInviteDtoCopyWith(StorytellerInviteDto value, $Res Function(StorytellerInviteDto) _then) = _$StorytellerInviteDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? key,@JsonKey(fromJson: jsonNonEmptyString) String? email
});




}
/// @nodoc
class _$StorytellerInviteDtoCopyWithImpl<$Res>
    implements $StorytellerInviteDtoCopyWith<$Res> {
  _$StorytellerInviteDtoCopyWithImpl(this._self, this._then);

  final StorytellerInviteDto _self;
  final $Res Function(StorytellerInviteDto) _then;

/// Create a copy of StorytellerInviteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = freezed,Object? email = freezed,}) {
  return _then(StorytellerInviteDto(
key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerInviteDto].
extension StorytellerInviteDtoPatterns on StorytellerInviteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerInviteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerInviteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerInviteDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerInviteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerInviteDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerInviteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? key, @JsonKey(fromJson: jsonNonEmptyString)  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerInviteDto() when $default != null:
return $default(_that.key,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? key, @JsonKey(fromJson: jsonNonEmptyString)  String? email)  $default,) {final _that = this;
switch (_that) {
case _StorytellerInviteDto():
return $default(_that.key,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? key, @JsonKey(fromJson: jsonNonEmptyString)  String? email)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerInviteDto() when $default != null:
return $default(_that.key,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerInviteDto implements StorytellerInviteDto {
  const _StorytellerInviteDto({@JsonKey(fromJson: jsonNonEmptyString) this.key, @JsonKey(fromJson: jsonNonEmptyString) this.email});
  factory _StorytellerInviteDto.fromJson(Map<String, dynamic> json) => _$StorytellerInviteDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? key;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? email;

/// Create a copy of StorytellerInviteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerInviteDtoCopyWith<_StorytellerInviteDto> get copyWith => __$StorytellerInviteDtoCopyWithImpl<_StorytellerInviteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerInviteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerInviteDto&&(identical(other.key, key) || other.key == key)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,email);
}

@override
String toString() {
    return 'StorytellerInviteDto(key: $key, email: $email)';
}


}

/// @nodoc
abstract mixin class _$StorytellerInviteDtoCopyWith<$Res> implements $StorytellerInviteDtoCopyWith<$Res> {
  factory _$StorytellerInviteDtoCopyWith(_StorytellerInviteDto value, $Res Function(_StorytellerInviteDto) _then) = __$StorytellerInviteDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? key,@JsonKey(fromJson: jsonNonEmptyString) String? email
});




}
/// @nodoc
class __$StorytellerInviteDtoCopyWithImpl<$Res>
    implements _$StorytellerInviteDtoCopyWith<$Res> {
  __$StorytellerInviteDtoCopyWithImpl(this._self, this._then);

  final _StorytellerInviteDto _self;
  final $Res Function(_StorytellerInviteDto) _then;

/// Create a copy of StorytellerInviteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = freezed,Object? email = freezed,}) {
  return _then(_StorytellerInviteDto(
key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
