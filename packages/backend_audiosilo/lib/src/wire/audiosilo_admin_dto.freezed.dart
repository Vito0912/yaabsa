// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_admin_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloBackupDto {

@JsonKey(name: 'name', fromJson: jsonNonEmptyString) String? get name;@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'kind', fromJson: jsonNonEmptyString) String? get kind;
/// Create a copy of AudioSiloBackupDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBackupDtoCopyWith<AudioSiloBackupDto> get copyWith => _$AudioSiloBackupDtoCopyWithImpl<AudioSiloBackupDto>(this as AudioSiloBackupDto, _$identity);

  /// Serializes this AudioSiloBackupDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBackupDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBackupDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBackupDto;
  return Object.hash(runtimeType,_this.name,_this.size,_this.createdAt,_this.kind);
}

@override
String toString() {
  final _this = this as AudioSiloBackupDto;
  return 'AudioSiloBackupDto(name: ${_this.name}, size: ${_this.size}, createdAt: ${_this.createdAt}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBackupDtoCopyWith<$Res>  {
  factory $AudioSiloBackupDtoCopyWith(AudioSiloBackupDto value, $Res Function(AudioSiloBackupDto) _then) = _$AudioSiloBackupDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonNonEmptyString) String? name,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'kind', fromJson: jsonNonEmptyString) String? kind
});




}
/// @nodoc
class _$AudioSiloBackupDtoCopyWithImpl<$Res>
    implements $AudioSiloBackupDtoCopyWith<$Res> {
  _$AudioSiloBackupDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBackupDto _self;
  final $Res Function(AudioSiloBackupDto) _then;

/// Create a copy of AudioSiloBackupDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? size = freezed,Object? createdAt = freezed,Object? kind = freezed,}) {
  return _then(AudioSiloBackupDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloBackupDto].
extension AudioSiloBackupDtoPatterns on AudioSiloBackupDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBackupDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBackupDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBackupDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBackupDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBackupDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBackupDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonNonEmptyString)  String? name, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'kind', fromJson: jsonNonEmptyString)  String? kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBackupDto() when $default != null:
return $default(_that.name,_that.size,_that.createdAt,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonNonEmptyString)  String? name, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'kind', fromJson: jsonNonEmptyString)  String? kind)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBackupDto():
return $default(_that.name,_that.size,_that.createdAt,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonNonEmptyString)  String? name, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'kind', fromJson: jsonNonEmptyString)  String? kind)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBackupDto() when $default != null:
return $default(_that.name,_that.size,_that.createdAt,_that.kind);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBackupDto implements AudioSiloBackupDto {
  const _AudioSiloBackupDto({@JsonKey(name: 'name', fromJson: jsonNonEmptyString) this.name, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'kind', fromJson: jsonNonEmptyString) this.kind});
  factory _AudioSiloBackupDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBackupDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'kind', fromJson: jsonNonEmptyString) final  String? kind;

/// Create a copy of AudioSiloBackupDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBackupDtoCopyWith<_AudioSiloBackupDto> get copyWith => __$AudioSiloBackupDtoCopyWithImpl<_AudioSiloBackupDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBackupDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBackupDto&&(identical(other.name, name) || other.name == name)&&(identical(other.size, size) || other.size == size)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,size,createdAt,kind);
}

@override
String toString() {
    return 'AudioSiloBackupDto(name: $name, size: $size, createdAt: $createdAt, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBackupDtoCopyWith<$Res> implements $AudioSiloBackupDtoCopyWith<$Res> {
  factory _$AudioSiloBackupDtoCopyWith(_AudioSiloBackupDto value, $Res Function(_AudioSiloBackupDto) _then) = __$AudioSiloBackupDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonNonEmptyString) String? name,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'kind', fromJson: jsonNonEmptyString) String? kind
});




}
/// @nodoc
class __$AudioSiloBackupDtoCopyWithImpl<$Res>
    implements _$AudioSiloBackupDtoCopyWith<$Res> {
  __$AudioSiloBackupDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBackupDto _self;
  final $Res Function(_AudioSiloBackupDto) _then;

/// Create a copy of AudioSiloBackupDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? size = freezed,Object? createdAt = freezed,Object? kind = freezed,}) {
  return _then(_AudioSiloBackupDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloBackupsResponseDto {

 List<AudioSiloBackupDto> get backups;
/// Create a copy of AudioSiloBackupsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBackupsResponseDtoCopyWith<AudioSiloBackupsResponseDto> get copyWith => _$AudioSiloBackupsResponseDtoCopyWithImpl<AudioSiloBackupsResponseDto>(this as AudioSiloBackupsResponseDto, _$identity);

  /// Serializes this AudioSiloBackupsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBackupsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBackupsResponseDto&&const DeepCollectionEquality().equals(other.backups, _this.backups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBackupsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.backups));
}

@override
String toString() {
  final _this = this as AudioSiloBackupsResponseDto;
  return 'AudioSiloBackupsResponseDto(backups: ${_this.backups})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBackupsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloBackupsResponseDtoCopyWith(AudioSiloBackupsResponseDto value, $Res Function(AudioSiloBackupsResponseDto) _then) = _$AudioSiloBackupsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloBackupDto> backups
});




}
/// @nodoc
class _$AudioSiloBackupsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloBackupsResponseDtoCopyWith<$Res> {
  _$AudioSiloBackupsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBackupsResponseDto _self;
  final $Res Function(AudioSiloBackupsResponseDto) _then;

/// Create a copy of AudioSiloBackupsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backups = null,}) {
  return _then(AudioSiloBackupsResponseDto(
backups: null == backups ? _self.backups : backups // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBackupDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloBackupsResponseDto].
extension AudioSiloBackupsResponseDtoPatterns on AudioSiloBackupsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBackupsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBackupsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBackupsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBackupsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBackupsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBackupsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloBackupDto> backups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBackupsResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloBackupDto> backups)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBackupsResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloBackupDto> backups)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBackupsResponseDto() when $default != null:
return $default(_that.backups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBackupsResponseDto implements AudioSiloBackupsResponseDto {
  const _AudioSiloBackupsResponseDto({required  List<AudioSiloBackupDto> backups}): _backups = backups;
  factory _AudioSiloBackupsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBackupsResponseDtoFromJson(json);

 final  List<AudioSiloBackupDto> _backups;
@override List<AudioSiloBackupDto> get backups {
  if (_backups is EqualUnmodifiableListView) return _backups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backups);
}


/// Create a copy of AudioSiloBackupsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBackupsResponseDtoCopyWith<_AudioSiloBackupsResponseDto> get copyWith => __$AudioSiloBackupsResponseDtoCopyWithImpl<_AudioSiloBackupsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBackupsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBackupsResponseDto&&const DeepCollectionEquality().equals(other.backups, _backups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_backups));
}

@override
String toString() {
    return 'AudioSiloBackupsResponseDto(backups: $backups)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBackupsResponseDtoCopyWith<$Res> implements $AudioSiloBackupsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloBackupsResponseDtoCopyWith(_AudioSiloBackupsResponseDto value, $Res Function(_AudioSiloBackupsResponseDto) _then) = __$AudioSiloBackupsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloBackupDto> backups
});




}
/// @nodoc
class __$AudioSiloBackupsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloBackupsResponseDtoCopyWith<$Res> {
  __$AudioSiloBackupsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBackupsResponseDto _self;
  final $Res Function(_AudioSiloBackupsResponseDto) _then;

/// Create a copy of AudioSiloBackupsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backups = null,}) {
  return _then(_AudioSiloBackupsResponseDto(
backups: null == backups ? _self._backups : backups // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBackupDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminBookMutationDto {

 AudioSiloEditedBookDto get book;
/// Create a copy of AudioSiloAdminBookMutationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminBookMutationDtoCopyWith<AudioSiloAdminBookMutationDto> get copyWith => _$AudioSiloAdminBookMutationDtoCopyWithImpl<AudioSiloAdminBookMutationDto>(this as AudioSiloAdminBookMutationDto, _$identity);

  /// Serializes this AudioSiloAdminBookMutationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminBookMutationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminBookMutationDto&&(identical(other.book, _this.book) || other.book == _this.book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminBookMutationDto;
  return Object.hash(runtimeType,_this.book);
}

@override
String toString() {
  final _this = this as AudioSiloAdminBookMutationDto;
  return 'AudioSiloAdminBookMutationDto(book: ${_this.book})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminBookMutationDtoCopyWith<$Res>  {
  factory $AudioSiloAdminBookMutationDtoCopyWith(AudioSiloAdminBookMutationDto value, $Res Function(AudioSiloAdminBookMutationDto) _then) = _$AudioSiloAdminBookMutationDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloEditedBookDto book
});


$AudioSiloEditedBookDtoCopyWith<$Res> get book;

}
/// @nodoc
class _$AudioSiloAdminBookMutationDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminBookMutationDtoCopyWith<$Res> {
  _$AudioSiloAdminBookMutationDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminBookMutationDto _self;
  final $Res Function(AudioSiloAdminBookMutationDto) _then;

/// Create a copy of AudioSiloAdminBookMutationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = null,}) {
  return _then(AudioSiloAdminBookMutationDto(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloEditedBookDto,
  ));
}
/// Create a copy of AudioSiloAdminBookMutationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloEditedBookDtoCopyWith<$Res> get book {
  
  return $AudioSiloEditedBookDtoCopyWith<$Res>(_self.book, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloAdminBookMutationDto].
extension AudioSiloAdminBookMutationDtoPatterns on AudioSiloAdminBookMutationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminBookMutationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminBookMutationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminBookMutationDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminBookMutationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminBookMutationDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminBookMutationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloEditedBookDto book)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminBookMutationDto() when $default != null:
return $default(_that.book);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloEditedBookDto book)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminBookMutationDto():
return $default(_that.book);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloEditedBookDto book)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminBookMutationDto() when $default != null:
return $default(_that.book);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminBookMutationDto implements AudioSiloAdminBookMutationDto {
  const _AudioSiloAdminBookMutationDto({required this.book});
  factory _AudioSiloAdminBookMutationDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminBookMutationDtoFromJson(json);

@override final  AudioSiloEditedBookDto book;

/// Create a copy of AudioSiloAdminBookMutationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminBookMutationDtoCopyWith<_AudioSiloAdminBookMutationDto> get copyWith => __$AudioSiloAdminBookMutationDtoCopyWithImpl<_AudioSiloAdminBookMutationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminBookMutationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminBookMutationDto&&(identical(other.book, book) || other.book == book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,book);
}

@override
String toString() {
    return 'AudioSiloAdminBookMutationDto(book: $book)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminBookMutationDtoCopyWith<$Res> implements $AudioSiloAdminBookMutationDtoCopyWith<$Res> {
  factory _$AudioSiloAdminBookMutationDtoCopyWith(_AudioSiloAdminBookMutationDto value, $Res Function(_AudioSiloAdminBookMutationDto) _then) = __$AudioSiloAdminBookMutationDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloEditedBookDto book
});


@override $AudioSiloEditedBookDtoCopyWith<$Res> get book;

}
/// @nodoc
class __$AudioSiloAdminBookMutationDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminBookMutationDtoCopyWith<$Res> {
  __$AudioSiloAdminBookMutationDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminBookMutationDto _self;
  final $Res Function(_AudioSiloAdminBookMutationDto) _then;

/// Create a copy of AudioSiloAdminBookMutationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = null,}) {
  return _then(_AudioSiloAdminBookMutationDto(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloEditedBookDto,
  ));
}

/// Create a copy of AudioSiloAdminBookMutationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloEditedBookDtoCopyWith<$Res> get book {
  
  return $AudioSiloEditedBookDtoCopyWith<$Res>(_self.book, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloAdminChaptersMutationDto {

@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? get ok;@JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? get path;@JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString) String? get chapterSource;@JsonKey(name: 'count', fromJson: jsonIntFromDynamic) int? get count;
/// Create a copy of AudioSiloAdminChaptersMutationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminChaptersMutationDtoCopyWith<AudioSiloAdminChaptersMutationDto> get copyWith => _$AudioSiloAdminChaptersMutationDtoCopyWithImpl<AudioSiloAdminChaptersMutationDto>(this as AudioSiloAdminChaptersMutationDto, _$identity);

  /// Serializes this AudioSiloAdminChaptersMutationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminChaptersMutationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminChaptersMutationDto&&(identical(other.ok, _this.ok) || other.ok == _this.ok)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.chapterSource, _this.chapterSource) || other.chapterSource == _this.chapterSource)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminChaptersMutationDto;
  return Object.hash(runtimeType,_this.ok,_this.path,_this.chapterSource,_this.count);
}

@override
String toString() {
  final _this = this as AudioSiloAdminChaptersMutationDto;
  return 'AudioSiloAdminChaptersMutationDto(ok: ${_this.ok}, path: ${_this.path}, chapterSource: ${_this.chapterSource}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminChaptersMutationDtoCopyWith<$Res>  {
  factory $AudioSiloAdminChaptersMutationDtoCopyWith(AudioSiloAdminChaptersMutationDto value, $Res Function(AudioSiloAdminChaptersMutationDto) _then) = _$AudioSiloAdminChaptersMutationDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,@JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString) String? chapterSource,@JsonKey(name: 'count', fromJson: jsonIntFromDynamic) int? count
});




}
/// @nodoc
class _$AudioSiloAdminChaptersMutationDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminChaptersMutationDtoCopyWith<$Res> {
  _$AudioSiloAdminChaptersMutationDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminChaptersMutationDto _self;
  final $Res Function(AudioSiloAdminChaptersMutationDto) _then;

/// Create a copy of AudioSiloAdminChaptersMutationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = freezed,Object? path = freezed,Object? chapterSource = freezed,Object? count = freezed,}) {
  return _then(AudioSiloAdminChaptersMutationDto(
ok: freezed == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,chapterSource: freezed == chapterSource ? _self.chapterSource : chapterSource // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAdminChaptersMutationDto].
extension AudioSiloAdminChaptersMutationDtoPatterns on AudioSiloAdminChaptersMutationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminChaptersMutationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminChaptersMutationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminChaptersMutationDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminChaptersMutationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminChaptersMutationDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminChaptersMutationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'path', fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString)  String? chapterSource, @JsonKey(name: 'count', fromJson: jsonIntFromDynamic)  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminChaptersMutationDto() when $default != null:
return $default(_that.ok,_that.path,_that.chapterSource,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'path', fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString)  String? chapterSource, @JsonKey(name: 'count', fromJson: jsonIntFromDynamic)  int? count)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminChaptersMutationDto():
return $default(_that.ok,_that.path,_that.chapterSource,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'path', fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString)  String? chapterSource, @JsonKey(name: 'count', fromJson: jsonIntFromDynamic)  int? count)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminChaptersMutationDto() when $default != null:
return $default(_that.ok,_that.path,_that.chapterSource,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminChaptersMutationDto implements AudioSiloAdminChaptersMutationDto {
  const _AudioSiloAdminChaptersMutationDto({@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) this.ok, @JsonKey(name: 'path', fromJson: jsonNonEmptyString) this.path, @JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString) this.chapterSource, @JsonKey(name: 'count', fromJson: jsonIntFromDynamic) this.count});
  factory _AudioSiloAdminChaptersMutationDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminChaptersMutationDtoFromJson(json);

