// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsPermissionsDto {

@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic) bool get download;@JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic) bool get update;@JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic) bool get delete;@JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic) bool get upload;@JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic) bool get createEreader;@JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic) bool get accessAllLibraries;@JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic) bool get accessExplicitContent;
/// Create a copy of AbsPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsPermissionsDtoCopyWith<AbsPermissionsDto> get copyWith => _$AbsPermissionsDtoCopyWithImpl<AbsPermissionsDto>(this as AbsPermissionsDto, _$identity);

  /// Serializes this AbsPermissionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsPermissionsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsPermissionsDto&&(identical(other.download, _this.download) || other.download == _this.download)&&(identical(other.update, _this.update) || other.update == _this.update)&&(identical(other.delete, _this.delete) || other.delete == _this.delete)&&(identical(other.upload, _this.upload) || other.upload == _this.upload)&&(identical(other.createEreader, _this.createEreader) || other.createEreader == _this.createEreader)&&(identical(other.accessAllLibraries, _this.accessAllLibraries) || other.accessAllLibraries == _this.accessAllLibraries)&&(identical(other.accessExplicitContent, _this.accessExplicitContent) || other.accessExplicitContent == _this.accessExplicitContent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsPermissionsDto;
  return Object.hash(runtimeType,_this.download,_this.update,_this.delete,_this.upload,_this.createEreader,_this.accessAllLibraries,_this.accessExplicitContent);
}

@override
String toString() {
  final _this = this as AbsPermissionsDto;
  return 'AbsPermissionsDto(download: ${_this.download}, update: ${_this.update}, delete: ${_this.delete}, upload: ${_this.upload}, createEreader: ${_this.createEreader}, accessAllLibraries: ${_this.accessAllLibraries}, accessExplicitContent: ${_this.accessExplicitContent})';
}


}

/// @nodoc
abstract mixin class $AbsPermissionsDtoCopyWith<$Res>  {
  factory $AbsPermissionsDtoCopyWith(AbsPermissionsDto value, $Res Function(AbsPermissionsDto) _then) = _$AbsPermissionsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic) bool download,@JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic) bool update,@JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic) bool delete,@JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic) bool upload,@JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic) bool createEreader,@JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic) bool accessAllLibraries,@JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic) bool accessExplicitContent
});




}
/// @nodoc
class _$AbsPermissionsDtoCopyWithImpl<$Res>
    implements $AbsPermissionsDtoCopyWith<$Res> {
  _$AbsPermissionsDtoCopyWithImpl(this._self, this._then);

  final AbsPermissionsDto _self;
  final $Res Function(AbsPermissionsDto) _then;

/// Create a copy of AbsPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? download = null,Object? update = null,Object? delete = null,Object? upload = null,Object? createEreader = null,Object? accessAllLibraries = null,Object? accessExplicitContent = null,}) {
  return _then(AbsPermissionsDto(
download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as bool,update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as bool,delete: null == delete ? _self.delete : delete // ignore: cast_nullable_to_non_nullable
as bool,upload: null == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as bool,createEreader: null == createEreader ? _self.createEreader : createEreader // ignore: cast_nullable_to_non_nullable
as bool,accessAllLibraries: null == accessAllLibraries ? _self.accessAllLibraries : accessAllLibraries // ignore: cast_nullable_to_non_nullable
as bool,accessExplicitContent: null == accessExplicitContent ? _self.accessExplicitContent : accessExplicitContent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsPermissionsDto].
extension AbsPermissionsDtoPatterns on AbsPermissionsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsPermissionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsPermissionsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsPermissionsDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsPermissionsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsPermissionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsPermissionsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic)  bool download, @JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic)  bool update, @JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic)  bool delete, @JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic)  bool upload, @JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic)  bool createEreader, @JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic)  bool accessAllLibraries, @JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic)  bool accessExplicitContent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsPermissionsDto() when $default != null:
return $default(_that.download,_that.update,_that.delete,_that.upload,_that.createEreader,_that.accessAllLibraries,_that.accessExplicitContent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic)  bool download, @JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic)  bool update, @JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic)  bool delete, @JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic)  bool upload, @JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic)  bool createEreader, @JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic)  bool accessAllLibraries, @JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic)  bool accessExplicitContent)  $default,) {final _that = this;
switch (_that) {
case _AbsPermissionsDto():
return $default(_that.download,_that.update,_that.delete,_that.upload,_that.createEreader,_that.accessAllLibraries,_that.accessExplicitContent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic)  bool download, @JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic)  bool update, @JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic)  bool delete, @JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic)  bool upload, @JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic)  bool createEreader, @JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic)  bool accessAllLibraries, @JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic)  bool accessExplicitContent)?  $default,) {final _that = this;
switch (_that) {
case _AbsPermissionsDto() when $default != null:
return $default(_that.download,_that.update,_that.delete,_that.upload,_that.createEreader,_that.accessAllLibraries,_that.accessExplicitContent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsPermissionsDto implements AbsPermissionsDto {
  const _AbsPermissionsDto({@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic) this.download = false, @JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic) this.update = false, @JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic) this.delete = false, @JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic) this.upload = false, @JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic) this.createEreader = false, @JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic) this.accessAllLibraries = true, @JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic) this.accessExplicitContent = false});
  factory _AbsPermissionsDto.fromJson(Map<String, dynamic> json) => _$AbsPermissionsDtoFromJson(json);

