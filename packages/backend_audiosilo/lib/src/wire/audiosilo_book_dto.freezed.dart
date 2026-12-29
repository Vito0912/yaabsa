// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_book_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloSeriesRefDto {

@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic) double? get position;@JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic) double? get positionEnd;
/// Create a copy of AudioSiloSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSeriesRefDtoCopyWith<AudioSiloSeriesRefDto> get copyWith => _$AudioSiloSeriesRefDtoCopyWithImpl<AudioSiloSeriesRefDto>(this as AudioSiloSeriesRefDto, _$identity);

  /// Serializes this AudioSiloSeriesRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSeriesRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSeriesRefDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.positionEnd, _this.positionEnd) || other.positionEnd == _this.positionEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSeriesRefDto;
  return Object.hash(runtimeType,_this.name,_this.position,_this.positionEnd);
}

@override
String toString() {
  final _this = this as AudioSiloSeriesRefDto;
  return 'AudioSiloSeriesRefDto(name: ${_this.name}, position: ${_this.position}, positionEnd: ${_this.positionEnd})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSeriesRefDtoCopyWith<$Res>  {
  factory $AudioSiloSeriesRefDtoCopyWith(AudioSiloSeriesRefDto value, $Res Function(AudioSiloSeriesRefDto) _then) = _$AudioSiloSeriesRefDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic) double? position,@JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic) double? positionEnd
});




}
/// @nodoc
class _$AudioSiloSeriesRefDtoCopyWithImpl<$Res>
    implements $AudioSiloSeriesRefDtoCopyWith<$Res> {
  _$AudioSiloSeriesRefDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSeriesRefDto _self;
  final $Res Function(AudioSiloSeriesRefDto) _then;

/// Create a copy of AudioSiloSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? position = freezed,Object? positionEnd = freezed,}) {
  return _then(AudioSiloSeriesRefDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,positionEnd: freezed == positionEnd ? _self.positionEnd : positionEnd // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSeriesRefDto].
extension AudioSiloSeriesRefDtoPatterns on AudioSiloSeriesRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSeriesRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSeriesRefDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSeriesRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic)  double? positionEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSeriesRefDto() when $default != null:
return $default(_that.name,_that.position,_that.positionEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic)  double? positionEnd)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesRefDto():
return $default(_that.name,_that.position,_that.positionEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic)  double? positionEnd)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesRefDto() when $default != null:
return $default(_that.name,_that.position,_that.positionEnd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSeriesRefDto implements AudioSiloSeriesRefDto {
  const _AudioSiloSeriesRefDto({@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic) this.position, @JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic) this.positionEnd});
  factory _AudioSiloSeriesRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesRefDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic) final  double? position;
@override@JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic) final  double? positionEnd;

/// Create a copy of AudioSiloSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSeriesRefDtoCopyWith<_AudioSiloSeriesRefDto> get copyWith => __$AudioSiloSeriesRefDtoCopyWithImpl<_AudioSiloSeriesRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSeriesRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSeriesRefDto&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position)&&(identical(other.positionEnd, positionEnd) || other.positionEnd == positionEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,position,positionEnd);
}

@override
String toString() {
    return 'AudioSiloSeriesRefDto(name: $name, position: $position, positionEnd: $positionEnd)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSeriesRefDtoCopyWith<$Res> implements $AudioSiloSeriesRefDtoCopyWith<$Res> {
  factory _$AudioSiloSeriesRefDtoCopyWith(_AudioSiloSeriesRefDto value, $Res Function(_AudioSiloSeriesRefDto) _then) = __$AudioSiloSeriesRefDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'position', fromJson: jsonDoubleFromDynamic) double? position,@JsonKey(name: 'position_end', fromJson: jsonDoubleFromDynamic) double? positionEnd
});




}
/// @nodoc
class __$AudioSiloSeriesRefDtoCopyWithImpl<$Res>
    implements _$AudioSiloSeriesRefDtoCopyWith<$Res> {
  __$AudioSiloSeriesRefDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSeriesRefDto _self;
  final $Res Function(_AudioSiloSeriesRefDto) _then;

/// Create a copy of AudioSiloSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? position = freezed,Object? positionEnd = freezed,}) {
  return _then(_AudioSiloSeriesRefDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,positionEnd: freezed == positionEnd ? _self.positionEnd : positionEnd // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloEbookDto {

@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;@JsonKey(name: 'source', fromJson: jsonStringFromDynamic) String? get source;
/// Create a copy of AudioSiloEbookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloEbookDtoCopyWith<AudioSiloEbookDto> get copyWith => _$AudioSiloEbookDtoCopyWithImpl<AudioSiloEbookDto>(this as AudioSiloEbookDto, _$identity);

  /// Serializes this AudioSiloEbookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloEbookDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloEbookDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloEbookDto;
  return Object.hash(runtimeType,_this.path,_this.size,_this.source);
}

@override
String toString() {
  final _this = this as AudioSiloEbookDto;
  return 'AudioSiloEbookDto(path: ${_this.path}, size: ${_this.size}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $AudioSiloEbookDtoCopyWith<$Res>  {
  factory $AudioSiloEbookDtoCopyWith(AudioSiloEbookDto value, $Res Function(AudioSiloEbookDto) _then) = _$AudioSiloEbookDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'source', fromJson: jsonStringFromDynamic) String? source
});




}
/// @nodoc
class _$AudioSiloEbookDtoCopyWithImpl<$Res>
    implements $AudioSiloEbookDtoCopyWith<$Res> {
  _$AudioSiloEbookDtoCopyWithImpl(this._self, this._then);

  final AudioSiloEbookDto _self;
  final $Res Function(AudioSiloEbookDto) _then;

/// Create a copy of AudioSiloEbookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? size = freezed,Object? source = freezed,}) {
  return _then(AudioSiloEbookDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloEbookDto].
extension AudioSiloEbookDtoPatterns on AudioSiloEbookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloEbookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloEbookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloEbookDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEbookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloEbookDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEbookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'source', fromJson: jsonStringFromDynamic)  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloEbookDto() when $default != null:
return $default(_that.path,_that.size,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'source', fromJson: jsonStringFromDynamic)  String? source)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEbookDto():
return $default(_that.path,_that.size,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'source', fromJson: jsonStringFromDynamic)  String? source)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEbookDto() when $default != null:
return $default(_that.path,_that.size,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloEbookDto implements AudioSiloEbookDto {
  const _AudioSiloEbookDto({@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size, @JsonKey(name: 'source', fromJson: jsonStringFromDynamic) this.source});
  factory _AudioSiloEbookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEbookDtoFromJson(json);

@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;
@override@JsonKey(name: 'source', fromJson: jsonStringFromDynamic) final  String? source;

/// Create a copy of AudioSiloEbookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloEbookDtoCopyWith<_AudioSiloEbookDto> get copyWith => __$AudioSiloEbookDtoCopyWithImpl<_AudioSiloEbookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloEbookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloEbookDto&&(identical(other.path, path) || other.path == path)&&(identical(other.size, size) || other.size == size)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,size,source);
}

@override
String toString() {
    return 'AudioSiloEbookDto(path: $path, size: $size, source: $source)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloEbookDtoCopyWith<$Res> implements $AudioSiloEbookDtoCopyWith<$Res> {
  factory _$AudioSiloEbookDtoCopyWith(_AudioSiloEbookDto value, $Res Function(_AudioSiloEbookDto) _then) = __$AudioSiloEbookDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'source', fromJson: jsonStringFromDynamic) String? source
});




}
/// @nodoc
class __$AudioSiloEbookDtoCopyWithImpl<$Res>
    implements _$AudioSiloEbookDtoCopyWith<$Res> {
  __$AudioSiloEbookDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloEbookDto _self;
  final $Res Function(_AudioSiloEbookDto) _then;

/// Create a copy of AudioSiloEbookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? size = freezed,Object? source = freezed,}) {
  return _then(_AudioSiloEbookDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloReadalongDto {

@JsonKey(name: 'state', fromJson: jsonStringFromDynamic) String? get state;@JsonKey(name: 'reason', fromJson: jsonStringFromDynamic) String? get reason;@JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic) double? get coverage;@JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic) String? get generatedAt;
/// Create a copy of AudioSiloReadalongDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloReadalongDtoCopyWith<AudioSiloReadalongDto> get copyWith => _$AudioSiloReadalongDtoCopyWithImpl<AudioSiloReadalongDto>(this as AudioSiloReadalongDto, _$identity);

  /// Serializes this AudioSiloReadalongDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloReadalongDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloReadalongDto&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.coverage, _this.coverage) || other.coverage == _this.coverage)&&(identical(other.generatedAt, _this.generatedAt) || other.generatedAt == _this.generatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloReadalongDto;
  return Object.hash(runtimeType,_this.state,_this.reason,_this.coverage,_this.generatedAt);
}