@override@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) final  bool? ok;
@override@JsonKey(name: 'path', fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString) final  String? chapterSource;
@override@JsonKey(name: 'count', fromJson: jsonIntFromDynamic) final  int? count;

/// Create a copy of AudioSiloAdminChaptersMutationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminChaptersMutationDtoCopyWith<_AudioSiloAdminChaptersMutationDto> get copyWith => __$AudioSiloAdminChaptersMutationDtoCopyWithImpl<_AudioSiloAdminChaptersMutationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminChaptersMutationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminChaptersMutationDto&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.path, path) || other.path == path)&&(identical(other.chapterSource, chapterSource) || other.chapterSource == chapterSource)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ok,path,chapterSource,count);
}

@override
String toString() {
    return 'AudioSiloAdminChaptersMutationDto(ok: $ok, path: $path, chapterSource: $chapterSource, count: $count)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminChaptersMutationDtoCopyWith<$Res> implements $AudioSiloAdminChaptersMutationDtoCopyWith<$Res> {
  factory _$AudioSiloAdminChaptersMutationDtoCopyWith(_AudioSiloAdminChaptersMutationDto value, $Res Function(_AudioSiloAdminChaptersMutationDto) _then) = __$AudioSiloAdminChaptersMutationDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,@JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'chapter_source', fromJson: jsonNonEmptyString) String? chapterSource,@JsonKey(name: 'count', fromJson: jsonIntFromDynamic) int? count
});




}
/// @nodoc
class __$AudioSiloAdminChaptersMutationDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminChaptersMutationDtoCopyWith<$Res> {
  __$AudioSiloAdminChaptersMutationDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminChaptersMutationDto _self;
  final $Res Function(_AudioSiloAdminChaptersMutationDto) _then;

/// Create a copy of AudioSiloAdminChaptersMutationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = freezed,Object? path = freezed,Object? chapterSource = freezed,Object? count = freezed,}) {
  return _then(_AudioSiloAdminChaptersMutationDto(
ok: freezed == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,chapterSource: freezed == chapterSource ? _self.chapterSource : chapterSource // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminCoverResponseDto {

 String get status; String get path;
/// Create a copy of AudioSiloAdminCoverResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminCoverResponseDtoCopyWith<AudioSiloAdminCoverResponseDto> get copyWith => _$AudioSiloAdminCoverResponseDtoCopyWithImpl<AudioSiloAdminCoverResponseDto>(this as AudioSiloAdminCoverResponseDto, _$identity);

  /// Serializes this AudioSiloAdminCoverResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminCoverResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminCoverResponseDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.path, _this.path) || other.path == _this.path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminCoverResponseDto;
  return Object.hash(runtimeType,_this.status,_this.path);
}

@override
String toString() {
  final _this = this as AudioSiloAdminCoverResponseDto;
  return 'AudioSiloAdminCoverResponseDto(status: ${_this.status}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminCoverResponseDtoCopyWith<$Res>  {
  factory $AudioSiloAdminCoverResponseDtoCopyWith(AudioSiloAdminCoverResponseDto value, $Res Function(AudioSiloAdminCoverResponseDto) _then) = _$AudioSiloAdminCoverResponseDtoCopyWithImpl;
@useResult
$Res call({
 String status, String path
});




}
/// @nodoc
class _$AudioSiloAdminCoverResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminCoverResponseDtoCopyWith<$Res> {
  _$AudioSiloAdminCoverResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminCoverResponseDto _self;
  final $Res Function(AudioSiloAdminCoverResponseDto) _then;

/// Create a copy of AudioSiloAdminCoverResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? path = null,}) {
  return _then(AudioSiloAdminCoverResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAdminCoverResponseDto].
extension AudioSiloAdminCoverResponseDtoPatterns on AudioSiloAdminCoverResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminCoverResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminCoverResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminCoverResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminCoverResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminCoverResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminCoverResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminCoverResponseDto() when $default != null:
return $default(_that.status,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String path)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminCoverResponseDto():
return $default(_that.status,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String path)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminCoverResponseDto() when $default != null:
return $default(_that.status,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminCoverResponseDto implements AudioSiloAdminCoverResponseDto {
  const _AudioSiloAdminCoverResponseDto({required this.status, required this.path});
  factory _AudioSiloAdminCoverResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminCoverResponseDtoFromJson(json);

@override final  String status;
@override final  String path;

/// Create a copy of AudioSiloAdminCoverResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminCoverResponseDtoCopyWith<_AudioSiloAdminCoverResponseDto> get copyWith => __$AudioSiloAdminCoverResponseDtoCopyWithImpl<_AudioSiloAdminCoverResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminCoverResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminCoverResponseDto&&(identical(other.status, status) || other.status == status)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,path);
}

@override
String toString() {
    return 'AudioSiloAdminCoverResponseDto(status: $status, path: $path)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminCoverResponseDtoCopyWith<$Res> implements $AudioSiloAdminCoverResponseDtoCopyWith<$Res> {
  factory _$AudioSiloAdminCoverResponseDtoCopyWith(_AudioSiloAdminCoverResponseDto value, $Res Function(_AudioSiloAdminCoverResponseDto) _then) = __$AudioSiloAdminCoverResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, String path
});




}
/// @nodoc
class __$AudioSiloAdminCoverResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminCoverResponseDtoCopyWith<$Res> {
  __$AudioSiloAdminCoverResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminCoverResponseDto _self;
  final $Res Function(_AudioSiloAdminCoverResponseDto) _then;

/// Create a copy of AudioSiloAdminCoverResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? path = null,}) {
  return _then(_AudioSiloAdminCoverResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AudioSiloLibraryScanJobDto {

@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? get ok;@JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic) String? get jobId;@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? get status;@JsonKey(name: 'state', fromJson: jsonNonEmptyString) String? get state;@JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic) bool? get queued;@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? get startedAt;@JsonKey(name: 'message', fromJson: jsonNonEmptyString) String? get message;
/// Create a copy of AudioSiloLibraryScanJobDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloLibraryScanJobDtoCopyWith<AudioSiloLibraryScanJobDto> get copyWith => _$AudioSiloLibraryScanJobDtoCopyWithImpl<AudioSiloLibraryScanJobDto>(this as AudioSiloLibraryScanJobDto, _$identity);

  /// Serializes this AudioSiloLibraryScanJobDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloLibraryScanJobDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloLibraryScanJobDto&&(identical(other.ok, _this.ok) || other.ok == _this.ok)&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.queued, _this.queued) || other.queued == _this.queued)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloLibraryScanJobDto;
  return Object.hash(runtimeType,_this.ok,_this.jobId,_this.id,_this.libraryId,_this.status,_this.state,_this.queued,_this.startedAt,_this.message);
}

@override
String toString() {
  final _this = this as AudioSiloLibraryScanJobDto;
  return 'AudioSiloLibraryScanJobDto(ok: ${_this.ok}, jobId: ${_this.jobId}, id: ${_this.id}, libraryId: ${_this.libraryId}, status: ${_this.status}, state: ${_this.state}, queued: ${_this.queued}, startedAt: ${_this.startedAt}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $AudioSiloLibraryScanJobDtoCopyWith<$Res>  {
  factory $AudioSiloLibraryScanJobDtoCopyWith(AudioSiloLibraryScanJobDto value, $Res Function(AudioSiloLibraryScanJobDto) _then) = _$AudioSiloLibraryScanJobDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,@JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic) String? jobId,@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? status,@JsonKey(name: 'state', fromJson: jsonNonEmptyString) String? state,@JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic) bool? queued,@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? startedAt,@JsonKey(name: 'message', fromJson: jsonNonEmptyString) String? message
});




}
/// @nodoc
class _$AudioSiloLibraryScanJobDtoCopyWithImpl<$Res>
    implements $AudioSiloLibraryScanJobDtoCopyWith<$Res> {
  _$AudioSiloLibraryScanJobDtoCopyWithImpl(this._self, this._then);

  final AudioSiloLibraryScanJobDto _self;
  final $Res Function(AudioSiloLibraryScanJobDto) _then;

/// Create a copy of AudioSiloLibraryScanJobDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = freezed,Object? jobId = freezed,Object? id = freezed,Object? libraryId = freezed,Object? status = freezed,Object? state = freezed,Object? queued = freezed,Object? startedAt = freezed,Object? message = freezed,}) {
  return _then(AudioSiloLibraryScanJobDto(
ok: freezed == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool?,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,queued: freezed == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as bool?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloLibraryScanJobDto].
extension AudioSiloLibraryScanJobDtoPatterns on AudioSiloLibraryScanJobDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloLibraryScanJobDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloLibraryScanJobDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloLibraryScanJobDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLibraryScanJobDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloLibraryScanJobDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLibraryScanJobDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic)  String? jobId, @JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'status', fromJson: jsonNonEmptyString)  String? status, @JsonKey(name: 'state', fromJson: jsonNonEmptyString)  String? state, @JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic)  bool? queued, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString)  String? startedAt, @JsonKey(name: 'message', fromJson: jsonNonEmptyString)  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloLibraryScanJobDto() when $default != null:
return $default(_that.ok,_that.jobId,_that.id,_that.libraryId,_that.status,_that.state,_that.queued,_that.startedAt,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic)  String? jobId, @JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'status', fromJson: jsonNonEmptyString)  String? status, @JsonKey(name: 'state', fromJson: jsonNonEmptyString)  String? state, @JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic)  bool? queued, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString)  String? startedAt, @JsonKey(name: 'message', fromJson: jsonNonEmptyString)  String? message)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLibraryScanJobDto():
return $default(_that.ok,_that.jobId,_that.id,_that.libraryId,_that.status,_that.state,_that.queued,_that.startedAt,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic)  String? jobId, @JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'status', fromJson: jsonNonEmptyString)  String? status, @JsonKey(name: 'state', fromJson: jsonNonEmptyString)  String? state, @JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic)  bool? queued, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString)  String? startedAt, @JsonKey(name: 'message', fromJson: jsonNonEmptyString)  String? message)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLibraryScanJobDto() when $default != null:
return $default(_that.ok,_that.jobId,_that.id,_that.libraryId,_that.status,_that.state,_that.queued,_that.startedAt,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloLibraryScanJobDto implements AudioSiloLibraryScanJobDto {
  const _AudioSiloLibraryScanJobDto({@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) this.ok, @JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic) this.jobId, @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'status', fromJson: jsonNonEmptyString) this.status, @JsonKey(name: 'state', fromJson: jsonNonEmptyString) this.state, @JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic) this.queued, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) this.startedAt, @JsonKey(name: 'message', fromJson: jsonNonEmptyString) this.message});
  factory _AudioSiloLibraryScanJobDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLibraryScanJobDtoFromJson(json);

@override@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) final  bool? ok;
@override@JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic) final  String? jobId;
@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'status', fromJson: jsonNonEmptyString) final  String? status;
@override@JsonKey(name: 'state', fromJson: jsonNonEmptyString) final  String? state;
@override@JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic) final  bool? queued;
@override@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) final  String? startedAt;
@override@JsonKey(name: 'message', fromJson: jsonNonEmptyString) final  String? message;

/// Create a copy of AudioSiloLibraryScanJobDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloLibraryScanJobDtoCopyWith<_AudioSiloLibraryScanJobDto> get copyWith => __$AudioSiloLibraryScanJobDtoCopyWithImpl<_AudioSiloLibraryScanJobDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloLibraryScanJobDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloLibraryScanJobDto&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.status, status) || other.status == status)&&(identical(other.state, state) || other.state == state)&&(identical(other.queued, queued) || other.queued == queued)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ok,jobId,id,libraryId,status,state,queued,startedAt,message);
}

