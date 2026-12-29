// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_backup_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerBackupDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonIntFromDynamic) int? get size;@JsonKey(fromJson: jsonNonEmptyString) String? get createdAt;
/// Create a copy of StorytellerBackupDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerBackupDtoCopyWith<StorytellerBackupDto> get copyWith => _$StorytellerBackupDtoCopyWithImpl<StorytellerBackupDto>(this as StorytellerBackupDto, _$identity);

  /// Serializes this StorytellerBackupDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerBackupDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerBackupDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerBackupDto;
  return Object.hash(runtimeType,_this.name,_this.size,_this.createdAt);
}

@override
String toString() {
  final _this = this as StorytellerBackupDto;
  return 'StorytellerBackupDto(name: ${_this.name}, size: ${_this.size}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $StorytellerBackupDtoCopyWith<$Res>  {
  factory $StorytellerBackupDtoCopyWith(StorytellerBackupDto value, $Res Function(StorytellerBackupDto) _then) = _$StorytellerBackupDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonIntFromDynamic) int? size,@JsonKey(fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class _$StorytellerBackupDtoCopyWithImpl<$Res>
    implements $StorytellerBackupDtoCopyWith<$Res> {
  _$StorytellerBackupDtoCopyWithImpl(this._self, this._then);

  final StorytellerBackupDto _self;
  final $Res Function(StorytellerBackupDto) _then;

/// Create a copy of StorytellerBackupDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? size = freezed,Object? createdAt = freezed,}) {
  return _then(StorytellerBackupDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerBackupDto].
extension StorytellerBackupDtoPatterns on StorytellerBackupDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerBackupDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerBackupDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerBackupDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerBackupDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerBackupDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerBackupDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonIntFromDynamic)  int? size, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerBackupDto() when $default != null:
return $default(_that.name,_that.size,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonIntFromDynamic)  int? size, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _StorytellerBackupDto():
return $default(_that.name,_that.size,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonIntFromDynamic)  int? size, @JsonKey(fromJson: jsonNonEmptyString)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerBackupDto() when $default != null:
return $default(_that.name,_that.size,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerBackupDto implements StorytellerBackupDto {
  const _StorytellerBackupDto({@JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonIntFromDynamic) this.size, @JsonKey(fromJson: jsonNonEmptyString) this.createdAt});
  factory _StorytellerBackupDto.fromJson(Map<String, dynamic> json) => _$StorytellerBackupDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? size;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? createdAt;

/// Create a copy of StorytellerBackupDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerBackupDtoCopyWith<_StorytellerBackupDto> get copyWith => __$StorytellerBackupDtoCopyWithImpl<_StorytellerBackupDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerBackupDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerBackupDto&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,size,createdAt);
}

@override
String toString() {
    return 'StorytellerBackupDto(name: $name, size: $size, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$StorytellerBackupDtoCopyWith<$Res> implements $StorytellerBackupDtoCopyWith<$Res> {
  factory _$StorytellerBackupDtoCopyWith(_StorytellerBackupDto value, $Res Function(_StorytellerBackupDto) _then) = __$StorytellerBackupDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonIntFromDynamic) int? size,@JsonKey(fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class __$StorytellerBackupDtoCopyWithImpl<$Res>
    implements _$StorytellerBackupDtoCopyWith<$Res> {
  __$StorytellerBackupDtoCopyWithImpl(this._self, this._then);

  final _StorytellerBackupDto _self;
  final $Res Function(_StorytellerBackupDto) _then;

/// Create a copy of StorytellerBackupDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? size = freezed,Object? createdAt = freezed,}) {
  return _then(_StorytellerBackupDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerBackupsDto {

 List<StorytellerBackupDto> get backups;
/// Create a copy of StorytellerBackupsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerBackupsDtoCopyWith<StorytellerBackupsDto> get copyWith => _$StorytellerBackupsDtoCopyWithImpl<StorytellerBackupsDto>(this as StorytellerBackupsDto, _$identity);

  /// Serializes this StorytellerBackupsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerBackupsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerBackupsDto&&const DeepCollectionEquality().equals(other.backups, _this.backups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerBackupsDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.backups));
}

@override
String toString() {
  final _this = this as StorytellerBackupsDto;
  return 'StorytellerBackupsDto(backups: ${_this.backups})';
}


}

/// @nodoc
abstract mixin class $StorytellerBackupsDtoCopyWith<$Res>  {
  factory $StorytellerBackupsDtoCopyWith(StorytellerBackupsDto value, $Res Function(StorytellerBackupsDto) _then) = _$StorytellerBackupsDtoCopyWithImpl;
@useResult
$Res call({
 List<StorytellerBackupDto> backups
});




}
/// @nodoc
class _$StorytellerBackupsDtoCopyWithImpl<$Res>
    implements $StorytellerBackupsDtoCopyWith<$Res> {
  _$StorytellerBackupsDtoCopyWithImpl(this._self, this._then);

  final StorytellerBackupsDto _self;
  final $Res Function(StorytellerBackupsDto) _then;

/// Create a copy of StorytellerBackupsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backups = null,}) {
  return _then(StorytellerBackupsDto(
backups: null == backups ? _self.backups : backups // ignore: cast_nullable_to_non_nullable
as List<StorytellerBackupDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerBackupsDto].
extension StorytellerBackupsDtoPatterns on StorytellerBackupsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerBackupsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerBackupsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerBackupsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerBackupsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerBackupsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerBackupsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StorytellerBackupDto> backups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerBackupsDto() when $default != null:
return $default(_that.backups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StorytellerBackupDto> backups)  $default,) {final _that = this;
switch (_that) {
case _StorytellerBackupsDto():
return $default(_that.backups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StorytellerBackupDto> backups)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerBackupsDto() when $default != null:
return $default(_that.backups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerBackupsDto implements StorytellerBackupsDto {
  const _StorytellerBackupsDto({ List<StorytellerBackupDto> backups = const <StorytellerBackupDto>[]}): _backups = backups;
  factory _StorytellerBackupsDto.fromJson(Map<String, dynamic> json) => _$StorytellerBackupsDtoFromJson(json);

 final  List<StorytellerBackupDto> _backups;
@override@JsonKey() List<StorytellerBackupDto> get backups {
  if (_backups is EqualUnmodifiableListView) return _backups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backups);
}


/// Create a copy of StorytellerBackupsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerBackupsDtoCopyWith<_StorytellerBackupsDto> get copyWith => __$StorytellerBackupsDtoCopyWithImpl<_StorytellerBackupsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerBackupsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerBackupsDto&&const DeepCollectionEquality().equals(other.backups, _backups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_backups));
}

@override
String toString() {
    return 'StorytellerBackupsDto(backups: $backups)';
}


}

/// @nodoc
abstract mixin class _$StorytellerBackupsDtoCopyWith<$Res> implements $StorytellerBackupsDtoCopyWith<$Res> {
  factory _$StorytellerBackupsDtoCopyWith(_StorytellerBackupsDto value, $Res Function(_StorytellerBackupsDto) _then) = __$StorytellerBackupsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<StorytellerBackupDto> backups
});




}
/// @nodoc
class __$StorytellerBackupsDtoCopyWithImpl<$Res>
    implements _$StorytellerBackupsDtoCopyWith<$Res> {
  __$StorytellerBackupsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerBackupsDto _self;
  final $Res Function(_StorytellerBackupsDto) _then;

/// Create a copy of StorytellerBackupsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backups = null,}) {
  return _then(_StorytellerBackupsDto(
backups: null == backups ? _self._backups : backups // ignore: cast_nullable_to_non_nullable
as List<StorytellerBackupDto>,
  ));
}


}

// dart format on