@override
String toString() {
  final _this = this as AudioSiloReadalongDto;
  return 'AudioSiloReadalongDto(state: ${_this.state}, reason: ${_this.reason}, coverage: ${_this.coverage}, generatedAt: ${_this.generatedAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloReadalongDtoCopyWith<$Res>  {
  factory $AudioSiloReadalongDtoCopyWith(AudioSiloReadalongDto value, $Res Function(AudioSiloReadalongDto) _then) = _$AudioSiloReadalongDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'state', fromJson: jsonStringFromDynamic) String? state,@JsonKey(name: 'reason', fromJson: jsonStringFromDynamic) String? reason,@JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic) double? coverage,@JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic) String? generatedAt
});




}
/// @nodoc
class _$AudioSiloReadalongDtoCopyWithImpl<$Res>
    implements $AudioSiloReadalongDtoCopyWith<$Res> {
  _$AudioSiloReadalongDtoCopyWithImpl(this._self, this._then);

  final AudioSiloReadalongDto _self;
  final $Res Function(AudioSiloReadalongDto) _then;

/// Create a copy of AudioSiloReadalongDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = freezed,Object? reason = freezed,Object? coverage = freezed,Object? generatedAt = freezed,}) {
  return _then(AudioSiloReadalongDto(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,coverage: freezed == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as double?,generatedAt: freezed == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloReadalongDto].
extension AudioSiloReadalongDtoPatterns on AudioSiloReadalongDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloReadalongDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloReadalongDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloReadalongDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadalongDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloReadalongDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloReadalongDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'state', fromJson: jsonStringFromDynamic)  String? state, @JsonKey(name: 'reason', fromJson: jsonStringFromDynamic)  String? reason, @JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic)  double? coverage, @JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic)  String? generatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloReadalongDto() when $default != null:
return $default(_that.state,_that.reason,_that.coverage,_that.generatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'state', fromJson: jsonStringFromDynamic)  String? state, @JsonKey(name: 'reason', fromJson: jsonStringFromDynamic)  String? reason, @JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic)  double? coverage, @JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic)  String? generatedAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadalongDto():
return $default(_that.state,_that.reason,_that.coverage,_that.generatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'state', fromJson: jsonStringFromDynamic)  String? state, @JsonKey(name: 'reason', fromJson: jsonStringFromDynamic)  String? reason, @JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic)  double? coverage, @JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic)  String? generatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloReadalongDto() when $default != null:
return $default(_that.state,_that.reason,_that.coverage,_that.generatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloReadalongDto implements AudioSiloReadalongDto {
  const _AudioSiloReadalongDto({@JsonKey(name: 'state', fromJson: jsonStringFromDynamic) this.state, @JsonKey(name: 'reason', fromJson: jsonStringFromDynamic) this.reason, @JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic) this.coverage, @JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic) this.generatedAt});
  factory _AudioSiloReadalongDto.fromJson(Map<String, dynamic> json) => _$AudioSiloReadalongDtoFromJson(json);

@override@JsonKey(name: 'state', fromJson: jsonStringFromDynamic) final  String? state;
@override@JsonKey(name: 'reason', fromJson: jsonStringFromDynamic) final  String? reason;
@override@JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic) final  double? coverage;
@override@JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic) final  String? generatedAt;

/// Create a copy of AudioSiloReadalongDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloReadalongDtoCopyWith<_AudioSiloReadalongDto> get copyWith => __$AudioSiloReadalongDtoCopyWithImpl<_AudioSiloReadalongDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloReadalongDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloReadalongDto&&(identical(other.state, state) || other.state == state)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.coverage, coverage) || other.coverage == coverage)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,reason,coverage,generatedAt);
}

@override
String toString() {
    return 'AudioSiloReadalongDto(state: $state, reason: $reason, coverage: $coverage, generatedAt: $generatedAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloReadalongDtoCopyWith<$Res> implements $AudioSiloReadalongDtoCopyWith<$Res> {
  factory _$AudioSiloReadalongDtoCopyWith(_AudioSiloReadalongDto value, $Res Function(_AudioSiloReadalongDto) _then) = __$AudioSiloReadalongDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'state', fromJson: jsonStringFromDynamic) String? state,@JsonKey(name: 'reason', fromJson: jsonStringFromDynamic) String? reason,@JsonKey(name: 'coverage', fromJson: jsonDoubleFromDynamic) double? coverage,@JsonKey(name: 'generated_at', fromJson: jsonStringFromDynamic) String? generatedAt
});




}
/// @nodoc
class __$AudioSiloReadalongDtoCopyWithImpl<$Res>
    implements _$AudioSiloReadalongDtoCopyWith<$Res> {
  __$AudioSiloReadalongDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloReadalongDto _self;
  final $Res Function(_AudioSiloReadalongDto) _then;

/// Create a copy of AudioSiloReadalongDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = freezed,Object? reason = freezed,Object? coverage = freezed,Object? generatedAt = freezed,}) {
  return _then(_AudioSiloReadalongDto(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,coverage: freezed == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as double?,generatedAt: freezed == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloBookFileDto {

@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? get relPath;@JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic) int get seq;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? get format;@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;
/// Create a copy of AudioSiloBookFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBookFileDtoCopyWith<AudioSiloBookFileDto> get copyWith => _$AudioSiloBookFileDtoCopyWithImpl<AudioSiloBookFileDto>(this as AudioSiloBookFileDto, _$identity);

  /// Serializes this AudioSiloBookFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBookFileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBookFileDto&&(identical(other.relPath, _this.relPath) || other.relPath == _this.relPath)&&(identical(other.seq, _this.seq) || other.seq == _this.seq)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBookFileDto;
  return Object.hash(runtimeType,_this.relPath,_this.seq,_this.duration,_this.format,_this.size);
}

@override
String toString() {
  final _this = this as AudioSiloBookFileDto;
  return 'AudioSiloBookFileDto(relPath: ${_this.relPath}, seq: ${_this.seq}, duration: ${_this.duration}, format: ${_this.format}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBookFileDtoCopyWith<$Res>  {
  factory $AudioSiloBookFileDtoCopyWith(AudioSiloBookFileDto value, $Res Function(AudioSiloBookFileDto) _then) = _$AudioSiloBookFileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? relPath,@JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic) int seq,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? format,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size
});




}
/// @nodoc
class _$AudioSiloBookFileDtoCopyWithImpl<$Res>
    implements $AudioSiloBookFileDtoCopyWith<$Res> {
  _$AudioSiloBookFileDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBookFileDto _self;
  final $Res Function(AudioSiloBookFileDto) _then;

/// Create a copy of AudioSiloBookFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? relPath = freezed,Object? seq = null,Object? duration = null,Object? format = freezed,Object? size = freezed,}) {
  return _then(AudioSiloBookFileDto(
relPath: freezed == relPath ? _self.relPath : relPath // ignore: cast_nullable_to_non_nullable
as String?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloBookFileDto].
extension AudioSiloBookFileDtoPatterns on AudioSiloBookFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBookFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBookFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBookFileDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBookFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic)  int seq, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic)  String? format, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBookFileDto() when $default != null:
return $default(_that.relPath,_that.seq,_that.duration,_that.format,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic)  int seq, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic)  String? format, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookFileDto():
return $default(_that.relPath,_that.seq,_that.duration,_that.format,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic)  int seq, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic)  String? format, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookFileDto() when $default != null:
return $default(_that.relPath,_that.seq,_that.duration,_that.format,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBookFileDto implements AudioSiloBookFileDto {
  const _AudioSiloBookFileDto({@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) this.relPath, @JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic) this.seq = 0, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic) this.format, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size});
  factory _AudioSiloBookFileDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookFileDtoFromJson(json);

@override@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) final  String? relPath;
@override@JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic) final  int seq;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;
@override@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) final  String? format;
@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;