@override
String toString() {
    return 'AudioSiloLibraryScanJobDto(ok: $ok, jobId: $jobId, id: $id, libraryId: $libraryId, status: $status, state: $state, queued: $queued, startedAt: $startedAt, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloLibraryScanJobDtoCopyWith<$Res> implements $AudioSiloLibraryScanJobDtoCopyWith<$Res> {
  factory _$AudioSiloLibraryScanJobDtoCopyWith(_AudioSiloLibraryScanJobDto value, $Res Function(_AudioSiloLibraryScanJobDto) _then) = __$AudioSiloLibraryScanJobDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,@JsonKey(name: 'job_id', fromJson: jsonStringFromDynamic) String? jobId,@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? status,@JsonKey(name: 'state', fromJson: jsonNonEmptyString) String? state,@JsonKey(name: 'queued', fromJson: jsonBoolFromDynamic) bool? queued,@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? startedAt,@JsonKey(name: 'message', fromJson: jsonNonEmptyString) String? message
});




}
/// @nodoc
class __$AudioSiloLibraryScanJobDtoCopyWithImpl<$Res>
    implements _$AudioSiloLibraryScanJobDtoCopyWith<$Res> {
  __$AudioSiloLibraryScanJobDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloLibraryScanJobDto _self;
  final $Res Function(_AudioSiloLibraryScanJobDto) _then;

/// Create a copy of AudioSiloLibraryScanJobDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = freezed,Object? jobId = freezed,Object? id = freezed,Object? libraryId = freezed,Object? status = freezed,Object? state = freezed,Object? queued = freezed,Object? startedAt = freezed,Object? message = freezed,}) {
  return _then(_AudioSiloLibraryScanJobDto(
ok: freezed == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool?,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,queued: freezed == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as bool?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMergedBookRefDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? get path;@JsonKey(name: 'previous', fromJson: jsonStringFromDynamic) String? get previous;@JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic) List<String>? get previousValues;
/// Create a copy of AudioSiloMergedBookRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMergedBookRefDtoCopyWith<AudioSiloMergedBookRefDto> get copyWith => _$AudioSiloMergedBookRefDtoCopyWithImpl<AudioSiloMergedBookRefDto>(this as AudioSiloMergedBookRefDto, _$identity);

  /// Serializes this AudioSiloMergedBookRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMergedBookRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMergedBookRefDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.previous, _this.previous) || other.previous == _this.previous)&&const DeepCollectionEquality().equals(other.previousValues, _this.previousValues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMergedBookRefDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.previous,const DeepCollectionEquality().hash(_this.previousValues));
}

@override
String toString() {
  final _this = this as AudioSiloMergedBookRefDto;
  return 'AudioSiloMergedBookRefDto(libraryId: ${_this.libraryId}, path: ${_this.path}, previous: ${_this.previous}, previousValues: ${_this.previousValues})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMergedBookRefDtoCopyWith<$Res>  {
  factory $AudioSiloMergedBookRefDtoCopyWith(AudioSiloMergedBookRefDto value, $Res Function(AudioSiloMergedBookRefDto) _then) = _$AudioSiloMergedBookRefDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'previous', fromJson: jsonStringFromDynamic) String? previous,@JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic) List<String>? previousValues
});




}
/// @nodoc
class _$AudioSiloMergedBookRefDtoCopyWithImpl<$Res>
    implements $AudioSiloMergedBookRefDtoCopyWith<$Res> {
  _$AudioSiloMergedBookRefDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMergedBookRefDto _self;
  final $Res Function(AudioSiloMergedBookRefDto) _then;

/// Create a copy of AudioSiloMergedBookRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? previous = freezed,Object? previousValues = freezed,}) {
  return _then(AudioSiloMergedBookRefDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as String?,previousValues: freezed == previousValues ? _self.previousValues : previousValues // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMergedBookRefDto].
extension AudioSiloMergedBookRefDtoPatterns on AudioSiloMergedBookRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMergedBookRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMergedBookRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMergedBookRefDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMergedBookRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMergedBookRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMergedBookRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'previous', fromJson: jsonStringFromDynamic)  String? previous, @JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic)  List<String>? previousValues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMergedBookRefDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.previous,_that.previousValues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'previous', fromJson: jsonStringFromDynamic)  String? previous, @JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic)  List<String>? previousValues)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMergedBookRefDto():
return $default(_that.libraryId,_that.path,_that.previous,_that.previousValues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'previous', fromJson: jsonStringFromDynamic)  String? previous, @JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic)  List<String>? previousValues)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMergedBookRefDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.previous,_that.previousValues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMergedBookRefDto implements AudioSiloMergedBookRefDto {
  const _AudioSiloMergedBookRefDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'path', fromJson: jsonNonEmptyString) this.path, @JsonKey(name: 'previous', fromJson: jsonStringFromDynamic) this.previous, @JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic)  List<String>? previousValues}): _previousValues = previousValues;
  factory _AudioSiloMergedBookRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMergedBookRefDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'path', fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(name: 'previous', fromJson: jsonStringFromDynamic) final  String? previous;
 final  List<String>? _previousValues;
@override@JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic) List<String>? get previousValues {
  final value = _previousValues;
  if (value == null) return null;
  if (_previousValues is EqualUnmodifiableListView) return _previousValues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of AudioSiloMergedBookRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMergedBookRefDtoCopyWith<_AudioSiloMergedBookRefDto> get copyWith => __$AudioSiloMergedBookRefDtoCopyWithImpl<_AudioSiloMergedBookRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMergedBookRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMergedBookRefDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.previous, previous) || other.previous == previous)&&const DeepCollectionEquality().equals(other.previousValues, _previousValues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,previous,const DeepCollectionEquality().hash(_previousValues));
}

@override
String toString() {
    return 'AudioSiloMergedBookRefDto(libraryId: $libraryId, path: $path, previous: $previous, previousValues: $previousValues)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMergedBookRefDtoCopyWith<$Res> implements $AudioSiloMergedBookRefDtoCopyWith<$Res> {
  factory _$AudioSiloMergedBookRefDtoCopyWith(_AudioSiloMergedBookRefDto value, $Res Function(_AudioSiloMergedBookRefDto) _then) = __$AudioSiloMergedBookRefDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'path', fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'previous', fromJson: jsonStringFromDynamic) String? previous,@JsonKey(name: 'previous_values', fromJson: jsonStringListFromDynamic) List<String>? previousValues
});




}
/// @nodoc
class __$AudioSiloMergedBookRefDtoCopyWithImpl<$Res>
    implements _$AudioSiloMergedBookRefDtoCopyWith<$Res> {
  __$AudioSiloMergedBookRefDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMergedBookRefDto _self;
  final $Res Function(_AudioSiloMergedBookRefDto) _then;

/// Create a copy of AudioSiloMergedBookRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? previous = freezed,Object? previousValues = freezed,}) {
  return _then(_AudioSiloMergedBookRefDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as String?,previousValues: freezed == previousValues ? _self._previousValues : previousValues // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMergeSpellingsResponseDto {

@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? get ok;@JsonKey(name: 'field', fromJson: jsonNonEmptyString) String? get field;@JsonKey(name: 'target', fromJson: jsonNonEmptyString) String? get target;@JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic) int? get updatedCount;@JsonKey(name: 'books') List<AudioSiloMergedBookRefDto> get books;
/// Create a copy of AudioSiloMergeSpellingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMergeSpellingsResponseDtoCopyWith<AudioSiloMergeSpellingsResponseDto> get copyWith => _$AudioSiloMergeSpellingsResponseDtoCopyWithImpl<AudioSiloMergeSpellingsResponseDto>(this as AudioSiloMergeSpellingsResponseDto, _$identity);

  /// Serializes this AudioSiloMergeSpellingsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMergeSpellingsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMergeSpellingsResponseDto&&(identical(other.ok, _this.ok) || other.ok == _this.ok)&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.updatedCount, _this.updatedCount) || other.updatedCount == _this.updatedCount)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMergeSpellingsResponseDto;
  return Object.hash(runtimeType,_this.ok,_this.field,_this.target,_this.updatedCount,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as AudioSiloMergeSpellingsResponseDto;
  return 'AudioSiloMergeSpellingsResponseDto(ok: ${_this.ok}, field: ${_this.field}, target: ${_this.target}, updatedCount: ${_this.updatedCount}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMergeSpellingsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloMergeSpellingsResponseDtoCopyWith(AudioSiloMergeSpellingsResponseDto value, $Res Function(AudioSiloMergeSpellingsResponseDto) _then) = _$AudioSiloMergeSpellingsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,@JsonKey(name: 'field', fromJson: jsonNonEmptyString) String? field,@JsonKey(name: 'target', fromJson: jsonNonEmptyString) String? target,@JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic) int? updatedCount,@JsonKey(name: 'books') List<AudioSiloMergedBookRefDto> books
});




}
/// @nodoc
class _$AudioSiloMergeSpellingsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloMergeSpellingsResponseDtoCopyWith<$Res> {
  _$AudioSiloMergeSpellingsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMergeSpellingsResponseDto _self;
  final $Res Function(AudioSiloMergeSpellingsResponseDto) _then;

/// Create a copy of AudioSiloMergeSpellingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = freezed,Object? field = freezed,Object? target = freezed,Object? updatedCount = freezed,Object? books = null,}) {
  return _then(AudioSiloMergeSpellingsResponseDto(
ok: freezed == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,updatedCount: freezed == updatedCount ? _self.updatedCount : updatedCount // ignore: cast_nullable_to_non_nullable
as int?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMergedBookRefDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMergeSpellingsResponseDto].
extension AudioSiloMergeSpellingsResponseDtoPatterns on AudioSiloMergeSpellingsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMergeSpellingsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMergeSpellingsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMergeSpellingsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMergeSpellingsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMergeSpellingsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMergeSpellingsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'field', fromJson: jsonNonEmptyString)  String? field, @JsonKey(name: 'target', fromJson: jsonNonEmptyString)  String? target, @JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic)  int? updatedCount, @JsonKey(name: 'books')  List<AudioSiloMergedBookRefDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMergeSpellingsResponseDto() when $default != null:
return $default(_that.ok,_that.field,_that.target,_that.updatedCount,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'field', fromJson: jsonNonEmptyString)  String? field, @JsonKey(name: 'target', fromJson: jsonNonEmptyString)  String? target, @JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic)  int? updatedCount, @JsonKey(name: 'books')  List<AudioSiloMergedBookRefDto> books)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMergeSpellingsResponseDto():
return $default(_that.ok,_that.field,_that.target,_that.updatedCount,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic)  bool? ok, @JsonKey(name: 'field', fromJson: jsonNonEmptyString)  String? field, @JsonKey(name: 'target', fromJson: jsonNonEmptyString)  String? target, @JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic)  int? updatedCount, @JsonKey(name: 'books')  List<AudioSiloMergedBookRefDto> books)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMergeSpellingsResponseDto() when $default != null:
return $default(_that.ok,_that.field,_that.target,_that.updatedCount,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMergeSpellingsResponseDto implements AudioSiloMergeSpellingsResponseDto {
  const _AudioSiloMergeSpellingsResponseDto({@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) this.ok, @JsonKey(name: 'field', fromJson: jsonNonEmptyString) this.field, @JsonKey(name: 'target', fromJson: jsonNonEmptyString) this.target, @JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic) this.updatedCount, @JsonKey(name: 'books')  List<AudioSiloMergedBookRefDto> books = const <AudioSiloMergedBookRefDto>[]}): _books = books;
  factory _AudioSiloMergeSpellingsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMergeSpellingsResponseDtoFromJson(json);

@override@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) final  bool? ok;
@override@JsonKey(name: 'field', fromJson: jsonNonEmptyString) final  String? field;
@override@JsonKey(name: 'target', fromJson: jsonNonEmptyString) final  String? target;
@override@JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic) final  int? updatedCount;
 final  List<AudioSiloMergedBookRefDto> _books;