@override@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic) final  bool download;
@override@JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic) final  bool update;
@override@JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic) final  bool delete;
@override@JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic) final  bool upload;
@override@JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic) final  bool createEreader;
@override@JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic) final  bool accessAllLibraries;
@override@JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic) final  bool accessExplicitContent;

/// Create a copy of AbsPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsPermissionsDtoCopyWith<_AbsPermissionsDto> get copyWith => __$AbsPermissionsDtoCopyWithImpl<_AbsPermissionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsPermissionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsPermissionsDto&&(identical(other.download, download) || other.download == download)&&(identical(other.update, update) || other.update == update)&&(identical(other.delete, delete) || other.delete == delete)&&(identical(other.upload, upload) || other.upload == upload)&&(identical(other.createEreader, createEreader) || other.createEreader == createEreader)&&(identical(other.accessAllLibraries, accessAllLibraries) || other.accessAllLibraries == accessAllLibraries)&&(identical(other.accessExplicitContent, accessExplicitContent) || other.accessExplicitContent == accessExplicitContent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,download,update,delete,upload,createEreader,accessAllLibraries,accessExplicitContent);
}

@override
String toString() {
    return 'AbsPermissionsDto(download: $download, update: $update, delete: $delete, upload: $upload, createEreader: $createEreader, accessAllLibraries: $accessAllLibraries, accessExplicitContent: $accessExplicitContent)';
}


}

/// @nodoc
abstract mixin class _$AbsPermissionsDtoCopyWith<$Res> implements $AbsPermissionsDtoCopyWith<$Res> {
  factory _$AbsPermissionsDtoCopyWith(_AbsPermissionsDto value, $Res Function(_AbsPermissionsDto) _then) = __$AbsPermissionsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'download', fromJson: jsonBoolRequiredFromDynamic) bool download,@JsonKey(name: 'update', fromJson: jsonBoolRequiredFromDynamic) bool update,@JsonKey(name: 'delete', fromJson: jsonBoolRequiredFromDynamic) bool delete,@JsonKey(name: 'upload', fromJson: jsonBoolRequiredFromDynamic) bool upload,@JsonKey(name: 'createEreader', fromJson: jsonBoolRequiredFromDynamic) bool createEreader,@JsonKey(name: 'accessAllLibraries', fromJson: jsonBoolRequiredFromDynamic) bool accessAllLibraries,@JsonKey(name: 'accessExplicitContent', fromJson: jsonBoolRequiredFromDynamic) bool accessExplicitContent
});




}
/// @nodoc
class __$AbsPermissionsDtoCopyWithImpl<$Res>
    implements _$AbsPermissionsDtoCopyWith<$Res> {
  __$AbsPermissionsDtoCopyWithImpl(this._self, this._then);

  final _AbsPermissionsDto _self;
  final $Res Function(_AbsPermissionsDto) _then;

/// Create a copy of AbsPermissionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? download = null,Object? update = null,Object? delete = null,Object? upload = null,Object? createEreader = null,Object? accessAllLibraries = null,Object? accessExplicitContent = null,}) {
  return _then(_AbsPermissionsDto(
download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as bool,update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as bool,delete: null == delete ? _self.delete : delete // ignore: cast_nullable_to_non_nullable
as bool,upload: null == upload ? _self.upload : upload // ignore: cast_nullable_to_non_nullable
as bool,createEreader: null == createEreader ? _self.createEreader : createEreader // ignore: cast_nullable_to_non_nullable
as bool,accessAllLibraries: null == accessAllLibraries ? _self.accessAllLibraries : accessAllLibraries // ignore: cast_nullable_to_non_nullable
as bool,accessExplicitContent: null == accessExplicitContent ? _self.accessExplicitContent : accessExplicitContent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AbsServerSettingsDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? get version;@JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic) int? get buildNumber;
/// Create a copy of AbsServerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsServerSettingsDtoCopyWith<AbsServerSettingsDto> get copyWith => _$AbsServerSettingsDtoCopyWithImpl<AbsServerSettingsDto>(this as AbsServerSettingsDto, _$identity);

  /// Serializes this AbsServerSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsServerSettingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsServerSettingsDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.buildNumber, _this.buildNumber) || other.buildNumber == _this.buildNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsServerSettingsDto;
  return Object.hash(runtimeType,_this.id,_this.version,_this.buildNumber);
}

@override
String toString() {
  final _this = this as AbsServerSettingsDto;
  return 'AbsServerSettingsDto(id: ${_this.id}, version: ${_this.version}, buildNumber: ${_this.buildNumber})';
}


}

