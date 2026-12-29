// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_meta_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloMetaPersonRefDto {

 String get id; String get name;
/// Create a copy of AudioSiloMetaPersonRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaPersonRefDtoCopyWith<AudioSiloMetaPersonRefDto> get copyWith => _$AudioSiloMetaPersonRefDtoCopyWithImpl<AudioSiloMetaPersonRefDto>(this as AudioSiloMetaPersonRefDto, _$identity);

  /// Serializes this AudioSiloMetaPersonRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaPersonRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaPersonRefDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaPersonRefDto;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as AudioSiloMetaPersonRefDto;
  return 'AudioSiloMetaPersonRefDto(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaPersonRefDtoCopyWith<$Res>  {
  factory $AudioSiloMetaPersonRefDtoCopyWith(AudioSiloMetaPersonRefDto value, $Res Function(AudioSiloMetaPersonRefDto) _then) = _$AudioSiloMetaPersonRefDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$AudioSiloMetaPersonRefDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaPersonRefDtoCopyWith<$Res> {
  _$AudioSiloMetaPersonRefDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaPersonRefDto _self;
  final $Res Function(AudioSiloMetaPersonRefDto) _then;

/// Create a copy of AudioSiloMetaPersonRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(AudioSiloMetaPersonRefDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaPersonRefDto].
extension AudioSiloMetaPersonRefDtoPatterns on AudioSiloMetaPersonRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaPersonRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaPersonRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaPersonRefDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaPersonRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaPersonRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaPersonRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaPersonRefDto() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaPersonRefDto():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaPersonRefDto() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaPersonRefDto implements AudioSiloMetaPersonRefDto {
  const _AudioSiloMetaPersonRefDto({required this.id, required this.name});
  factory _AudioSiloMetaPersonRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaPersonRefDtoFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of AudioSiloMetaPersonRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaPersonRefDtoCopyWith<_AudioSiloMetaPersonRefDto> get copyWith => __$AudioSiloMetaPersonRefDtoCopyWithImpl<_AudioSiloMetaPersonRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaPersonRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaPersonRefDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'AudioSiloMetaPersonRefDto(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaPersonRefDtoCopyWith<$Res> implements $AudioSiloMetaPersonRefDtoCopyWith<$Res> {
  factory _$AudioSiloMetaPersonRefDtoCopyWith(_AudioSiloMetaPersonRefDto value, $Res Function(_AudioSiloMetaPersonRefDto) _then) = __$AudioSiloMetaPersonRefDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$AudioSiloMetaPersonRefDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaPersonRefDtoCopyWith<$Res> {
  __$AudioSiloMetaPersonRefDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaPersonRefDto _self;
  final $Res Function(_AudioSiloMetaPersonRefDto) _then;

/// Create a copy of AudioSiloMetaPersonRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_AudioSiloMetaPersonRefDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMetaSeriesRefDto {

 String get id; String get name; String get position;@JsonKey(name: 'ordering_of') String? get orderingOf;
/// Create a copy of AudioSiloMetaSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaSeriesRefDtoCopyWith<AudioSiloMetaSeriesRefDto> get copyWith => _$AudioSiloMetaSeriesRefDtoCopyWithImpl<AudioSiloMetaSeriesRefDto>(this as AudioSiloMetaSeriesRefDto, _$identity);

  /// Serializes this AudioSiloMetaSeriesRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaSeriesRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaSeriesRefDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.orderingOf, _this.orderingOf) || other.orderingOf == _this.orderingOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaSeriesRefDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.position,_this.orderingOf);
}

@override
String toString() {
  final _this = this as AudioSiloMetaSeriesRefDto;
  return 'AudioSiloMetaSeriesRefDto(id: ${_this.id}, name: ${_this.name}, position: ${_this.position}, orderingOf: ${_this.orderingOf})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaSeriesRefDtoCopyWith<$Res>  {
  factory $AudioSiloMetaSeriesRefDtoCopyWith(AudioSiloMetaSeriesRefDto value, $Res Function(AudioSiloMetaSeriesRefDto) _then) = _$AudioSiloMetaSeriesRefDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String position,@JsonKey(name: 'ordering_of') String? orderingOf
});




}
/// @nodoc
class _$AudioSiloMetaSeriesRefDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaSeriesRefDtoCopyWith<$Res> {
  _$AudioSiloMetaSeriesRefDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaSeriesRefDto _self;
  final $Res Function(AudioSiloMetaSeriesRefDto) _then;

/// Create a copy of AudioSiloMetaSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? position = null,Object? orderingOf = freezed,}) {
  return _then(AudioSiloMetaSeriesRefDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,orderingOf: freezed == orderingOf ? _self.orderingOf : orderingOf // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaSeriesRefDto].
extension AudioSiloMetaSeriesRefDtoPatterns on AudioSiloMetaSeriesRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaSeriesRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaSeriesRefDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaSeriesRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String position, @JsonKey(name: 'ordering_of')  String? orderingOf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesRefDto() when $default != null:
return $default(_that.id,_that.name,_that.position,_that.orderingOf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String position, @JsonKey(name: 'ordering_of')  String? orderingOf)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesRefDto():
return $default(_that.id,_that.name,_that.position,_that.orderingOf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String position, @JsonKey(name: 'ordering_of')  String? orderingOf)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesRefDto() when $default != null:
return $default(_that.id,_that.name,_that.position,_that.orderingOf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaSeriesRefDto implements AudioSiloMetaSeriesRefDto {
  const _AudioSiloMetaSeriesRefDto({required this.id, required this.name, required this.position, @JsonKey(name: 'ordering_of') this.orderingOf});
  factory _AudioSiloMetaSeriesRefDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaSeriesRefDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String position;
@override@JsonKey(name: 'ordering_of') final  String? orderingOf;

/// Create a copy of AudioSiloMetaSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaSeriesRefDtoCopyWith<_AudioSiloMetaSeriesRefDto> get copyWith => __$AudioSiloMetaSeriesRefDtoCopyWithImpl<_AudioSiloMetaSeriesRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaSeriesRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaSeriesRefDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position)&&(identical(other.orderingOf, orderingOf) || other.orderingOf == orderingOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,position,orderingOf);
}

@override
String toString() {
    return 'AudioSiloMetaSeriesRefDto(id: $id, name: $name, position: $position, orderingOf: $orderingOf)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaSeriesRefDtoCopyWith<$Res> implements $AudioSiloMetaSeriesRefDtoCopyWith<$Res> {
  factory _$AudioSiloMetaSeriesRefDtoCopyWith(_AudioSiloMetaSeriesRefDto value, $Res Function(_AudioSiloMetaSeriesRefDto) _then) = __$AudioSiloMetaSeriesRefDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String position,@JsonKey(name: 'ordering_of') String? orderingOf
});




}
/// @nodoc
class __$AudioSiloMetaSeriesRefDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaSeriesRefDtoCopyWith<$Res> {
  __$AudioSiloMetaSeriesRefDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaSeriesRefDto _self;
  final $Res Function(_AudioSiloMetaSeriesRefDto) _then;

/// Create a copy of AudioSiloMetaSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? position = null,Object? orderingOf = freezed,}) {
  return _then(_AudioSiloMetaSeriesRefDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,orderingOf: freezed == orderingOf ? _self.orderingOf : orderingOf // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMetaPositionDto {

 int get chapter;
/// Create a copy of AudioSiloMetaPositionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaPositionDtoCopyWith<AudioSiloMetaPositionDto> get copyWith => _$AudioSiloMetaPositionDtoCopyWithImpl<AudioSiloMetaPositionDto>(this as AudioSiloMetaPositionDto, _$identity);

  /// Serializes this AudioSiloMetaPositionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaPositionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaPositionDto&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaPositionDto;
  return Object.hash(runtimeType,_this.chapter);
}

@override
String toString() {
  final _this = this as AudioSiloMetaPositionDto;
  return 'AudioSiloMetaPositionDto(chapter: ${_this.chapter})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaPositionDtoCopyWith<$Res>  {
  factory $AudioSiloMetaPositionDtoCopyWith(AudioSiloMetaPositionDto value, $Res Function(AudioSiloMetaPositionDto) _then) = _$AudioSiloMetaPositionDtoCopyWithImpl;
@useResult
$Res call({
 int chapter
});




}
/// @nodoc
class _$AudioSiloMetaPositionDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaPositionDtoCopyWith<$Res> {
  _$AudioSiloMetaPositionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaPositionDto _self;
  final $Res Function(AudioSiloMetaPositionDto) _then;

/// Create a copy of AudioSiloMetaPositionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,}) {
  return _then(AudioSiloMetaPositionDto(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaPositionDto].
extension AudioSiloMetaPositionDtoPatterns on AudioSiloMetaPositionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaPositionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaPositionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaPositionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaPositionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaPositionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaPositionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int chapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaPositionDto() when $default != null:
return $default(_that.chapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int chapter)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaPositionDto():
return $default(_that.chapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int chapter)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaPositionDto() when $default != null:
return $default(_that.chapter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaPositionDto implements AudioSiloMetaPositionDto {
  const _AudioSiloMetaPositionDto({required this.chapter});
  factory _AudioSiloMetaPositionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaPositionDtoFromJson(json);

@override final  int chapter;

/// Create a copy of AudioSiloMetaPositionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaPositionDtoCopyWith<_AudioSiloMetaPositionDto> get copyWith => __$AudioSiloMetaPositionDtoCopyWithImpl<_AudioSiloMetaPositionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaPositionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaPositionDto&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter);
}

@override
String toString() {
    return 'AudioSiloMetaPositionDto(chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaPositionDtoCopyWith<$Res> implements $AudioSiloMetaPositionDtoCopyWith<$Res> {
  factory _$AudioSiloMetaPositionDtoCopyWith(_AudioSiloMetaPositionDto value, $Res Function(_AudioSiloMetaPositionDto) _then) = __$AudioSiloMetaPositionDtoCopyWithImpl;
@override @useResult
$Res call({
 int chapter
});




}
/// @nodoc
class __$AudioSiloMetaPositionDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaPositionDtoCopyWith<$Res> {
  __$AudioSiloMetaPositionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaPositionDto _self;
  final $Res Function(_AudioSiloMetaPositionDto) _then;

/// Create a copy of AudioSiloMetaPositionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,}) {
  return _then(_AudioSiloMetaPositionDto(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMetaCharacterDto {

 String get id; String get name; List<String> get aliases; String? get role; AudioSiloMetaPositionDto? get reveal; String? get description;
/// Create a copy of AudioSiloMetaCharacterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaCharacterDtoCopyWith<AudioSiloMetaCharacterDto> get copyWith => _$AudioSiloMetaCharacterDtoCopyWithImpl<AudioSiloMetaCharacterDto>(this as AudioSiloMetaCharacterDto, _$identity);

  /// Serializes this AudioSiloMetaCharacterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaCharacterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaCharacterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.aliases, _this.aliases)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.reveal, _this.reveal) || other.reveal == _this.reveal)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaCharacterDto;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.aliases),_this.role,_this.reveal,_this.description);
}

@override
String toString() {
  final _this = this as AudioSiloMetaCharacterDto;
  return 'AudioSiloMetaCharacterDto(id: ${_this.id}, name: ${_this.name}, aliases: ${_this.aliases}, role: ${_this.role}, reveal: ${_this.reveal}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaCharacterDtoCopyWith<$Res>  {
  factory $AudioSiloMetaCharacterDtoCopyWith(AudioSiloMetaCharacterDto value, $Res Function(AudioSiloMetaCharacterDto) _then) = _$AudioSiloMetaCharacterDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> aliases, String? role, AudioSiloMetaPositionDto? reveal, String? description
});


$AudioSiloMetaPositionDtoCopyWith<$Res>? get reveal;

}
/// @nodoc
class _$AudioSiloMetaCharacterDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaCharacterDtoCopyWith<$Res> {
  _$AudioSiloMetaCharacterDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaCharacterDto _self;
  final $Res Function(AudioSiloMetaCharacterDto) _then;

/// Create a copy of AudioSiloMetaCharacterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? role = freezed,Object? reveal = freezed,Object? description = freezed,}) {
  return _then(AudioSiloMetaCharacterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,reveal: freezed == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaPositionDto?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloMetaCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaPositionDtoCopyWith<$Res>? get reveal {
    if (_self.reveal == null) {
    return null;
  }

  return $AudioSiloMetaPositionDtoCopyWith<$Res>(_self.reveal!, (value) {
    return _then(_self.copyWith(reveal: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloMetaCharacterDto].
extension AudioSiloMetaCharacterDtoPatterns on AudioSiloMetaCharacterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaCharacterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaCharacterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaCharacterDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaCharacterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaCharacterDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaCharacterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> aliases,  String? role,  AudioSiloMetaPositionDto? reveal,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaCharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.reveal,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> aliases,  String? role,  AudioSiloMetaPositionDto? reveal,  String? description)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaCharacterDto():
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.reveal,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> aliases,  String? role,  AudioSiloMetaPositionDto? reveal,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaCharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.reveal,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaCharacterDto implements AudioSiloMetaCharacterDto {
  const _AudioSiloMetaCharacterDto({required this.id, required this.name,  List<String> aliases = const <String>[], this.role, this.reveal, this.description}): _aliases = aliases;
  factory _AudioSiloMetaCharacterDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaCharacterDtoFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _aliases;
@override@JsonKey() List<String> get aliases {
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aliases);
}

@override final  String? role;
@override final  AudioSiloMetaPositionDto? reveal;
@override final  String? description;

/// Create a copy of AudioSiloMetaCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaCharacterDtoCopyWith<_AudioSiloMetaCharacterDto> get copyWith => __$AudioSiloMetaCharacterDtoCopyWithImpl<_AudioSiloMetaCharacterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaCharacterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaCharacterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.aliases, _aliases)&&(identical(other.role, role) || other.role == role)&&(identical(other.reveal, reveal) || other.reveal == reveal)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_aliases),role,reveal,description);
}

@override
String toString() {
    return 'AudioSiloMetaCharacterDto(id: $id, name: $name, aliases: $aliases, role: $role, reveal: $reveal, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaCharacterDtoCopyWith<$Res> implements $AudioSiloMetaCharacterDtoCopyWith<$Res> {
  factory _$AudioSiloMetaCharacterDtoCopyWith(_AudioSiloMetaCharacterDto value, $Res Function(_AudioSiloMetaCharacterDto) _then) = __$AudioSiloMetaCharacterDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> aliases, String? role, AudioSiloMetaPositionDto? reveal, String? description
});


@override $AudioSiloMetaPositionDtoCopyWith<$Res>? get reveal;

}
/// @nodoc
class __$AudioSiloMetaCharacterDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaCharacterDtoCopyWith<$Res> {
  __$AudioSiloMetaCharacterDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaCharacterDto _self;
  final $Res Function(_AudioSiloMetaCharacterDto) _then;

/// Create a copy of AudioSiloMetaCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? role = freezed,Object? reveal = freezed,Object? description = freezed,}) {
  return _then(_AudioSiloMetaCharacterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,reveal: freezed == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaPositionDto?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloMetaCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaPositionDtoCopyWith<$Res>? get reveal {
    if (_self.reveal == null) {
    return null;
  }

  return $AudioSiloMetaPositionDtoCopyWith<$Res>(_self.reveal!, (value) {
    return _then(_self.copyWith(reveal: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloMetaRecapDto {

 AudioSiloMetaPositionDto? get through; String? get scope; String get text;
/// Create a copy of AudioSiloMetaRecapDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaRecapDtoCopyWith<AudioSiloMetaRecapDto> get copyWith => _$AudioSiloMetaRecapDtoCopyWithImpl<AudioSiloMetaRecapDto>(this as AudioSiloMetaRecapDto, _$identity);

  /// Serializes this AudioSiloMetaRecapDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaRecapDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaRecapDto&&(identical(other.through, _this.through) || other.through == _this.through)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaRecapDto;
  return Object.hash(runtimeType,_this.through,_this.scope,_this.text);
}

@override
String toString() {
  final _this = this as AudioSiloMetaRecapDto;
  return 'AudioSiloMetaRecapDto(through: ${_this.through}, scope: ${_this.scope}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaRecapDtoCopyWith<$Res>  {
  factory $AudioSiloMetaRecapDtoCopyWith(AudioSiloMetaRecapDto value, $Res Function(AudioSiloMetaRecapDto) _then) = _$AudioSiloMetaRecapDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloMetaPositionDto? through, String? scope, String text
});


$AudioSiloMetaPositionDtoCopyWith<$Res>? get through;

}
/// @nodoc
class _$AudioSiloMetaRecapDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaRecapDtoCopyWith<$Res> {
  _$AudioSiloMetaRecapDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaRecapDto _self;
  final $Res Function(AudioSiloMetaRecapDto) _then;

/// Create a copy of AudioSiloMetaRecapDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? through = freezed,Object? scope = freezed,Object? text = null,}) {
  return _then(AudioSiloMetaRecapDto(
through: freezed == through ? _self.through : through // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaPositionDto?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of AudioSiloMetaRecapDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaPositionDtoCopyWith<$Res>? get through {
    if (_self.through == null) {
    return null;
  }

  return $AudioSiloMetaPositionDtoCopyWith<$Res>(_self.through!, (value) {
    return _then(_self.copyWith(through: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloMetaRecapDto].
extension AudioSiloMetaRecapDtoPatterns on AudioSiloMetaRecapDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaRecapDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaRecapDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaRecapDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaRecapDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaRecapDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaRecapDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloMetaPositionDto? through,  String? scope,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaRecapDto() when $default != null:
return $default(_that.through,_that.scope,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloMetaPositionDto? through,  String? scope,  String text)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaRecapDto():
return $default(_that.through,_that.scope,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloMetaPositionDto? through,  String? scope,  String text)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaRecapDto() when $default != null:
return $default(_that.through,_that.scope,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaRecapDto implements AudioSiloMetaRecapDto {
  const _AudioSiloMetaRecapDto({this.through, this.scope, required this.text});
  factory _AudioSiloMetaRecapDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaRecapDtoFromJson(json);

@override final  AudioSiloMetaPositionDto? through;
@override final  String? scope;
@override final  String text;

/// Create a copy of AudioSiloMetaRecapDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaRecapDtoCopyWith<_AudioSiloMetaRecapDto> get copyWith => __$AudioSiloMetaRecapDtoCopyWithImpl<_AudioSiloMetaRecapDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaRecapDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaRecapDto&&(identical(other.through, through) || other.through == through)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,through,scope,text);
}

@override
String toString() {
    return 'AudioSiloMetaRecapDto(through: $through, scope: $scope, text: $text)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaRecapDtoCopyWith<$Res> implements $AudioSiloMetaRecapDtoCopyWith<$Res> {
  factory _$AudioSiloMetaRecapDtoCopyWith(_AudioSiloMetaRecapDto value, $Res Function(_AudioSiloMetaRecapDto) _then) = __$AudioSiloMetaRecapDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloMetaPositionDto? through, String? scope, String text
});


@override $AudioSiloMetaPositionDtoCopyWith<$Res>? get through;

}
/// @nodoc
class __$AudioSiloMetaRecapDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaRecapDtoCopyWith<$Res> {
  __$AudioSiloMetaRecapDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaRecapDto _self;
  final $Res Function(_AudioSiloMetaRecapDto) _then;

/// Create a copy of AudioSiloMetaRecapDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? through = freezed,Object? scope = freezed,Object? text = null,}) {
  return _then(_AudioSiloMetaRecapDto(
through: freezed == through ? _self.through : through // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaPositionDto?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AudioSiloMetaRecapDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaPositionDtoCopyWith<$Res>? get through {
    if (_self.through == null) {
    return null;
  }

  return $AudioSiloMetaPositionDtoCopyWith<$Res>(_self.through!, (value) {
    return _then(_self.copyWith(through: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloMetaRecapSummaryDto {

@JsonKey(name: 'in_short') String? get inShort; String? get ending;
/// Create a copy of AudioSiloMetaRecapSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaRecapSummaryDtoCopyWith<AudioSiloMetaRecapSummaryDto> get copyWith => _$AudioSiloMetaRecapSummaryDtoCopyWithImpl<AudioSiloMetaRecapSummaryDto>(this as AudioSiloMetaRecapSummaryDto, _$identity);

  /// Serializes this AudioSiloMetaRecapSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaRecapSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaRecapSummaryDto&&(identical(other.inShort, _this.inShort) || other.inShort == _this.inShort)&&(identical(other.ending, _this.ending) || other.ending == _this.ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaRecapSummaryDto;
  return Object.hash(runtimeType,_this.inShort,_this.ending);
}

@override
String toString() {
  final _this = this as AudioSiloMetaRecapSummaryDto;
  return 'AudioSiloMetaRecapSummaryDto(inShort: ${_this.inShort}, ending: ${_this.ending})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaRecapSummaryDtoCopyWith<$Res>  {
  factory $AudioSiloMetaRecapSummaryDtoCopyWith(AudioSiloMetaRecapSummaryDto value, $Res Function(AudioSiloMetaRecapSummaryDto) _then) = _$AudioSiloMetaRecapSummaryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'in_short') String? inShort, String? ending
});




}
/// @nodoc
class _$AudioSiloMetaRecapSummaryDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaRecapSummaryDtoCopyWith<$Res> {
  _$AudioSiloMetaRecapSummaryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaRecapSummaryDto _self;
  final $Res Function(AudioSiloMetaRecapSummaryDto) _then;

/// Create a copy of AudioSiloMetaRecapSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inShort = freezed,Object? ending = freezed,}) {
  return _then(AudioSiloMetaRecapSummaryDto(
inShort: freezed == inShort ? _self.inShort : inShort // ignore: cast_nullable_to_non_nullable
as String?,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaRecapSummaryDto].
extension AudioSiloMetaRecapSummaryDtoPatterns on AudioSiloMetaRecapSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaRecapSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaRecapSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaRecapSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaRecapSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaRecapSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaRecapSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'in_short')  String? inShort,  String? ending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaRecapSummaryDto() when $default != null:
return $default(_that.inShort,_that.ending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'in_short')  String? inShort,  String? ending)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaRecapSummaryDto():
return $default(_that.inShort,_that.ending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'in_short')  String? inShort,  String? ending)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaRecapSummaryDto() when $default != null:
return $default(_that.inShort,_that.ending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaRecapSummaryDto implements AudioSiloMetaRecapSummaryDto {
  const _AudioSiloMetaRecapSummaryDto({@JsonKey(name: 'in_short') this.inShort, this.ending});
  factory _AudioSiloMetaRecapSummaryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaRecapSummaryDtoFromJson(json);

@override@JsonKey(name: 'in_short') final  String? inShort;
@override final  String? ending;

/// Create a copy of AudioSiloMetaRecapSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaRecapSummaryDtoCopyWith<_AudioSiloMetaRecapSummaryDto> get copyWith => __$AudioSiloMetaRecapSummaryDtoCopyWithImpl<_AudioSiloMetaRecapSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaRecapSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaRecapSummaryDto&&(identical(other.inShort, inShort) || other.inShort == inShort)&&(identical(other.ending, ending) || other.ending == ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inShort,ending);
}

@override
String toString() {
    return 'AudioSiloMetaRecapSummaryDto(inShort: $inShort, ending: $ending)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaRecapSummaryDtoCopyWith<$Res> implements $AudioSiloMetaRecapSummaryDtoCopyWith<$Res> {
  factory _$AudioSiloMetaRecapSummaryDtoCopyWith(_AudioSiloMetaRecapSummaryDto value, $Res Function(_AudioSiloMetaRecapSummaryDto) _then) = __$AudioSiloMetaRecapSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'in_short') String? inShort, String? ending
});




}
/// @nodoc
class __$AudioSiloMetaRecapSummaryDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaRecapSummaryDtoCopyWith<$Res> {
  __$AudioSiloMetaRecapSummaryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaRecapSummaryDto _self;
  final $Res Function(_AudioSiloMetaRecapSummaryDto) _then;

/// Create a copy of AudioSiloMetaRecapSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inShort = freezed,Object? ending = freezed,}) {
  return _then(_AudioSiloMetaRecapSummaryDto(
inShort: freezed == inShort ? _self.inShort : inShort // ignore: cast_nullable_to_non_nullable
as String?,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMetaCommunityDescriptionDto {

 String get text; String? get license;
/// Create a copy of AudioSiloMetaCommunityDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaCommunityDescriptionDtoCopyWith<AudioSiloMetaCommunityDescriptionDto> get copyWith => _$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl<AudioSiloMetaCommunityDescriptionDto>(this as AudioSiloMetaCommunityDescriptionDto, _$identity);

  /// Serializes this AudioSiloMetaCommunityDescriptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaCommunityDescriptionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaCommunityDescriptionDto&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.license, _this.license) || other.license == _this.license));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaCommunityDescriptionDto;
  return Object.hash(runtimeType,_this.text,_this.license);
}

@override
String toString() {
  final _this = this as AudioSiloMetaCommunityDescriptionDto;
  return 'AudioSiloMetaCommunityDescriptionDto(text: ${_this.text}, license: ${_this.license})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>  {
  factory $AudioSiloMetaCommunityDescriptionDtoCopyWith(AudioSiloMetaCommunityDescriptionDto value, $Res Function(AudioSiloMetaCommunityDescriptionDto) _then) = _$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl;
@useResult
$Res call({
 String text, String? license
});




}
/// @nodoc
class _$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res> {
  _$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaCommunityDescriptionDto _self;
  final $Res Function(AudioSiloMetaCommunityDescriptionDto) _then;

/// Create a copy of AudioSiloMetaCommunityDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? license = freezed,}) {
  return _then(AudioSiloMetaCommunityDescriptionDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaCommunityDescriptionDto].
extension AudioSiloMetaCommunityDescriptionDtoPatterns on AudioSiloMetaCommunityDescriptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaCommunityDescriptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaCommunityDescriptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaCommunityDescriptionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaCommunityDescriptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaCommunityDescriptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaCommunityDescriptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  String? license)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaCommunityDescriptionDto() when $default != null:
return $default(_that.text,_that.license);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  String? license)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaCommunityDescriptionDto():
return $default(_that.text,_that.license);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  String? license)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaCommunityDescriptionDto() when $default != null:
return $default(_that.text,_that.license);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaCommunityDescriptionDto implements AudioSiloMetaCommunityDescriptionDto {
  const _AudioSiloMetaCommunityDescriptionDto({required this.text, this.license});
  factory _AudioSiloMetaCommunityDescriptionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaCommunityDescriptionDtoFromJson(json);

@override final  String text;
@override final  String? license;

/// Create a copy of AudioSiloMetaCommunityDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaCommunityDescriptionDtoCopyWith<_AudioSiloMetaCommunityDescriptionDto> get copyWith => __$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl<_AudioSiloMetaCommunityDescriptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaCommunityDescriptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaCommunityDescriptionDto&&(identical(other.text, text) || other.text == text)&&(identical(other.license, license) || other.license == license));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,license);
}

@override
String toString() {
    return 'AudioSiloMetaCommunityDescriptionDto(text: $text, license: $license)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res> implements $AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res> {
  factory _$AudioSiloMetaCommunityDescriptionDtoCopyWith(_AudioSiloMetaCommunityDescriptionDto value, $Res Function(_AudioSiloMetaCommunityDescriptionDto) _then) = __$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl;
@override @useResult
$Res call({
 String text, String? license
});




}
/// @nodoc
class __$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res> {
  __$AudioSiloMetaCommunityDescriptionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaCommunityDescriptionDto _self;
  final $Res Function(_AudioSiloMetaCommunityDescriptionDto) _then;

/// Create a copy of AudioSiloMetaCommunityDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? license = freezed,}) {
  return _then(_AudioSiloMetaCommunityDescriptionDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMetaWorkDetailDto {

 String get id; String get title; String? get subtitle; List<AudioSiloMetaPersonRefDto> get authors; String? get language;@JsonKey(name: 'first_published') String? get firstPublished; String? get description; List<AudioSiloMetaSeriesRefDto> get series; List<AudioSiloMetaCharacterDto> get characters; List<AudioSiloMetaRecapDto> get recaps;@JsonKey(name: 'recap_summary') AudioSiloMetaRecapSummaryDto? get recapSummary;@JsonKey(name: 'community_description') AudioSiloMetaCommunityDescriptionDto? get communityDescription;
/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDetailDtoCopyWith<AudioSiloMetaWorkDetailDto> get copyWith => _$AudioSiloMetaWorkDetailDtoCopyWithImpl<AudioSiloMetaWorkDetailDto>(this as AudioSiloMetaWorkDetailDto, _$identity);

  /// Serializes this AudioSiloMetaWorkDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaWorkDetailDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaWorkDetailDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.firstPublished, _this.firstPublished) || other.firstPublished == _this.firstPublished)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.series, _this.series)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&const DeepCollectionEquality().equals(other.recaps, _this.recaps)&&(identical(other.recapSummary, _this.recapSummary) || other.recapSummary == _this.recapSummary)&&(identical(other.communityDescription, _this.communityDescription) || other.communityDescription == _this.communityDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaWorkDetailDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.subtitle,const DeepCollectionEquality().hash(_this.authors),_this.language,_this.firstPublished,_this.description,const DeepCollectionEquality().hash(_this.series),const DeepCollectionEquality().hash(_this.characters),const DeepCollectionEquality().hash(_this.recaps),_this.recapSummary,_this.communityDescription);
}

@override
String toString() {
  final _this = this as AudioSiloMetaWorkDetailDto;
  return 'AudioSiloMetaWorkDetailDto(id: ${_this.id}, title: ${_this.title}, subtitle: ${_this.subtitle}, authors: ${_this.authors}, language: ${_this.language}, firstPublished: ${_this.firstPublished}, description: ${_this.description}, series: ${_this.series}, characters: ${_this.characters}, recaps: ${_this.recaps}, recapSummary: ${_this.recapSummary}, communityDescription: ${_this.communityDescription})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaWorkDetailDtoCopyWith<$Res>  {
  factory $AudioSiloMetaWorkDetailDtoCopyWith(AudioSiloMetaWorkDetailDto value, $Res Function(AudioSiloMetaWorkDetailDto) _then) = _$AudioSiloMetaWorkDetailDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? subtitle, List<AudioSiloMetaPersonRefDto> authors, String? language,@JsonKey(name: 'first_published') String? firstPublished, String? description, List<AudioSiloMetaSeriesRefDto> series, List<AudioSiloMetaCharacterDto> characters, List<AudioSiloMetaRecapDto> recaps,@JsonKey(name: 'recap_summary') AudioSiloMetaRecapSummaryDto? recapSummary,@JsonKey(name: 'community_description') AudioSiloMetaCommunityDescriptionDto? communityDescription
});


$AudioSiloMetaRecapSummaryDtoCopyWith<$Res>? get recapSummary;$AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>? get communityDescription;

}
/// @nodoc
class _$AudioSiloMetaWorkDetailDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaWorkDetailDtoCopyWith<$Res> {
  _$AudioSiloMetaWorkDetailDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaWorkDetailDto _self;
  final $Res Function(AudioSiloMetaWorkDetailDto) _then;

/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subtitle = freezed,Object? authors = null,Object? language = freezed,Object? firstPublished = freezed,Object? description = freezed,Object? series = null,Object? characters = null,Object? recaps = null,Object? recapSummary = freezed,Object? communityDescription = freezed,}) {
  return _then(AudioSiloMetaWorkDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaPersonRefDto>,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,firstPublished: freezed == firstPublished ? _self.firstPublished : firstPublished // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaSeriesRefDto>,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaCharacterDto>,recaps: null == recaps ? _self.recaps : recaps // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaRecapDto>,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaRecapSummaryDto?,communityDescription: freezed == communityDescription ? _self.communityDescription : communityDescription // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaCommunityDescriptionDto?,
  ));
}
/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaRecapSummaryDtoCopyWith<$Res>? get recapSummary {
    if (_self.recapSummary == null) {
    return null;
  }

  return $AudioSiloMetaRecapSummaryDtoCopyWith<$Res>(_self.recapSummary!, (value) {
    return _then(_self.copyWith(recapSummary: value));
  });
}/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>? get communityDescription {
    if (_self.communityDescription == null) {
    return null;
  }

  return $AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>(_self.communityDescription!, (value) {
    return _then(_self.copyWith(communityDescription: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloMetaWorkDetailDto].
extension AudioSiloMetaWorkDetailDtoPatterns on AudioSiloMetaWorkDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaWorkDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? subtitle,  List<AudioSiloMetaPersonRefDto> authors,  String? language, @JsonKey(name: 'first_published')  String? firstPublished,  String? description,  List<AudioSiloMetaSeriesRefDto> series,  List<AudioSiloMetaCharacterDto> characters,  List<AudioSiloMetaRecapDto> recaps, @JsonKey(name: 'recap_summary')  AudioSiloMetaRecapSummaryDto? recapSummary, @JsonKey(name: 'community_description')  AudioSiloMetaCommunityDescriptionDto? communityDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDetailDto() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.authors,_that.language,_that.firstPublished,_that.description,_that.series,_that.characters,_that.recaps,_that.recapSummary,_that.communityDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? subtitle,  List<AudioSiloMetaPersonRefDto> authors,  String? language, @JsonKey(name: 'first_published')  String? firstPublished,  String? description,  List<AudioSiloMetaSeriesRefDto> series,  List<AudioSiloMetaCharacterDto> characters,  List<AudioSiloMetaRecapDto> recaps, @JsonKey(name: 'recap_summary')  AudioSiloMetaRecapSummaryDto? recapSummary, @JsonKey(name: 'community_description')  AudioSiloMetaCommunityDescriptionDto? communityDescription)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDetailDto():
return $default(_that.id,_that.title,_that.subtitle,_that.authors,_that.language,_that.firstPublished,_that.description,_that.series,_that.characters,_that.recaps,_that.recapSummary,_that.communityDescription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? subtitle,  List<AudioSiloMetaPersonRefDto> authors,  String? language, @JsonKey(name: 'first_published')  String? firstPublished,  String? description,  List<AudioSiloMetaSeriesRefDto> series,  List<AudioSiloMetaCharacterDto> characters,  List<AudioSiloMetaRecapDto> recaps, @JsonKey(name: 'recap_summary')  AudioSiloMetaRecapSummaryDto? recapSummary, @JsonKey(name: 'community_description')  AudioSiloMetaCommunityDescriptionDto? communityDescription)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDetailDto() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.authors,_that.language,_that.firstPublished,_that.description,_that.series,_that.characters,_that.recaps,_that.recapSummary,_that.communityDescription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaWorkDetailDto implements AudioSiloMetaWorkDetailDto {
  const _AudioSiloMetaWorkDetailDto({required this.id, required this.title, this.subtitle,  List<AudioSiloMetaPersonRefDto> authors = const <AudioSiloMetaPersonRefDto>[], this.language, @JsonKey(name: 'first_published') this.firstPublished, this.description,  List<AudioSiloMetaSeriesRefDto> series = const <AudioSiloMetaSeriesRefDto>[],  List<AudioSiloMetaCharacterDto> characters = const <AudioSiloMetaCharacterDto>[],  List<AudioSiloMetaRecapDto> recaps = const <AudioSiloMetaRecapDto>[], @JsonKey(name: 'recap_summary') this.recapSummary, @JsonKey(name: 'community_description') this.communityDescription}): _authors = authors,_series = series,_characters = characters,_recaps = recaps;
  factory _AudioSiloMetaWorkDetailDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaWorkDetailDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? subtitle;
 final  List<AudioSiloMetaPersonRefDto> _authors;
@override@JsonKey() List<AudioSiloMetaPersonRefDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override final  String? language;
@override@JsonKey(name: 'first_published') final  String? firstPublished;
@override final  String? description;
 final  List<AudioSiloMetaSeriesRefDto> _series;
@override@JsonKey() List<AudioSiloMetaSeriesRefDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

 final  List<AudioSiloMetaCharacterDto> _characters;
@override@JsonKey() List<AudioSiloMetaCharacterDto> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

 final  List<AudioSiloMetaRecapDto> _recaps;
@override@JsonKey() List<AudioSiloMetaRecapDto> get recaps {
  if (_recaps is EqualUnmodifiableListView) return _recaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recaps);
}

@override@JsonKey(name: 'recap_summary') final  AudioSiloMetaRecapSummaryDto? recapSummary;
@override@JsonKey(name: 'community_description') final  AudioSiloMetaCommunityDescriptionDto? communityDescription;

/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaWorkDetailDtoCopyWith<_AudioSiloMetaWorkDetailDto> get copyWith => __$AudioSiloMetaWorkDetailDtoCopyWithImpl<_AudioSiloMetaWorkDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaWorkDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaWorkDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.language, language) || other.language == language)&&(identical(other.firstPublished, firstPublished) || other.firstPublished == firstPublished)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.series, _series)&&const DeepCollectionEquality().equals(other.characters, _characters)&&const DeepCollectionEquality().equals(other.recaps, _recaps)&&(identical(other.recapSummary, recapSummary) || other.recapSummary == recapSummary)&&(identical(other.communityDescription, communityDescription) || other.communityDescription == communityDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subtitle,const DeepCollectionEquality().hash(_authors),language,firstPublished,description,const DeepCollectionEquality().hash(_series),const DeepCollectionEquality().hash(_characters),const DeepCollectionEquality().hash(_recaps),recapSummary,communityDescription);
}

@override
String toString() {
    return 'AudioSiloMetaWorkDetailDto(id: $id, title: $title, subtitle: $subtitle, authors: $authors, language: $language, firstPublished: $firstPublished, description: $description, series: $series, characters: $characters, recaps: $recaps, recapSummary: $recapSummary, communityDescription: $communityDescription)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaWorkDetailDtoCopyWith<$Res> implements $AudioSiloMetaWorkDetailDtoCopyWith<$Res> {
  factory _$AudioSiloMetaWorkDetailDtoCopyWith(_AudioSiloMetaWorkDetailDto value, $Res Function(_AudioSiloMetaWorkDetailDto) _then) = __$AudioSiloMetaWorkDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? subtitle, List<AudioSiloMetaPersonRefDto> authors, String? language,@JsonKey(name: 'first_published') String? firstPublished, String? description, List<AudioSiloMetaSeriesRefDto> series, List<AudioSiloMetaCharacterDto> characters, List<AudioSiloMetaRecapDto> recaps,@JsonKey(name: 'recap_summary') AudioSiloMetaRecapSummaryDto? recapSummary,@JsonKey(name: 'community_description') AudioSiloMetaCommunityDescriptionDto? communityDescription
});


@override $AudioSiloMetaRecapSummaryDtoCopyWith<$Res>? get recapSummary;@override $AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>? get communityDescription;

}
/// @nodoc
class __$AudioSiloMetaWorkDetailDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaWorkDetailDtoCopyWith<$Res> {
  __$AudioSiloMetaWorkDetailDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaWorkDetailDto _self;
  final $Res Function(_AudioSiloMetaWorkDetailDto) _then;

/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = freezed,Object? authors = null,Object? language = freezed,Object? firstPublished = freezed,Object? description = freezed,Object? series = null,Object? characters = null,Object? recaps = null,Object? recapSummary = freezed,Object? communityDescription = freezed,}) {
  return _then(_AudioSiloMetaWorkDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaPersonRefDto>,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,firstPublished: freezed == firstPublished ? _self.firstPublished : firstPublished // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaSeriesRefDto>,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaCharacterDto>,recaps: null == recaps ? _self._recaps : recaps // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaRecapDto>,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaRecapSummaryDto?,communityDescription: freezed == communityDescription ? _self.communityDescription : communityDescription // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaCommunityDescriptionDto?,
  ));
}

/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaRecapSummaryDtoCopyWith<$Res>? get recapSummary {
    if (_self.recapSummary == null) {
    return null;
  }

  return $AudioSiloMetaRecapSummaryDtoCopyWith<$Res>(_self.recapSummary!, (value) {
    return _then(_self.copyWith(recapSummary: value));
  });
}/// Create a copy of AudioSiloMetaWorkDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>? get communityDescription {
    if (_self.communityDescription == null) {
    return null;
  }

  return $AudioSiloMetaCommunityDescriptionDtoCopyWith<$Res>(_self.communityDescription!, (value) {
    return _then(_self.copyWith(communityDescription: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloMetaWorkCandidateDto {

 String get id; String get title; List<AudioSiloMetaPersonRefDto> get authors; String? get language; AudioSiloMetaSeriesRefDto? get series;@JsonKey(name: 'release_date') String? get releaseDate;@JsonKey(name: 'cover_url') String? get coverUrl; List<AudioSiloMetaPersonRefDto> get narrators; int? get score; AudioSiloMetaWorkDetailDto? get work;
/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkCandidateDtoCopyWith<AudioSiloMetaWorkCandidateDto> get copyWith => _$AudioSiloMetaWorkCandidateDtoCopyWithImpl<AudioSiloMetaWorkCandidateDto>(this as AudioSiloMetaWorkCandidateDto, _$identity);

  /// Serializes this AudioSiloMetaWorkCandidateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaWorkCandidateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaWorkCandidateDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.work, _this.work) || other.work == _this.work));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaWorkCandidateDto;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.authors),_this.language,_this.series,_this.releaseDate,_this.coverUrl,const DeepCollectionEquality().hash(_this.narrators),_this.score,_this.work);
}

@override
String toString() {
  final _this = this as AudioSiloMetaWorkCandidateDto;
  return 'AudioSiloMetaWorkCandidateDto(id: ${_this.id}, title: ${_this.title}, authors: ${_this.authors}, language: ${_this.language}, series: ${_this.series}, releaseDate: ${_this.releaseDate}, coverUrl: ${_this.coverUrl}, narrators: ${_this.narrators}, score: ${_this.score}, work: ${_this.work})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaWorkCandidateDtoCopyWith<$Res>  {
  factory $AudioSiloMetaWorkCandidateDtoCopyWith(AudioSiloMetaWorkCandidateDto value, $Res Function(AudioSiloMetaWorkCandidateDto) _then) = _$AudioSiloMetaWorkCandidateDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<AudioSiloMetaPersonRefDto> authors, String? language, AudioSiloMetaSeriesRefDto? series,@JsonKey(name: 'release_date') String? releaseDate,@JsonKey(name: 'cover_url') String? coverUrl, List<AudioSiloMetaPersonRefDto> narrators, int? score, AudioSiloMetaWorkDetailDto? work
});


$AudioSiloMetaSeriesRefDtoCopyWith<$Res>? get series;$AudioSiloMetaWorkDetailDtoCopyWith<$Res>? get work;

}
/// @nodoc
class _$AudioSiloMetaWorkCandidateDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaWorkCandidateDtoCopyWith<$Res> {
  _$AudioSiloMetaWorkCandidateDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaWorkCandidateDto _self;
  final $Res Function(AudioSiloMetaWorkCandidateDto) _then;

/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? authors = null,Object? language = freezed,Object? series = freezed,Object? releaseDate = freezed,Object? coverUrl = freezed,Object? narrators = null,Object? score = freezed,Object? work = freezed,}) {
  return _then(AudioSiloMetaWorkCandidateDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaPersonRefDto>,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaSeriesRefDto?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaPersonRefDto>,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int?,work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaWorkDetailDto?,
  ));
}
/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaSeriesRefDtoCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $AudioSiloMetaSeriesRefDtoCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDetailDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloMetaWorkDetailDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloMetaWorkCandidateDto].
extension AudioSiloMetaWorkCandidateDtoPatterns on AudioSiloMetaWorkCandidateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkCandidateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkCandidateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkCandidateDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkCandidateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaWorkCandidateDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkCandidateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  List<AudioSiloMetaPersonRefDto> authors,  String? language,  AudioSiloMetaSeriesRefDto? series, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'cover_url')  String? coverUrl,  List<AudioSiloMetaPersonRefDto> narrators,  int? score,  AudioSiloMetaWorkDetailDto? work)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkCandidateDto() when $default != null:
return $default(_that.id,_that.title,_that.authors,_that.language,_that.series,_that.releaseDate,_that.coverUrl,_that.narrators,_that.score,_that.work);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  List<AudioSiloMetaPersonRefDto> authors,  String? language,  AudioSiloMetaSeriesRefDto? series, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'cover_url')  String? coverUrl,  List<AudioSiloMetaPersonRefDto> narrators,  int? score,  AudioSiloMetaWorkDetailDto? work)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkCandidateDto():
return $default(_that.id,_that.title,_that.authors,_that.language,_that.series,_that.releaseDate,_that.coverUrl,_that.narrators,_that.score,_that.work);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  List<AudioSiloMetaPersonRefDto> authors,  String? language,  AudioSiloMetaSeriesRefDto? series, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'cover_url')  String? coverUrl,  List<AudioSiloMetaPersonRefDto> narrators,  int? score,  AudioSiloMetaWorkDetailDto? work)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkCandidateDto() when $default != null:
return $default(_that.id,_that.title,_that.authors,_that.language,_that.series,_that.releaseDate,_that.coverUrl,_that.narrators,_that.score,_that.work);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaWorkCandidateDto implements AudioSiloMetaWorkCandidateDto {
  const _AudioSiloMetaWorkCandidateDto({required this.id, required this.title,  List<AudioSiloMetaPersonRefDto> authors = const <AudioSiloMetaPersonRefDto>[], this.language, this.series, @JsonKey(name: 'release_date') this.releaseDate, @JsonKey(name: 'cover_url') this.coverUrl,  List<AudioSiloMetaPersonRefDto> narrators = const <AudioSiloMetaPersonRefDto>[], this.score, this.work}): _authors = authors,_narrators = narrators;
  factory _AudioSiloMetaWorkCandidateDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaWorkCandidateDtoFromJson(json);

@override final  String id;
@override final  String title;
 final  List<AudioSiloMetaPersonRefDto> _authors;
@override@JsonKey() List<AudioSiloMetaPersonRefDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override final  String? language;
@override final  AudioSiloMetaSeriesRefDto? series;
@override@JsonKey(name: 'release_date') final  String? releaseDate;
@override@JsonKey(name: 'cover_url') final  String? coverUrl;
 final  List<AudioSiloMetaPersonRefDto> _narrators;
@override@JsonKey() List<AudioSiloMetaPersonRefDto> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

@override final  int? score;
@override final  AudioSiloMetaWorkDetailDto? work;

/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaWorkCandidateDtoCopyWith<_AudioSiloMetaWorkCandidateDto> get copyWith => __$AudioSiloMetaWorkCandidateDtoCopyWithImpl<_AudioSiloMetaWorkCandidateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaWorkCandidateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaWorkCandidateDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.language, language) || other.language == language)&&(identical(other.series, series) || other.series == series)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&(identical(other.score, score) || other.score == score)&&(identical(other.work, work) || other.work == work));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_authors),language,series,releaseDate,coverUrl,const DeepCollectionEquality().hash(_narrators),score,work);
}

@override
String toString() {
    return 'AudioSiloMetaWorkCandidateDto(id: $id, title: $title, authors: $authors, language: $language, series: $series, releaseDate: $releaseDate, coverUrl: $coverUrl, narrators: $narrators, score: $score, work: $work)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaWorkCandidateDtoCopyWith<$Res> implements $AudioSiloMetaWorkCandidateDtoCopyWith<$Res> {
  factory _$AudioSiloMetaWorkCandidateDtoCopyWith(_AudioSiloMetaWorkCandidateDto value, $Res Function(_AudioSiloMetaWorkCandidateDto) _then) = __$AudioSiloMetaWorkCandidateDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, List<AudioSiloMetaPersonRefDto> authors, String? language, AudioSiloMetaSeriesRefDto? series,@JsonKey(name: 'release_date') String? releaseDate,@JsonKey(name: 'cover_url') String? coverUrl, List<AudioSiloMetaPersonRefDto> narrators, int? score, AudioSiloMetaWorkDetailDto? work
});