@override@JsonKey(name: 'books') List<AudioSiloMergedBookRefDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of AudioSiloMergeSpellingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMergeSpellingsResponseDtoCopyWith<_AudioSiloMergeSpellingsResponseDto> get copyWith => __$AudioSiloMergeSpellingsResponseDtoCopyWithImpl<_AudioSiloMergeSpellingsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMergeSpellingsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMergeSpellingsResponseDto&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.field, field) || other.field == field)&&(identical(other.target, target) || other.target == target)&&(identical(other.updatedCount, updatedCount) || other.updatedCount == updatedCount)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ok,field,target,updatedCount,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'AudioSiloMergeSpellingsResponseDto(ok: $ok, field: $field, target: $target, updatedCount: $updatedCount, books: $books)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMergeSpellingsResponseDtoCopyWith<$Res> implements $AudioSiloMergeSpellingsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloMergeSpellingsResponseDtoCopyWith(_AudioSiloMergeSpellingsResponseDto value, $Res Function(_AudioSiloMergeSpellingsResponseDto) _then) = __$AudioSiloMergeSpellingsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ok', fromJson: jsonBoolFromDynamic) bool? ok,@JsonKey(name: 'field', fromJson: jsonNonEmptyString) String? field,@JsonKey(name: 'target', fromJson: jsonNonEmptyString) String? target,@JsonKey(name: 'updated_count', fromJson: jsonIntFromDynamic) int? updatedCount,@JsonKey(name: 'books') List<AudioSiloMergedBookRefDto> books
});




}
/// @nodoc
class __$AudioSiloMergeSpellingsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloMergeSpellingsResponseDtoCopyWith<$Res> {
  __$AudioSiloMergeSpellingsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMergeSpellingsResponseDto _self;
  final $Res Function(_AudioSiloMergeSpellingsResponseDto) _then;

/// Create a copy of AudioSiloMergeSpellingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = freezed,Object? field = freezed,Object? target = freezed,Object? updatedCount = freezed,Object? books = null,}) {
  return _then(_AudioSiloMergeSpellingsResponseDto(
ok: freezed == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,updatedCount: freezed == updatedCount ? _self.updatedCount : updatedCount // ignore: cast_nullable_to_non_nullable
as int?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMergedBookRefDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminInviteDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? get code;@JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? get token;@JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? get label;@JsonKey(name: 'role', fromJson: jsonNonEmptyString) String? get role;@JsonKey(name: 'email', fromJson: jsonNonEmptyString) String? get email;@JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? get status;@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? get uses;@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? get maxUses;@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? get usesRemaining;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? get expiresAt;
/// Create a copy of AudioSiloAdminInviteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminInviteDtoCopyWith<AudioSiloAdminInviteDto> get copyWith => _$AudioSiloAdminInviteDtoCopyWithImpl<AudioSiloAdminInviteDto>(this as AudioSiloAdminInviteDto, _$identity);

  /// Serializes this AudioSiloAdminInviteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminInviteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminInviteDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.uses, _this.uses) || other.uses == _this.uses)&&(identical(other.maxUses, _this.maxUses) || other.maxUses == _this.maxUses)&&(identical(other.usesRemaining, _this.usesRemaining) || other.usesRemaining == _this.usesRemaining)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminInviteDto;
  return Object.hash(runtimeType,_this.id,_this.code,_this.token,_this.label,_this.role,_this.email,_this.status,_this.uses,_this.maxUses,_this.usesRemaining,_this.createdAt,_this.expiresAt);
}

@override
String toString() {
  final _this = this as AudioSiloAdminInviteDto;
  return 'AudioSiloAdminInviteDto(id: ${_this.id}, code: ${_this.code}, token: ${_this.token}, label: ${_this.label}, role: ${_this.role}, email: ${_this.email}, status: ${_this.status}, uses: ${_this.uses}, maxUses: ${_this.maxUses}, usesRemaining: ${_this.usesRemaining}, createdAt: ${_this.createdAt}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminInviteDtoCopyWith<$Res>  {
  factory $AudioSiloAdminInviteDtoCopyWith(AudioSiloAdminInviteDto value, $Res Function(AudioSiloAdminInviteDto) _then) = _$AudioSiloAdminInviteDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? code,@JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? label,@JsonKey(name: 'role', fromJson: jsonNonEmptyString) String? role,@JsonKey(name: 'email', fromJson: jsonNonEmptyString) String? email,@JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? status,@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? uses,@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? maxUses,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt
});




}
/// @nodoc
class _$AudioSiloAdminInviteDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminInviteDtoCopyWith<$Res> {
  _$AudioSiloAdminInviteDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminInviteDto _self;
  final $Res Function(AudioSiloAdminInviteDto) _then;

/// Create a copy of AudioSiloAdminInviteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? token = freezed,Object? label = freezed,Object? role = freezed,Object? email = freezed,Object? status = freezed,Object? uses = freezed,Object? maxUses = freezed,Object? usesRemaining = freezed,Object? createdAt = freezed,Object? expiresAt = freezed,}) {
  return _then(AudioSiloAdminInviteDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,uses: freezed == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int?,maxUses: freezed == maxUses ? _self.maxUses : maxUses // ignore: cast_nullable_to_non_nullable
as int?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAdminInviteDto].
extension AudioSiloAdminInviteDtoPatterns on AudioSiloAdminInviteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminInviteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminInviteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminInviteDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminInviteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminInviteDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminInviteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString)  String? code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'label', fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'role', fromJson: jsonNonEmptyString)  String? role, @JsonKey(name: 'email', fromJson: jsonNonEmptyString)  String? email, @JsonKey(name: 'status', fromJson: jsonNonEmptyString)  String? status, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic)  int? uses, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic)  int? maxUses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminInviteDto() when $default != null:
return $default(_that.id,_that.code,_that.token,_that.label,_that.role,_that.email,_that.status,_that.uses,_that.maxUses,_that.usesRemaining,_that.createdAt,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString)  String? code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'label', fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'role', fromJson: jsonNonEmptyString)  String? role, @JsonKey(name: 'email', fromJson: jsonNonEmptyString)  String? email, @JsonKey(name: 'status', fromJson: jsonNonEmptyString)  String? status, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic)  int? uses, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic)  int? maxUses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminInviteDto():
return $default(_that.id,_that.code,_that.token,_that.label,_that.role,_that.email,_that.status,_that.uses,_that.maxUses,_that.usesRemaining,_that.createdAt,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString)  String? code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'label', fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'role', fromJson: jsonNonEmptyString)  String? role, @JsonKey(name: 'email', fromJson: jsonNonEmptyString)  String? email, @JsonKey(name: 'status', fromJson: jsonNonEmptyString)  String? status, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic)  int? uses, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic)  int? maxUses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminInviteDto() when $default != null:
return $default(_that.id,_that.code,_that.token,_that.label,_that.role,_that.email,_that.status,_that.uses,_that.maxUses,_that.usesRemaining,_that.createdAt,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminInviteDto implements AudioSiloAdminInviteDto {
  const _AudioSiloAdminInviteDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString) this.code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString) this.token, @JsonKey(name: 'label', fromJson: jsonNonEmptyString) this.label, @JsonKey(name: 'role', fromJson: jsonNonEmptyString) this.role, @JsonKey(name: 'email', fromJson: jsonNonEmptyString) this.email, @JsonKey(name: 'status', fromJson: jsonNonEmptyString) this.status, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) this.uses, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) this.maxUses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) this.usesRemaining, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) this.expiresAt});
  factory _AudioSiloAdminInviteDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminInviteDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'code', fromJson: jsonNonEmptyString) final  String? code;
@override@JsonKey(name: 'token', fromJson: jsonNonEmptyString) final  String? token;
@override@JsonKey(name: 'label', fromJson: jsonNonEmptyString) final  String? label;
@override@JsonKey(name: 'role', fromJson: jsonNonEmptyString) final  String? role;
@override@JsonKey(name: 'email', fromJson: jsonNonEmptyString) final  String? email;
@override@JsonKey(name: 'status', fromJson: jsonNonEmptyString) final  String? status;
@override@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) final  int? uses;
@override@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) final  int? maxUses;
@override@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) final  int? usesRemaining;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) final  String? expiresAt;

/// Create a copy of AudioSiloAdminInviteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminInviteDtoCopyWith<_AudioSiloAdminInviteDto> get copyWith => __$AudioSiloAdminInviteDtoCopyWithImpl<_AudioSiloAdminInviteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminInviteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminInviteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.token, token) || other.token == token)&&(identical(other.label, label) || other.label == label)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status)&&(identical(other.uses, uses) || other.uses == uses)&&(identical(other.maxUses, maxUses) || other.maxUses == maxUses)&&(identical(other.usesRemaining, usesRemaining) || other.usesRemaining == usesRemaining)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,token,label,role,email,status,uses,maxUses,usesRemaining,createdAt,expiresAt);
}

@override
String toString() {
    return 'AudioSiloAdminInviteDto(id: $id, code: $code, token: $token, label: $label, role: $role, email: $email, status: $status, uses: $uses, maxUses: $maxUses, usesRemaining: $usesRemaining, createdAt: $createdAt, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminInviteDtoCopyWith<$Res> implements $AudioSiloAdminInviteDtoCopyWith<$Res> {
  factory _$AudioSiloAdminInviteDtoCopyWith(_AudioSiloAdminInviteDto value, $Res Function(_AudioSiloAdminInviteDto) _then) = __$AudioSiloAdminInviteDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? code,@JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? label,@JsonKey(name: 'role', fromJson: jsonNonEmptyString) String? role,@JsonKey(name: 'email', fromJson: jsonNonEmptyString) String? email,@JsonKey(name: 'status', fromJson: jsonNonEmptyString) String? status,@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? uses,@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? maxUses,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt
});




}
/// @nodoc
class __$AudioSiloAdminInviteDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminInviteDtoCopyWith<$Res> {
  __$AudioSiloAdminInviteDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminInviteDto _self;
  final $Res Function(_AudioSiloAdminInviteDto) _then;

/// Create a copy of AudioSiloAdminInviteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? token = freezed,Object? label = freezed,Object? role = freezed,Object? email = freezed,Object? status = freezed,Object? uses = freezed,Object? maxUses = freezed,Object? usesRemaining = freezed,Object? createdAt = freezed,Object? expiresAt = freezed,}) {
  return _then(_AudioSiloAdminInviteDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,uses: freezed == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int?,maxUses: freezed == maxUses ? _self.maxUses : maxUses // ignore: cast_nullable_to_non_nullable
as int?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminInvitesResponseDto {

@JsonKey(name: 'invites') List<AudioSiloAdminInviteDto> get invites;
/// Create a copy of AudioSiloAdminInvitesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminInvitesResponseDtoCopyWith<AudioSiloAdminInvitesResponseDto> get copyWith => _$AudioSiloAdminInvitesResponseDtoCopyWithImpl<AudioSiloAdminInvitesResponseDto>(this as AudioSiloAdminInvitesResponseDto, _$identity);

  /// Serializes this AudioSiloAdminInvitesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminInvitesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminInvitesResponseDto&&const DeepCollectionEquality().equals(other.invites, _this.invites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminInvitesResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.invites));
}

@override
String toString() {
  final _this = this as AudioSiloAdminInvitesResponseDto;
  return 'AudioSiloAdminInvitesResponseDto(invites: ${_this.invites})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminInvitesResponseDtoCopyWith<$Res>  {
  factory $AudioSiloAdminInvitesResponseDtoCopyWith(AudioSiloAdminInvitesResponseDto value, $Res Function(AudioSiloAdminInvitesResponseDto) _then) = _$AudioSiloAdminInvitesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'invites') List<AudioSiloAdminInviteDto> invites
});




}
/// @nodoc
class _$AudioSiloAdminInvitesResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminInvitesResponseDtoCopyWith<$Res> {
  _$AudioSiloAdminInvitesResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminInvitesResponseDto _self;
  final $Res Function(AudioSiloAdminInvitesResponseDto) _then;

/// Create a copy of AudioSiloAdminInvitesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invites = null,}) {
  return _then(AudioSiloAdminInvitesResponseDto(
invites: null == invites ? _self.invites : invites // ignore: cast_nullable_to_non_nullable
as List<AudioSiloAdminInviteDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAdminInvitesResponseDto].
extension AudioSiloAdminInvitesResponseDtoPatterns on AudioSiloAdminInvitesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminInvitesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminInvitesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminInvitesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminInvitesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminInvitesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminInvitesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'invites')  List<AudioSiloAdminInviteDto> invites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminInvitesResponseDto() when $default != null:
return $default(_that.invites);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'invites')  List<AudioSiloAdminInviteDto> invites)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminInvitesResponseDto():
return $default(_that.invites);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'invites')  List<AudioSiloAdminInviteDto> invites)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminInvitesResponseDto() when $default != null:
return $default(_that.invites);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminInvitesResponseDto implements AudioSiloAdminInvitesResponseDto {
  const _AudioSiloAdminInvitesResponseDto({@JsonKey(name: 'invites')  List<AudioSiloAdminInviteDto> invites = const <AudioSiloAdminInviteDto>[]}): _invites = invites;
  factory _AudioSiloAdminInvitesResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminInvitesResponseDtoFromJson(json);

 final  List<AudioSiloAdminInviteDto> _invites;
@override@JsonKey(name: 'invites') List<AudioSiloAdminInviteDto> get invites {
  if (_invites is EqualUnmodifiableListView) return _invites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_invites);
}


/// Create a copy of AudioSiloAdminInvitesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminInvitesResponseDtoCopyWith<_AudioSiloAdminInvitesResponseDto> get copyWith => __$AudioSiloAdminInvitesResponseDtoCopyWithImpl<_AudioSiloAdminInvitesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminInvitesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminInvitesResponseDto&&const DeepCollectionEquality().equals(other.invites, _invites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_invites));
}

@override
String toString() {
    return 'AudioSiloAdminInvitesResponseDto(invites: $invites)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminInvitesResponseDtoCopyWith<$Res> implements $AudioSiloAdminInvitesResponseDtoCopyWith<$Res> {
  factory _$AudioSiloAdminInvitesResponseDtoCopyWith(_AudioSiloAdminInvitesResponseDto value, $Res Function(_AudioSiloAdminInvitesResponseDto) _then) = __$AudioSiloAdminInvitesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'invites') List<AudioSiloAdminInviteDto> invites
});




}
/// @nodoc
class __$AudioSiloAdminInvitesResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminInvitesResponseDtoCopyWith<$Res> {
  __$AudioSiloAdminInvitesResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminInvitesResponseDto _self;
  final $Res Function(_AudioSiloAdminInvitesResponseDto) _then;

/// Create a copy of AudioSiloAdminInvitesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invites = null,}) {
  return _then(_AudioSiloAdminInvitesResponseDto(
invites: null == invites ? _self._invites : invites // ignore: cast_nullable_to_non_nullable
as List<AudioSiloAdminInviteDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminAuthCodeDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? get code;@JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? get token;@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? get userId;@JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? get label;@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? get maxUses;@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? get uses;@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? get usesRemaining;@JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic) int? get ttlDays;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? get expiresAt;@JsonKey(name: 'auth_code') AudioSiloAdminAuthCodeDto? get authCode;
/// Create a copy of AudioSiloAdminAuthCodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminAuthCodeDtoCopyWith<AudioSiloAdminAuthCodeDto> get copyWith => _$AudioSiloAdminAuthCodeDtoCopyWithImpl<AudioSiloAdminAuthCodeDto>(this as AudioSiloAdminAuthCodeDto, _$identity);

  /// Serializes this AudioSiloAdminAuthCodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminAuthCodeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminAuthCodeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.maxUses, _this.maxUses) || other.maxUses == _this.maxUses)&&(identical(other.uses, _this.uses) || other.uses == _this.uses)&&(identical(other.usesRemaining, _this.usesRemaining) || other.usesRemaining == _this.usesRemaining)&&(identical(other.ttlDays, _this.ttlDays) || other.ttlDays == _this.ttlDays)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.authCode, _this.authCode) || other.authCode == _this.authCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminAuthCodeDto;
  return Object.hash(runtimeType,_this.id,_this.code,_this.token,_this.userId,_this.label,_this.maxUses,_this.uses,_this.usesRemaining,_this.ttlDays,_this.createdAt,_this.expiresAt,_this.authCode);
}

@override
String toString() {
  final _this = this as AudioSiloAdminAuthCodeDto;
  return 'AudioSiloAdminAuthCodeDto(id: ${_this.id}, code: ${_this.code}, token: ${_this.token}, userId: ${_this.userId}, label: ${_this.label}, maxUses: ${_this.maxUses}, uses: ${_this.uses}, usesRemaining: ${_this.usesRemaining}, ttlDays: ${_this.ttlDays}, createdAt: ${_this.createdAt}, expiresAt: ${_this.expiresAt}, authCode: ${_this.authCode})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminAuthCodeDtoCopyWith<$Res>  {
  factory $AudioSiloAdminAuthCodeDtoCopyWith(AudioSiloAdminAuthCodeDto value, $Res Function(AudioSiloAdminAuthCodeDto) _then) = _$AudioSiloAdminAuthCodeDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? code,@JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? userId,@JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? label,@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? maxUses,@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? uses,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic) int? ttlDays,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt,@JsonKey(name: 'auth_code') AudioSiloAdminAuthCodeDto? authCode
});


