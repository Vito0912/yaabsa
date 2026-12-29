// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_import_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerImportResultDto {

 String? get uuid; bool? get epub2Detected; List<String>? get paths;
/// Create a copy of StorytellerImportResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerImportResultDtoCopyWith<StorytellerImportResultDto> get copyWith => _$StorytellerImportResultDtoCopyWithImpl<StorytellerImportResultDto>(this as StorytellerImportResultDto, _$identity);

  /// Serializes this StorytellerImportResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerImportResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerImportResultDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.epub2Detected, _this.epub2Detected) || other.epub2Detected == _this.epub2Detected)&&const DeepCollectionEquality().equals(other.paths, _this.paths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerImportResultDto;
  return Object.hash(runtimeType,_this.uuid,_this.epub2Detected,const DeepCollectionEquality().hash(_this.paths));
}

@override
String toString() {
  final _this = this as StorytellerImportResultDto;
  return 'StorytellerImportResultDto(uuid: ${_this.uuid}, epub2Detected: ${_this.epub2Detected}, paths: ${_this.paths})';
}


}

/// @nodoc
abstract mixin class $StorytellerImportResultDtoCopyWith<$Res>  {
  factory $StorytellerImportResultDtoCopyWith(StorytellerImportResultDto value, $Res Function(StorytellerImportResultDto) _then) = _$StorytellerImportResultDtoCopyWithImpl;
@useResult
$Res call({
 String? uuid, bool? epub2Detected, List<String>? paths
});




}
/// @nodoc
class _$StorytellerImportResultDtoCopyWithImpl<$Res>
    implements $StorytellerImportResultDtoCopyWith<$Res> {
  _$StorytellerImportResultDtoCopyWithImpl(this._self, this._then);

  final StorytellerImportResultDto _self;
  final $Res Function(StorytellerImportResultDto) _then;

/// Create a copy of StorytellerImportResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? epub2Detected = freezed,Object? paths = freezed,}) {
  return _then(StorytellerImportResultDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,epub2Detected: freezed == epub2Detected ? _self.epub2Detected : epub2Detected // ignore: cast_nullable_to_non_nullable
as bool?,paths: freezed == paths ? _self.paths : paths // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerImportResultDto].
extension StorytellerImportResultDtoPatterns on StorytellerImportResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerImportResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerImportResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerImportResultDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerImportResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerImportResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerImportResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? uuid,  bool? epub2Detected,  List<String>? paths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerImportResultDto() when $default != null:
return $default(_that.uuid,_that.epub2Detected,_that.paths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? uuid,  bool? epub2Detected,  List<String>? paths)  $default,) {final _that = this;
switch (_that) {
case _StorytellerImportResultDto():
return $default(_that.uuid,_that.epub2Detected,_that.paths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? uuid,  bool? epub2Detected,  List<String>? paths)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerImportResultDto() when $default != null:
return $default(_that.uuid,_that.epub2Detected,_that.paths);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerImportResultDto implements StorytellerImportResultDto {
  const _StorytellerImportResultDto({this.uuid, this.epub2Detected,  List<String>? paths}): _paths = paths;
  factory _StorytellerImportResultDto.fromJson(Map<String, dynamic> json) => _$StorytellerImportResultDtoFromJson(json);

@override final  String? uuid;
@override final  bool? epub2Detected;
 final  List<String>? _paths;
@override List<String>? get paths {
  final value = _paths;
  if (value == null) return null;
  if (_paths is EqualUnmodifiableListView) return _paths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of StorytellerImportResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerImportResultDtoCopyWith<_StorytellerImportResultDto> get copyWith => __$StorytellerImportResultDtoCopyWithImpl<_StorytellerImportResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerImportResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerImportResultDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.epub2Detected, epub2Detected) || other.epub2Detected == epub2Detected)&&const DeepCollectionEquality().equals(other.paths, _paths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,epub2Detected,const DeepCollectionEquality().hash(_paths));
}

@override
String toString() {
    return 'StorytellerImportResultDto(uuid: $uuid, epub2Detected: $epub2Detected, paths: $paths)';
}


}

/// @nodoc
abstract mixin class _$StorytellerImportResultDtoCopyWith<$Res> implements $StorytellerImportResultDtoCopyWith<$Res> {
  factory _$StorytellerImportResultDtoCopyWith(_StorytellerImportResultDto value, $Res Function(_StorytellerImportResultDto) _then) = __$StorytellerImportResultDtoCopyWithImpl;
@override @useResult
$Res call({
 String? uuid, bool? epub2Detected, List<String>? paths
});




}
/// @nodoc
class __$StorytellerImportResultDtoCopyWithImpl<$Res>
    implements _$StorytellerImportResultDtoCopyWith<$Res> {
  __$StorytellerImportResultDtoCopyWithImpl(this._self, this._then);

  final _StorytellerImportResultDto _self;
  final $Res Function(_StorytellerImportResultDto) _then;

/// Create a copy of StorytellerImportResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? epub2Detected = freezed,Object? paths = freezed,}) {
  return _then(_StorytellerImportResultDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,epub2Detected: freezed == epub2Detected ? _self.epub2Detected : epub2Detected // ignore: cast_nullable_to_non_nullable
as bool?,paths: freezed == paths ? _self._paths : paths // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$StorytellerImportRuleDto {

 String get uuid; String get kind; String get path; String? get importMode;
/// Create a copy of StorytellerImportRuleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerImportRuleDtoCopyWith<StorytellerImportRuleDto> get copyWith => _$StorytellerImportRuleDtoCopyWithImpl<StorytellerImportRuleDto>(this as StorytellerImportRuleDto, _$identity);

  /// Serializes this StorytellerImportRuleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerImportRuleDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerImportRuleDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.importMode, _this.importMode) || other.importMode == _this.importMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerImportRuleDto;
  return Object.hash(runtimeType,_this.uuid,_this.kind,_this.path,_this.importMode);
}

@override
String toString() {
  final _this = this as StorytellerImportRuleDto;
  return 'StorytellerImportRuleDto(uuid: ${_this.uuid}, kind: ${_this.kind}, path: ${_this.path}, importMode: ${_this.importMode})';
}


}

/// @nodoc
abstract mixin class $StorytellerImportRuleDtoCopyWith<$Res>  {
  factory $StorytellerImportRuleDtoCopyWith(StorytellerImportRuleDto value, $Res Function(StorytellerImportRuleDto) _then) = _$StorytellerImportRuleDtoCopyWithImpl;
@useResult
$Res call({
 String uuid, String kind, String path, String? importMode
});




}
/// @nodoc
class _$StorytellerImportRuleDtoCopyWithImpl<$Res>
    implements $StorytellerImportRuleDtoCopyWith<$Res> {
  _$StorytellerImportRuleDtoCopyWithImpl(this._self, this._then);

  final StorytellerImportRuleDto _self;
  final $Res Function(StorytellerImportRuleDto) _then;

/// Create a copy of StorytellerImportRuleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? kind = null,Object? path = null,Object? importMode = freezed,}) {
  return _then(StorytellerImportRuleDto(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,importMode: freezed == importMode ? _self.importMode : importMode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerImportRuleDto].
extension StorytellerImportRuleDtoPatterns on StorytellerImportRuleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerImportRuleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerImportRuleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerImportRuleDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerImportRuleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerImportRuleDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerImportRuleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uuid,  String kind,  String path,  String? importMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerImportRuleDto() when $default != null:
return $default(_that.uuid,_that.kind,_that.path,_that.importMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uuid,  String kind,  String path,  String? importMode)  $default,) {final _that = this;
switch (_that) {
case _StorytellerImportRuleDto():
return $default(_that.uuid,_that.kind,_that.path,_that.importMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uuid,  String kind,  String path,  String? importMode)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerImportRuleDto() when $default != null:
return $default(_that.uuid,_that.kind,_that.path,_that.importMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerImportRuleDto implements StorytellerImportRuleDto {
  const _StorytellerImportRuleDto({required this.uuid, required this.kind, required this.path, this.importMode});
  factory _StorytellerImportRuleDto.fromJson(Map<String, dynamic> json) => _$StorytellerImportRuleDtoFromJson(json);

@override final  String uuid;
@override final  String kind;
@override final  String path;
@override final  String? importMode;

/// Create a copy of StorytellerImportRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerImportRuleDtoCopyWith<_StorytellerImportRuleDto> get copyWith => __$StorytellerImportRuleDtoCopyWithImpl<_StorytellerImportRuleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerImportRuleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerImportRuleDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.path, path) || other.path == path)&&(identical(other.importMode, importMode) || other.importMode == importMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,kind,path,importMode);
}

@override
String toString() {
    return 'StorytellerImportRuleDto(uuid: $uuid, kind: $kind, path: $path, importMode: $importMode)';
}


}

/// @nodoc
abstract mixin class _$StorytellerImportRuleDtoCopyWith<$Res> implements $StorytellerImportRuleDtoCopyWith<$Res> {
  factory _$StorytellerImportRuleDtoCopyWith(_StorytellerImportRuleDto value, $Res Function(_StorytellerImportRuleDto) _then) = __$StorytellerImportRuleDtoCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String kind, String path, String? importMode
});




}
/// @nodoc
class __$StorytellerImportRuleDtoCopyWithImpl<$Res>
    implements _$StorytellerImportRuleDtoCopyWith<$Res> {
  __$StorytellerImportRuleDtoCopyWithImpl(this._self, this._then);

  final _StorytellerImportRuleDto _self;
  final $Res Function(_StorytellerImportRuleDto) _then;

/// Create a copy of StorytellerImportRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? kind = null,Object? path = null,Object? importMode = freezed,}) {
  return _then(_StorytellerImportRuleDto(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,importMode: freezed == importMode ? _self.importMode : importMode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
