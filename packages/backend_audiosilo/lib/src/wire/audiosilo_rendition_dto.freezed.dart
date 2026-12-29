// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_rendition_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloRenditionStatusDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get kind; List<AudioSiloRenditionFileDto> get files;
/// Create a copy of AudioSiloRenditionStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRenditionStatusDtoCopyWith<AudioSiloRenditionStatusDto> get copyWith => _$AudioSiloRenditionStatusDtoCopyWithImpl<AudioSiloRenditionStatusDto>(this as AudioSiloRenditionStatusDto, _$identity);

  /// Serializes this AudioSiloRenditionStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRenditionStatusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRenditionStatusDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.files, _this.files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRenditionStatusDto;
  return Object.hash(runtimeType,_this.kind,const DeepCollectionEquality().hash(_this.files));
}

@override
String toString() {
  final _this = this as AudioSiloRenditionStatusDto;
  return 'AudioSiloRenditionStatusDto(kind: ${_this.kind}, files: ${_this.files})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRenditionStatusDtoCopyWith<$Res>  {
  factory $AudioSiloRenditionStatusDtoCopyWith(AudioSiloRenditionStatusDto value, $Res Function(AudioSiloRenditionStatusDto) _then) = _$AudioSiloRenditionStatusDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? kind, List<AudioSiloRenditionFileDto> files
});




}
/// @nodoc
class _$AudioSiloRenditionStatusDtoCopyWithImpl<$Res>
    implements $AudioSiloRenditionStatusDtoCopyWith<$Res> {
  _$AudioSiloRenditionStatusDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRenditionStatusDto _self;
  final $Res Function(AudioSiloRenditionStatusDto) _then;

/// Create a copy of AudioSiloRenditionStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = freezed,Object? files = null,}) {
  return _then(AudioSiloRenditionStatusDto(
kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<AudioSiloRenditionFileDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloRenditionStatusDto].
extension AudioSiloRenditionStatusDtoPatterns on AudioSiloRenditionStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRenditionStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRenditionStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRenditionStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRenditionStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRenditionStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRenditionStatusDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? kind,  List<AudioSiloRenditionFileDto> files)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRenditionStatusDto() when $default != null:
return $default(_that.kind,_that.files);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? kind,  List<AudioSiloRenditionFileDto> files)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRenditionStatusDto():
return $default(_that.kind,_that.files);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? kind,  List<AudioSiloRenditionFileDto> files)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRenditionStatusDto() when $default != null:
return $default(_that.kind,_that.files);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRenditionStatusDto implements AudioSiloRenditionStatusDto {
  const _AudioSiloRenditionStatusDto({@JsonKey(fromJson: jsonNonEmptyString) this.kind,  List<AudioSiloRenditionFileDto> files = const <AudioSiloRenditionFileDto>[]}): _files = files;
  factory _AudioSiloRenditionStatusDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRenditionStatusDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? kind;
 final  List<AudioSiloRenditionFileDto> _files;
@override@JsonKey() List<AudioSiloRenditionFileDto> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


/// Create a copy of AudioSiloRenditionStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRenditionStatusDtoCopyWith<_AudioSiloRenditionStatusDto> get copyWith => __$AudioSiloRenditionStatusDtoCopyWithImpl<_AudioSiloRenditionStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRenditionStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRenditionStatusDto&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.files, _files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(_files));
}

@override
String toString() {
    return 'AudioSiloRenditionStatusDto(kind: $kind, files: $files)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRenditionStatusDtoCopyWith<$Res> implements $AudioSiloRenditionStatusDtoCopyWith<$Res> {
  factory _$AudioSiloRenditionStatusDtoCopyWith(_AudioSiloRenditionStatusDto value, $Res Function(_AudioSiloRenditionStatusDto) _then) = __$AudioSiloRenditionStatusDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? kind, List<AudioSiloRenditionFileDto> files
});




}
/// @nodoc
class __$AudioSiloRenditionStatusDtoCopyWithImpl<$Res>
    implements _$AudioSiloRenditionStatusDtoCopyWith<$Res> {
  __$AudioSiloRenditionStatusDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRenditionStatusDto _self;
  final $Res Function(_AudioSiloRenditionStatusDto) _then;

/// Create a copy of AudioSiloRenditionStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = freezed,Object? files = null,}) {
  return _then(_AudioSiloRenditionStatusDto(
kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<AudioSiloRenditionFileDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloRenditionFileDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonNonEmptyString) String? get state;@JsonKey(fromJson: jsonIntFromDynamic) int? get bytes;@JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic) int? get retryAfterSeconds;
/// Create a copy of AudioSiloRenditionFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRenditionFileDtoCopyWith<AudioSiloRenditionFileDto> get copyWith => _$AudioSiloRenditionFileDtoCopyWithImpl<AudioSiloRenditionFileDto>(this as AudioSiloRenditionFileDto, _$identity);

  /// Serializes this AudioSiloRenditionFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRenditionFileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRenditionFileDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes)&&(identical(other.retryAfterSeconds, _this.retryAfterSeconds) || other.retryAfterSeconds == _this.retryAfterSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRenditionFileDto;
  return Object.hash(runtimeType,_this.path,_this.state,_this.bytes,_this.retryAfterSeconds);
}