$AudioSiloAdminAuthCodeDtoCopyWith<$Res>? get authCode;

}
/// @nodoc
class _$AudioSiloAdminAuthCodeDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminAuthCodeDtoCopyWith<$Res> {
  _$AudioSiloAdminAuthCodeDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminAuthCodeDto _self;
  final $Res Function(AudioSiloAdminAuthCodeDto) _then;

/// Create a copy of AudioSiloAdminAuthCodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? token = freezed,Object? userId = freezed,Object? label = freezed,Object? maxUses = freezed,Object? uses = freezed,Object? usesRemaining = freezed,Object? ttlDays = freezed,Object? createdAt = freezed,Object? expiresAt = freezed,Object? authCode = freezed,}) {
  return _then(AudioSiloAdminAuthCodeDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,maxUses: freezed == maxUses ? _self.maxUses : maxUses // ignore: cast_nullable_to_non_nullable
as int?,uses: freezed == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,ttlDays: freezed == ttlDays ? _self.ttlDays : ttlDays // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,authCode: freezed == authCode ? _self.authCode : authCode // ignore: cast_nullable_to_non_nullable
as AudioSiloAdminAuthCodeDto?,
  ));
}
/// Create a copy of AudioSiloAdminAuthCodeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAdminAuthCodeDtoCopyWith<$Res>? get authCode {
    if (_self.authCode == null) {
    return null;
  }

  return $AudioSiloAdminAuthCodeDtoCopyWith<$Res>(_self.authCode!, (value) {
    return _then(_self.copyWith(authCode: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloAdminAuthCodeDto].
extension AudioSiloAdminAuthCodeDtoPatterns on AudioSiloAdminAuthCodeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminAuthCodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminAuthCodeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminAuthCodeDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminAuthCodeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminAuthCodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminAuthCodeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString)  String? code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(name: 'label', fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic)  int? maxUses, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic)  int? uses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic)  int? ttlDays, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt, @JsonKey(name: 'auth_code')  AudioSiloAdminAuthCodeDto? authCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminAuthCodeDto() when $default != null:
return $default(_that.id,_that.code,_that.token,_that.userId,_that.label,_that.maxUses,_that.uses,_that.usesRemaining,_that.ttlDays,_that.createdAt,_that.expiresAt,_that.authCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString)  String? code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(name: 'label', fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic)  int? maxUses, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic)  int? uses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic)  int? ttlDays, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt, @JsonKey(name: 'auth_code')  AudioSiloAdminAuthCodeDto? authCode)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminAuthCodeDto():
return $default(_that.id,_that.code,_that.token,_that.userId,_that.label,_that.maxUses,_that.uses,_that.usesRemaining,_that.ttlDays,_that.createdAt,_that.expiresAt,_that.authCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString)  String? code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString)  String? token, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(name: 'label', fromJson: jsonNonEmptyString)  String? label, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic)  int? maxUses, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic)  int? uses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic)  int? usesRemaining, @JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic)  int? ttlDays, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString)  String? expiresAt, @JsonKey(name: 'auth_code')  AudioSiloAdminAuthCodeDto? authCode)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminAuthCodeDto() when $default != null:
return $default(_that.id,_that.code,_that.token,_that.userId,_that.label,_that.maxUses,_that.uses,_that.usesRemaining,_that.ttlDays,_that.createdAt,_that.expiresAt,_that.authCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminAuthCodeDto implements AudioSiloAdminAuthCodeDto {
  const _AudioSiloAdminAuthCodeDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'code', fromJson: jsonNonEmptyString) this.code, @JsonKey(name: 'token', fromJson: jsonNonEmptyString) this.token, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) this.userId, @JsonKey(name: 'label', fromJson: jsonNonEmptyString) this.label, @JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) this.maxUses, @JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) this.uses, @JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) this.usesRemaining, @JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic) this.ttlDays, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt, @JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) this.expiresAt, @JsonKey(name: 'auth_code') this.authCode});
  factory _AudioSiloAdminAuthCodeDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminAuthCodeDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'code', fromJson: jsonNonEmptyString) final  String? code;
@override@JsonKey(name: 'token', fromJson: jsonNonEmptyString) final  String? token;
@override@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) final  String? userId;
@override@JsonKey(name: 'label', fromJson: jsonNonEmptyString) final  String? label;
@override@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) final  int? maxUses;
@override@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) final  int? uses;
@override@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) final  int? usesRemaining;
@override@JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic) final  int? ttlDays;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;
@override@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) final  String? expiresAt;
@override@JsonKey(name: 'auth_code') final  AudioSiloAdminAuthCodeDto? authCode;

/// Create a copy of AudioSiloAdminAuthCodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminAuthCodeDtoCopyWith<_AudioSiloAdminAuthCodeDto> get copyWith => __$AudioSiloAdminAuthCodeDtoCopyWithImpl<_AudioSiloAdminAuthCodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminAuthCodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminAuthCodeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.token, token) || other.token == token)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.label, label) || other.label == label)&&(identical(other.maxUses, maxUses) || other.maxUses == maxUses)&&(identical(other.uses, uses) || other.uses == uses)&&(identical(other.usesRemaining, usesRemaining) || other.usesRemaining == usesRemaining)&&(identical(other.ttlDays, ttlDays) || other.ttlDays == ttlDays)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.authCode, authCode) || other.authCode == authCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,token,userId,label,maxUses,uses,usesRemaining,ttlDays,createdAt,expiresAt,authCode);
}

@override
String toString() {
    return 'AudioSiloAdminAuthCodeDto(id: $id, code: $code, token: $token, userId: $userId, label: $label, maxUses: $maxUses, uses: $uses, usesRemaining: $usesRemaining, ttlDays: $ttlDays, createdAt: $createdAt, expiresAt: $expiresAt, authCode: $authCode)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminAuthCodeDtoCopyWith<$Res> implements $AudioSiloAdminAuthCodeDtoCopyWith<$Res> {
  factory _$AudioSiloAdminAuthCodeDtoCopyWith(_AudioSiloAdminAuthCodeDto value, $Res Function(_AudioSiloAdminAuthCodeDto) _then) = __$AudioSiloAdminAuthCodeDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'code', fromJson: jsonNonEmptyString) String? code,@JsonKey(name: 'token', fromJson: jsonNonEmptyString) String? token,@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? userId,@JsonKey(name: 'label', fromJson: jsonNonEmptyString) String? label,@JsonKey(name: 'max_uses', fromJson: jsonIntFromDynamic) int? maxUses,@JsonKey(name: 'uses', fromJson: jsonIntFromDynamic) int? uses,@JsonKey(name: 'uses_remaining', fromJson: jsonIntFromDynamic) int? usesRemaining,@JsonKey(name: 'ttl_days', fromJson: jsonIntFromDynamic) int? ttlDays,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,@JsonKey(name: 'expires_at', fromJson: jsonNonEmptyString) String? expiresAt,@JsonKey(name: 'auth_code') AudioSiloAdminAuthCodeDto? authCode
});


@override $AudioSiloAdminAuthCodeDtoCopyWith<$Res>? get authCode;

}
/// @nodoc
class __$AudioSiloAdminAuthCodeDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminAuthCodeDtoCopyWith<$Res> {
  __$AudioSiloAdminAuthCodeDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminAuthCodeDto _self;
  final $Res Function(_AudioSiloAdminAuthCodeDto) _then;

/// Create a copy of AudioSiloAdminAuthCodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? token = freezed,Object? userId = freezed,Object? label = freezed,Object? maxUses = freezed,Object? uses = freezed,Object? usesRemaining = freezed,Object? ttlDays = freezed,Object? createdAt = freezed,Object? expiresAt = freezed,Object? authCode = freezed,}) {
  return _then(_AudioSiloAdminAuthCodeDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,maxUses: freezed == maxUses ? _self.maxUses : maxUses // ignore: cast_nullable_to_non_nullable
as int?,uses: freezed == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,ttlDays: freezed == ttlDays ? _self.ttlDays : ttlDays // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,authCode: freezed == authCode ? _self.authCode : authCode // ignore: cast_nullable_to_non_nullable
as AudioSiloAdminAuthCodeDto?,
  ));
}

/// Create a copy of AudioSiloAdminAuthCodeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAdminAuthCodeDtoCopyWith<$Res>? get authCode {
    if (_self.authCode == null) {
    return null;
  }

  return $AudioSiloAdminAuthCodeDtoCopyWith<$Res>(_self.authCode!, (value) {
    return _then(_self.copyWith(authCode: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloSystemInfoDto {

@JsonKey(name: 'version', fromJson: jsonNonEmptyString) String? get version;@JsonKey(name: 'commit', fromJson: jsonNonEmptyString) String? get commit;@JsonKey(name: 'build_date', fromJson: jsonNonEmptyString) String? get buildDate;@JsonKey(name: 'go_version', fromJson: jsonNonEmptyString) String? get goVersion;@JsonKey(name: 'os', fromJson: jsonNonEmptyString) String? get os;@JsonKey(name: 'arch', fromJson: jsonNonEmptyString) String? get arch;@JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic) int? get uptimeSeconds;@JsonKey(name: 'uptime', fromJson: jsonNonEmptyString) String? get uptime;@JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString) String? get dataDir;@JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic) int? get dbSizeBytes;@JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic) int? get cacheSizeBytes;@JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic) int? get librariesCount;@JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic) int? get booksCount;@JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic) int? get usersCount;
/// Create a copy of AudioSiloSystemInfoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSystemInfoDtoCopyWith<AudioSiloSystemInfoDto> get copyWith => _$AudioSiloSystemInfoDtoCopyWithImpl<AudioSiloSystemInfoDto>(this as AudioSiloSystemInfoDto, _$identity);

  /// Serializes this AudioSiloSystemInfoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSystemInfoDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSystemInfoDto&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.commit, _this.commit) || other.commit == _this.commit)&&(identical(other.buildDate, _this.buildDate) || other.buildDate == _this.buildDate)&&(identical(other.goVersion, _this.goVersion) || other.goVersion == _this.goVersion)&&(identical(other.os, _this.os) || other.os == _this.os)&&(identical(other.arch, _this.arch) || other.arch == _this.arch)&&(identical(other.uptimeSeconds, _this.uptimeSeconds) || other.uptimeSeconds == _this.uptimeSeconds)&&(identical(other.uptime, _this.uptime) || other.uptime == _this.uptime)&&(identical(other.dataDir, _this.dataDir) || other.dataDir == _this.dataDir)&&(identical(other.dbSizeBytes, _this.dbSizeBytes) || other.dbSizeBytes == _this.dbSizeBytes)&&(identical(other.cacheSizeBytes, _this.cacheSizeBytes) || other.cacheSizeBytes == _this.cacheSizeBytes)&&(identical(other.librariesCount, _this.librariesCount) || other.librariesCount == _this.librariesCount)&&(identical(other.booksCount, _this.booksCount) || other.booksCount == _this.booksCount)&&(identical(other.usersCount, _this.usersCount) || other.usersCount == _this.usersCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSystemInfoDto;
  return Object.hash(runtimeType,_this.version,_this.commit,_this.buildDate,_this.goVersion,_this.os,_this.arch,_this.uptimeSeconds,_this.uptime,_this.dataDir,_this.dbSizeBytes,_this.cacheSizeBytes,_this.librariesCount,_this.booksCount,_this.usersCount);
}