/// @nodoc
abstract mixin class $AbsServerSettingsDtoCopyWith<$Res>  {
  factory $AbsServerSettingsDtoCopyWith(AbsServerSettingsDto value, $Res Function(AbsServerSettingsDto) _then) = _$AbsServerSettingsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? version,@JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic) int? buildNumber
});




}
/// @nodoc
class _$AbsServerSettingsDtoCopyWithImpl<$Res>
    implements $AbsServerSettingsDtoCopyWith<$Res> {
  _$AbsServerSettingsDtoCopyWithImpl(this._self, this._then);

  final AbsServerSettingsDto _self;
  final $Res Function(AbsServerSettingsDto) _then;

/// Create a copy of AbsServerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? version = freezed,Object? buildNumber = freezed,}) {
  return _then(AbsServerSettingsDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,buildNumber: freezed == buildNumber ? _self.buildNumber : buildNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsServerSettingsDto].
extension AbsServerSettingsDtoPatterns on AbsServerSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsServerSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsServerSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsServerSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsServerSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsServerSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsServerSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic)  String? version, @JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic)  int? buildNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsServerSettingsDto() when $default != null:
return $default(_that.id,_that.version,_that.buildNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic)  String? version, @JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic)  int? buildNumber)  $default,) {final _that = this;
switch (_that) {
case _AbsServerSettingsDto():
return $default(_that.id,_that.version,_that.buildNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic)  String? version, @JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic)  int? buildNumber)?  $default,) {final _that = this;
switch (_that) {
case _AbsServerSettingsDto() when $default != null:
return $default(_that.id,_that.version,_that.buildNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsServerSettingsDto implements AbsServerSettingsDto {
  const _AbsServerSettingsDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'version', fromJson: jsonStringFromDynamic) this.version, @JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic) this.buildNumber});
  factory _AbsServerSettingsDto.fromJson(Map<String, dynamic> json) => _$AbsServerSettingsDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) final  String? version;
@override@JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic) final  int? buildNumber;

/// Create a copy of AbsServerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsServerSettingsDtoCopyWith<_AbsServerSettingsDto> get copyWith => __$AbsServerSettingsDtoCopyWithImpl<_AbsServerSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsServerSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsServerSettingsDto&&(identical(other.id, id) || other.id == id)&&(identical(other.version, version) || other.version == version)&&(identical(other.buildNumber, buildNumber) || other.buildNumber == buildNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,version,buildNumber);
}

@override
String toString() {
    return 'AbsServerSettingsDto(id: $id, version: $version, buildNumber: $buildNumber)';
}


}

/// @nodoc
abstract mixin class _$AbsServerSettingsDtoCopyWith<$Res> implements $AbsServerSettingsDtoCopyWith<$Res> {
  factory _$AbsServerSettingsDtoCopyWith(_AbsServerSettingsDto value, $Res Function(_AbsServerSettingsDto) _then) = __$AbsServerSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'version', fromJson: jsonStringFromDynamic) String? version,@JsonKey(name: 'buildNumber', fromJson: jsonIntFromDynamic) int? buildNumber
});




}
/// @nodoc
class __$AbsServerSettingsDtoCopyWithImpl<$Res>
    implements _$AbsServerSettingsDtoCopyWith<$Res> {
  __$AbsServerSettingsDtoCopyWithImpl(this._self, this._then);

  final _AbsServerSettingsDto _self;
  final $Res Function(_AbsServerSettingsDto) _then;

/// Create a copy of AbsServerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? version = freezed,Object? buildNumber = freezed,}) {
  return _then(_AbsServerSettingsDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,buildNumber: freezed == buildNumber ? _self.buildNumber : buildNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsUserDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? get username;@JsonKey(name: 'email', fromJson: jsonStringFromDynamic) String? get email;@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? get type;@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? get token;@JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic) String? get accessToken;@JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic) String? get refreshToken;@JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic) String? get apiKey;@JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic) bool get isActive;@JsonKey(name: 'permissions') AbsPermissionsDto get permissions;@JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic) List<String> get librariesAccessible;
/// Create a copy of AbsUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsUserDtoCopyWith<AbsUserDto> get copyWith => _$AbsUserDtoCopyWithImpl<AbsUserDto>(this as AbsUserDto, _$identity);

  /// Serializes this AbsUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.refreshToken, _this.refreshToken) || other.refreshToken == _this.refreshToken)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.permissions, _this.permissions) || other.permissions == _this.permissions)&&const DeepCollectionEquality().equals(other.librariesAccessible, _this.librariesAccessible));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsUserDto;
  return Object.hash(runtimeType,_this.id,_this.username,_this.email,_this.type,_this.token,_this.accessToken,_this.refreshToken,_this.apiKey,_this.isActive,_this.permissions,const DeepCollectionEquality().hash(_this.librariesAccessible));
}

@override
String toString() {
  final _this = this as AbsUserDto;
  return 'AbsUserDto(id: ${_this.id}, username: ${_this.username}, email: ${_this.email}, type: ${_this.type}, token: ${_this.token}, accessToken: ${_this.accessToken}, refreshToken: ${_this.refreshToken}, apiKey: ${_this.apiKey}, isActive: ${_this.isActive}, permissions: ${_this.permissions}, librariesAccessible: ${_this.librariesAccessible})';
}


}

/// @nodoc
abstract mixin class $AbsUserDtoCopyWith<$Res>  {
  factory $AbsUserDtoCopyWith(AbsUserDto value, $Res Function(AbsUserDto) _then) = _$AbsUserDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,@JsonKey(name: 'email', fromJson: jsonStringFromDynamic) String? email,@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? type,@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,@JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic) String? accessToken,@JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic) String? refreshToken,@JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic) String? apiKey,@JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic) bool isActive,@JsonKey(name: 'permissions') AbsPermissionsDto permissions,@JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic) List<String> librariesAccessible
});