/// Create a copy of AudioSiloBookFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBookFileDtoCopyWith<_AudioSiloBookFileDto> get copyWith => __$AudioSiloBookFileDtoCopyWithImpl<_AudioSiloBookFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBookFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBookFileDto&&(identical(other.relPath, relPath) || other.relPath == relPath)&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.format, format) || other.format == format)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,relPath,seq,duration,format,size);
}

@override
String toString() {
    return 'AudioSiloBookFileDto(relPath: $relPath, seq: $seq, duration: $duration, format: $format, size: $size)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBookFileDtoCopyWith<$Res> implements $AudioSiloBookFileDtoCopyWith<$Res> {
  factory _$AudioSiloBookFileDtoCopyWith(_AudioSiloBookFileDto value, $Res Function(_AudioSiloBookFileDto) _then) = __$AudioSiloBookFileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? relPath,@JsonKey(name: 'seq', fromJson: jsonIntRequiredFromDynamic) int seq,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? format,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size
});




}
/// @nodoc
class __$AudioSiloBookFileDtoCopyWithImpl<$Res>
    implements _$AudioSiloBookFileDtoCopyWith<$Res> {
  __$AudioSiloBookFileDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBookFileDto _self;
  final $Res Function(_AudioSiloBookFileDto) _then;

/// Create a copy of AudioSiloBookFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? relPath = freezed,Object? seq = null,Object? duration = null,Object? format = freezed,Object? size = freezed,}) {
  return _then(_AudioSiloBookFileDto(
relPath: freezed == relPath ? _self.relPath : relPath // ignore: cast_nullable_to_non_nullable
as String?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloChapterDto {

@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic) int get index;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic) int get fileIndex;@JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic) String? get filePath;@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) double get start;@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) double get end;@JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic) double get bookOffset;
/// Create a copy of AudioSiloChapterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloChapterDtoCopyWith<AudioSiloChapterDto> get copyWith => _$AudioSiloChapterDtoCopyWithImpl<AudioSiloChapterDto>(this as AudioSiloChapterDto, _$identity);

  /// Serializes this AudioSiloChapterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloChapterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloChapterDto&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.fileIndex, _this.fileIndex) || other.fileIndex == _this.fileIndex)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.bookOffset, _this.bookOffset) || other.bookOffset == _this.bookOffset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloChapterDto;
  return Object.hash(runtimeType,_this.index,_this.title,_this.fileIndex,_this.filePath,_this.start,_this.end,_this.bookOffset);
}

@override
String toString() {
  final _this = this as AudioSiloChapterDto;
  return 'AudioSiloChapterDto(index: ${_this.index}, title: ${_this.title}, fileIndex: ${_this.fileIndex}, filePath: ${_this.filePath}, start: ${_this.start}, end: ${_this.end}, bookOffset: ${_this.bookOffset})';
}


}

/// @nodoc
abstract mixin class $AudioSiloChapterDtoCopyWith<$Res>  {
  factory $AudioSiloChapterDtoCopyWith(AudioSiloChapterDto value, $Res Function(AudioSiloChapterDto) _then) = _$AudioSiloChapterDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic) int index,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic) int fileIndex,@JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic) String? filePath,@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) double start,@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) double end,@JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic) double bookOffset
});




}
/// @nodoc
class _$AudioSiloChapterDtoCopyWithImpl<$Res>
    implements $AudioSiloChapterDtoCopyWith<$Res> {
  _$AudioSiloChapterDtoCopyWithImpl(this._self, this._then);

  final AudioSiloChapterDto _self;
  final $Res Function(AudioSiloChapterDto) _then;

/// Create a copy of AudioSiloChapterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? title = freezed,Object? fileIndex = null,Object? filePath = freezed,Object? start = null,Object? end = null,Object? bookOffset = null,}) {
  return _then(AudioSiloChapterDto(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,fileIndex: null == fileIndex ? _self.fileIndex : fileIndex // ignore: cast_nullable_to_non_nullable
as int,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,bookOffset: null == bookOffset ? _self.bookOffset : bookOffset // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloChapterDto].
extension AudioSiloChapterDtoPatterns on AudioSiloChapterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloChapterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloChapterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloChapterDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloChapterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloChapterDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloChapterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic)  int index, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic)  int fileIndex, @JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic)  String? filePath, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic)  double start, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic)  double end, @JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic)  double bookOffset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloChapterDto() when $default != null:
return $default(_that.index,_that.title,_that.fileIndex,_that.filePath,_that.start,_that.end,_that.bookOffset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic)  int index, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic)  int fileIndex, @JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic)  String? filePath, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic)  double start, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic)  double end, @JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic)  double bookOffset)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloChapterDto():
return $default(_that.index,_that.title,_that.fileIndex,_that.filePath,_that.start,_that.end,_that.bookOffset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic)  int index, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic)  int fileIndex, @JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic)  String? filePath, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic)  double start, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic)  double end, @JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic)  double bookOffset)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloChapterDto() when $default != null:
return $default(_that.index,_that.title,_that.fileIndex,_that.filePath,_that.start,_that.end,_that.bookOffset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloChapterDto implements AudioSiloChapterDto {
  const _AudioSiloChapterDto({@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic) this.index = 0, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic) this.fileIndex = 0, @JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic) this.filePath, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) this.start = 0, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) this.end = 0, @JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic) this.bookOffset = 0});
  factory _AudioSiloChapterDto.fromJson(Map<String, dynamic> json) => _$AudioSiloChapterDtoFromJson(json);

@override@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic) final  int index;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic) final  int fileIndex;
@override@JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic) final  String? filePath;
@override@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) final  double start;
@override@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) final  double end;
@override@JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic) final  double bookOffset;

/// Create a copy of AudioSiloChapterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloChapterDtoCopyWith<_AudioSiloChapterDto> get copyWith => __$AudioSiloChapterDtoCopyWithImpl<_AudioSiloChapterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloChapterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloChapterDto&&(identical(other.index, index) || other.index == index)&&(identical(other.title, title) || other.title == title)&&(identical(other.fileIndex, fileIndex) || other.fileIndex == fileIndex)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.bookOffset, bookOffset) || other.bookOffset == bookOffset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,title,fileIndex,filePath,start,end,bookOffset);
}