@override
String toString() {
  final _this = this as AudioSiloSystemInfoDto;
  return 'AudioSiloSystemInfoDto(version: ${_this.version}, commit: ${_this.commit}, buildDate: ${_this.buildDate}, goVersion: ${_this.goVersion}, os: ${_this.os}, arch: ${_this.arch}, uptimeSeconds: ${_this.uptimeSeconds}, uptime: ${_this.uptime}, dataDir: ${_this.dataDir}, dbSizeBytes: ${_this.dbSizeBytes}, cacheSizeBytes: ${_this.cacheSizeBytes}, librariesCount: ${_this.librariesCount}, booksCount: ${_this.booksCount}, usersCount: ${_this.usersCount})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSystemInfoDtoCopyWith<$Res>  {
  factory $AudioSiloSystemInfoDtoCopyWith(AudioSiloSystemInfoDto value, $Res Function(AudioSiloSystemInfoDto) _then) = _$AudioSiloSystemInfoDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'version', fromJson: jsonNonEmptyString) String? version,@JsonKey(name: 'commit', fromJson: jsonNonEmptyString) String? commit,@JsonKey(name: 'build_date', fromJson: jsonNonEmptyString) String? buildDate,@JsonKey(name: 'go_version', fromJson: jsonNonEmptyString) String? goVersion,@JsonKey(name: 'os', fromJson: jsonNonEmptyString) String? os,@JsonKey(name: 'arch', fromJson: jsonNonEmptyString) String? arch,@JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic) int? uptimeSeconds,@JsonKey(name: 'uptime', fromJson: jsonNonEmptyString) String? uptime,@JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString) String? dataDir,@JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic) int? dbSizeBytes,@JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic) int? cacheSizeBytes,@JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic) int? librariesCount,@JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic) int? booksCount,@JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic) int? usersCount
});




}
/// @nodoc
class _$AudioSiloSystemInfoDtoCopyWithImpl<$Res>
    implements $AudioSiloSystemInfoDtoCopyWith<$Res> {
  _$AudioSiloSystemInfoDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSystemInfoDto _self;
  final $Res Function(AudioSiloSystemInfoDto) _then;

/// Create a copy of AudioSiloSystemInfoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = freezed,Object? commit = freezed,Object? buildDate = freezed,Object? goVersion = freezed,Object? os = freezed,Object? arch = freezed,Object? uptimeSeconds = freezed,Object? uptime = freezed,Object? dataDir = freezed,Object? dbSizeBytes = freezed,Object? cacheSizeBytes = freezed,Object? librariesCount = freezed,Object? booksCount = freezed,Object? usersCount = freezed,}) {
  return _then(AudioSiloSystemInfoDto(
version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,commit: freezed == commit ? _self.commit : commit // ignore: cast_nullable_to_non_nullable
as String?,buildDate: freezed == buildDate ? _self.buildDate : buildDate // ignore: cast_nullable_to_non_nullable
as String?,goVersion: freezed == goVersion ? _self.goVersion : goVersion // ignore: cast_nullable_to_non_nullable
as String?,os: freezed == os ? _self.os : os // ignore: cast_nullable_to_non_nullable
as String?,arch: freezed == arch ? _self.arch : arch // ignore: cast_nullable_to_non_nullable
as String?,uptimeSeconds: freezed == uptimeSeconds ? _self.uptimeSeconds : uptimeSeconds // ignore: cast_nullable_to_non_nullable
as int?,uptime: freezed == uptime ? _self.uptime : uptime // ignore: cast_nullable_to_non_nullable
as String?,dataDir: freezed == dataDir ? _self.dataDir : dataDir // ignore: cast_nullable_to_non_nullable
as String?,dbSizeBytes: freezed == dbSizeBytes ? _self.dbSizeBytes : dbSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,cacheSizeBytes: freezed == cacheSizeBytes ? _self.cacheSizeBytes : cacheSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,librariesCount: freezed == librariesCount ? _self.librariesCount : librariesCount // ignore: cast_nullable_to_non_nullable
as int?,booksCount: freezed == booksCount ? _self.booksCount : booksCount // ignore: cast_nullable_to_non_nullable
as int?,usersCount: freezed == usersCount ? _self.usersCount : usersCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSystemInfoDto].
extension AudioSiloSystemInfoDtoPatterns on AudioSiloSystemInfoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSystemInfoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSystemInfoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSystemInfoDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSystemInfoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSystemInfoDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSystemInfoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'version', fromJson: jsonNonEmptyString)  String? version, @JsonKey(name: 'commit', fromJson: jsonNonEmptyString)  String? commit, @JsonKey(name: 'build_date', fromJson: jsonNonEmptyString)  String? buildDate, @JsonKey(name: 'go_version', fromJson: jsonNonEmptyString)  String? goVersion, @JsonKey(name: 'os', fromJson: jsonNonEmptyString)  String? os, @JsonKey(name: 'arch', fromJson: jsonNonEmptyString)  String? arch, @JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic)  int? uptimeSeconds, @JsonKey(name: 'uptime', fromJson: jsonNonEmptyString)  String? uptime, @JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString)  String? dataDir, @JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic)  int? dbSizeBytes, @JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic)  int? cacheSizeBytes, @JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic)  int? librariesCount, @JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic)  int? booksCount, @JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic)  int? usersCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSystemInfoDto() when $default != null:
return $default(_that.version,_that.commit,_that.buildDate,_that.goVersion,_that.os,_that.arch,_that.uptimeSeconds,_that.uptime,_that.dataDir,_that.dbSizeBytes,_that.cacheSizeBytes,_that.librariesCount,_that.booksCount,_that.usersCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'version', fromJson: jsonNonEmptyString)  String? version, @JsonKey(name: 'commit', fromJson: jsonNonEmptyString)  String? commit, @JsonKey(name: 'build_date', fromJson: jsonNonEmptyString)  String? buildDate, @JsonKey(name: 'go_version', fromJson: jsonNonEmptyString)  String? goVersion, @JsonKey(name: 'os', fromJson: jsonNonEmptyString)  String? os, @JsonKey(name: 'arch', fromJson: jsonNonEmptyString)  String? arch, @JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic)  int? uptimeSeconds, @JsonKey(name: 'uptime', fromJson: jsonNonEmptyString)  String? uptime, @JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString)  String? dataDir, @JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic)  int? dbSizeBytes, @JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic)  int? cacheSizeBytes, @JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic)  int? librariesCount, @JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic)  int? booksCount, @JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic)  int? usersCount)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSystemInfoDto():
return $default(_that.version,_that.commit,_that.buildDate,_that.goVersion,_that.os,_that.arch,_that.uptimeSeconds,_that.uptime,_that.dataDir,_that.dbSizeBytes,_that.cacheSizeBytes,_that.librariesCount,_that.booksCount,_that.usersCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'version', fromJson: jsonNonEmptyString)  String? version, @JsonKey(name: 'commit', fromJson: jsonNonEmptyString)  String? commit, @JsonKey(name: 'build_date', fromJson: jsonNonEmptyString)  String? buildDate, @JsonKey(name: 'go_version', fromJson: jsonNonEmptyString)  String? goVersion, @JsonKey(name: 'os', fromJson: jsonNonEmptyString)  String? os, @JsonKey(name: 'arch', fromJson: jsonNonEmptyString)  String? arch, @JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic)  int? uptimeSeconds, @JsonKey(name: 'uptime', fromJson: jsonNonEmptyString)  String? uptime, @JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString)  String? dataDir, @JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic)  int? dbSizeBytes, @JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic)  int? cacheSizeBytes, @JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic)  int? librariesCount, @JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic)  int? booksCount, @JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic)  int? usersCount)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSystemInfoDto() when $default != null:
return $default(_that.version,_that.commit,_that.buildDate,_that.goVersion,_that.os,_that.arch,_that.uptimeSeconds,_that.uptime,_that.dataDir,_that.dbSizeBytes,_that.cacheSizeBytes,_that.librariesCount,_that.booksCount,_that.usersCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSystemInfoDto implements AudioSiloSystemInfoDto {
  const _AudioSiloSystemInfoDto({@JsonKey(name: 'version', fromJson: jsonNonEmptyString) this.version, @JsonKey(name: 'commit', fromJson: jsonNonEmptyString) this.commit, @JsonKey(name: 'build_date', fromJson: jsonNonEmptyString) this.buildDate, @JsonKey(name: 'go_version', fromJson: jsonNonEmptyString) this.goVersion, @JsonKey(name: 'os', fromJson: jsonNonEmptyString) this.os, @JsonKey(name: 'arch', fromJson: jsonNonEmptyString) this.arch, @JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic) this.uptimeSeconds, @JsonKey(name: 'uptime', fromJson: jsonNonEmptyString) this.uptime, @JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString) this.dataDir, @JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic) this.dbSizeBytes, @JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic) this.cacheSizeBytes, @JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic) this.librariesCount, @JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic) this.booksCount, @JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic) this.usersCount});
  factory _AudioSiloSystemInfoDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSystemInfoDtoFromJson(json);

@override@JsonKey(name: 'version', fromJson: jsonNonEmptyString) final  String? version;
@override@JsonKey(name: 'commit', fromJson: jsonNonEmptyString) final  String? commit;
@override@JsonKey(name: 'build_date', fromJson: jsonNonEmptyString) final  String? buildDate;
@override@JsonKey(name: 'go_version', fromJson: jsonNonEmptyString) final  String? goVersion;
@override@JsonKey(name: 'os', fromJson: jsonNonEmptyString) final  String? os;
@override@JsonKey(name: 'arch', fromJson: jsonNonEmptyString) final  String? arch;
@override@JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic) final  int? uptimeSeconds;
@override@JsonKey(name: 'uptime', fromJson: jsonNonEmptyString) final  String? uptime;
@override@JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString) final  String? dataDir;
@override@JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic) final  int? dbSizeBytes;
@override@JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic) final  int? cacheSizeBytes;
@override@JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic) final  int? librariesCount;
@override@JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic) final  int? booksCount;
@override@JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic) final  int? usersCount;

/// Create a copy of AudioSiloSystemInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSystemInfoDtoCopyWith<_AudioSiloSystemInfoDto> get copyWith => __$AudioSiloSystemInfoDtoCopyWithImpl<_AudioSiloSystemInfoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSystemInfoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSystemInfoDto&&(identical(other.version, version) || other.version == version)&&(identical(other.commit, commit) || other.commit == commit)&&(identical(other.buildDate, buildDate) || other.buildDate == buildDate)&&(identical(other.goVersion, goVersion) || other.goVersion == goVersion)&&(identical(other.os, os) || other.os == os)&&(identical(other.arch, arch) || other.arch == arch)&&(identical(other.uptimeSeconds, uptimeSeconds) || other.uptimeSeconds == uptimeSeconds)&&(identical(other.uptime, uptime) || other.uptime == uptime)&&(identical(other.dataDir, dataDir) || other.dataDir == dataDir)&&(identical(other.dbSizeBytes, dbSizeBytes) || other.dbSizeBytes == dbSizeBytes)&&(identical(other.cacheSizeBytes, cacheSizeBytes) || other.cacheSizeBytes == cacheSizeBytes)&&(identical(other.librariesCount, librariesCount) || other.librariesCount == librariesCount)&&(identical(other.booksCount, booksCount) || other.booksCount == booksCount)&&(identical(other.usersCount, usersCount) || other.usersCount == usersCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,commit,buildDate,goVersion,os,arch,uptimeSeconds,uptime,dataDir,dbSizeBytes,cacheSizeBytes,librariesCount,booksCount,usersCount);
}

@override
String toString() {
    return 'AudioSiloSystemInfoDto(version: $version, commit: $commit, buildDate: $buildDate, goVersion: $goVersion, os: $os, arch: $arch, uptimeSeconds: $uptimeSeconds, uptime: $uptime, dataDir: $dataDir, dbSizeBytes: $dbSizeBytes, cacheSizeBytes: $cacheSizeBytes, librariesCount: $librariesCount, booksCount: $booksCount, usersCount: $usersCount)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSystemInfoDtoCopyWith<$Res> implements $AudioSiloSystemInfoDtoCopyWith<$Res> {
  factory _$AudioSiloSystemInfoDtoCopyWith(_AudioSiloSystemInfoDto value, $Res Function(_AudioSiloSystemInfoDto) _then) = __$AudioSiloSystemInfoDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'version', fromJson: jsonNonEmptyString) String? version,@JsonKey(name: 'commit', fromJson: jsonNonEmptyString) String? commit,@JsonKey(name: 'build_date', fromJson: jsonNonEmptyString) String? buildDate,@JsonKey(name: 'go_version', fromJson: jsonNonEmptyString) String? goVersion,@JsonKey(name: 'os', fromJson: jsonNonEmptyString) String? os,@JsonKey(name: 'arch', fromJson: jsonNonEmptyString) String? arch,@JsonKey(name: 'uptime_seconds', fromJson: jsonIntFromDynamic) int? uptimeSeconds,@JsonKey(name: 'uptime', fromJson: jsonNonEmptyString) String? uptime,@JsonKey(name: 'data_dir', fromJson: jsonNonEmptyString) String? dataDir,@JsonKey(name: 'db_size_bytes', fromJson: jsonIntFromDynamic) int? dbSizeBytes,@JsonKey(name: 'cache_size_bytes', fromJson: jsonIntFromDynamic) int? cacheSizeBytes,@JsonKey(name: 'libraries_count', fromJson: jsonIntFromDynamic) int? librariesCount,@JsonKey(name: 'books_count', fromJson: jsonIntFromDynamic) int? booksCount,@JsonKey(name: 'users_count', fromJson: jsonIntFromDynamic) int? usersCount
});




}
/// @nodoc
class __$AudioSiloSystemInfoDtoCopyWithImpl<$Res>
    implements _$AudioSiloSystemInfoDtoCopyWith<$Res> {
  __$AudioSiloSystemInfoDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSystemInfoDto _self;
  final $Res Function(_AudioSiloSystemInfoDto) _then;

/// Create a copy of AudioSiloSystemInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = freezed,Object? commit = freezed,Object? buildDate = freezed,Object? goVersion = freezed,Object? os = freezed,Object? arch = freezed,Object? uptimeSeconds = freezed,Object? uptime = freezed,Object? dataDir = freezed,Object? dbSizeBytes = freezed,Object? cacheSizeBytes = freezed,Object? librariesCount = freezed,Object? booksCount = freezed,Object? usersCount = freezed,}) {
  return _then(_AudioSiloSystemInfoDto(
version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,commit: freezed == commit ? _self.commit : commit // ignore: cast_nullable_to_non_nullable
as String?,buildDate: freezed == buildDate ? _self.buildDate : buildDate // ignore: cast_nullable_to_non_nullable
as String?,goVersion: freezed == goVersion ? _self.goVersion : goVersion // ignore: cast_nullable_to_non_nullable
as String?,os: freezed == os ? _self.os : os // ignore: cast_nullable_to_non_nullable
as String?,arch: freezed == arch ? _self.arch : arch // ignore: cast_nullable_to_non_nullable
as String?,uptimeSeconds: freezed == uptimeSeconds ? _self.uptimeSeconds : uptimeSeconds // ignore: cast_nullable_to_non_nullable
as int?,uptime: freezed == uptime ? _self.uptime : uptime // ignore: cast_nullable_to_non_nullable
as String?,dataDir: freezed == dataDir ? _self.dataDir : dataDir // ignore: cast_nullable_to_non_nullable
as String?,dbSizeBytes: freezed == dbSizeBytes ? _self.dbSizeBytes : dbSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,cacheSizeBytes: freezed == cacheSizeBytes ? _self.cacheSizeBytes : cacheSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,librariesCount: freezed == librariesCount ? _self.librariesCount : librariesCount // ignore: cast_nullable_to_non_nullable
as int?,booksCount: freezed == booksCount ? _self.booksCount : booksCount // ignore: cast_nullable_to_non_nullable
as int?,usersCount: freezed == usersCount ? _self.usersCount : usersCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloUpdateStatusDto {

@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString) String? get currentVersion;@JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString) String? get latestVersion;@JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic) bool? get updateAvailable;@JsonKey(name: 'release_url', fromJson: jsonNonEmptyString) String? get releaseUrl;@JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic) String? get releaseNotes;@JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString) String? get checkedAt;@JsonKey(name: 'channel', fromJson: jsonNonEmptyString) String? get channel;@JsonKey(name: 'error', fromJson: jsonNonEmptyString) String? get error;
/// Create a copy of AudioSiloUpdateStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloUpdateStatusDtoCopyWith<AudioSiloUpdateStatusDto> get copyWith => _$AudioSiloUpdateStatusDtoCopyWithImpl<AudioSiloUpdateStatusDto>(this as AudioSiloUpdateStatusDto, _$identity);

  /// Serializes this AudioSiloUpdateStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloUpdateStatusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloUpdateStatusDto&&(identical(other.currentVersion, _this.currentVersion) || other.currentVersion == _this.currentVersion)&&(identical(other.latestVersion, _this.latestVersion) || other.latestVersion == _this.latestVersion)&&(identical(other.updateAvailable, _this.updateAvailable) || other.updateAvailable == _this.updateAvailable)&&(identical(other.releaseUrl, _this.releaseUrl) || other.releaseUrl == _this.releaseUrl)&&(identical(other.releaseNotes, _this.releaseNotes) || other.releaseNotes == _this.releaseNotes)&&(identical(other.checkedAt, _this.checkedAt) || other.checkedAt == _this.checkedAt)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloUpdateStatusDto;
  return Object.hash(runtimeType,_this.currentVersion,_this.latestVersion,_this.updateAvailable,_this.releaseUrl,_this.releaseNotes,_this.checkedAt,_this.channel,_this.error);
}