$AbsPermissionsDtoCopyWith<$Res> get permissions;

}
/// @nodoc
class _$AbsUserDtoCopyWithImpl<$Res>
    implements $AbsUserDtoCopyWith<$Res> {
  _$AbsUserDtoCopyWithImpl(this._self, this._then);

  final AbsUserDto _self;
  final $Res Function(AbsUserDto) _then;

/// Create a copy of AbsUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? username = freezed,Object? email = freezed,Object? type = freezed,Object? token = freezed,Object? accessToken = freezed,Object? refreshToken = freezed,Object? apiKey = freezed,Object? isActive = null,Object? permissions = null,Object? librariesAccessible = null,}) {
  return _then(AbsUserDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as AbsPermissionsDto,librariesAccessible: null == librariesAccessible ? _self.librariesAccessible : librariesAccessible // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of AbsUserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsPermissionsDtoCopyWith<$Res> get permissions {
  
  return $AbsPermissionsDtoCopyWith<$Res>(_self.permissions, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsUserDto].
extension AbsUserDtoPatterns on AbsUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsUserDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username, @JsonKey(name: 'email', fromJson: jsonStringFromDynamic)  String? email, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic)  String? type, @JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic)  String? accessToken, @JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic)  String? refreshToken, @JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic)  String? apiKey, @JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic)  bool isActive, @JsonKey(name: 'permissions')  AbsPermissionsDto permissions, @JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic)  List<String> librariesAccessible)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsUserDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.type,_that.token,_that.accessToken,_that.refreshToken,_that.apiKey,_that.isActive,_that.permissions,_that.librariesAccessible);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username, @JsonKey(name: 'email', fromJson: jsonStringFromDynamic)  String? email, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic)  String? type, @JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic)  String? accessToken, @JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic)  String? refreshToken, @JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic)  String? apiKey, @JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic)  bool isActive, @JsonKey(name: 'permissions')  AbsPermissionsDto permissions, @JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic)  List<String> librariesAccessible)  $default,) {final _that = this;
switch (_that) {
case _AbsUserDto():
return $default(_that.id,_that.username,_that.email,_that.type,_that.token,_that.accessToken,_that.refreshToken,_that.apiKey,_that.isActive,_that.permissions,_that.librariesAccessible);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic)  String? username, @JsonKey(name: 'email', fromJson: jsonStringFromDynamic)  String? email, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic)  String? type, @JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic)  String? accessToken, @JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic)  String? refreshToken, @JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic)  String? apiKey, @JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic)  bool isActive, @JsonKey(name: 'permissions')  AbsPermissionsDto permissions, @JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic)  List<String> librariesAccessible)?  $default,) {final _that = this;
switch (_that) {
case _AbsUserDto() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.type,_that.token,_that.accessToken,_that.refreshToken,_that.apiKey,_that.isActive,_that.permissions,_that.librariesAccessible);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsUserDto implements AbsUserDto {
  const _AbsUserDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'username', fromJson: jsonStringFromDynamic) this.username, @JsonKey(name: 'email', fromJson: jsonStringFromDynamic) this.email, @JsonKey(name: 'type', fromJson: jsonStringFromDynamic) this.type, @JsonKey(name: 'token', fromJson: jsonStringFromDynamic) this.token, @JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic) this.accessToken, @JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic) this.refreshToken, @JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic) this.apiKey, @JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic) this.isActive = true, @JsonKey(name: 'permissions') this.permissions = const AbsPermissionsDto(), @JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic)  List<String> librariesAccessible = const <String>[]}): _librariesAccessible = librariesAccessible;
  factory _AbsUserDto.fromJson(Map<String, dynamic> json) => _$AbsUserDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) final  String? username;
@override@JsonKey(name: 'email', fromJson: jsonStringFromDynamic) final  String? email;
@override@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) final  String? type;
@override@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) final  String? token;
@override@JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic) final  String? accessToken;
@override@JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic) final  String? refreshToken;
@override@JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic) final  String? apiKey;
@override@JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic) final  bool isActive;
@override@JsonKey(name: 'permissions') final  AbsPermissionsDto permissions;
 final  List<String> _librariesAccessible;
@override@JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic) List<String> get librariesAccessible {
  if (_librariesAccessible is EqualUnmodifiableListView) return _librariesAccessible;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_librariesAccessible);
}


/// Create a copy of AbsUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsUserDtoCopyWith<_AbsUserDto> get copyWith => __$AbsUserDtoCopyWithImpl<_AbsUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.type, type) || other.type == type)&&(identical(other.token, token) || other.token == token)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.permissions, permissions) || other.permissions == permissions)&&const DeepCollectionEquality().equals(other.librariesAccessible, _librariesAccessible));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username,email,type,token,accessToken,refreshToken,apiKey,isActive,permissions,const DeepCollectionEquality().hash(_librariesAccessible));
}