@override
String toString() {
    return 'AudioSiloChapterDto(index: $index, title: $title, fileIndex: $fileIndex, filePath: $filePath, start: $start, end: $end, bookOffset: $bookOffset)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloChapterDtoCopyWith<$Res> implements $AudioSiloChapterDtoCopyWith<$Res> {
  factory _$AudioSiloChapterDtoCopyWith(_AudioSiloChapterDto value, $Res Function(_AudioSiloChapterDto) _then) = __$AudioSiloChapterDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'index', fromJson: jsonIntRequiredFromDynamic) int index,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'file_index', fromJson: jsonIntRequiredFromDynamic) int fileIndex,@JsonKey(name: 'file_path', fromJson: jsonStringFromDynamic) String? filePath,@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) double start,@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) double end,@JsonKey(name: 'book_offset', fromJson: jsonDoubleRequiredFromDynamic) double bookOffset
});




}
/// @nodoc
class __$AudioSiloChapterDtoCopyWithImpl<$Res>
    implements _$AudioSiloChapterDtoCopyWith<$Res> {
  __$AudioSiloChapterDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloChapterDto _self;
  final $Res Function(_AudioSiloChapterDto) _then;

/// Create a copy of AudioSiloChapterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? title = freezed,Object? fileIndex = null,Object? filePath = freezed,Object? start = null,Object? end = null,Object? bookOffset = null,}) {
  return _then(_AudioSiloChapterDto(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,fileIndex: null == fileIndex ? _self.fileIndex : fileIndex // ignore: cast_nullable_to_non_nullable
as int,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,bookOffset: null == bookOffset ? _self.bookOffset : bookOffset // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AudioSiloBookDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? get relPath;@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) bool get isFolder;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? get subtitle;@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? get author;@JsonKey(name: 'series', fromJson: jsonStringFromDynamic) String? get series;@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? get seriesIndex;@JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic) double? get seriesIndexEnd;@JsonKey(name: 'series_list') List<AudioSiloSeriesRefDto> get seriesList;@JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic) String? get narrator;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? get publisher;@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? get language;@JsonKey(name: 'published', fromJson: jsonStringFromDynamic) String? get published;@JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic) bool? get abridged;@JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic) String? get workId;@JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic) bool get generated;@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> get genres;@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> get tags;@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? get format;@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? get codec;@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;@JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic) String? get addedAt;@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? get coverVersion;@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? get directPlayable;@JsonKey(name: 'ebook') AudioSiloEbookDto? get ebook;@JsonKey(name: 'readalong') AudioSiloReadalongDto? get readalong;@JsonKey(name: 'other_recordings') List<AudioSiloBookDto> get otherRecordings;@JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic) String? get chaptersSource;@JsonKey(name: 'files') List<AudioSiloBookFileDto> get files;@JsonKey(name: 'chapters') List<AudioSiloChapterDto> get chapters;
/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<AudioSiloBookDto> get copyWith => _$AudioSiloBookDtoCopyWithImpl<AudioSiloBookDto>(this as AudioSiloBookDto, _$identity);

  /// Serializes this AudioSiloBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBookDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBookDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.relPath, _this.relPath) || other.relPath == _this.relPath)&&(identical(other.isFolder, _this.isFolder) || other.isFolder == _this.isFolder)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.seriesIndex, _this.seriesIndex) || other.seriesIndex == _this.seriesIndex)&&(identical(other.seriesIndexEnd, _this.seriesIndexEnd) || other.seriesIndexEnd == _this.seriesIndexEnd)&&const DeepCollectionEquality().equals(other.seriesList, _this.seriesList)&&(identical(other.narrator, _this.narrator) || other.narrator == _this.narrator)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.published, _this.published) || other.published == _this.published)&&(identical(other.abridged, _this.abridged) || other.abridged == _this.abridged)&&(identical(other.workId, _this.workId) || other.workId == _this.workId)&&(identical(other.generated, _this.generated) || other.generated == _this.generated)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.codec, _this.codec) || other.codec == _this.codec)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt)&&(identical(other.coverVersion, _this.coverVersion) || other.coverVersion == _this.coverVersion)&&(identical(other.directPlayable, _this.directPlayable) || other.directPlayable == _this.directPlayable)&&(identical(other.ebook, _this.ebook) || other.ebook == _this.ebook)&&(identical(other.readalong, _this.readalong) || other.readalong == _this.readalong)&&const DeepCollectionEquality().equals(other.otherRecordings, _this.otherRecordings)&&(identical(other.chaptersSource, _this.chaptersSource) || other.chaptersSource == _this.chaptersSource)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBookDto;
  return Object.hashAll([runtimeType,_this.id,_this.libraryId,_this.relPath,_this.isFolder,_this.title,_this.subtitle,_this.author,_this.series,_this.seriesIndex,_this.seriesIndexEnd,const DeepCollectionEquality().hash(_this.seriesList),_this.narrator,_this.description,_this.publisher,_this.language,_this.published,_this.abridged,_this.workId,_this.generated,const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),_this.duration,_this.format,_this.codec,_this.size,_this.addedAt,_this.coverVersion,_this.directPlayable,_this.ebook,_this.readalong,const DeepCollectionEquality().hash(_this.otherRecordings),_this.chaptersSource,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.chapters)]);
}

@override
String toString() {
  final _this = this as AudioSiloBookDto;
  return 'AudioSiloBookDto(id: ${_this.id}, libraryId: ${_this.libraryId}, relPath: ${_this.relPath}, isFolder: ${_this.isFolder}, title: ${_this.title}, subtitle: ${_this.subtitle}, author: ${_this.author}, series: ${_this.series}, seriesIndex: ${_this.seriesIndex}, seriesIndexEnd: ${_this.seriesIndexEnd}, seriesList: ${_this.seriesList}, narrator: ${_this.narrator}, description: ${_this.description}, publisher: ${_this.publisher}, language: ${_this.language}, published: ${_this.published}, abridged: ${_this.abridged}, workId: ${_this.workId}, generated: ${_this.generated}, genres: ${_this.genres}, tags: ${_this.tags}, duration: ${_this.duration}, format: ${_this.format}, codec: ${_this.codec}, size: ${_this.size}, addedAt: ${_this.addedAt}, coverVersion: ${_this.coverVersion}, directPlayable: ${_this.directPlayable}, ebook: ${_this.ebook}, readalong: ${_this.readalong}, otherRecordings: ${_this.otherRecordings}, chaptersSource: ${_this.chaptersSource}, files: ${_this.files}, chapters: ${_this.chapters})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBookDtoCopyWith<$Res>  {
  factory $AudioSiloBookDtoCopyWith(AudioSiloBookDto value, $Res Function(AudioSiloBookDto) _then) = _$AudioSiloBookDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? relPath,@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) bool isFolder,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'series', fromJson: jsonStringFromDynamic) String? series,@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? seriesIndex,@JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic) double? seriesIndexEnd,@JsonKey(name: 'series_list') List<AudioSiloSeriesRefDto> seriesList,@JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic) String? narrator,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? publisher,@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,@JsonKey(name: 'published', fromJson: jsonStringFromDynamic) String? published,@JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic) bool? abridged,@JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic) String? workId,@JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic) bool generated,@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> genres,@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> tags,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? format,@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic) String? addedAt,@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? coverVersion,@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? directPlayable,@JsonKey(name: 'ebook') AudioSiloEbookDto? ebook,@JsonKey(name: 'readalong') AudioSiloReadalongDto? readalong,@JsonKey(name: 'other_recordings') List<AudioSiloBookDto> otherRecordings,@JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic) String? chaptersSource,@JsonKey(name: 'files') List<AudioSiloBookFileDto> files,@JsonKey(name: 'chapters') List<AudioSiloChapterDto> chapters
});