@override
String toString() {
  final _this = this as AudioSiloUpdateStatusDto;
  return 'AudioSiloUpdateStatusDto(currentVersion: ${_this.currentVersion}, latestVersion: ${_this.latestVersion}, updateAvailable: ${_this.updateAvailable}, releaseUrl: ${_this.releaseUrl}, releaseNotes: ${_this.releaseNotes}, checkedAt: ${_this.checkedAt}, channel: ${_this.channel}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $AudioSiloUpdateStatusDtoCopyWith<$Res>  {
  factory $AudioSiloUpdateStatusDtoCopyWith(AudioSiloUpdateStatusDto value, $Res Function(AudioSiloUpdateStatusDto) _then) = _$AudioSiloUpdateStatusDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString) String? currentVersion,@JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString) String? latestVersion,@JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic) bool? updateAvailable,@JsonKey(name: 'release_url', fromJson: jsonNonEmptyString) String? releaseUrl,@JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic) String? releaseNotes,@JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString) String? checkedAt,@JsonKey(name: 'channel', fromJson: jsonNonEmptyString) String? channel,@JsonKey(name: 'error', fromJson: jsonNonEmptyString) String? error
});




}
/// @nodoc
class _$AudioSiloUpdateStatusDtoCopyWithImpl<$Res>
    implements $AudioSiloUpdateStatusDtoCopyWith<$Res> {
  _$AudioSiloUpdateStatusDtoCopyWithImpl(this._self, this._then);

  final AudioSiloUpdateStatusDto _self;
  final $Res Function(AudioSiloUpdateStatusDto) _then;

/// Create a copy of AudioSiloUpdateStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentVersion = freezed,Object? latestVersion = freezed,Object? updateAvailable = freezed,Object? releaseUrl = freezed,Object? releaseNotes = freezed,Object? checkedAt = freezed,Object? channel = freezed,Object? error = freezed,}) {
  return _then(AudioSiloUpdateStatusDto(
currentVersion: freezed == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String?,latestVersion: freezed == latestVersion ? _self.latestVersion : latestVersion // ignore: cast_nullable_to_non_nullable
as String?,updateAvailable: freezed == updateAvailable ? _self.updateAvailable : updateAvailable // ignore: cast_nullable_to_non_nullable
as bool?,releaseUrl: freezed == releaseUrl ? _self.releaseUrl : releaseUrl // ignore: cast_nullable_to_non_nullable
as String?,releaseNotes: freezed == releaseNotes ? _self.releaseNotes : releaseNotes // ignore: cast_nullable_to_non_nullable
as String?,checkedAt: freezed == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as String?,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloUpdateStatusDto].
extension AudioSiloUpdateStatusDtoPatterns on AudioSiloUpdateStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloUpdateStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloUpdateStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloUpdateStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpdateStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloUpdateStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpdateStatusDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString)  String? currentVersion, @JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString)  String? latestVersion, @JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic)  bool? updateAvailable, @JsonKey(name: 'release_url', fromJson: jsonNonEmptyString)  String? releaseUrl, @JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic)  String? releaseNotes, @JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString)  String? checkedAt, @JsonKey(name: 'channel', fromJson: jsonNonEmptyString)  String? channel, @JsonKey(name: 'error', fromJson: jsonNonEmptyString)  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloUpdateStatusDto() when $default != null:
return $default(_that.currentVersion,_that.latestVersion,_that.updateAvailable,_that.releaseUrl,_that.releaseNotes,_that.checkedAt,_that.channel,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString)  String? currentVersion, @JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString)  String? latestVersion, @JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic)  bool? updateAvailable, @JsonKey(name: 'release_url', fromJson: jsonNonEmptyString)  String? releaseUrl, @JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic)  String? releaseNotes, @JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString)  String? checkedAt, @JsonKey(name: 'channel', fromJson: jsonNonEmptyString)  String? channel, @JsonKey(name: 'error', fromJson: jsonNonEmptyString)  String? error)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpdateStatusDto():
return $default(_that.currentVersion,_that.latestVersion,_that.updateAvailable,_that.releaseUrl,_that.releaseNotes,_that.checkedAt,_that.channel,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString)  String? currentVersion, @JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString)  String? latestVersion, @JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic)  bool? updateAvailable, @JsonKey(name: 'release_url', fromJson: jsonNonEmptyString)  String? releaseUrl, @JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic)  String? releaseNotes, @JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString)  String? checkedAt, @JsonKey(name: 'channel', fromJson: jsonNonEmptyString)  String? channel, @JsonKey(name: 'error', fromJson: jsonNonEmptyString)  String? error)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpdateStatusDto() when $default != null:
return $default(_that.currentVersion,_that.latestVersion,_that.updateAvailable,_that.releaseUrl,_that.releaseNotes,_that.checkedAt,_that.channel,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloUpdateStatusDto implements AudioSiloUpdateStatusDto {
  const _AudioSiloUpdateStatusDto({@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString) this.currentVersion, @JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString) this.latestVersion, @JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic) this.updateAvailable, @JsonKey(name: 'release_url', fromJson: jsonNonEmptyString) this.releaseUrl, @JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic) this.releaseNotes, @JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString) this.checkedAt, @JsonKey(name: 'channel', fromJson: jsonNonEmptyString) this.channel, @JsonKey(name: 'error', fromJson: jsonNonEmptyString) this.error});
  factory _AudioSiloUpdateStatusDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpdateStatusDtoFromJson(json);

@override@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString) final  String? currentVersion;
@override@JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString) final  String? latestVersion;
@override@JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic) final  bool? updateAvailable;
@override@JsonKey(name: 'release_url', fromJson: jsonNonEmptyString) final  String? releaseUrl;
@override@JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic) final  String? releaseNotes;
@override@JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString) final  String? checkedAt;
@override@JsonKey(name: 'channel', fromJson: jsonNonEmptyString) final  String? channel;
@override@JsonKey(name: 'error', fromJson: jsonNonEmptyString) final  String? error;

/// Create a copy of AudioSiloUpdateStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloUpdateStatusDtoCopyWith<_AudioSiloUpdateStatusDto> get copyWith => __$AudioSiloUpdateStatusDtoCopyWithImpl<_AudioSiloUpdateStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloUpdateStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloUpdateStatusDto&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.latestVersion, latestVersion) || other.latestVersion == latestVersion)&&(identical(other.updateAvailable, updateAvailable) || other.updateAvailable == updateAvailable)&&(identical(other.releaseUrl, releaseUrl) || other.releaseUrl == releaseUrl)&&(identical(other.releaseNotes, releaseNotes) || other.releaseNotes == releaseNotes)&&(identical(other.checkedAt, checkedAt) || other.checkedAt == checkedAt)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentVersion,latestVersion,updateAvailable,releaseUrl,releaseNotes,checkedAt,channel,error);
}