@override
String toString() {
    return 'AbsUserDto(id: $id, username: $username, email: $email, type: $type, token: $token, accessToken: $accessToken, refreshToken: $refreshToken, apiKey: $apiKey, isActive: $isActive, permissions: $permissions, librariesAccessible: $librariesAccessible)';
}


}

/// @nodoc
abstract mixin class _$AbsUserDtoCopyWith<$Res> implements $AbsUserDtoCopyWith<$Res> {
  factory _$AbsUserDtoCopyWith(_AbsUserDto value, $Res Function(_AbsUserDto) _then) = __$AbsUserDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,@JsonKey(name: 'email', fromJson: jsonStringFromDynamic) String? email,@JsonKey(name: 'type', fromJson: jsonStringFromDynamic) String? type,@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,@JsonKey(name: 'accessToken', fromJson: jsonStringFromDynamic) String? accessToken,@JsonKey(name: 'refreshToken', fromJson: jsonStringFromDynamic) String? refreshToken,@JsonKey(name: 'apiKey', fromJson: jsonStringFromDynamic) String? apiKey,@JsonKey(name: 'isActive', fromJson: jsonBoolRequiredFromDynamic) bool isActive,@JsonKey(name: 'permissions') AbsPermissionsDto permissions,@JsonKey(name: 'librariesAccessible', fromJson: jsonStringListFromDynamic) List<String> librariesAccessible
});


@override $AbsPermissionsDtoCopyWith<$Res> get permissions;

}
/// @nodoc
class __$AbsUserDtoCopyWithImpl<$Res>
    implements _$AbsUserDtoCopyWith<$Res> {
  __$AbsUserDtoCopyWithImpl(this._self, this._then);

  final _AbsUserDto _self;
  final $Res Function(_AbsUserDto) _then;

/// Create a copy of AbsUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? username = freezed,Object? email = freezed,Object? type = freezed,Object? token = freezed,Object? accessToken = freezed,Object? refreshToken = freezed,Object? apiKey = freezed,Object? isActive = null,Object? permissions = null,Object? librariesAccessible = null,}) {
  return _then(_AbsUserDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as AbsPermissionsDto,librariesAccessible: null == librariesAccessible ? _self._librariesAccessible : librariesAccessible // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of AbsUserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsPermissionsDtoCopyWith<$Res> get permissions {
  
  return $AbsPermissionsDtoCopyWith<$Res>(_self.permissions, (value) {
    return _then(_self.copyWith(permissions: value));
  });
}
}


/// @nodoc
mixin _$AbsLoginResponseDto {

@JsonKey(name: 'user') AbsUserDto? get user;@JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic) String? get userDefaultLibraryId;@JsonKey(name: 'serverSettings') AbsServerSettingsDto? get serverSettings;
/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLoginResponseDtoCopyWith<AbsLoginResponseDto> get copyWith => _$AbsLoginResponseDtoCopyWithImpl<AbsLoginResponseDto>(this as AbsLoginResponseDto, _$identity);

  /// Serializes this AbsLoginResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLoginResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLoginResponseDto&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.userDefaultLibraryId, _this.userDefaultLibraryId) || other.userDefaultLibraryId == _this.userDefaultLibraryId)&&(identical(other.serverSettings, _this.serverSettings) || other.serverSettings == _this.serverSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLoginResponseDto;
  return Object.hash(runtimeType,_this.user,_this.userDefaultLibraryId,_this.serverSettings);
}

@override
String toString() {
  final _this = this as AbsLoginResponseDto;
  return 'AbsLoginResponseDto(user: ${_this.user}, userDefaultLibraryId: ${_this.userDefaultLibraryId}, serverSettings: ${_this.serverSettings})';
}


}

/// @nodoc
abstract mixin class $AbsLoginResponseDtoCopyWith<$Res>  {
  factory $AbsLoginResponseDtoCopyWith(AbsLoginResponseDto value, $Res Function(AbsLoginResponseDto) _then) = _$AbsLoginResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user') AbsUserDto? user,@JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic) String? userDefaultLibraryId,@JsonKey(name: 'serverSettings') AbsServerSettingsDto? serverSettings
});