$AudioSiloEbookDtoCopyWith<$Res>? get ebook;$AudioSiloReadalongDtoCopyWith<$Res>? get readalong;

}
/// @nodoc
class _$AudioSiloBookDtoCopyWithImpl<$Res>
    implements $AudioSiloBookDtoCopyWith<$Res> {
  _$AudioSiloBookDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBookDto _self;
  final $Res Function(AudioSiloBookDto) _then;

/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? relPath = freezed,Object? isFolder = null,Object? title = freezed,Object? subtitle = freezed,Object? author = freezed,Object? series = freezed,Object? seriesIndex = freezed,Object? seriesIndexEnd = freezed,Object? seriesList = null,Object? narrator = freezed,Object? description = freezed,Object? publisher = freezed,Object? language = freezed,Object? published = freezed,Object? abridged = freezed,Object? workId = freezed,Object? generated = null,Object? genres = null,Object? tags = null,Object? duration = freezed,Object? format = freezed,Object? codec = freezed,Object? size = freezed,Object? addedAt = freezed,Object? coverVersion = freezed,Object? directPlayable = freezed,Object? ebook = freezed,Object? readalong = freezed,Object? otherRecordings = null,Object? chaptersSource = freezed,Object? files = null,Object? chapters = null,}) {
  return _then(AudioSiloBookDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,relPath: freezed == relPath ? _self.relPath : relPath // ignore: cast_nullable_to_non_nullable
as String?,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,seriesIndex: freezed == seriesIndex ? _self.seriesIndex : seriesIndex // ignore: cast_nullable_to_non_nullable
as String?,seriesIndexEnd: freezed == seriesIndexEnd ? _self.seriesIndexEnd : seriesIndexEnd // ignore: cast_nullable_to_non_nullable
as double?,seriesList: null == seriesList ? _self.seriesList : seriesList // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesRefDto>,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,published: freezed == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as String?,abridged: freezed == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool?,workId: freezed == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String?,generated: null == generated ? _self.generated : generated // ignore: cast_nullable_to_non_nullable
as bool,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,directPlayable: freezed == directPlayable ? _self.directPlayable : directPlayable // ignore: cast_nullable_to_non_nullable
as bool?,ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as AudioSiloEbookDto?,readalong: freezed == readalong ? _self.readalong : readalong // ignore: cast_nullable_to_non_nullable
as AudioSiloReadalongDto?,otherRecordings: null == otherRecordings ? _self.otherRecordings : otherRecordings // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,chaptersSource: freezed == chaptersSource ? _self.chaptersSource : chaptersSource // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookFileDto>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloChapterDto>,
  ));
}
/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloEbookDtoCopyWith<$Res>? get ebook {
    if (_self.ebook == null) {
    return null;
  }

  return $AudioSiloEbookDtoCopyWith<$Res>(_self.ebook!, (value) {
    return _then(_self.copyWith(ebook: value));
  });
}/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloReadalongDtoCopyWith<$Res>? get readalong {
    if (_self.readalong == null) {
    return null;
  }

  return $AudioSiloReadalongDtoCopyWith<$Res>(_self.readalong!, (value) {
    return _then(_self.copyWith(readalong: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloBookDto].
extension AudioSiloBookDtoPatterns on AudioSiloBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBookDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic)  bool isFolder, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'series', fromJson: jsonStringFromDynamic)  String? series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic)  String? seriesIndex, @JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic)  double? seriesIndexEnd, @JsonKey(name: 'series_list')  List<AudioSiloSeriesRefDto> seriesList, @JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic)  String? narrator, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic)  String? publisher, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'published', fromJson: jsonStringFromDynamic)  String? published, @JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic)  bool? abridged, @JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic)  String? workId, @JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic)  bool generated, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic)  String? format, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic)  String? addedAt, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic)  String? coverVersion, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic)  bool? directPlayable, @JsonKey(name: 'ebook')  AudioSiloEbookDto? ebook, @JsonKey(name: 'readalong')  AudioSiloReadalongDto? readalong, @JsonKey(name: 'other_recordings')  List<AudioSiloBookDto> otherRecordings, @JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic)  String? chaptersSource, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files, @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBookDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.relPath,_that.isFolder,_that.title,_that.subtitle,_that.author,_that.series,_that.seriesIndex,_that.seriesIndexEnd,_that.seriesList,_that.narrator,_that.description,_that.publisher,_that.language,_that.published,_that.abridged,_that.workId,_that.generated,_that.genres,_that.tags,_that.duration,_that.format,_that.codec,_that.size,_that.addedAt,_that.coverVersion,_that.directPlayable,_that.ebook,_that.readalong,_that.otherRecordings,_that.chaptersSource,_that.files,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic)  bool isFolder, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'series', fromJson: jsonStringFromDynamic)  String? series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic)  String? seriesIndex, @JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic)  double? seriesIndexEnd, @JsonKey(name: 'series_list')  List<AudioSiloSeriesRefDto> seriesList, @JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic)  String? narrator, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic)  String? publisher, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'published', fromJson: jsonStringFromDynamic)  String? published, @JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic)  bool? abridged, @JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic)  String? workId, @JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic)  bool generated, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic)  String? format, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic)  String? addedAt, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic)  String? coverVersion, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic)  bool? directPlayable, @JsonKey(name: 'ebook')  AudioSiloEbookDto? ebook, @JsonKey(name: 'readalong')  AudioSiloReadalongDto? readalong, @JsonKey(name: 'other_recordings')  List<AudioSiloBookDto> otherRecordings, @JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic)  String? chaptersSource, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files, @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookDto():
return $default(_that.id,_that.libraryId,_that.relPath,_that.isFolder,_that.title,_that.subtitle,_that.author,_that.series,_that.seriesIndex,_that.seriesIndexEnd,_that.seriesList,_that.narrator,_that.description,_that.publisher,_that.language,_that.published,_that.abridged,_that.workId,_that.generated,_that.genres,_that.tags,_that.duration,_that.format,_that.codec,_that.size,_that.addedAt,_that.coverVersion,_that.directPlayable,_that.ebook,_that.readalong,_that.otherRecordings,_that.chaptersSource,_that.files,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic)  bool isFolder, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'series', fromJson: jsonStringFromDynamic)  String? series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic)  String? seriesIndex, @JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic)  double? seriesIndexEnd, @JsonKey(name: 'series_list')  List<AudioSiloSeriesRefDto> seriesList, @JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic)  String? narrator, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic)  String? publisher, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'published', fromJson: jsonStringFromDynamic)  String? published, @JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic)  bool? abridged, @JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic)  String? workId, @JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic)  bool generated, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic)  String? format, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic)  String? addedAt, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic)  String? coverVersion, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic)  bool? directPlayable, @JsonKey(name: 'ebook')  AudioSiloEbookDto? ebook, @JsonKey(name: 'readalong')  AudioSiloReadalongDto? readalong, @JsonKey(name: 'other_recordings')  List<AudioSiloBookDto> otherRecordings, @JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic)  String? chaptersSource, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files, @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBookDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.relPath,_that.isFolder,_that.title,_that.subtitle,_that.author,_that.series,_that.seriesIndex,_that.seriesIndexEnd,_that.seriesList,_that.narrator,_that.description,_that.publisher,_that.language,_that.published,_that.abridged,_that.workId,_that.generated,_that.genres,_that.tags,_that.duration,_that.format,_that.codec,_that.size,_that.addedAt,_that.coverVersion,_that.directPlayable,_that.ebook,_that.readalong,_that.otherRecordings,_that.chaptersSource,_that.files,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBookDto implements AudioSiloBookDto {
  const _AudioSiloBookDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) this.relPath, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) this.isFolder = false, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) this.subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) this.author, @JsonKey(name: 'series', fromJson: jsonStringFromDynamic) this.series, @JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) this.seriesIndex, @JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic) this.seriesIndexEnd, @JsonKey(name: 'series_list')  List<AudioSiloSeriesRefDto> seriesList = const <AudioSiloSeriesRefDto>[], @JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic) this.narrator, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) this.publisher, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic) this.language, @JsonKey(name: 'published', fromJson: jsonStringFromDynamic) this.published, @JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic) this.abridged, @JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic) this.workId, @JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic) this.generated = false, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres = const <String>[], @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags = const <String>[], @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(name: 'format', fromJson: jsonStringFromDynamic) this.format, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) this.codec, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size, @JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic) this.addedAt, @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) this.coverVersion, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) this.directPlayable, @JsonKey(name: 'ebook') this.ebook, @JsonKey(name: 'readalong') this.readalong, @JsonKey(name: 'other_recordings')  List<AudioSiloBookDto> otherRecordings = const <AudioSiloBookDto>[], @JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic) this.chaptersSource, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files = const <AudioSiloBookFileDto>[], @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters = const <AudioSiloChapterDto>[]}): _seriesList = seriesList,_genres = genres,_tags = tags,_otherRecordings = otherRecordings,_files = files,_chapters = chapters;
  factory _AudioSiloBookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) final  String? relPath;
@override@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) final  bool isFolder;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) final  String? subtitle;
@override@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) final  String? author;
@override@JsonKey(name: 'series', fromJson: jsonStringFromDynamic) final  String? series;
@override@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) final  String? seriesIndex;
@override@JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic) final  double? seriesIndexEnd;
 final  List<AudioSiloSeriesRefDto> _seriesList;
@override@JsonKey(name: 'series_list') List<AudioSiloSeriesRefDto> get seriesList {
  if (_seriesList is EqualUnmodifiableListView) return _seriesList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seriesList);
}

@override@JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic) final  String? narrator;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) final  String? publisher;
@override@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) final  String? language;
@override@JsonKey(name: 'published', fromJson: jsonStringFromDynamic) final  String? published;
@override@JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic) final  bool? abridged;
@override@JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic) final  String? workId;
@override@JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic) final  bool generated;
 final  List<String> _genres;
@override@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _tags;
@override@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) final  String? format;
@override@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) final  String? codec;
@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;
@override@JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic) final  String? addedAt;
@override@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) final  String? coverVersion;
@override@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) final  bool? directPlayable;
@override@JsonKey(name: 'ebook') final  AudioSiloEbookDto? ebook;
@override@JsonKey(name: 'readalong') final  AudioSiloReadalongDto? readalong;
 final  List<AudioSiloBookDto> _otherRecordings;
@override@JsonKey(name: 'other_recordings') List<AudioSiloBookDto> get otherRecordings {
  if (_otherRecordings is EqualUnmodifiableListView) return _otherRecordings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_otherRecordings);
}

@override@JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic) final  String? chaptersSource;
 final  List<AudioSiloBookFileDto> _files;
@override@JsonKey(name: 'files') List<AudioSiloBookFileDto> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

 final  List<AudioSiloChapterDto> _chapters;
@override@JsonKey(name: 'chapters') List<AudioSiloChapterDto> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}