@override
String toString() {
    return 'AudioSiloUpdateStatusDto(currentVersion: $currentVersion, latestVersion: $latestVersion, updateAvailable: $updateAvailable, releaseUrl: $releaseUrl, releaseNotes: $releaseNotes, checkedAt: $checkedAt, channel: $channel, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloUpdateStatusDtoCopyWith<$Res> implements $AudioSiloUpdateStatusDtoCopyWith<$Res> {
  factory _$AudioSiloUpdateStatusDtoCopyWith(_AudioSiloUpdateStatusDto value, $Res Function(_AudioSiloUpdateStatusDto) _then) = __$AudioSiloUpdateStatusDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_version', fromJson: jsonNonEmptyString) String? currentVersion,@JsonKey(name: 'latest_version', fromJson: jsonNonEmptyString) String? latestVersion,@JsonKey(name: 'update_available', fromJson: jsonBoolFromDynamic) bool? updateAvailable,@JsonKey(name: 'release_url', fromJson: jsonNonEmptyString) String? releaseUrl,@JsonKey(name: 'release_notes', fromJson: jsonStringFromDynamic) String? releaseNotes,@JsonKey(name: 'checked_at', fromJson: jsonNonEmptyString) String? checkedAt,@JsonKey(name: 'channel', fromJson: jsonNonEmptyString) String? channel,@JsonKey(name: 'error', fromJson: jsonNonEmptyString) String? error
});




}
/// @nodoc
class __$AudioSiloUpdateStatusDtoCopyWithImpl<$Res>
    implements _$AudioSiloUpdateStatusDtoCopyWith<$Res> {
  __$AudioSiloUpdateStatusDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloUpdateStatusDto _self;
  final $Res Function(_AudioSiloUpdateStatusDto) _then;

/// Create a copy of AudioSiloUpdateStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentVersion = freezed,Object? latestVersion = freezed,Object? updateAvailable = freezed,Object? releaseUrl = freezed,Object? releaseNotes = freezed,Object? checkedAt = freezed,Object? channel = freezed,Object? error = freezed,}) {
  return _then(_AudioSiloUpdateStatusDto(
currentVersion: freezed == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String?,latestVersion: freezed == latestVersion ? _self.latestVersion : latestVersion // ignore: cast_nullable_to_non_nullable
as String?,updateAvailable: freezed == updateAvailable ? _self.updateAvailable : updateAvailable // ignore: cast_nullable_to_non_nullable
as bool?,releaseUrl: freezed == releaseUrl ? _self.releaseUrl : releaseUrl // ignore: cast_nullable_to_non_nullable
as String?,releaseNotes: freezed == releaseNotes ? _self.releaseNotes : releaseNotes // ignore: cast_nullable_to_non_nullable
as String?,checkedAt: freezed == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as String?,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloLogAttributeDto {

 String get key; String get value;
/// Create a copy of AudioSiloLogAttributeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloLogAttributeDtoCopyWith<AudioSiloLogAttributeDto> get copyWith => _$AudioSiloLogAttributeDtoCopyWithImpl<AudioSiloLogAttributeDto>(this as AudioSiloLogAttributeDto, _$identity);

  /// Serializes this AudioSiloLogAttributeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloLogAttributeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloLogAttributeDto&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloLogAttributeDto;
  return Object.hash(runtimeType,_this.key,_this.value);
}

@override
String toString() {
  final _this = this as AudioSiloLogAttributeDto;
  return 'AudioSiloLogAttributeDto(key: ${_this.key}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $AudioSiloLogAttributeDtoCopyWith<$Res>  {
  factory $AudioSiloLogAttributeDtoCopyWith(AudioSiloLogAttributeDto value, $Res Function(AudioSiloLogAttributeDto) _then) = _$AudioSiloLogAttributeDtoCopyWithImpl;
@useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class _$AudioSiloLogAttributeDtoCopyWithImpl<$Res>
    implements $AudioSiloLogAttributeDtoCopyWith<$Res> {
  _$AudioSiloLogAttributeDtoCopyWithImpl(this._self, this._then);

  final AudioSiloLogAttributeDto _self;
  final $Res Function(AudioSiloLogAttributeDto) _then;

/// Create a copy of AudioSiloLogAttributeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? value = null,}) {
  return _then(AudioSiloLogAttributeDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloLogAttributeDto].
extension AudioSiloLogAttributeDtoPatterns on AudioSiloLogAttributeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloLogAttributeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloLogAttributeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloLogAttributeDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLogAttributeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloLogAttributeDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLogAttributeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloLogAttributeDto() when $default != null:
return $default(_that.key,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String value)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLogAttributeDto():
return $default(_that.key,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String value)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLogAttributeDto() when $default != null:
return $default(_that.key,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloLogAttributeDto implements AudioSiloLogAttributeDto {
  const _AudioSiloLogAttributeDto({required this.key, required this.value});
  factory _AudioSiloLogAttributeDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLogAttributeDtoFromJson(json);

@override final  String key;
@override final  String value;

/// Create a copy of AudioSiloLogAttributeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloLogAttributeDtoCopyWith<_AudioSiloLogAttributeDto> get copyWith => __$AudioSiloLogAttributeDtoCopyWithImpl<_AudioSiloLogAttributeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloLogAttributeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloLogAttributeDto&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,value);
}

@override
String toString() {
    return 'AudioSiloLogAttributeDto(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloLogAttributeDtoCopyWith<$Res> implements $AudioSiloLogAttributeDtoCopyWith<$Res> {
  factory _$AudioSiloLogAttributeDtoCopyWith(_AudioSiloLogAttributeDto value, $Res Function(_AudioSiloLogAttributeDto) _then) = __$AudioSiloLogAttributeDtoCopyWithImpl;
@override @useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class __$AudioSiloLogAttributeDtoCopyWithImpl<$Res>
    implements _$AudioSiloLogAttributeDtoCopyWith<$Res> {
  __$AudioSiloLogAttributeDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloLogAttributeDto _self;
  final $Res Function(_AudioSiloLogAttributeDto) _then;

/// Create a copy of AudioSiloLogAttributeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,}) {
  return _then(_AudioSiloLogAttributeDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminLogEntryDto {

 int get seq; String get level; String get message; String get time; List<AudioSiloLogAttributeDto> get attrs;
/// Create a copy of AudioSiloAdminLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminLogEntryDtoCopyWith<AudioSiloAdminLogEntryDto> get copyWith => _$AudioSiloAdminLogEntryDtoCopyWithImpl<AudioSiloAdminLogEntryDto>(this as AudioSiloAdminLogEntryDto, _$identity);

  /// Serializes this AudioSiloAdminLogEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminLogEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminLogEntryDto&&(identical(other.seq, _this.seq) || other.seq == _this.seq)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.time, _this.time) || other.time == _this.time)&&const DeepCollectionEquality().equals(other.attrs, _this.attrs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminLogEntryDto;
  return Object.hash(runtimeType,_this.seq,_this.level,_this.message,_this.time,const DeepCollectionEquality().hash(_this.attrs));
}

@override
String toString() {
  final _this = this as AudioSiloAdminLogEntryDto;
  return 'AudioSiloAdminLogEntryDto(seq: ${_this.seq}, level: ${_this.level}, message: ${_this.message}, time: ${_this.time}, attrs: ${_this.attrs})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminLogEntryDtoCopyWith<$Res>  {
  factory $AudioSiloAdminLogEntryDtoCopyWith(AudioSiloAdminLogEntryDto value, $Res Function(AudioSiloAdminLogEntryDto) _then) = _$AudioSiloAdminLogEntryDtoCopyWithImpl;
@useResult
$Res call({
 int seq, String level, String message, String time, List<AudioSiloLogAttributeDto> attrs
});




}
/// @nodoc
class _$AudioSiloAdminLogEntryDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminLogEntryDtoCopyWith<$Res> {
  _$AudioSiloAdminLogEntryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminLogEntryDto _self;
  final $Res Function(AudioSiloAdminLogEntryDto) _then;

/// Create a copy of AudioSiloAdminLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seq = null,Object? level = null,Object? message = null,Object? time = null,Object? attrs = null,}) {
  return _then(AudioSiloAdminLogEntryDto(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String,attrs: null == attrs ? _self.attrs : attrs // ignore: cast_nullable_to_non_nullable
as List<AudioSiloLogAttributeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAdminLogEntryDto].
extension AudioSiloAdminLogEntryDtoPatterns on AudioSiloAdminLogEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminLogEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminLogEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminLogEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminLogEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminLogEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminLogEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int seq,  String level,  String message,  String time,  List<AudioSiloLogAttributeDto> attrs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminLogEntryDto() when $default != null:
return $default(_that.seq,_that.level,_that.message,_that.time,_that.attrs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int seq,  String level,  String message,  String time,  List<AudioSiloLogAttributeDto> attrs)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminLogEntryDto():
return $default(_that.seq,_that.level,_that.message,_that.time,_that.attrs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int seq,  String level,  String message,  String time,  List<AudioSiloLogAttributeDto> attrs)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminLogEntryDto() when $default != null:
return $default(_that.seq,_that.level,_that.message,_that.time,_that.attrs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminLogEntryDto implements AudioSiloAdminLogEntryDto {
  const _AudioSiloAdminLogEntryDto({required this.seq, required this.level, required this.message, required this.time,  List<AudioSiloLogAttributeDto> attrs = const <AudioSiloLogAttributeDto>[]}): _attrs = attrs;
  factory _AudioSiloAdminLogEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminLogEntryDtoFromJson(json);

@override final  int seq;
@override final  String level;
@override final  String message;
@override final  String time;
 final  List<AudioSiloLogAttributeDto> _attrs;
@override@JsonKey() List<AudioSiloLogAttributeDto> get attrs {
  if (_attrs is EqualUnmodifiableListView) return _attrs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attrs);
}


/// Create a copy of AudioSiloAdminLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminLogEntryDtoCopyWith<_AudioSiloAdminLogEntryDto> get copyWith => __$AudioSiloAdminLogEntryDtoCopyWithImpl<_AudioSiloAdminLogEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminLogEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminLogEntryDto&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.level, level) || other.level == level)&&(identical(other.message, message) || other.message == message)&&(identical(other.time, time) || other.time == time)&&const DeepCollectionEquality().equals(other.attrs, _attrs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,seq,level,message,time,const DeepCollectionEquality().hash(_attrs));
}

@override
String toString() {
    return 'AudioSiloAdminLogEntryDto(seq: $seq, level: $level, message: $message, time: $time, attrs: $attrs)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminLogEntryDtoCopyWith<$Res> implements $AudioSiloAdminLogEntryDtoCopyWith<$Res> {
  factory _$AudioSiloAdminLogEntryDtoCopyWith(_AudioSiloAdminLogEntryDto value, $Res Function(_AudioSiloAdminLogEntryDto) _then) = __$AudioSiloAdminLogEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 int seq, String level, String message, String time, List<AudioSiloLogAttributeDto> attrs
});




}
/// @nodoc
class __$AudioSiloAdminLogEntryDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminLogEntryDtoCopyWith<$Res> {
  __$AudioSiloAdminLogEntryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminLogEntryDto _self;
  final $Res Function(_AudioSiloAdminLogEntryDto) _then;

/// Create a copy of AudioSiloAdminLogEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,Object? level = null,Object? message = null,Object? time = null,Object? attrs = null,}) {
  return _then(_AudioSiloAdminLogEntryDto(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String,attrs: null == attrs ? _self._attrs : attrs // ignore: cast_nullable_to_non_nullable
as List<AudioSiloLogAttributeDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAdminLogsResponseDto {

 List<AudioSiloAdminLogEntryDto> get entries;@JsonKey(name: 'last_seq') int get lastSeq; bool get truncated;
/// Create a copy of AudioSiloAdminLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAdminLogsResponseDtoCopyWith<AudioSiloAdminLogsResponseDto> get copyWith => _$AudioSiloAdminLogsResponseDtoCopyWithImpl<AudioSiloAdminLogsResponseDto>(this as AudioSiloAdminLogsResponseDto, _$identity);

  /// Serializes this AudioSiloAdminLogsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAdminLogsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAdminLogsResponseDto&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.lastSeq, _this.lastSeq) || other.lastSeq == _this.lastSeq)&&(identical(other.truncated, _this.truncated) || other.truncated == _this.truncated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAdminLogsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.entries),_this.lastSeq,_this.truncated);
}

@override
String toString() {
  final _this = this as AudioSiloAdminLogsResponseDto;
  return 'AudioSiloAdminLogsResponseDto(entries: ${_this.entries}, lastSeq: ${_this.lastSeq}, truncated: ${_this.truncated})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAdminLogsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloAdminLogsResponseDtoCopyWith(AudioSiloAdminLogsResponseDto value, $Res Function(AudioSiloAdminLogsResponseDto) _then) = _$AudioSiloAdminLogsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloAdminLogEntryDto> entries,@JsonKey(name: 'last_seq') int lastSeq, bool truncated
});




}
/// @nodoc
class _$AudioSiloAdminLogsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloAdminLogsResponseDtoCopyWith<$Res> {
  _$AudioSiloAdminLogsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAdminLogsResponseDto _self;
  final $Res Function(AudioSiloAdminLogsResponseDto) _then;

/// Create a copy of AudioSiloAdminLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? lastSeq = null,Object? truncated = null,}) {
  return _then(AudioSiloAdminLogsResponseDto(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<AudioSiloAdminLogEntryDto>,lastSeq: null == lastSeq ? _self.lastSeq : lastSeq // ignore: cast_nullable_to_non_nullable
as int,truncated: null == truncated ? _self.truncated : truncated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAdminLogsResponseDto].
extension AudioSiloAdminLogsResponseDtoPatterns on AudioSiloAdminLogsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAdminLogsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAdminLogsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAdminLogsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminLogsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAdminLogsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAdminLogsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloAdminLogEntryDto> entries, @JsonKey(name: 'last_seq')  int lastSeq,  bool truncated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAdminLogsResponseDto() when $default != null:
return $default(_that.entries,_that.lastSeq,_that.truncated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloAdminLogEntryDto> entries, @JsonKey(name: 'last_seq')  int lastSeq,  bool truncated)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminLogsResponseDto():
return $default(_that.entries,_that.lastSeq,_that.truncated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloAdminLogEntryDto> entries, @JsonKey(name: 'last_seq')  int lastSeq,  bool truncated)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAdminLogsResponseDto() when $default != null:
return $default(_that.entries,_that.lastSeq,_that.truncated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAdminLogsResponseDto implements AudioSiloAdminLogsResponseDto {
  const _AudioSiloAdminLogsResponseDto({required  List<AudioSiloAdminLogEntryDto> entries, @JsonKey(name: 'last_seq') required this.lastSeq, required this.truncated}): _entries = entries;
  factory _AudioSiloAdminLogsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAdminLogsResponseDtoFromJson(json);

 final  List<AudioSiloAdminLogEntryDto> _entries;
@override List<AudioSiloAdminLogEntryDto> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override@JsonKey(name: 'last_seq') final  int lastSeq;
@override final  bool truncated;

/// Create a copy of AudioSiloAdminLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAdminLogsResponseDtoCopyWith<_AudioSiloAdminLogsResponseDto> get copyWith => __$AudioSiloAdminLogsResponseDtoCopyWithImpl<_AudioSiloAdminLogsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAdminLogsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAdminLogsResponseDto&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.lastSeq, lastSeq) || other.lastSeq == lastSeq)&&(identical(other.truncated, truncated) || other.truncated == truncated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),lastSeq,truncated);
}

@override
String toString() {
    return 'AudioSiloAdminLogsResponseDto(entries: $entries, lastSeq: $lastSeq, truncated: $truncated)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAdminLogsResponseDtoCopyWith<$Res> implements $AudioSiloAdminLogsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloAdminLogsResponseDtoCopyWith(_AudioSiloAdminLogsResponseDto value, $Res Function(_AudioSiloAdminLogsResponseDto) _then) = __$AudioSiloAdminLogsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloAdminLogEntryDto> entries,@JsonKey(name: 'last_seq') int lastSeq, bool truncated
});




}
/// @nodoc
class __$AudioSiloAdminLogsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloAdminLogsResponseDtoCopyWith<$Res> {
  __$AudioSiloAdminLogsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAdminLogsResponseDto _self;
  final $Res Function(_AudioSiloAdminLogsResponseDto) _then;

/// Create a copy of AudioSiloAdminLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? lastSeq = null,Object? truncated = null,}) {
  return _then(_AudioSiloAdminLogsResponseDto(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<AudioSiloAdminLogEntryDto>,lastSeq: null == lastSeq ? _self.lastSeq : lastSeq // ignore: cast_nullable_to_non_nullable
as int,truncated: null == truncated ? _self.truncated : truncated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AudioSiloEditedBookDto {

 String get title; String get path;
/// Create a copy of AudioSiloEditedBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloEditedBookDtoCopyWith<AudioSiloEditedBookDto> get copyWith => _$AudioSiloEditedBookDtoCopyWithImpl<AudioSiloEditedBookDto>(this as AudioSiloEditedBookDto, _$identity);

  /// Serializes this AudioSiloEditedBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloEditedBookDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloEditedBookDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.path, _this.path) || other.path == _this.path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloEditedBookDto;
  return Object.hash(runtimeType,_this.title,_this.path);
}

@override
String toString() {
  final _this = this as AudioSiloEditedBookDto;
  return 'AudioSiloEditedBookDto(title: ${_this.title}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $AudioSiloEditedBookDtoCopyWith<$Res>  {
  factory $AudioSiloEditedBookDtoCopyWith(AudioSiloEditedBookDto value, $Res Function(AudioSiloEditedBookDto) _then) = _$AudioSiloEditedBookDtoCopyWithImpl;
@useResult
$Res call({
 String title, String path
});




}
/// @nodoc
class _$AudioSiloEditedBookDtoCopyWithImpl<$Res>
    implements $AudioSiloEditedBookDtoCopyWith<$Res> {
  _$AudioSiloEditedBookDtoCopyWithImpl(this._self, this._then);

  final AudioSiloEditedBookDto _self;
  final $Res Function(AudioSiloEditedBookDto) _then;

/// Create a copy of AudioSiloEditedBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? path = null,}) {
  return _then(AudioSiloEditedBookDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloEditedBookDto].
extension AudioSiloEditedBookDtoPatterns on AudioSiloEditedBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloEditedBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloEditedBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloEditedBookDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEditedBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloEditedBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEditedBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloEditedBookDto() when $default != null:
return $default(_that.title,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String path)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEditedBookDto():
return $default(_that.title,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String path)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEditedBookDto() when $default != null:
return $default(_that.title,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloEditedBookDto implements AudioSiloEditedBookDto {
  const _AudioSiloEditedBookDto({required this.title, required this.path});
  factory _AudioSiloEditedBookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEditedBookDtoFromJson(json);

@override final  String title;
@override final  String path;

/// Create a copy of AudioSiloEditedBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloEditedBookDtoCopyWith<_AudioSiloEditedBookDto> get copyWith => __$AudioSiloEditedBookDtoCopyWithImpl<_AudioSiloEditedBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloEditedBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloEditedBookDto&&(identical(other.title, title) || other.title == title)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,path);
}

@override
String toString() {
    return 'AudioSiloEditedBookDto(title: $title, path: $path)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloEditedBookDtoCopyWith<$Res> implements $AudioSiloEditedBookDtoCopyWith<$Res> {
  factory _$AudioSiloEditedBookDtoCopyWith(_AudioSiloEditedBookDto value, $Res Function(_AudioSiloEditedBookDto) _then) = __$AudioSiloEditedBookDtoCopyWithImpl;
@override @useResult
$Res call({
 String title, String path
});




}
/// @nodoc
class __$AudioSiloEditedBookDtoCopyWithImpl<$Res>
    implements _$AudioSiloEditedBookDtoCopyWith<$Res> {
  __$AudioSiloEditedBookDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloEditedBookDto _self;
  final $Res Function(_AudioSiloEditedBookDto) _then;

/// Create a copy of AudioSiloEditedBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? path = null,}) {
  return _then(_AudioSiloEditedBookDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