@override
String toString() {
  final _this = this as AudioSiloRenditionFileDto;
  return 'AudioSiloRenditionFileDto(path: ${_this.path}, state: ${_this.state}, bytes: ${_this.bytes}, retryAfterSeconds: ${_this.retryAfterSeconds})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRenditionFileDtoCopyWith<$Res>  {
  factory $AudioSiloRenditionFileDtoCopyWith(AudioSiloRenditionFileDto value, $Res Function(AudioSiloRenditionFileDto) _then) = _$AudioSiloRenditionFileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(fromJson: jsonIntFromDynamic) int? bytes,@JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic) int? retryAfterSeconds
});




}
/// @nodoc
class _$AudioSiloRenditionFileDtoCopyWithImpl<$Res>
    implements $AudioSiloRenditionFileDtoCopyWith<$Res> {
  _$AudioSiloRenditionFileDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRenditionFileDto _self;
  final $Res Function(AudioSiloRenditionFileDto) _then;

/// Create a copy of AudioSiloRenditionFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? state = freezed,Object? bytes = freezed,Object? retryAfterSeconds = freezed,}) {
  return _then(AudioSiloRenditionFileDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int?,retryAfterSeconds: freezed == retryAfterSeconds ? _self.retryAfterSeconds : retryAfterSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloRenditionFileDto].
extension AudioSiloRenditionFileDtoPatterns on AudioSiloRenditionFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRenditionFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRenditionFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRenditionFileDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRenditionFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRenditionFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRenditionFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonIntFromDynamic)  int? bytes, @JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic)  int? retryAfterSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRenditionFileDto() when $default != null:
return $default(_that.path,_that.state,_that.bytes,_that.retryAfterSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonIntFromDynamic)  int? bytes, @JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic)  int? retryAfterSeconds)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRenditionFileDto():
return $default(_that.path,_that.state,_that.bytes,_that.retryAfterSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonIntFromDynamic)  int? bytes, @JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic)  int? retryAfterSeconds)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRenditionFileDto() when $default != null:
return $default(_that.path,_that.state,_that.bytes,_that.retryAfterSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRenditionFileDto implements AudioSiloRenditionFileDto {
  const _AudioSiloRenditionFileDto({@JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonNonEmptyString) this.state, @JsonKey(fromJson: jsonIntFromDynamic) this.bytes, @JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic) this.retryAfterSeconds});
  factory _AudioSiloRenditionFileDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRenditionFileDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? state;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? bytes;
@override@JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic) final  int? retryAfterSeconds;

/// Create a copy of AudioSiloRenditionFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRenditionFileDtoCopyWith<_AudioSiloRenditionFileDto> get copyWith => __$AudioSiloRenditionFileDtoCopyWithImpl<_AudioSiloRenditionFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRenditionFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRenditionFileDto&&(identical(other.path, path) || other.path == path)&&(identical(other.state, state) || other.state == state)&&(identical(other.bytes, bytes) || other.bytes == bytes)&&(identical(other.retryAfterSeconds, retryAfterSeconds) || other.retryAfterSeconds == retryAfterSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,state,bytes,retryAfterSeconds);
}

@override
String toString() {
    return 'AudioSiloRenditionFileDto(path: $path, state: $state, bytes: $bytes, retryAfterSeconds: $retryAfterSeconds)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRenditionFileDtoCopyWith<$Res> implements $AudioSiloRenditionFileDtoCopyWith<$Res> {
  factory _$AudioSiloRenditionFileDtoCopyWith(_AudioSiloRenditionFileDto value, $Res Function(_AudioSiloRenditionFileDto) _then) = __$AudioSiloRenditionFileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(fromJson: jsonIntFromDynamic) int? bytes,@JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic) int? retryAfterSeconds
});




}
/// @nodoc
class __$AudioSiloRenditionFileDtoCopyWithImpl<$Res>
    implements _$AudioSiloRenditionFileDtoCopyWith<$Res> {
  __$AudioSiloRenditionFileDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRenditionFileDto _self;
  final $Res Function(_AudioSiloRenditionFileDto) _then;

/// Create a copy of AudioSiloRenditionFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? state = freezed,Object? bytes = freezed,Object? retryAfterSeconds = freezed,}) {
  return _then(_AudioSiloRenditionFileDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int?,retryAfterSeconds: freezed == retryAfterSeconds ? _self.retryAfterSeconds : retryAfterSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