/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBookDtoCopyWith<_AudioSiloBookDto> get copyWith => __$AudioSiloBookDtoCopyWithImpl<_AudioSiloBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBookDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.relPath, relPath) || other.relPath == relPath)&&(identical(other.isFolder, isFolder) || other.isFolder == isFolder)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.author, author) || other.author == author)&&(identical(other.series, series) || other.series == series)&&(identical(other.seriesIndex, seriesIndex) || other.seriesIndex == seriesIndex)&&(identical(other.seriesIndexEnd, seriesIndexEnd) || other.seriesIndexEnd == seriesIndexEnd)&&const DeepCollectionEquality().equals(other.seriesList, _seriesList)&&(identical(other.narrator, narrator) || other.narrator == narrator)&&(identical(other.description, description) || other.description == description)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.language, language) || other.language == language)&&(identical(other.published, published) || other.published == published)&&(identical(other.abridged, abridged) || other.abridged == abridged)&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.generated, generated) || other.generated == generated)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.format, format) || other.format == format)&&(identical(other.codec, codec) || other.codec == codec)&&(identical(other.size, size) || other.size == size)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&(identical(other.coverVersion, coverVersion) || other.coverVersion == coverVersion)&&(identical(other.directPlayable, directPlayable) || other.directPlayable == directPlayable)&&(identical(other.ebook, ebook) || other.ebook == ebook)&&(identical(other.readalong, readalong) || other.readalong == readalong)&&const DeepCollectionEquality().equals(other.otherRecordings, _otherRecordings)&&(identical(other.chaptersSource, chaptersSource) || other.chaptersSource == chaptersSource)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.chapters, _chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,libraryId,relPath,isFolder,title,subtitle,author,series,seriesIndex,seriesIndexEnd,const DeepCollectionEquality().hash(_seriesList),narrator,description,publisher,language,published,abridged,workId,generated,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),duration,format,codec,size,addedAt,coverVersion,directPlayable,ebook,readalong,const DeepCollectionEquality().hash(_otherRecordings),chaptersSource,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_chapters)]);
}

@override
String toString() {
    return 'AudioSiloBookDto(id: $id, libraryId: $libraryId, relPath: $relPath, isFolder: $isFolder, title: $title, subtitle: $subtitle, author: $author, series: $series, seriesIndex: $seriesIndex, seriesIndexEnd: $seriesIndexEnd, seriesList: $seriesList, narrator: $narrator, description: $description, publisher: $publisher, language: $language, published: $published, abridged: $abridged, workId: $workId, generated: $generated, genres: $genres, tags: $tags, duration: $duration, format: $format, codec: $codec, size: $size, addedAt: $addedAt, coverVersion: $coverVersion, directPlayable: $directPlayable, ebook: $ebook, readalong: $readalong, otherRecordings: $otherRecordings, chaptersSource: $chaptersSource, files: $files, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBookDtoCopyWith<$Res> implements $AudioSiloBookDtoCopyWith<$Res> {
  factory _$AudioSiloBookDtoCopyWith(_AudioSiloBookDto value, $Res Function(_AudioSiloBookDto) _then) = __$AudioSiloBookDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'rel_path', fromJson: jsonStringFromDynamic) String? relPath,@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) bool isFolder,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'series', fromJson: jsonStringFromDynamic) String? series,@JsonKey(name: 'series_index', fromJson: jsonStringFromDynamic) String? seriesIndex,@JsonKey(name: 'series_index_end', fromJson: jsonDoubleFromDynamic) double? seriesIndexEnd,@JsonKey(name: 'series_list') List<AudioSiloSeriesRefDto> seriesList,@JsonKey(name: 'narrator', fromJson: jsonStringFromDynamic) String? narrator,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? publisher,@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,@JsonKey(name: 'published', fromJson: jsonStringFromDynamic) String? published,@JsonKey(name: 'abridged', fromJson: jsonBoolFromDynamic) bool? abridged,@JsonKey(name: 'work_id', fromJson: jsonStringFromDynamic) String? workId,@JsonKey(name: 'generated', fromJson: jsonBoolRequiredFromDynamic) bool generated,@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> genres,@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> tags,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'format', fromJson: jsonStringFromDynamic) String? format,@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'added_at', fromJson: jsonStringFromDynamic) String? addedAt,@JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? coverVersion,@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? directPlayable,@JsonKey(name: 'ebook') AudioSiloEbookDto? ebook,@JsonKey(name: 'readalong') AudioSiloReadalongDto? readalong,@JsonKey(name: 'other_recordings') List<AudioSiloBookDto> otherRecordings,@JsonKey(name: 'chapters_source', fromJson: jsonStringFromDynamic) String? chaptersSource,@JsonKey(name: 'files') List<AudioSiloBookFileDto> files,@JsonKey(name: 'chapters') List<AudioSiloChapterDto> chapters
});


@override $AudioSiloEbookDtoCopyWith<$Res>? get ebook;@override $AudioSiloReadalongDtoCopyWith<$Res>? get readalong;

}
/// @nodoc
class __$AudioSiloBookDtoCopyWithImpl<$Res>
    implements _$AudioSiloBookDtoCopyWith<$Res> {
  __$AudioSiloBookDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBookDto _self;
  final $Res Function(_AudioSiloBookDto) _then;

/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? relPath = freezed,Object? isFolder = null,Object? title = freezed,Object? subtitle = freezed,Object? author = freezed,Object? series = freezed,Object? seriesIndex = freezed,Object? seriesIndexEnd = freezed,Object? seriesList = null,Object? narrator = freezed,Object? description = freezed,Object? publisher = freezed,Object? language = freezed,Object? published = freezed,Object? abridged = freezed,Object? workId = freezed,Object? generated = null,Object? genres = null,Object? tags = null,Object? duration = freezed,Object? format = freezed,Object? codec = freezed,Object? size = freezed,Object? addedAt = freezed,Object? coverVersion = freezed,Object? directPlayable = freezed,Object? ebook = freezed,Object? readalong = freezed,Object? otherRecordings = null,Object? chaptersSource = freezed,Object? files = null,Object? chapters = null,}) {
  return _then(_AudioSiloBookDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,relPath: freezed == relPath ? _self.relPath : relPath // ignore: cast_nullable_to_non_nullable
as String?,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,seriesIndex: freezed == seriesIndex ? _self.seriesIndex : seriesIndex // ignore: cast_nullable_to_non_nullable
as String?,seriesIndexEnd: freezed == seriesIndexEnd ? _self.seriesIndexEnd : seriesIndexEnd // ignore: cast_nullable_to_non_nullable
as double?,seriesList: null == seriesList ? _self._seriesList : seriesList // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesRefDto>,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,published: freezed == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as String?,abridged: freezed == abridged ? _self.abridged : abridged // ignore: cast_nullable_to_non_nullable
as bool?,workId: freezed == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String?,generated: null == generated ? _self.generated : generated // ignore: cast_nullable_to_non_nullable
as bool,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,directPlayable: freezed == directPlayable ? _self.directPlayable : directPlayable // ignore: cast_nullable_to_non_nullable
as bool?,ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as AudioSiloEbookDto?,readalong: freezed == readalong ? _self.readalong : readalong // ignore: cast_nullable_to_non_nullable
as AudioSiloReadalongDto?,otherRecordings: null == otherRecordings ? _self._otherRecordings : otherRecordings // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,chaptersSource: freezed == chaptersSource ? _self.chaptersSource : chaptersSource // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookFileDto>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloChapterDto>,
  ));
}