$AbsUserDtoCopyWith<$Res>? get user;$AbsServerSettingsDtoCopyWith<$Res>? get serverSettings;

}
/// @nodoc
class _$AbsLoginResponseDtoCopyWithImpl<$Res>
    implements $AbsLoginResponseDtoCopyWith<$Res> {
  _$AbsLoginResponseDtoCopyWithImpl(this._self, this._then);

  final AbsLoginResponseDto _self;
  final $Res Function(AbsLoginResponseDto) _then;

/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? userDefaultLibraryId = freezed,Object? serverSettings = freezed,}) {
  return _then(AbsLoginResponseDto(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AbsUserDto?,userDefaultLibraryId: freezed == userDefaultLibraryId ? _self.userDefaultLibraryId : userDefaultLibraryId // ignore: cast_nullable_to_non_nullable
as String?,serverSettings: freezed == serverSettings ? _self.serverSettings : serverSettings // ignore: cast_nullable_to_non_nullable
as AbsServerSettingsDto?,
  ));
}
/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsUserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AbsUserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsServerSettingsDtoCopyWith<$Res>? get serverSettings {
    if (_self.serverSettings == null) {
    return null;
  }

  return $AbsServerSettingsDtoCopyWith<$Res>(_self.serverSettings!, (value) {
    return _then(_self.copyWith(serverSettings: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsLoginResponseDto].
extension AbsLoginResponseDtoPatterns on AbsLoginResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLoginResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLoginResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLoginResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLoginResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLoginResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLoginResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user')  AbsUserDto? user, @JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic)  String? userDefaultLibraryId, @JsonKey(name: 'serverSettings')  AbsServerSettingsDto? serverSettings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLoginResponseDto() when $default != null:
return $default(_that.user,_that.userDefaultLibraryId,_that.serverSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user')  AbsUserDto? user, @JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic)  String? userDefaultLibraryId, @JsonKey(name: 'serverSettings')  AbsServerSettingsDto? serverSettings)  $default,) {final _that = this;
switch (_that) {
case _AbsLoginResponseDto():
return $default(_that.user,_that.userDefaultLibraryId,_that.serverSettings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user')  AbsUserDto? user, @JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic)  String? userDefaultLibraryId, @JsonKey(name: 'serverSettings')  AbsServerSettingsDto? serverSettings)?  $default,) {final _that = this;
switch (_that) {
case _AbsLoginResponseDto() when $default != null:
return $default(_that.user,_that.userDefaultLibraryId,_that.serverSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLoginResponseDto implements AbsLoginResponseDto {
  const _AbsLoginResponseDto({@JsonKey(name: 'user') this.user, @JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic) this.userDefaultLibraryId, @JsonKey(name: 'serverSettings') this.serverSettings});
  factory _AbsLoginResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLoginResponseDtoFromJson(json);

@override@JsonKey(name: 'user') final  AbsUserDto? user;
@override@JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic) final  String? userDefaultLibraryId;
@override@JsonKey(name: 'serverSettings') final  AbsServerSettingsDto? serverSettings;

/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLoginResponseDtoCopyWith<_AbsLoginResponseDto> get copyWith => __$AbsLoginResponseDtoCopyWithImpl<_AbsLoginResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLoginResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLoginResponseDto&&(identical(other.user, user) || other.user == user)&&(identical(other.userDefaultLibraryId, userDefaultLibraryId) || other.userDefaultLibraryId == userDefaultLibraryId)&&(identical(other.serverSettings, serverSettings) || other.serverSettings == serverSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,user,userDefaultLibraryId,serverSettings);
}

@override
String toString() {
    return 'AbsLoginResponseDto(user: $user, userDefaultLibraryId: $userDefaultLibraryId, serverSettings: $serverSettings)';
}


}

/// @nodoc
abstract mixin class _$AbsLoginResponseDtoCopyWith<$Res> implements $AbsLoginResponseDtoCopyWith<$Res> {
  factory _$AbsLoginResponseDtoCopyWith(_AbsLoginResponseDto value, $Res Function(_AbsLoginResponseDto) _then) = __$AbsLoginResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user') AbsUserDto? user,@JsonKey(name: 'userDefaultLibraryId', fromJson: jsonStringFromDynamic) String? userDefaultLibraryId,@JsonKey(name: 'serverSettings') AbsServerSettingsDto? serverSettings
});


@override $AbsUserDtoCopyWith<$Res>? get user;@override $AbsServerSettingsDtoCopyWith<$Res>? get serverSettings;

}
/// @nodoc
class __$AbsLoginResponseDtoCopyWithImpl<$Res>
    implements _$AbsLoginResponseDtoCopyWith<$Res> {
  __$AbsLoginResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsLoginResponseDto _self;
  final $Res Function(_AbsLoginResponseDto) _then;

/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? userDefaultLibraryId = freezed,Object? serverSettings = freezed,}) {
  return _then(_AbsLoginResponseDto(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AbsUserDto?,userDefaultLibraryId: freezed == userDefaultLibraryId ? _self.userDefaultLibraryId : userDefaultLibraryId // ignore: cast_nullable_to_non_nullable
as String?,serverSettings: freezed == serverSettings ? _self.serverSettings : serverSettings // ignore: cast_nullable_to_non_nullable
as AbsServerSettingsDto?,
  ));
}

/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsUserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AbsUserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AbsLoginResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsServerSettingsDtoCopyWith<$Res>? get serverSettings {
    if (_self.serverSettings == null) {
    return null;
  }

  return $AbsServerSettingsDtoCopyWith<$Res>(_self.serverSettings!, (value) {
    return _then(_self.copyWith(serverSettings: value));
  });
}
}


/// @nodoc
mixin _$AbsServerStatusDto {

@JsonKey(name: 'app', fromJson: jsonStringFromDynamic) String? get app;@JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic) String? get serverVersion;@JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic) bool get isInit;@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? get language;@JsonKey(name: 'authFormData') AuthFormData? get authFormData;@JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic) List<String> get authMethods;@JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic) String? get configPath;@JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic) String? get metadataPath;
/// Create a copy of AbsServerStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsServerStatusDtoCopyWith<AbsServerStatusDto> get copyWith => _$AbsServerStatusDtoCopyWithImpl<AbsServerStatusDto>(this as AbsServerStatusDto, _$identity);

  /// Serializes this AbsServerStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsServerStatusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsServerStatusDto&&(identical(other.app, _this.app) || other.app == _this.app)&&(identical(other.serverVersion, _this.serverVersion) || other.serverVersion == _this.serverVersion)&&(identical(other.isInit, _this.isInit) || other.isInit == _this.isInit)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.authFormData, _this.authFormData) || other.authFormData == _this.authFormData)&&const DeepCollectionEquality().equals(other.authMethods, _this.authMethods)&&(identical(other.configPath, _this.configPath) || other.configPath == _this.configPath)&&(identical(other.metadataPath, _this.metadataPath) || other.metadataPath == _this.metadataPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsServerStatusDto;
  return Object.hash(runtimeType,_this.app,_this.serverVersion,_this.isInit,_this.language,_this.authFormData,const DeepCollectionEquality().hash(_this.authMethods),_this.configPath,_this.metadataPath);
}