@override $AudioSiloMetaSeriesRefDtoCopyWith<$Res>? get series;@override $AudioSiloMetaWorkDetailDtoCopyWith<$Res>? get work;

}
/// @nodoc
class __$AudioSiloMetaWorkCandidateDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaWorkCandidateDtoCopyWith<$Res> {
  __$AudioSiloMetaWorkCandidateDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaWorkCandidateDto _self;
  final $Res Function(_AudioSiloMetaWorkCandidateDto) _then;

/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? authors = null,Object? language = freezed,Object? series = freezed,Object? releaseDate = freezed,Object? coverUrl = freezed,Object? narrators = null,Object? score = freezed,Object? work = freezed,}) {
  return _then(_AudioSiloMetaWorkCandidateDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaPersonRefDto>,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaSeriesRefDto?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaPersonRefDto>,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int?,work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaWorkDetailDto?,
  ));
}

/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaSeriesRefDtoCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $AudioSiloMetaSeriesRefDtoCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of AudioSiloMetaWorkCandidateDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDetailDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloMetaWorkDetailDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloMetaWorkListResponseDto {

 List<AudioSiloMetaWorkCandidateDto> get results;
/// Create a copy of AudioSiloMetaWorkListResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkListResponseDtoCopyWith<AudioSiloMetaWorkListResponseDto> get copyWith => _$AudioSiloMetaWorkListResponseDtoCopyWithImpl<AudioSiloMetaWorkListResponseDto>(this as AudioSiloMetaWorkListResponseDto, _$identity);

  /// Serializes this AudioSiloMetaWorkListResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaWorkListResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaWorkListResponseDto&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaWorkListResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as AudioSiloMetaWorkListResponseDto;
  return 'AudioSiloMetaWorkListResponseDto(results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaWorkListResponseDtoCopyWith<$Res>  {
  factory $AudioSiloMetaWorkListResponseDtoCopyWith(AudioSiloMetaWorkListResponseDto value, $Res Function(AudioSiloMetaWorkListResponseDto) _then) = _$AudioSiloMetaWorkListResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloMetaWorkCandidateDto> results
});




}
/// @nodoc
class _$AudioSiloMetaWorkListResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaWorkListResponseDtoCopyWith<$Res> {
  _$AudioSiloMetaWorkListResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaWorkListResponseDto _self;
  final $Res Function(AudioSiloMetaWorkListResponseDto) _then;

/// Create a copy of AudioSiloMetaWorkListResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,}) {
  return _then(AudioSiloMetaWorkListResponseDto(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaWorkCandidateDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaWorkListResponseDto].
extension AudioSiloMetaWorkListResponseDtoPatterns on AudioSiloMetaWorkListResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkListResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkListResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkListResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkListResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaWorkListResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkListResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloMetaWorkCandidateDto> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkListResponseDto() when $default != null:
return $default(_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloMetaWorkCandidateDto> results)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkListResponseDto():
return $default(_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloMetaWorkCandidateDto> results)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkListResponseDto() when $default != null:
return $default(_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaWorkListResponseDto implements AudioSiloMetaWorkListResponseDto {
  const _AudioSiloMetaWorkListResponseDto({ List<AudioSiloMetaWorkCandidateDto> results = const <AudioSiloMetaWorkCandidateDto>[]}): _results = results;
  factory _AudioSiloMetaWorkListResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaWorkListResponseDtoFromJson(json);

 final  List<AudioSiloMetaWorkCandidateDto> _results;
@override@JsonKey() List<AudioSiloMetaWorkCandidateDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of AudioSiloMetaWorkListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaWorkListResponseDtoCopyWith<_AudioSiloMetaWorkListResponseDto> get copyWith => __$AudioSiloMetaWorkListResponseDtoCopyWithImpl<_AudioSiloMetaWorkListResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaWorkListResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaWorkListResponseDto&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'AudioSiloMetaWorkListResponseDto(results: $results)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaWorkListResponseDtoCopyWith<$Res> implements $AudioSiloMetaWorkListResponseDtoCopyWith<$Res> {
  factory _$AudioSiloMetaWorkListResponseDtoCopyWith(_AudioSiloMetaWorkListResponseDto value, $Res Function(_AudioSiloMetaWorkListResponseDto) _then) = __$AudioSiloMetaWorkListResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloMetaWorkCandidateDto> results
});




}
/// @nodoc
class __$AudioSiloMetaWorkListResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaWorkListResponseDtoCopyWith<$Res> {
  __$AudioSiloMetaWorkListResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaWorkListResponseDto _self;
  final $Res Function(_AudioSiloMetaWorkListResponseDto) _then;

/// Create a copy of AudioSiloMetaWorkListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,}) {
  return _then(_AudioSiloMetaWorkListResponseDto(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaWorkCandidateDto>,
  ));
}


}

// dart format on