/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloEbookDtoCopyWith<$Res>? get ebook {
    if (_self.ebook == null) {
    return null;
  }

  return $AudioSiloEbookDtoCopyWith<$Res>(_self.ebook!, (value) {
    return _then(_self.copyWith(ebook: value));
  });
}/// Create a copy of AudioSiloBookDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloReadalongDtoCopyWith<$Res>? get readalong {
    if (_self.readalong == null) {
    return null;
  }

  return $AudioSiloReadalongDtoCopyWith<$Res>(_self.readalong!, (value) {
    return _then(_self.copyWith(readalong: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloBooksResponseDto {

@JsonKey(name: 'books') List<AudioSiloBookDto> get books;@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? get nextCursor;
/// Create a copy of AudioSiloBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloBooksResponseDtoCopyWith<AudioSiloBooksResponseDto> get copyWith => _$AudioSiloBooksResponseDtoCopyWithImpl<AudioSiloBooksResponseDto>(this as AudioSiloBooksResponseDto, _$identity);

  /// Serializes this AudioSiloBooksResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloBooksResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloBooksResponseDto&&const DeepCollectionEquality().equals(other.books, _this.books)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloBooksResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.books),_this.nextCursor);
}

@override
String toString() {
  final _this = this as AudioSiloBooksResponseDto;
  return 'AudioSiloBooksResponseDto(books: ${_this.books}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $AudioSiloBooksResponseDtoCopyWith<$Res>  {
  factory $AudioSiloBooksResponseDtoCopyWith(AudioSiloBooksResponseDto value, $Res Function(AudioSiloBooksResponseDto) _then) = _$AudioSiloBooksResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'books') List<AudioSiloBookDto> books,@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? nextCursor
});




}
/// @nodoc
class _$AudioSiloBooksResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloBooksResponseDtoCopyWith<$Res> {
  _$AudioSiloBooksResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloBooksResponseDto _self;
  final $Res Function(AudioSiloBooksResponseDto) _then;

/// Create a copy of AudioSiloBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? books = null,Object? nextCursor = freezed,}) {
  return _then(AudioSiloBooksResponseDto(
books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloBooksResponseDto].
extension AudioSiloBooksResponseDtoPatterns on AudioSiloBooksResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloBooksResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloBooksResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloBooksResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBooksResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloBooksResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloBooksResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'books')  List<AudioSiloBookDto> books, @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic)  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloBooksResponseDto() when $default != null:
return $default(_that.books,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'books')  List<AudioSiloBookDto> books, @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic)  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBooksResponseDto():
return $default(_that.books,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'books')  List<AudioSiloBookDto> books, @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic)  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloBooksResponseDto() when $default != null:
return $default(_that.books,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloBooksResponseDto implements AudioSiloBooksResponseDto {
  const _AudioSiloBooksResponseDto({@JsonKey(name: 'books')  List<AudioSiloBookDto> books = const <AudioSiloBookDto>[], @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) this.nextCursor}): _books = books;
  factory _AudioSiloBooksResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBooksResponseDtoFromJson(json);

 final  List<AudioSiloBookDto> _books;
@override@JsonKey(name: 'books') List<AudioSiloBookDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) final  String? nextCursor;

/// Create a copy of AudioSiloBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloBooksResponseDtoCopyWith<_AudioSiloBooksResponseDto> get copyWith => __$AudioSiloBooksResponseDtoCopyWithImpl<_AudioSiloBooksResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloBooksResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloBooksResponseDto&&const DeepCollectionEquality().equals(other.books, _books)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_books),nextCursor);
}

@override
String toString() {
    return 'AudioSiloBooksResponseDto(books: $books, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloBooksResponseDtoCopyWith<$Res> implements $AudioSiloBooksResponseDtoCopyWith<$Res> {
  factory _$AudioSiloBooksResponseDtoCopyWith(_AudioSiloBooksResponseDto value, $Res Function(_AudioSiloBooksResponseDto) _then) = __$AudioSiloBooksResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'books') List<AudioSiloBookDto> books,@JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? nextCursor
});




}
/// @nodoc
class __$AudioSiloBooksResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloBooksResponseDtoCopyWith<$Res> {
  __$AudioSiloBooksResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloBooksResponseDto _self;
  final $Res Function(_AudioSiloBooksResponseDto) _then;

/// Create a copy of AudioSiloBooksResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? books = null,Object? nextCursor = freezed,}) {
  return _then(_AudioSiloBooksResponseDto(
books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloChaptersResponseDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? get path;@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) bool get isFolder;@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? get codec;@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? get directPlayable;@JsonKey(name: 'files') List<AudioSiloBookFileDto> get files;@JsonKey(name: 'chapters') List<AudioSiloChapterDto> get chapters;
/// Create a copy of AudioSiloChaptersResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloChaptersResponseDtoCopyWith<AudioSiloChaptersResponseDto> get copyWith => _$AudioSiloChaptersResponseDtoCopyWithImpl<AudioSiloChaptersResponseDto>(this as AudioSiloChaptersResponseDto, _$identity);

  /// Serializes this AudioSiloChaptersResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloChaptersResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloChaptersResponseDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.isFolder, _this.isFolder) || other.isFolder == _this.isFolder)&&(identical(other.codec, _this.codec) || other.codec == _this.codec)&&(identical(other.directPlayable, _this.directPlayable) || other.directPlayable == _this.directPlayable)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloChaptersResponseDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.duration,_this.isFolder,_this.codec,_this.directPlayable,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.chapters));
}

@override
String toString() {
  final _this = this as AudioSiloChaptersResponseDto;
  return 'AudioSiloChaptersResponseDto(libraryId: ${_this.libraryId}, path: ${_this.path}, duration: ${_this.duration}, isFolder: ${_this.isFolder}, codec: ${_this.codec}, directPlayable: ${_this.directPlayable}, files: ${_this.files}, chapters: ${_this.chapters})';
}


}

/// @nodoc
abstract mixin class $AudioSiloChaptersResponseDtoCopyWith<$Res>  {
  factory $AudioSiloChaptersResponseDtoCopyWith(AudioSiloChaptersResponseDto value, $Res Function(AudioSiloChaptersResponseDto) _then) = _$AudioSiloChaptersResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) bool isFolder,@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? directPlayable,@JsonKey(name: 'files') List<AudioSiloBookFileDto> files,@JsonKey(name: 'chapters') List<AudioSiloChapterDto> chapters
});




}
/// @nodoc
class _$AudioSiloChaptersResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloChaptersResponseDtoCopyWith<$Res> {
  _$AudioSiloChaptersResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloChaptersResponseDto _self;
  final $Res Function(AudioSiloChaptersResponseDto) _then;

/// Create a copy of AudioSiloChaptersResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? duration = freezed,Object? isFolder = null,Object? codec = freezed,Object? directPlayable = freezed,Object? files = null,Object? chapters = null,}) {
  return _then(AudioSiloChaptersResponseDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,directPlayable: freezed == directPlayable ? _self.directPlayable : directPlayable // ignore: cast_nullable_to_non_nullable
as bool?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookFileDto>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloChapterDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloChaptersResponseDto].
extension AudioSiloChaptersResponseDtoPatterns on AudioSiloChaptersResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloChaptersResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloChaptersResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloChaptersResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloChaptersResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloChaptersResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloChaptersResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic)  bool isFolder, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic)  bool? directPlayable, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files, @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloChaptersResponseDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.duration,_that.isFolder,_that.codec,_that.directPlayable,_that.files,_that.chapters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic)  bool isFolder, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic)  bool? directPlayable, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files, @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloChaptersResponseDto():
return $default(_that.libraryId,_that.path,_that.duration,_that.isFolder,_that.codec,_that.directPlayable,_that.files,_that.chapters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic)  String? path, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic)  bool isFolder, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic)  bool? directPlayable, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files, @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloChaptersResponseDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.duration,_that.isFolder,_that.codec,_that.directPlayable,_that.files,_that.chapters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloChaptersResponseDto implements AudioSiloChaptersResponseDto {
  const _AudioSiloChaptersResponseDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) this.path, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) this.isFolder = false, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) this.codec, @JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) this.directPlayable, @JsonKey(name: 'files')  List<AudioSiloBookFileDto> files = const <AudioSiloBookFileDto>[], @JsonKey(name: 'chapters')  List<AudioSiloChapterDto> chapters = const <AudioSiloChapterDto>[]}): _files = files,_chapters = chapters;
  factory _AudioSiloChaptersResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloChaptersResponseDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) final  String? path;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) final  bool isFolder;
@override@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) final  String? codec;
@override@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) final  bool? directPlayable;
 final  List<AudioSiloBookFileDto> _files;
@override@JsonKey(name: 'files') List<AudioSiloBookFileDto> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

 final  List<AudioSiloChapterDto> _chapters;
@override@JsonKey(name: 'chapters') List<AudioSiloChapterDto> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}


/// Create a copy of AudioSiloChaptersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloChaptersResponseDtoCopyWith<_AudioSiloChaptersResponseDto> get copyWith => __$AudioSiloChaptersResponseDtoCopyWithImpl<_AudioSiloChaptersResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloChaptersResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloChaptersResponseDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.isFolder, isFolder) || other.isFolder == isFolder)&&(identical(other.codec, codec) || other.codec == codec)&&(identical(other.directPlayable, directPlayable) || other.directPlayable == directPlayable)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.chapters, _chapters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,duration,isFolder,codec,directPlayable,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_chapters));
}