@override
String toString() {
  final _this = this as AbsServerStatusDto;
  return 'AbsServerStatusDto(app: ${_this.app}, serverVersion: ${_this.serverVersion}, isInit: ${_this.isInit}, language: ${_this.language}, authFormData: ${_this.authFormData}, authMethods: ${_this.authMethods}, configPath: ${_this.configPath}, metadataPath: ${_this.metadataPath})';
}


}

/// @nodoc
abstract mixin class $AbsServerStatusDtoCopyWith<$Res>  {
  factory $AbsServerStatusDtoCopyWith(AbsServerStatusDto value, $Res Function(AbsServerStatusDto) _then) = _$AbsServerStatusDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'app', fromJson: jsonStringFromDynamic) String? app,@JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic) String? serverVersion,@JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic) bool isInit,@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,@JsonKey(name: 'authFormData') AuthFormData? authFormData,@JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic) List<String> authMethods,@JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic) String? configPath,@JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic) String? metadataPath
});


$AuthFormDataCopyWith<$Res>? get authFormData;

}
/// @nodoc
class _$AbsServerStatusDtoCopyWithImpl<$Res>
    implements $AbsServerStatusDtoCopyWith<$Res> {
  _$AbsServerStatusDtoCopyWithImpl(this._self, this._then);

  final AbsServerStatusDto _self;
  final $Res Function(AbsServerStatusDto) _then;

/// Create a copy of AbsServerStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? app = freezed,Object? serverVersion = freezed,Object? isInit = null,Object? language = freezed,Object? authFormData = freezed,Object? authMethods = null,Object? configPath = freezed,Object? metadataPath = freezed,}) {
  return _then(AbsServerStatusDto(
app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,isInit: null == isInit ? _self.isInit : isInit // ignore: cast_nullable_to_non_nullable
as bool,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,authFormData: freezed == authFormData ? _self.authFormData : authFormData // ignore: cast_nullable_to_non_nullable
as AuthFormData?,authMethods: null == authMethods ? _self.authMethods : authMethods // ignore: cast_nullable_to_non_nullable
as List<String>,configPath: freezed == configPath ? _self.configPath : configPath // ignore: cast_nullable_to_non_nullable
as String?,metadataPath: freezed == metadataPath ? _self.metadataPath : metadataPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AbsServerStatusDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFormDataCopyWith<$Res>? get authFormData {
    if (_self.authFormData == null) {
    return null;
  }

  return $AuthFormDataCopyWith<$Res>(_self.authFormData!, (value) {
    return _then(_self.copyWith(authFormData: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsServerStatusDto].
extension AbsServerStatusDtoPatterns on AbsServerStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsServerStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsServerStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsServerStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsServerStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsServerStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsServerStatusDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'app', fromJson: jsonStringFromDynamic)  String? app, @JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic)  String? serverVersion, @JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic)  bool isInit, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'authFormData')  AuthFormData? authFormData, @JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic)  List<String> authMethods, @JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic)  String? configPath, @JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic)  String? metadataPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsServerStatusDto() when $default != null:
return $default(_that.app,_that.serverVersion,_that.isInit,_that.language,_that.authFormData,_that.authMethods,_that.configPath,_that.metadataPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'app', fromJson: jsonStringFromDynamic)  String? app, @JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic)  String? serverVersion, @JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic)  bool isInit, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'authFormData')  AuthFormData? authFormData, @JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic)  List<String> authMethods, @JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic)  String? configPath, @JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic)  String? metadataPath)  $default,) {final _that = this;
switch (_that) {
case _AbsServerStatusDto():
return $default(_that.app,_that.serverVersion,_that.isInit,_that.language,_that.authFormData,_that.authMethods,_that.configPath,_that.metadataPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'app', fromJson: jsonStringFromDynamic)  String? app, @JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic)  String? serverVersion, @JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic)  bool isInit, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'authFormData')  AuthFormData? authFormData, @JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic)  List<String> authMethods, @JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic)  String? configPath, @JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic)  String? metadataPath)?  $default,) {final _that = this;
switch (_that) {
case _AbsServerStatusDto() when $default != null:
return $default(_that.app,_that.serverVersion,_that.isInit,_that.language,_that.authFormData,_that.authMethods,_that.configPath,_that.metadataPath);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _AbsServerStatusDto implements AbsServerStatusDto {
  const _AbsServerStatusDto({@JsonKey(name: 'app', fromJson: jsonStringFromDynamic) this.app, @JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic) this.serverVersion, @JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic) this.isInit = true, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic) this.language, @JsonKey(name: 'authFormData') this.authFormData, @JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic)  List<String> authMethods = const <String>[], @JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic) this.configPath, @JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic) this.metadataPath}): _authMethods = authMethods;
  factory _AbsServerStatusDto.fromJson(Map<String, dynamic> json) => _$AbsServerStatusDtoFromJson(json);

@override@JsonKey(name: 'app', fromJson: jsonStringFromDynamic) final  String? app;
@override@JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic) final  String? serverVersion;
@override@JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic) final  bool isInit;
@override@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) final  String? language;
@override@JsonKey(name: 'authFormData') final  AuthFormData? authFormData;
 final  List<String> _authMethods;
@override@JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic) List<String> get authMethods {
  if (_authMethods is EqualUnmodifiableListView) return _authMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authMethods);
}

@override@JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic) final  String? configPath;
@override@JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic) final  String? metadataPath;

/// Create a copy of AbsServerStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsServerStatusDtoCopyWith<_AbsServerStatusDto> get copyWith => __$AbsServerStatusDtoCopyWithImpl<_AbsServerStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsServerStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsServerStatusDto&&(identical(other.app, app) || other.app == app)&&(identical(other.serverVersion, serverVersion) || other.serverVersion == serverVersion)&&(identical(other.isInit, isInit) || other.isInit == isInit)&&(identical(other.language, language) || other.language == language)&&(identical(other.authFormData, authFormData) || other.authFormData == authFormData)&&const DeepCollectionEquality().equals(other.authMethods, _authMethods)&&(identical(other.configPath, configPath) || other.configPath == configPath)&&(identical(other.metadataPath, metadataPath) || other.metadataPath == metadataPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,app,serverVersion,isInit,language,authFormData,const DeepCollectionEquality().hash(_authMethods),configPath,metadataPath);
}

@override
String toString() {
    return 'AbsServerStatusDto(app: $app, serverVersion: $serverVersion, isInit: $isInit, language: $language, authFormData: $authFormData, authMethods: $authMethods, configPath: $configPath, metadataPath: $metadataPath)';
}


}

/// @nodoc
abstract mixin class _$AbsServerStatusDtoCopyWith<$Res> implements $AbsServerStatusDtoCopyWith<$Res> {
  factory _$AbsServerStatusDtoCopyWith(_AbsServerStatusDto value, $Res Function(_AbsServerStatusDto) _then) = __$AbsServerStatusDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'app', fromJson: jsonStringFromDynamic) String? app,@JsonKey(name: 'serverVersion', fromJson: jsonStringFromDynamic) String? serverVersion,@JsonKey(name: 'isInit', fromJson: jsonBoolRequiredFromDynamic) bool isInit,@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,@JsonKey(name: 'authFormData') AuthFormData? authFormData,@JsonKey(name: 'authMethods', fromJson: jsonStringListFromDynamic) List<String> authMethods,@JsonKey(name: 'ConfigPath', fromJson: jsonStringFromDynamic) String? configPath,@JsonKey(name: 'MetadataPath', fromJson: jsonStringFromDynamic) String? metadataPath
});


@override $AuthFormDataCopyWith<$Res>? get authFormData;

}
/// @nodoc
class __$AbsServerStatusDtoCopyWithImpl<$Res>
    implements _$AbsServerStatusDtoCopyWith<$Res> {
  __$AbsServerStatusDtoCopyWithImpl(this._self, this._then);

  final _AbsServerStatusDto _self;
  final $Res Function(_AbsServerStatusDto) _then;

/// Create a copy of AbsServerStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? app = freezed,Object? serverVersion = freezed,Object? isInit = null,Object? language = freezed,Object? authFormData = freezed,Object? authMethods = null,Object? configPath = freezed,Object? metadataPath = freezed,}) {
  return _then(_AbsServerStatusDto(
app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,serverVersion: freezed == serverVersion ? _self.serverVersion : serverVersion // ignore: cast_nullable_to_non_nullable
as String?,isInit: null == isInit ? _self.isInit : isInit // ignore: cast_nullable_to_non_nullable
as bool,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,authFormData: freezed == authFormData ? _self.authFormData : authFormData // ignore: cast_nullable_to_non_nullable
as AuthFormData?,authMethods: null == authMethods ? _self._authMethods : authMethods // ignore: cast_nullable_to_non_nullable
as List<String>,configPath: freezed == configPath ? _self.configPath : configPath // ignore: cast_nullable_to_non_nullable
as String?,metadataPath: freezed == metadataPath ? _self.metadataPath : metadataPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AbsServerStatusDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFormDataCopyWith<$Res>? get authFormData {
    if (_self.authFormData == null) {
    return null;
  }

  return $AuthFormDataCopyWith<$Res>(_self.authFormData!, (value) {
    return _then(_self.copyWith(authFormData: value));
  });
}
}

// dart format on