@override
String toString() {
    return 'AudioSiloChaptersResponseDto(libraryId: $libraryId, path: $path, duration: $duration, isFolder: $isFolder, codec: $codec, directPlayable: $directPlayable, files: $files, chapters: $chapters)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloChaptersResponseDtoCopyWith<$Res> implements $AudioSiloChaptersResponseDtoCopyWith<$Res> {
  factory _$AudioSiloChaptersResponseDtoCopyWith(_AudioSiloChaptersResponseDto value, $Res Function(_AudioSiloChaptersResponseDto) _then) = __$AudioSiloChaptersResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'is_folder', fromJson: jsonBoolRequiredFromDynamic) bool isFolder,@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,@JsonKey(name: 'direct_playable', fromJson: jsonBoolFromDynamic) bool? directPlayable,@JsonKey(name: 'files') List<AudioSiloBookFileDto> files,@JsonKey(name: 'chapters') List<AudioSiloChapterDto> chapters
});




}
/// @nodoc
class __$AudioSiloChaptersResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloChaptersResponseDtoCopyWith<$Res> {
  __$AudioSiloChaptersResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloChaptersResponseDto _self;
  final $Res Function(_AudioSiloChaptersResponseDto) _then;

/// Create a copy of AudioSiloChaptersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? duration = freezed,Object? isFolder = null,Object? codec = freezed,Object? directPlayable = freezed,Object? files = null,Object? chapters = null,}) {
  return _then(_AudioSiloChaptersResponseDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,directPlayable: freezed == directPlayable ? _self.directPlayable : directPlayable // ignore: cast_nullable_to_non_nullable
as bool?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<AudioSiloBookFileDto>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloChapterDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloListItemDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path; AudioSiloBookDto? get book;
/// Create a copy of AudioSiloListItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloListItemDtoCopyWith<AudioSiloListItemDto> get copyWith => _$AudioSiloListItemDtoCopyWithImpl<AudioSiloListItemDto>(this as AudioSiloListItemDto, _$identity);

  /// Serializes this AudioSiloListItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloListItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloListItemDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.book, _this.book) || other.book == _this.book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloListItemDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.book);
}

@override
String toString() {
  final _this = this as AudioSiloListItemDto;
  return 'AudioSiloListItemDto(libraryId: ${_this.libraryId}, path: ${_this.path}, book: ${_this.book})';
}


}

/// @nodoc
abstract mixin class $AudioSiloListItemDtoCopyWith<$Res>  {
  factory $AudioSiloListItemDtoCopyWith(AudioSiloListItemDto value, $Res Function(AudioSiloListItemDto) _then) = _$AudioSiloListItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path, AudioSiloBookDto? book
});


$AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class _$AudioSiloListItemDtoCopyWithImpl<$Res>
    implements $AudioSiloListItemDtoCopyWith<$Res> {
  _$AudioSiloListItemDtoCopyWithImpl(this._self, this._then);

  final AudioSiloListItemDto _self;
  final $Res Function(AudioSiloListItemDto) _then;

/// Create a copy of AudioSiloListItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? book = freezed,}) {
  return _then(AudioSiloListItemDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}
/// Create a copy of AudioSiloListItemDto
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


/// Adds pattern-matching-related methods to [AudioSiloListItemDto].
extension AudioSiloListItemDtoPatterns on AudioSiloListItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloListItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloListItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloListItemDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloListItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloListItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloListItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path,  AudioSiloBookDto? book)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloListItemDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path,  AudioSiloBookDto? book)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloListItemDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path,  AudioSiloBookDto? book)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloListItemDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.book);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloListItemDto implements AudioSiloListItemDto {
  const _AudioSiloListItemDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, this.book});
  factory _AudioSiloListItemDto.fromJson(Map<String, dynamic> json) => _$AudioSiloListItemDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override final  AudioSiloBookDto? book;

/// Create a copy of AudioSiloListItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloListItemDtoCopyWith<_AudioSiloListItemDto> get copyWith => __$AudioSiloListItemDtoCopyWithImpl<_AudioSiloListItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloListItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloListItemDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.book, book) || other.book == book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,book);
}

@override
String toString() {
    return 'AudioSiloListItemDto(libraryId: $libraryId, path: $path, book: $book)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloListItemDtoCopyWith<$Res> implements $AudioSiloListItemDtoCopyWith<$Res> {
  factory _$AudioSiloListItemDtoCopyWith(_AudioSiloListItemDto value, $Res Function(_AudioSiloListItemDto) _then) = __$AudioSiloListItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path, AudioSiloBookDto? book
});


@override $AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class __$AudioSiloListItemDtoCopyWithImpl<$Res>
    implements _$AudioSiloListItemDtoCopyWith<$Res> {
  __$AudioSiloListItemDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloListItemDto _self;
  final $Res Function(_AudioSiloListItemDto) _then;

/// Create a copy of AudioSiloListItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? book = freezed,}) {
  return _then(_AudioSiloListItemDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}

/// Create a copy of AudioSiloListItemDto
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
mixin _$AudioSiloQueueDto {

 List<AudioSiloListItemDto> get queue;
/// Create a copy of AudioSiloQueueDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloQueueDtoCopyWith<AudioSiloQueueDto> get copyWith => _$AudioSiloQueueDtoCopyWithImpl<AudioSiloQueueDto>(this as AudioSiloQueueDto, _$identity);

  /// Serializes this AudioSiloQueueDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloQueueDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloQueueDto&&const DeepCollectionEquality().equals(other.queue, _this.queue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloQueueDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.queue));
}

@override
String toString() {
  final _this = this as AudioSiloQueueDto;
  return 'AudioSiloQueueDto(queue: ${_this.queue})';
}


}

/// @nodoc
abstract mixin class $AudioSiloQueueDtoCopyWith<$Res>  {
  factory $AudioSiloQueueDtoCopyWith(AudioSiloQueueDto value, $Res Function(AudioSiloQueueDto) _then) = _$AudioSiloQueueDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloListItemDto> queue
});




}
/// @nodoc
class _$AudioSiloQueueDtoCopyWithImpl<$Res>
    implements $AudioSiloQueueDtoCopyWith<$Res> {
  _$AudioSiloQueueDtoCopyWithImpl(this._self, this._then);

  final AudioSiloQueueDto _self;
  final $Res Function(AudioSiloQueueDto) _then;

/// Create a copy of AudioSiloQueueDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? queue = null,}) {
  return _then(AudioSiloQueueDto(
queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<AudioSiloListItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloQueueDto].
extension AudioSiloQueueDtoPatterns on AudioSiloQueueDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloQueueDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloQueueDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloQueueDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloQueueDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloQueueDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloQueueDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloListItemDto> queue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloQueueDto() when $default != null:
return $default(_that.queue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloListItemDto> queue)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloQueueDto():
return $default(_that.queue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloListItemDto> queue)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloQueueDto() when $default != null:
return $default(_that.queue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloQueueDto implements AudioSiloQueueDto {
  const _AudioSiloQueueDto({required  List<AudioSiloListItemDto> queue}): _queue = queue;
  factory _AudioSiloQueueDto.fromJson(Map<String, dynamic> json) => _$AudioSiloQueueDtoFromJson(json);

 final  List<AudioSiloListItemDto> _queue;
@override List<AudioSiloListItemDto> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}


/// Create a copy of AudioSiloQueueDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloQueueDtoCopyWith<_AudioSiloQueueDto> get copyWith => __$AudioSiloQueueDtoCopyWithImpl<_AudioSiloQueueDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloQueueDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloQueueDto&&const DeepCollectionEquality().equals(other.queue, _queue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_queue));
}

@override
String toString() {
    return 'AudioSiloQueueDto(queue: $queue)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloQueueDtoCopyWith<$Res> implements $AudioSiloQueueDtoCopyWith<$Res> {
  factory _$AudioSiloQueueDtoCopyWith(_AudioSiloQueueDto value, $Res Function(_AudioSiloQueueDto) _then) = __$AudioSiloQueueDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloListItemDto> queue
});




}
/// @nodoc
class __$AudioSiloQueueDtoCopyWithImpl<$Res>
    implements _$AudioSiloQueueDtoCopyWith<$Res> {
  __$AudioSiloQueueDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloQueueDto _self;
  final $Res Function(_AudioSiloQueueDto) _then;

/// Create a copy of AudioSiloQueueDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? queue = null,}) {
  return _then(_AudioSiloQueueDto(
queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<AudioSiloListItemDto>,
  ));
}


}

// dart format on
