// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'abs_media_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbsAuthorRefDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;
/// Create a copy of AbsAuthorRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsAuthorRefDtoCopyWith<AbsAuthorRefDto> get copyWith => _$AbsAuthorRefDtoCopyWithImpl<AbsAuthorRefDto>(this as AbsAuthorRefDto, _$identity);

  /// Serializes this AbsAuthorRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsAuthorRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsAuthorRefDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsAuthorRefDto;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as AbsAuthorRefDto;
  return 'AbsAuthorRefDto(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AbsAuthorRefDtoCopyWith<$Res>  {
  factory $AbsAuthorRefDtoCopyWith(AbsAuthorRefDto value, $Res Function(AbsAuthorRefDto) _then) = _$AbsAuthorRefDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name
});




}
/// @nodoc
class _$AbsAuthorRefDtoCopyWithImpl<$Res>
    implements $AbsAuthorRefDtoCopyWith<$Res> {
  _$AbsAuthorRefDtoCopyWithImpl(this._self, this._then);

  final AbsAuthorRefDto _self;
  final $Res Function(AbsAuthorRefDto) _then;

/// Create a copy of AbsAuthorRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(AbsAuthorRefDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsAuthorRefDto].
extension AbsAuthorRefDtoPatterns on AbsAuthorRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsAuthorRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsAuthorRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsAuthorRefDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsAuthorRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsAuthorRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsAuthorRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsAuthorRefDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name)  $default,) {final _that = this;
switch (_that) {
case _AbsAuthorRefDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name)?  $default,) {final _that = this;
switch (_that) {
case _AbsAuthorRefDto() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsAuthorRefDto implements AbsAuthorRefDto {
  const _AbsAuthorRefDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name});
  factory _AbsAuthorRefDto.fromJson(Map<String, dynamic> json) => _$AbsAuthorRefDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;

/// Create a copy of AbsAuthorRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsAuthorRefDtoCopyWith<_AbsAuthorRefDto> get copyWith => __$AbsAuthorRefDtoCopyWithImpl<_AbsAuthorRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsAuthorRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsAuthorRefDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'AbsAuthorRefDto(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AbsAuthorRefDtoCopyWith<$Res> implements $AbsAuthorRefDtoCopyWith<$Res> {
  factory _$AbsAuthorRefDtoCopyWith(_AbsAuthorRefDto value, $Res Function(_AbsAuthorRefDto) _then) = __$AbsAuthorRefDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name
});




}
/// @nodoc
class __$AbsAuthorRefDtoCopyWithImpl<$Res>
    implements _$AbsAuthorRefDtoCopyWith<$Res> {
  __$AbsAuthorRefDtoCopyWithImpl(this._self, this._then);

  final _AbsAuthorRefDto _self;
  final $Res Function(_AbsAuthorRefDto) _then;

/// Create a copy of AbsAuthorRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_AbsAuthorRefDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AbsSeriesRefDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? get sequence;
/// Create a copy of AbsSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSeriesRefDtoCopyWith<AbsSeriesRefDto> get copyWith => _$AbsSeriesRefDtoCopyWithImpl<AbsSeriesRefDto>(this as AbsSeriesRefDto, _$identity);

  /// Serializes this AbsSeriesRefDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSeriesRefDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSeriesRefDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSeriesRefDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sequence);
}

@override
String toString() {
  final _this = this as AbsSeriesRefDto;
  return 'AbsSeriesRefDto(id: ${_this.id}, name: ${_this.name}, sequence: ${_this.sequence})';
}


}

/// @nodoc
abstract mixin class $AbsSeriesRefDtoCopyWith<$Res>  {
  factory $AbsSeriesRefDtoCopyWith(AbsSeriesRefDto value, $Res Function(AbsSeriesRefDto) _then) = _$AbsSeriesRefDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? sequence
});




}
/// @nodoc
class _$AbsSeriesRefDtoCopyWithImpl<$Res>
    implements $AbsSeriesRefDtoCopyWith<$Res> {
  _$AbsSeriesRefDtoCopyWithImpl(this._self, this._then);

  final AbsSeriesRefDto _self;
  final $Res Function(AbsSeriesRefDto) _then;

/// Create a copy of AbsSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? sequence = freezed,}) {
  return _then(AbsSeriesRefDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsSeriesRefDto].
extension AbsSeriesRefDtoPatterns on AbsSeriesRefDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSeriesRefDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSeriesRefDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSeriesRefDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSeriesRefDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSeriesRefDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic)  String? sequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSeriesRefDto() when $default != null:
return $default(_that.id,_that.name,_that.sequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic)  String? sequence)  $default,) {final _that = this;
switch (_that) {
case _AbsSeriesRefDto():
return $default(_that.id,_that.name,_that.sequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic)  String? sequence)?  $default,) {final _that = this;
switch (_that) {
case _AbsSeriesRefDto() when $default != null:
return $default(_that.id,_that.name,_that.sequence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSeriesRefDto implements AbsSeriesRefDto {
  const _AbsSeriesRefDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) this.sequence});
  factory _AbsSeriesRefDto.fromJson(Map<String, dynamic> json) => _$AbsSeriesRefDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) final  String? sequence;

/// Create a copy of AbsSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSeriesRefDtoCopyWith<_AbsSeriesRefDto> get copyWith => __$AbsSeriesRefDtoCopyWithImpl<_AbsSeriesRefDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSeriesRefDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSeriesRefDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sequence);
}

@override
String toString() {
    return 'AbsSeriesRefDto(id: $id, name: $name, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class _$AbsSeriesRefDtoCopyWith<$Res> implements $AbsSeriesRefDtoCopyWith<$Res> {
  factory _$AbsSeriesRefDtoCopyWith(_AbsSeriesRefDto value, $Res Function(_AbsSeriesRefDto) _then) = __$AbsSeriesRefDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? sequence
});




}
/// @nodoc
class __$AbsSeriesRefDtoCopyWithImpl<$Res>
    implements _$AbsSeriesRefDtoCopyWith<$Res> {
  __$AbsSeriesRefDtoCopyWithImpl(this._self, this._then);

  final _AbsSeriesRefDto _self;
  final $Res Function(_AbsSeriesRefDto) _then;

/// Create a copy of AbsSeriesRefDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? sequence = freezed,}) {
  return _then(_AbsSeriesRefDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AbsChapterDto {

@JsonKey(name: 'id', fromJson: jsonIntFromDynamic) int? get id;@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) double get start;@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) double get end;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;
/// Create a copy of AbsChapterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsChapterDtoCopyWith<AbsChapterDto> get copyWith => _$AbsChapterDtoCopyWithImpl<AbsChapterDto>(this as AbsChapterDto, _$identity);

  /// Serializes this AbsChapterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsChapterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsChapterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsChapterDto;
  return Object.hash(runtimeType,_this.id,_this.start,_this.end,_this.title);
}

@override
String toString() {
  final _this = this as AbsChapterDto;
  return 'AbsChapterDto(id: ${_this.id}, start: ${_this.start}, end: ${_this.end}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $AbsChapterDtoCopyWith<$Res>  {
  factory $AbsChapterDtoCopyWith(AbsChapterDto value, $Res Function(AbsChapterDto) _then) = _$AbsChapterDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntFromDynamic) int? id,@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) double start,@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) double end,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title
});




}
/// @nodoc
class _$AbsChapterDtoCopyWithImpl<$Res>
    implements $AbsChapterDtoCopyWith<$Res> {
  _$AbsChapterDtoCopyWithImpl(this._self, this._then);

  final AbsChapterDto _self;
  final $Res Function(AbsChapterDto) _then;

/// Create a copy of AbsChapterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? start = null,Object? end = null,Object? title = freezed,}) {
  return _then(AbsChapterDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsChapterDto].
extension AbsChapterDtoPatterns on AbsChapterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsChapterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsChapterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsChapterDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsChapterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsChapterDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsChapterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntFromDynamic)  int? id, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic)  double start, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic)  double end, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsChapterDto() when $default != null:
return $default(_that.id,_that.start,_that.end,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonIntFromDynamic)  int? id, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic)  double start, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic)  double end, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title)  $default,) {final _that = this;
switch (_that) {
case _AbsChapterDto():
return $default(_that.id,_that.start,_that.end,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonIntFromDynamic)  int? id, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic)  double start, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic)  double end, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title)?  $default,) {final _that = this;
switch (_that) {
case _AbsChapterDto() when $default != null:
return $default(_that.id,_that.start,_that.end,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsChapterDto implements AbsChapterDto {
  const _AbsChapterDto({@JsonKey(name: 'id', fromJson: jsonIntFromDynamic) this.id, @JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) this.start = 0, @JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) this.end = 0, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title});
  factory _AbsChapterDto.fromJson(Map<String, dynamic> json) => _$AbsChapterDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonIntFromDynamic) final  int? id;
@override@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) final  double start;
@override@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) final  double end;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;

/// Create a copy of AbsChapterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsChapterDtoCopyWith<_AbsChapterDto> get copyWith => __$AbsChapterDtoCopyWithImpl<_AbsChapterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsChapterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsChapterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,start,end,title);
}

@override
String toString() {
    return 'AbsChapterDto(id: $id, start: $start, end: $end, title: $title)';
}


}

/// @nodoc
abstract mixin class _$AbsChapterDtoCopyWith<$Res> implements $AbsChapterDtoCopyWith<$Res> {
  factory _$AbsChapterDtoCopyWith(_AbsChapterDto value, $Res Function(_AbsChapterDto) _then) = __$AbsChapterDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonIntFromDynamic) int? id,@JsonKey(name: 'start', fromJson: jsonDoubleRequiredFromDynamic) double start,@JsonKey(name: 'end', fromJson: jsonDoubleRequiredFromDynamic) double end,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title
});




}
/// @nodoc
class __$AbsChapterDtoCopyWithImpl<$Res>
    implements _$AbsChapterDtoCopyWith<$Res> {
  __$AbsChapterDtoCopyWithImpl(this._self, this._then);

  final _AbsChapterDto _self;
  final $Res Function(_AbsChapterDto) _then;

/// Create a copy of AbsChapterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? start = null,Object? end = null,Object? title = freezed,}) {
  return _then(_AbsChapterDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AbsFileMetadataDto {

@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;
/// Create a copy of AbsFileMetadataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsFileMetadataDtoCopyWith<AbsFileMetadataDto> get copyWith => _$AbsFileMetadataDtoCopyWithImpl<AbsFileMetadataDto>(this as AbsFileMetadataDto, _$identity);

  /// Serializes this AbsFileMetadataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsFileMetadataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsFileMetadataDto&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsFileMetadataDto;
  return Object.hash(runtimeType,_this.size);
}

@override
String toString() {
  final _this = this as AbsFileMetadataDto;
  return 'AbsFileMetadataDto(size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $AbsFileMetadataDtoCopyWith<$Res>  {
  factory $AbsFileMetadataDtoCopyWith(AbsFileMetadataDto value, $Res Function(AbsFileMetadataDto) _then) = _$AbsFileMetadataDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size
});




}
/// @nodoc
class _$AbsFileMetadataDtoCopyWithImpl<$Res>
    implements $AbsFileMetadataDtoCopyWith<$Res> {
  _$AbsFileMetadataDtoCopyWithImpl(this._self, this._then);

  final AbsFileMetadataDto _self;
  final $Res Function(AbsFileMetadataDto) _then;

/// Create a copy of AbsFileMetadataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? size = freezed,}) {
  return _then(AbsFileMetadataDto(
size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsFileMetadataDto].
extension AbsFileMetadataDtoPatterns on AbsFileMetadataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsFileMetadataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsFileMetadataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsFileMetadataDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsFileMetadataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsFileMetadataDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsFileMetadataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsFileMetadataDto() when $default != null:
return $default(_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size)  $default,) {final _that = this;
switch (_that) {
case _AbsFileMetadataDto():
return $default(_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size)?  $default,) {final _that = this;
switch (_that) {
case _AbsFileMetadataDto() when $default != null:
return $default(_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsFileMetadataDto implements AbsFileMetadataDto {
  const _AbsFileMetadataDto({@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size});
  factory _AbsFileMetadataDto.fromJson(Map<String, dynamic> json) => _$AbsFileMetadataDtoFromJson(json);

@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;

/// Create a copy of AbsFileMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsFileMetadataDtoCopyWith<_AbsFileMetadataDto> get copyWith => __$AbsFileMetadataDtoCopyWithImpl<_AbsFileMetadataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsFileMetadataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsFileMetadataDto&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,size);
}

@override
String toString() {
    return 'AbsFileMetadataDto(size: $size)';
}


}

/// @nodoc
abstract mixin class _$AbsFileMetadataDtoCopyWith<$Res> implements $AbsFileMetadataDtoCopyWith<$Res> {
  factory _$AbsFileMetadataDtoCopyWith(_AbsFileMetadataDto value, $Res Function(_AbsFileMetadataDto) _then) = __$AbsFileMetadataDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size
});




}
/// @nodoc
class __$AbsFileMetadataDtoCopyWithImpl<$Res>
    implements _$AbsFileMetadataDtoCopyWith<$Res> {
  __$AbsFileMetadataDtoCopyWithImpl(this._self, this._then);

  final _AbsFileMetadataDto _self;
  final $Res Function(_AbsFileMetadataDto) _then;

/// Create a copy of AbsFileMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? size = freezed,}) {
  return _then(_AbsFileMetadataDto(
size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsAudioTrackDto {

@JsonKey(name: 'index', fromJson: jsonIntFromDynamic) int? get index;@JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic) double get startOffset;@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double get duration;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic) String? get contentUrl;@JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic) String? get mimeType;@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? get codec;@JsonKey(name: 'metadata') AbsFileMetadataDto? get metadata;
/// Create a copy of AbsAudioTrackDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsAudioTrackDtoCopyWith<AbsAudioTrackDto> get copyWith => _$AbsAudioTrackDtoCopyWithImpl<AbsAudioTrackDto>(this as AbsAudioTrackDto, _$identity);

  /// Serializes this AbsAudioTrackDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsAudioTrackDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsAudioTrackDto&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.startOffset, _this.startOffset) || other.startOffset == _this.startOffset)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.contentUrl, _this.contentUrl) || other.contentUrl == _this.contentUrl)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.codec, _this.codec) || other.codec == _this.codec)&&(identical(other.metadata, _this.metadata) || other.metadata == _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsAudioTrackDto;
  return Object.hash(runtimeType,_this.index,_this.startOffset,_this.duration,_this.title,_this.contentUrl,_this.mimeType,_this.codec,_this.metadata);
}

@override
String toString() {
  final _this = this as AbsAudioTrackDto;
  return 'AbsAudioTrackDto(index: ${_this.index}, startOffset: ${_this.startOffset}, duration: ${_this.duration}, title: ${_this.title}, contentUrl: ${_this.contentUrl}, mimeType: ${_this.mimeType}, codec: ${_this.codec}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $AbsAudioTrackDtoCopyWith<$Res>  {
  factory $AbsAudioTrackDtoCopyWith(AbsAudioTrackDto value, $Res Function(AbsAudioTrackDto) _then) = _$AbsAudioTrackDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'index', fromJson: jsonIntFromDynamic) int? index,@JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic) double startOffset,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic) String? contentUrl,@JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic) String? mimeType,@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,@JsonKey(name: 'metadata') AbsFileMetadataDto? metadata
});


$AbsFileMetadataDtoCopyWith<$Res>? get metadata;

}
/// @nodoc
class _$AbsAudioTrackDtoCopyWithImpl<$Res>
    implements $AbsAudioTrackDtoCopyWith<$Res> {
  _$AbsAudioTrackDtoCopyWithImpl(this._self, this._then);

  final AbsAudioTrackDto _self;
  final $Res Function(AbsAudioTrackDto) _then;

/// Create a copy of AbsAudioTrackDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = freezed,Object? startOffset = null,Object? duration = null,Object? title = freezed,Object? contentUrl = freezed,Object? mimeType = freezed,Object? codec = freezed,Object? metadata = freezed,}) {
  return _then(AbsAudioTrackDto(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,startOffset: null == startOffset ? _self.startOffset : startOffset // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,contentUrl: freezed == contentUrl ? _self.contentUrl : contentUrl // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as AbsFileMetadataDto?,
  ));
}
/// Create a copy of AbsAudioTrackDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsFileMetadataDtoCopyWith<$Res>? get metadata {
    if (_self.metadata == null) {
    return null;
  }

  return $AbsFileMetadataDtoCopyWith<$Res>(_self.metadata!, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsAudioTrackDto].
extension AbsAudioTrackDtoPatterns on AbsAudioTrackDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsAudioTrackDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsAudioTrackDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsAudioTrackDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsAudioTrackDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsAudioTrackDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsAudioTrackDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'index', fromJson: jsonIntFromDynamic)  int? index, @JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic)  double startOffset, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic)  String? contentUrl, @JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic)  String? mimeType, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'metadata')  AbsFileMetadataDto? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsAudioTrackDto() when $default != null:
return $default(_that.index,_that.startOffset,_that.duration,_that.title,_that.contentUrl,_that.mimeType,_that.codec,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'index', fromJson: jsonIntFromDynamic)  int? index, @JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic)  double startOffset, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic)  String? contentUrl, @JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic)  String? mimeType, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'metadata')  AbsFileMetadataDto? metadata)  $default,) {final _that = this;
switch (_that) {
case _AbsAudioTrackDto():
return $default(_that.index,_that.startOffset,_that.duration,_that.title,_that.contentUrl,_that.mimeType,_that.codec,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'index', fromJson: jsonIntFromDynamic)  int? index, @JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic)  double startOffset, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic)  double duration, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic)  String? contentUrl, @JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic)  String? mimeType, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic)  String? codec, @JsonKey(name: 'metadata')  AbsFileMetadataDto? metadata)?  $default,) {final _that = this;
switch (_that) {
case _AbsAudioTrackDto() when $default != null:
return $default(_that.index,_that.startOffset,_that.duration,_that.title,_that.contentUrl,_that.mimeType,_that.codec,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsAudioTrackDto implements AbsAudioTrackDto {
  const _AbsAudioTrackDto({@JsonKey(name: 'index', fromJson: jsonIntFromDynamic) this.index, @JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic) this.startOffset = 0, @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) this.duration = 0, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic) this.contentUrl, @JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic) this.mimeType, @JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) this.codec, @JsonKey(name: 'metadata') this.metadata});
  factory _AbsAudioTrackDto.fromJson(Map<String, dynamic> json) => _$AbsAudioTrackDtoFromJson(json);

@override@JsonKey(name: 'index', fromJson: jsonIntFromDynamic) final  int? index;
@override@JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic) final  double startOffset;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) final  double duration;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic) final  String? contentUrl;
@override@JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic) final  String? mimeType;
@override@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) final  String? codec;
@override@JsonKey(name: 'metadata') final  AbsFileMetadataDto? metadata;

/// Create a copy of AbsAudioTrackDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsAudioTrackDtoCopyWith<_AbsAudioTrackDto> get copyWith => __$AbsAudioTrackDtoCopyWithImpl<_AbsAudioTrackDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsAudioTrackDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsAudioTrackDto&&(identical(other.index, index) || other.index == index)&&(identical(other.startOffset, startOffset) || other.startOffset == startOffset)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentUrl, contentUrl) || other.contentUrl == contentUrl)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.codec, codec) || other.codec == codec)&&(identical(other.metadata, metadata) || other.metadata == metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,startOffset,duration,title,contentUrl,mimeType,codec,metadata);
}

@override
String toString() {
    return 'AbsAudioTrackDto(index: $index, startOffset: $startOffset, duration: $duration, title: $title, contentUrl: $contentUrl, mimeType: $mimeType, codec: $codec, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$AbsAudioTrackDtoCopyWith<$Res> implements $AbsAudioTrackDtoCopyWith<$Res> {
  factory _$AbsAudioTrackDtoCopyWith(_AbsAudioTrackDto value, $Res Function(_AbsAudioTrackDto) _then) = __$AbsAudioTrackDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'index', fromJson: jsonIntFromDynamic) int? index,@JsonKey(name: 'startOffset', fromJson: jsonDoubleRequiredFromDynamic) double startOffset,@JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) double duration,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'contentUrl', fromJson: jsonStringFromDynamic) String? contentUrl,@JsonKey(name: 'mimeType', fromJson: jsonStringFromDynamic) String? mimeType,@JsonKey(name: 'codec', fromJson: jsonStringFromDynamic) String? codec,@JsonKey(name: 'metadata') AbsFileMetadataDto? metadata
});


@override $AbsFileMetadataDtoCopyWith<$Res>? get metadata;

}
/// @nodoc
class __$AbsAudioTrackDtoCopyWithImpl<$Res>
    implements _$AbsAudioTrackDtoCopyWith<$Res> {
  __$AbsAudioTrackDtoCopyWithImpl(this._self, this._then);

  final _AbsAudioTrackDto _self;
  final $Res Function(_AbsAudioTrackDto) _then;

/// Create a copy of AbsAudioTrackDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? startOffset = null,Object? duration = null,Object? title = freezed,Object? contentUrl = freezed,Object? mimeType = freezed,Object? codec = freezed,Object? metadata = freezed,}) {
  return _then(_AbsAudioTrackDto(
index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,startOffset: null == startOffset ? _self.startOffset : startOffset // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,contentUrl: freezed == contentUrl ? _self.contentUrl : contentUrl // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as AbsFileMetadataDto?,
  ));
}

/// Create a copy of AbsAudioTrackDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsFileMetadataDtoCopyWith<$Res>? get metadata {
    if (_self.metadata == null) {
    return null;
  }

  return $AbsFileMetadataDtoCopyWith<$Res>(_self.metadata!, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}


/// @nodoc
mixin _$AbsEbookFileDto {

@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? get ino;@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? get ebookFormat;@JsonKey(name: 'metadata') AbsFileMetadataDto? get metadata;
/// Create a copy of AbsEbookFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsEbookFileDtoCopyWith<AbsEbookFileDto> get copyWith => _$AbsEbookFileDtoCopyWithImpl<AbsEbookFileDto>(this as AbsEbookFileDto, _$identity);

  /// Serializes this AbsEbookFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsEbookFileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsEbookFileDto&&(identical(other.ino, _this.ino) || other.ino == _this.ino)&&(identical(other.ebookFormat, _this.ebookFormat) || other.ebookFormat == _this.ebookFormat)&&(identical(other.metadata, _this.metadata) || other.metadata == _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsEbookFileDto;
  return Object.hash(runtimeType,_this.ino,_this.ebookFormat,_this.metadata);
}

@override
String toString() {
  final _this = this as AbsEbookFileDto;
  return 'AbsEbookFileDto(ino: ${_this.ino}, ebookFormat: ${_this.ebookFormat}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $AbsEbookFileDtoCopyWith<$Res>  {
  factory $AbsEbookFileDtoCopyWith(AbsEbookFileDto value, $Res Function(AbsEbookFileDto) _then) = _$AbsEbookFileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? ino,@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? ebookFormat,@JsonKey(name: 'metadata') AbsFileMetadataDto? metadata
});


$AbsFileMetadataDtoCopyWith<$Res>? get metadata;

}
/// @nodoc
class _$AbsEbookFileDtoCopyWithImpl<$Res>
    implements $AbsEbookFileDtoCopyWith<$Res> {
  _$AbsEbookFileDtoCopyWithImpl(this._self, this._then);

  final AbsEbookFileDto _self;
  final $Res Function(AbsEbookFileDto) _then;

/// Create a copy of AbsEbookFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ino = freezed,Object? ebookFormat = freezed,Object? metadata = freezed,}) {
  return _then(AbsEbookFileDto(
ino: freezed == ino ? _self.ino : ino // ignore: cast_nullable_to_non_nullable
as String?,ebookFormat: freezed == ebookFormat ? _self.ebookFormat : ebookFormat // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as AbsFileMetadataDto?,
  ));
}
/// Create a copy of AbsEbookFileDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsFileMetadataDtoCopyWith<$Res>? get metadata {
    if (_self.metadata == null) {
    return null;
  }

  return $AbsFileMetadataDtoCopyWith<$Res>(_self.metadata!, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsEbookFileDto].
extension AbsEbookFileDtoPatterns on AbsEbookFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsEbookFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsEbookFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsEbookFileDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsEbookFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsEbookFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsEbookFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic)  String? ino, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic)  String? ebookFormat, @JsonKey(name: 'metadata')  AbsFileMetadataDto? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsEbookFileDto() when $default != null:
return $default(_that.ino,_that.ebookFormat,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic)  String? ino, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic)  String? ebookFormat, @JsonKey(name: 'metadata')  AbsFileMetadataDto? metadata)  $default,) {final _that = this;
switch (_that) {
case _AbsEbookFileDto():
return $default(_that.ino,_that.ebookFormat,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic)  String? ino, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic)  String? ebookFormat, @JsonKey(name: 'metadata')  AbsFileMetadataDto? metadata)?  $default,) {final _that = this;
switch (_that) {
case _AbsEbookFileDto() when $default != null:
return $default(_that.ino,_that.ebookFormat,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsEbookFileDto implements AbsEbookFileDto {
  const _AbsEbookFileDto({@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) this.ino, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) this.ebookFormat, @JsonKey(name: 'metadata') this.metadata});
  factory _AbsEbookFileDto.fromJson(Map<String, dynamic> json) => _$AbsEbookFileDtoFromJson(json);

@override@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) final  String? ino;
@override@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) final  String? ebookFormat;
@override@JsonKey(name: 'metadata') final  AbsFileMetadataDto? metadata;

/// Create a copy of AbsEbookFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsEbookFileDtoCopyWith<_AbsEbookFileDto> get copyWith => __$AbsEbookFileDtoCopyWithImpl<_AbsEbookFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsEbookFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsEbookFileDto&&(identical(other.ino, ino) || other.ino == ino)&&(identical(other.ebookFormat, ebookFormat) || other.ebookFormat == ebookFormat)&&(identical(other.metadata, metadata) || other.metadata == metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ino,ebookFormat,metadata);
}

@override
String toString() {
    return 'AbsEbookFileDto(ino: $ino, ebookFormat: $ebookFormat, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$AbsEbookFileDtoCopyWith<$Res> implements $AbsEbookFileDtoCopyWith<$Res> {
  factory _$AbsEbookFileDtoCopyWith(_AbsEbookFileDto value, $Res Function(_AbsEbookFileDto) _then) = __$AbsEbookFileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? ino,@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? ebookFormat,@JsonKey(name: 'metadata') AbsFileMetadataDto? metadata
});


@override $AbsFileMetadataDtoCopyWith<$Res>? get metadata;

}
/// @nodoc
class __$AbsEbookFileDtoCopyWithImpl<$Res>
    implements _$AbsEbookFileDtoCopyWith<$Res> {
  __$AbsEbookFileDtoCopyWithImpl(this._self, this._then);

  final _AbsEbookFileDto _self;
  final $Res Function(_AbsEbookFileDto) _then;

/// Create a copy of AbsEbookFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ino = freezed,Object? ebookFormat = freezed,Object? metadata = freezed,}) {
  return _then(_AbsEbookFileDto(
ino: freezed == ino ? _self.ino : ino // ignore: cast_nullable_to_non_nullable
as String?,ebookFormat: freezed == ebookFormat ? _self.ebookFormat : ebookFormat // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as AbsFileMetadataDto?,
  ));
}

/// Create a copy of AbsEbookFileDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsFileMetadataDtoCopyWith<$Res>? get metadata {
    if (_self.metadata == null) {
    return null;
  }

  return $AbsFileMetadataDtoCopyWith<$Res>(_self.metadata!, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}


/// @nodoc
mixin _$AbsEpisodeAudioFileDto {

@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? get duration;
/// Create a copy of AbsEpisodeAudioFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsEpisodeAudioFileDtoCopyWith<AbsEpisodeAudioFileDto> get copyWith => _$AbsEpisodeAudioFileDtoCopyWithImpl<AbsEpisodeAudioFileDto>(this as AbsEpisodeAudioFileDto, _$identity);

  /// Serializes this AbsEpisodeAudioFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsEpisodeAudioFileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsEpisodeAudioFileDto&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsEpisodeAudioFileDto;
  return Object.hash(runtimeType,_this.duration);
}

@override
String toString() {
  final _this = this as AbsEpisodeAudioFileDto;
  return 'AbsEpisodeAudioFileDto(duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $AbsEpisodeAudioFileDtoCopyWith<$Res>  {
  factory $AbsEpisodeAudioFileDtoCopyWith(AbsEpisodeAudioFileDto value, $Res Function(AbsEpisodeAudioFileDto) _then) = _$AbsEpisodeAudioFileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration
});




}
/// @nodoc
class _$AbsEpisodeAudioFileDtoCopyWithImpl<$Res>
    implements $AbsEpisodeAudioFileDtoCopyWith<$Res> {
  _$AbsEpisodeAudioFileDtoCopyWithImpl(this._self, this._then);

  final AbsEpisodeAudioFileDto _self;
  final $Res Function(AbsEpisodeAudioFileDto) _then;

/// Create a copy of AbsEpisodeAudioFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? duration = freezed,}) {
  return _then(AbsEpisodeAudioFileDto(
duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsEpisodeAudioFileDto].
extension AbsEpisodeAudioFileDtoPatterns on AbsEpisodeAudioFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsEpisodeAudioFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsEpisodeAudioFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsEpisodeAudioFileDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsEpisodeAudioFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsEpisodeAudioFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsEpisodeAudioFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsEpisodeAudioFileDto() when $default != null:
return $default(_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration)  $default,) {final _that = this;
switch (_that) {
case _AbsEpisodeAudioFileDto():
return $default(_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration)?  $default,) {final _that = this;
switch (_that) {
case _AbsEpisodeAudioFileDto() when $default != null:
return $default(_that.duration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsEpisodeAudioFileDto implements AbsEpisodeAudioFileDto {
  const _AbsEpisodeAudioFileDto({@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) this.duration});
  factory _AbsEpisodeAudioFileDto.fromJson(Map<String, dynamic> json) => _$AbsEpisodeAudioFileDtoFromJson(json);

@override@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) final  double? duration;

/// Create a copy of AbsEpisodeAudioFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsEpisodeAudioFileDtoCopyWith<_AbsEpisodeAudioFileDto> get copyWith => __$AbsEpisodeAudioFileDtoCopyWithImpl<_AbsEpisodeAudioFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsEpisodeAudioFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsEpisodeAudioFileDto&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,duration);
}

@override
String toString() {
    return 'AbsEpisodeAudioFileDto(duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$AbsEpisodeAudioFileDtoCopyWith<$Res> implements $AbsEpisodeAudioFileDtoCopyWith<$Res> {
  factory _$AbsEpisodeAudioFileDtoCopyWith(_AbsEpisodeAudioFileDto value, $Res Function(_AbsEpisodeAudioFileDto) _then) = __$AbsEpisodeAudioFileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration
});




}
/// @nodoc
class __$AbsEpisodeAudioFileDtoCopyWithImpl<$Res>
    implements _$AbsEpisodeAudioFileDtoCopyWith<$Res> {
  __$AbsEpisodeAudioFileDtoCopyWithImpl(this._self, this._then);

  final _AbsEpisodeAudioFileDto _self;
  final $Res Function(_AbsEpisodeAudioFileDto) _then;

/// Create a copy of AbsEpisodeAudioFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? duration = freezed,}) {
  return _then(_AbsEpisodeAudioFileDto(
duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$AbsEpisodeDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? get libraryItemId;@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? get subtitle;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? get publishedAt;@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? get season;@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? get episode;@JsonKey(name: 'audioFile') AbsEpisodeAudioFileDto? get audioFile;
/// Create a copy of AbsEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsEpisodeDtoCopyWith<AbsEpisodeDto> get copyWith => _$AbsEpisodeDtoCopyWithImpl<AbsEpisodeDto>(this as AbsEpisodeDto, _$identity);

  /// Serializes this AbsEpisodeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsEpisodeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsEpisodeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryItemId, _this.libraryItemId) || other.libraryItemId == _this.libraryItemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episode, _this.episode) || other.episode == _this.episode)&&(identical(other.audioFile, _this.audioFile) || other.audioFile == _this.audioFile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsEpisodeDto;
  return Object.hash(runtimeType,_this.id,_this.libraryItemId,_this.title,_this.subtitle,_this.description,_this.duration,_this.publishedAt,_this.season,_this.episode,_this.audioFile);
}

@override
String toString() {
  final _this = this as AbsEpisodeDto;
  return 'AbsEpisodeDto(id: ${_this.id}, libraryItemId: ${_this.libraryItemId}, title: ${_this.title}, subtitle: ${_this.subtitle}, description: ${_this.description}, duration: ${_this.duration}, publishedAt: ${_this.publishedAt}, season: ${_this.season}, episode: ${_this.episode}, audioFile: ${_this.audioFile})';
}


}

/// @nodoc
abstract mixin class $AbsEpisodeDtoCopyWith<$Res>  {
  factory $AbsEpisodeDtoCopyWith(AbsEpisodeDto value, $Res Function(AbsEpisodeDto) _then) = _$AbsEpisodeDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? publishedAt,@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? season,@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? episode,@JsonKey(name: 'audioFile') AbsEpisodeAudioFileDto? audioFile
});


$AbsEpisodeAudioFileDtoCopyWith<$Res>? get audioFile;

}
/// @nodoc
class _$AbsEpisodeDtoCopyWithImpl<$Res>
    implements $AbsEpisodeDtoCopyWith<$Res> {
  _$AbsEpisodeDtoCopyWithImpl(this._self, this._then);

  final AbsEpisodeDto _self;
  final $Res Function(AbsEpisodeDto) _then;

/// Create a copy of AbsEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryItemId = freezed,Object? title = freezed,Object? subtitle = freezed,Object? description = freezed,Object? duration = freezed,Object? publishedAt = freezed,Object? season = freezed,Object? episode = freezed,Object? audioFile = freezed,}) {
  return _then(AbsEpisodeDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as int?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,audioFile: freezed == audioFile ? _self.audioFile : audioFile // ignore: cast_nullable_to_non_nullable
as AbsEpisodeAudioFileDto?,
  ));
}
/// Create a copy of AbsEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsEpisodeAudioFileDtoCopyWith<$Res>? get audioFile {
    if (_self.audioFile == null) {
    return null;
  }

  return $AbsEpisodeAudioFileDtoCopyWith<$Res>(_self.audioFile!, (value) {
    return _then(_self.copyWith(audioFile: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsEpisodeDto].
extension AbsEpisodeDtoPatterns on AbsEpisodeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsEpisodeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsEpisodeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsEpisodeDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsEpisodeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsEpisodeDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsEpisodeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic)  int? publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic)  String? season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic)  String? episode, @JsonKey(name: 'audioFile')  AbsEpisodeAudioFileDto? audioFile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsEpisodeDto() when $default != null:
return $default(_that.id,_that.libraryItemId,_that.title,_that.subtitle,_that.description,_that.duration,_that.publishedAt,_that.season,_that.episode,_that.audioFile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic)  int? publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic)  String? season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic)  String? episode, @JsonKey(name: 'audioFile')  AbsEpisodeAudioFileDto? audioFile)  $default,) {final _that = this;
switch (_that) {
case _AbsEpisodeDto():
return $default(_that.id,_that.libraryItemId,_that.title,_that.subtitle,_that.description,_that.duration,_that.publishedAt,_that.season,_that.episode,_that.audioFile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic)  String? libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic)  int? publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic)  String? season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic)  String? episode, @JsonKey(name: 'audioFile')  AbsEpisodeAudioFileDto? audioFile)?  $default,) {final _that = this;
switch (_that) {
case _AbsEpisodeDto() when $default != null:
return $default(_that.id,_that.libraryItemId,_that.title,_that.subtitle,_that.description,_that.duration,_that.publishedAt,_that.season,_that.episode,_that.audioFile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsEpisodeDto implements AbsEpisodeDto {
  const _AbsEpisodeDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) this.libraryItemId, @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) this.subtitle, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) this.publishedAt, @JsonKey(name: 'season', fromJson: jsonStringFromDynamic) this.season, @JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) this.episode, @JsonKey(name: 'audioFile') this.audioFile});
  factory _AbsEpisodeDto.fromJson(Map<String, dynamic> json) => _$AbsEpisodeDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) final  String? libraryItemId;
@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) final  String? subtitle;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) final  int? publishedAt;
@override@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) final  String? season;
@override@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) final  String? episode;
@override@JsonKey(name: 'audioFile') final  AbsEpisodeAudioFileDto? audioFile;

/// Create a copy of AbsEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsEpisodeDtoCopyWith<_AbsEpisodeDto> get copyWith => __$AbsEpisodeDtoCopyWithImpl<_AbsEpisodeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsEpisodeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsEpisodeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryItemId, libraryItemId) || other.libraryItemId == libraryItemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.season, season) || other.season == season)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.audioFile, audioFile) || other.audioFile == audioFile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryItemId,title,subtitle,description,duration,publishedAt,season,episode,audioFile);
}

@override
String toString() {
    return 'AbsEpisodeDto(id: $id, libraryItemId: $libraryItemId, title: $title, subtitle: $subtitle, description: $description, duration: $duration, publishedAt: $publishedAt, season: $season, episode: $episode, audioFile: $audioFile)';
}


}

/// @nodoc
abstract mixin class _$AbsEpisodeDtoCopyWith<$Res> implements $AbsEpisodeDtoCopyWith<$Res> {
  factory _$AbsEpisodeDtoCopyWith(_AbsEpisodeDto value, $Res Function(_AbsEpisodeDto) _then) = __$AbsEpisodeDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'publishedAt', fromJson: jsonIntFromDynamic) int? publishedAt,@JsonKey(name: 'season', fromJson: jsonStringFromDynamic) String? season,@JsonKey(name: 'episode', fromJson: jsonStringFromDynamic) String? episode,@JsonKey(name: 'audioFile') AbsEpisodeAudioFileDto? audioFile
});


@override $AbsEpisodeAudioFileDtoCopyWith<$Res>? get audioFile;

}
/// @nodoc
class __$AbsEpisodeDtoCopyWithImpl<$Res>
    implements _$AbsEpisodeDtoCopyWith<$Res> {
  __$AbsEpisodeDtoCopyWithImpl(this._self, this._then);

  final _AbsEpisodeDto _self;
  final $Res Function(_AbsEpisodeDto) _then;

/// Create a copy of AbsEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryItemId = freezed,Object? title = freezed,Object? subtitle = freezed,Object? description = freezed,Object? duration = freezed,Object? publishedAt = freezed,Object? season = freezed,Object? episode = freezed,Object? audioFile = freezed,}) {
  return _then(_AbsEpisodeDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryItemId: freezed == libraryItemId ? _self.libraryItemId : libraryItemId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as int?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,audioFile: freezed == audioFile ? _self.audioFile : audioFile // ignore: cast_nullable_to_non_nullable
as AbsEpisodeAudioFileDto?,
  ));
}

/// Create a copy of AbsEpisodeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsEpisodeAudioFileDtoCopyWith<$Res>? get audioFile {
    if (_self.audioFile == null) {
    return null;
  }

  return $AbsEpisodeAudioFileDtoCopyWith<$Res>(_self.audioFile!, (value) {
    return _then(_self.copyWith(audioFile: value));
  });
}
}


/// @nodoc
mixin _$AbsMediaMetadataDto {

@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? get title;@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? get subtitle;@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? get author;@JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic) String? get authorName;@JsonKey(name: 'authors') List<Object?> get authors;@JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic) String? get narratorName;@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> get narrators;@JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic) String? get seriesName;@JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic) List<AbsSeriesRefDto> get series;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? get language;@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? get publisher;@JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic) String? get publishedYear;@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> get genres;@JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic) String? get feedUrl;
/// Create a copy of AbsMediaMetadataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsMediaMetadataDtoCopyWith<AbsMediaMetadataDto> get copyWith => _$AbsMediaMetadataDtoCopyWithImpl<AbsMediaMetadataDto>(this as AbsMediaMetadataDto, _$identity);

  /// Serializes this AbsMediaMetadataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsMediaMetadataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsMediaMetadataDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.narratorName, _this.narratorName) || other.narratorName == _this.narratorName)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&(identical(other.seriesName, _this.seriesName) || other.seriesName == _this.seriesName)&&const DeepCollectionEquality().equals(other.series, _this.series)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.publishedYear, _this.publishedYear) || other.publishedYear == _this.publishedYear)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsMediaMetadataDto;
  return Object.hash(runtimeType,_this.title,_this.subtitle,_this.author,_this.authorName,const DeepCollectionEquality().hash(_this.authors),_this.narratorName,const DeepCollectionEquality().hash(_this.narrators),_this.seriesName,const DeepCollectionEquality().hash(_this.series),_this.description,_this.language,_this.publisher,_this.publishedYear,const DeepCollectionEquality().hash(_this.genres),_this.feedUrl);
}

@override
String toString() {
  final _this = this as AbsMediaMetadataDto;
  return 'AbsMediaMetadataDto(title: ${_this.title}, subtitle: ${_this.subtitle}, author: ${_this.author}, authorName: ${_this.authorName}, authors: ${_this.authors}, narratorName: ${_this.narratorName}, narrators: ${_this.narrators}, seriesName: ${_this.seriesName}, series: ${_this.series}, description: ${_this.description}, language: ${_this.language}, publisher: ${_this.publisher}, publishedYear: ${_this.publishedYear}, genres: ${_this.genres}, feedUrl: ${_this.feedUrl})';
}


}

/// @nodoc
abstract mixin class $AbsMediaMetadataDtoCopyWith<$Res>  {
  factory $AbsMediaMetadataDtoCopyWith(AbsMediaMetadataDto value, $Res Function(AbsMediaMetadataDto) _then) = _$AbsMediaMetadataDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic) String? authorName,@JsonKey(name: 'authors') List<Object?> authors,@JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic) String? narratorName,@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> narrators,@JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic) String? seriesName,@JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic) List<AbsSeriesRefDto> series,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? publisher,@JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic) String? publishedYear,@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> genres,@JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic) String? feedUrl
});




}
/// @nodoc
class _$AbsMediaMetadataDtoCopyWithImpl<$Res>
    implements $AbsMediaMetadataDtoCopyWith<$Res> {
  _$AbsMediaMetadataDtoCopyWithImpl(this._self, this._then);

  final AbsMediaMetadataDto _self;
  final $Res Function(AbsMediaMetadataDto) _then;

/// Create a copy of AbsMediaMetadataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? subtitle = freezed,Object? author = freezed,Object? authorName = freezed,Object? authors = null,Object? narratorName = freezed,Object? narrators = null,Object? seriesName = freezed,Object? series = null,Object? description = freezed,Object? language = freezed,Object? publisher = freezed,Object? publishedYear = freezed,Object? genres = null,Object? feedUrl = freezed,}) {
  return _then(AbsMediaMetadataDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<Object?>,narratorName: freezed == narratorName ? _self.narratorName : narratorName // ignore: cast_nullable_to_non_nullable
as String?,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AbsSeriesRefDto>,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsMediaMetadataDto].
extension AbsMediaMetadataDtoPatterns on AbsMediaMetadataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsMediaMetadataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsMediaMetadataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsMediaMetadataDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsMediaMetadataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsMediaMetadataDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsMediaMetadataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic)  String? authorName, @JsonKey(name: 'authors')  List<Object?> authors, @JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic)  String? narratorName, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators, @JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic)  String? seriesName, @JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic)  List<AbsSeriesRefDto> series, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic)  String? publisher, @JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic)  String? publishedYear, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic)  String? feedUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsMediaMetadataDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.author,_that.authorName,_that.authors,_that.narratorName,_that.narrators,_that.seriesName,_that.series,_that.description,_that.language,_that.publisher,_that.publishedYear,_that.genres,_that.feedUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic)  String? authorName, @JsonKey(name: 'authors')  List<Object?> authors, @JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic)  String? narratorName, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators, @JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic)  String? seriesName, @JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic)  List<AbsSeriesRefDto> series, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic)  String? publisher, @JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic)  String? publishedYear, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic)  String? feedUrl)  $default,) {final _that = this;
switch (_that) {
case _AbsMediaMetadataDto():
return $default(_that.title,_that.subtitle,_that.author,_that.authorName,_that.authors,_that.narratorName,_that.narrators,_that.seriesName,_that.series,_that.description,_that.language,_that.publisher,_that.publishedYear,_that.genres,_that.feedUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'title', fromJson: jsonStringFromDynamic)  String? title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic)  String? subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic)  String? author, @JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic)  String? authorName, @JsonKey(name: 'authors')  List<Object?> authors, @JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic)  String? narratorName, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators, @JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic)  String? seriesName, @JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic)  List<AbsSeriesRefDto> series, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic)  String? language, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic)  String? publisher, @JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic)  String? publishedYear, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres, @JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic)  String? feedUrl)?  $default,) {final _that = this;
switch (_that) {
case _AbsMediaMetadataDto() when $default != null:
return $default(_that.title,_that.subtitle,_that.author,_that.authorName,_that.authors,_that.narratorName,_that.narrators,_that.seriesName,_that.series,_that.description,_that.language,_that.publisher,_that.publishedYear,_that.genres,_that.feedUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsMediaMetadataDto implements AbsMediaMetadataDto {
  const _AbsMediaMetadataDto({@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) this.title, @JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) this.subtitle, @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) this.author, @JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic) this.authorName, @JsonKey(name: 'authors')  List<Object?> authors = const <Object?>[], @JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic) this.narratorName, @JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic)  List<String> narrators = const <String>[], @JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic) this.seriesName, @JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic)  List<AbsSeriesRefDto> series = const <AbsSeriesRefDto>[], @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'language', fromJson: jsonStringFromDynamic) this.language, @JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) this.publisher, @JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic) this.publishedYear, @JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic)  List<String> genres = const <String>[], @JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic) this.feedUrl}): _authors = authors,_narrators = narrators,_series = series,_genres = genres;
  factory _AbsMediaMetadataDto.fromJson(Map<String, dynamic> json) => _$AbsMediaMetadataDtoFromJson(json);

@override@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) final  String? title;
@override@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) final  String? subtitle;
@override@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) final  String? author;
@override@JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic) final  String? authorName;
 final  List<Object?> _authors;
@override@JsonKey(name: 'authors') List<Object?> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override@JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic) final  String? narratorName;
 final  List<String> _narrators;
@override@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

@override@JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic) final  String? seriesName;
 final  List<AbsSeriesRefDto> _series;
@override@JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic) List<AbsSeriesRefDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) final  String? language;
@override@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) final  String? publisher;
@override@JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic) final  String? publishedYear;
 final  List<String> _genres;
@override@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

@override@JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic) final  String? feedUrl;

/// Create a copy of AbsMediaMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsMediaMetadataDtoCopyWith<_AbsMediaMetadataDto> get copyWith => __$AbsMediaMetadataDtoCopyWithImpl<_AbsMediaMetadataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsMediaMetadataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsMediaMetadataDto&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.author, author) || other.author == author)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.narratorName, narratorName) || other.narratorName == narratorName)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&(identical(other.seriesName, seriesName) || other.seriesName == seriesName)&&const DeepCollectionEquality().equals(other.series, _series)&&(identical(other.description, description) || other.description == description)&&(identical(other.language, language) || other.language == language)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.publishedYear, publishedYear) || other.publishedYear == publishedYear)&&const DeepCollectionEquality().equals(other.genres, _genres)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subtitle,author,authorName,const DeepCollectionEquality().hash(_authors),narratorName,const DeepCollectionEquality().hash(_narrators),seriesName,const DeepCollectionEquality().hash(_series),description,language,publisher,publishedYear,const DeepCollectionEquality().hash(_genres),feedUrl);
}

@override
String toString() {
    return 'AbsMediaMetadataDto(title: $title, subtitle: $subtitle, author: $author, authorName: $authorName, authors: $authors, narratorName: $narratorName, narrators: $narrators, seriesName: $seriesName, series: $series, description: $description, language: $language, publisher: $publisher, publishedYear: $publishedYear, genres: $genres, feedUrl: $feedUrl)';
}


}

/// @nodoc
abstract mixin class _$AbsMediaMetadataDtoCopyWith<$Res> implements $AbsMediaMetadataDtoCopyWith<$Res> {
  factory _$AbsMediaMetadataDtoCopyWith(_AbsMediaMetadataDto value, $Res Function(_AbsMediaMetadataDto) _then) = __$AbsMediaMetadataDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,@JsonKey(name: 'subtitle', fromJson: jsonStringFromDynamic) String? subtitle,@JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,@JsonKey(name: 'authorName', fromJson: jsonStringFromDynamic) String? authorName,@JsonKey(name: 'authors') List<Object?> authors,@JsonKey(name: 'narratorName', fromJson: jsonStringFromDynamic) String? narratorName,@JsonKey(name: 'narrators', fromJson: jsonStringListFromDynamic) List<String> narrators,@JsonKey(name: 'seriesName', fromJson: jsonStringFromDynamic) String? seriesName,@JsonKey(name: 'series', fromJson: _absSeriesRefListFromDynamic) List<AbsSeriesRefDto> series,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'language', fromJson: jsonStringFromDynamic) String? language,@JsonKey(name: 'publisher', fromJson: jsonStringFromDynamic) String? publisher,@JsonKey(name: 'publishedYear', fromJson: jsonStringFromDynamic) String? publishedYear,@JsonKey(name: 'genres', fromJson: jsonStringListFromDynamic) List<String> genres,@JsonKey(name: 'feedUrl', fromJson: jsonStringFromDynamic) String? feedUrl
});




}
/// @nodoc
class __$AbsMediaMetadataDtoCopyWithImpl<$Res>
    implements _$AbsMediaMetadataDtoCopyWith<$Res> {
  __$AbsMediaMetadataDtoCopyWithImpl(this._self, this._then);

  final _AbsMediaMetadataDto _self;
  final $Res Function(_AbsMediaMetadataDto) _then;

/// Create a copy of AbsMediaMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? subtitle = freezed,Object? author = freezed,Object? authorName = freezed,Object? authors = null,Object? narratorName = freezed,Object? narrators = null,Object? seriesName = freezed,Object? series = null,Object? description = freezed,Object? language = freezed,Object? publisher = freezed,Object? publishedYear = freezed,Object? genres = null,Object? feedUrl = freezed,}) {
  return _then(_AbsMediaMetadataDto(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<Object?>,narratorName: freezed == narratorName ? _self.narratorName : narratorName // ignore: cast_nullable_to_non_nullable
as String?,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<String>,seriesName: freezed == seriesName ? _self.seriesName : seriesName // ignore: cast_nullable_to_non_nullable
as String?,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AbsSeriesRefDto>,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AbsMediaDto {

@JsonKey(name: 'metadata') AbsMediaMetadataDto get metadata;@JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic) String? get coverPath;@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> get tags;@JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic) int get numAudioFiles;@JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic) int? get numTracks;@JsonKey(name: 'audioFiles') List<Object?> get audioFiles;@JsonKey(name: 'tracks') List<AbsAudioTrackDto> get tracks;@JsonKey(name: 'chapters') List<AbsChapterDto> get chapters;@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? get ebookFormat;@JsonKey(name: 'ebookFile') AbsEbookFileDto? get ebookFile;@JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic) int? get numEpisodes;@JsonKey(name: 'episodes') List<AbsEpisodeDto>? get episodes;
/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsMediaDtoCopyWith<AbsMediaDto> get copyWith => _$AbsMediaDtoCopyWithImpl<AbsMediaDto>(this as AbsMediaDto, _$identity);

  /// Serializes this AbsMediaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsMediaDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsMediaDto&&(identical(other.metadata, _this.metadata) || other.metadata == _this.metadata)&&(identical(other.coverPath, _this.coverPath) || other.coverPath == _this.coverPath)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.numAudioFiles, _this.numAudioFiles) || other.numAudioFiles == _this.numAudioFiles)&&(identical(other.numTracks, _this.numTracks) || other.numTracks == _this.numTracks)&&const DeepCollectionEquality().equals(other.audioFiles, _this.audioFiles)&&const DeepCollectionEquality().equals(other.tracks, _this.tracks)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&(identical(other.ebookFormat, _this.ebookFormat) || other.ebookFormat == _this.ebookFormat)&&(identical(other.ebookFile, _this.ebookFile) || other.ebookFile == _this.ebookFile)&&(identical(other.numEpisodes, _this.numEpisodes) || other.numEpisodes == _this.numEpisodes)&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsMediaDto;
  return Object.hash(runtimeType,_this.metadata,_this.coverPath,_this.duration,const DeepCollectionEquality().hash(_this.tags),_this.numAudioFiles,_this.numTracks,const DeepCollectionEquality().hash(_this.audioFiles),const DeepCollectionEquality().hash(_this.tracks),const DeepCollectionEquality().hash(_this.chapters),_this.ebookFormat,_this.ebookFile,_this.numEpisodes,const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as AbsMediaDto;
  return 'AbsMediaDto(metadata: ${_this.metadata}, coverPath: ${_this.coverPath}, duration: ${_this.duration}, tags: ${_this.tags}, numAudioFiles: ${_this.numAudioFiles}, numTracks: ${_this.numTracks}, audioFiles: ${_this.audioFiles}, tracks: ${_this.tracks}, chapters: ${_this.chapters}, ebookFormat: ${_this.ebookFormat}, ebookFile: ${_this.ebookFile}, numEpisodes: ${_this.numEpisodes}, episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $AbsMediaDtoCopyWith<$Res>  {
  factory $AbsMediaDtoCopyWith(AbsMediaDto value, $Res Function(AbsMediaDto) _then) = _$AbsMediaDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'metadata') AbsMediaMetadataDto metadata,@JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic) String? coverPath,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> tags,@JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic) int numAudioFiles,@JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic) int? numTracks,@JsonKey(name: 'audioFiles') List<Object?> audioFiles,@JsonKey(name: 'tracks') List<AbsAudioTrackDto> tracks,@JsonKey(name: 'chapters') List<AbsChapterDto> chapters,@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? ebookFormat,@JsonKey(name: 'ebookFile') AbsEbookFileDto? ebookFile,@JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic) int? numEpisodes,@JsonKey(name: 'episodes') List<AbsEpisodeDto>? episodes
});


$AbsMediaMetadataDtoCopyWith<$Res> get metadata;$AbsEbookFileDtoCopyWith<$Res>? get ebookFile;

}
/// @nodoc
class _$AbsMediaDtoCopyWithImpl<$Res>
    implements $AbsMediaDtoCopyWith<$Res> {
  _$AbsMediaDtoCopyWithImpl(this._self, this._then);

  final AbsMediaDto _self;
  final $Res Function(AbsMediaDto) _then;

/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? metadata = null,Object? coverPath = freezed,Object? duration = freezed,Object? tags = null,Object? numAudioFiles = null,Object? numTracks = freezed,Object? audioFiles = null,Object? tracks = null,Object? chapters = null,Object? ebookFormat = freezed,Object? ebookFile = freezed,Object? numEpisodes = freezed,Object? episodes = freezed,}) {
  return _then(AbsMediaDto(
metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as AbsMediaMetadataDto,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,numAudioFiles: null == numAudioFiles ? _self.numAudioFiles : numAudioFiles // ignore: cast_nullable_to_non_nullable
as int,numTracks: freezed == numTracks ? _self.numTracks : numTracks // ignore: cast_nullable_to_non_nullable
as int?,audioFiles: null == audioFiles ? _self.audioFiles : audioFiles // ignore: cast_nullable_to_non_nullable
as List<Object?>,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<AbsAudioTrackDto>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AbsChapterDto>,ebookFormat: freezed == ebookFormat ? _self.ebookFormat : ebookFormat // ignore: cast_nullable_to_non_nullable
as String?,ebookFile: freezed == ebookFile ? _self.ebookFile : ebookFile // ignore: cast_nullable_to_non_nullable
as AbsEbookFileDto?,numEpisodes: freezed == numEpisodes ? _self.numEpisodes : numEpisodes // ignore: cast_nullable_to_non_nullable
as int?,episodes: freezed == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<AbsEpisodeDto>?,
  ));
}
/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsMediaMetadataDtoCopyWith<$Res> get metadata {
  
  return $AbsMediaMetadataDtoCopyWith<$Res>(_self.metadata, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsEbookFileDtoCopyWith<$Res>? get ebookFile {
    if (_self.ebookFile == null) {
    return null;
  }

  return $AbsEbookFileDtoCopyWith<$Res>(_self.ebookFile!, (value) {
    return _then(_self.copyWith(ebookFile: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsMediaDto].
extension AbsMediaDtoPatterns on AbsMediaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsMediaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsMediaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsMediaDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsMediaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsMediaDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsMediaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'metadata')  AbsMediaMetadataDto metadata, @JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic)  String? coverPath, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic)  int numAudioFiles, @JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic)  int? numTracks, @JsonKey(name: 'audioFiles')  List<Object?> audioFiles, @JsonKey(name: 'tracks')  List<AbsAudioTrackDto> tracks, @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic)  String? ebookFormat, @JsonKey(name: 'ebookFile')  AbsEbookFileDto? ebookFile, @JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic)  int? numEpisodes, @JsonKey(name: 'episodes')  List<AbsEpisodeDto>? episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsMediaDto() when $default != null:
return $default(_that.metadata,_that.coverPath,_that.duration,_that.tags,_that.numAudioFiles,_that.numTracks,_that.audioFiles,_that.tracks,_that.chapters,_that.ebookFormat,_that.ebookFile,_that.numEpisodes,_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'metadata')  AbsMediaMetadataDto metadata, @JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic)  String? coverPath, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic)  int numAudioFiles, @JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic)  int? numTracks, @JsonKey(name: 'audioFiles')  List<Object?> audioFiles, @JsonKey(name: 'tracks')  List<AbsAudioTrackDto> tracks, @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic)  String? ebookFormat, @JsonKey(name: 'ebookFile')  AbsEbookFileDto? ebookFile, @JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic)  int? numEpisodes, @JsonKey(name: 'episodes')  List<AbsEpisodeDto>? episodes)  $default,) {final _that = this;
switch (_that) {
case _AbsMediaDto():
return $default(_that.metadata,_that.coverPath,_that.duration,_that.tags,_that.numAudioFiles,_that.numTracks,_that.audioFiles,_that.tracks,_that.chapters,_that.ebookFormat,_that.ebookFile,_that.numEpisodes,_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'metadata')  AbsMediaMetadataDto metadata, @JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic)  String? coverPath, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags, @JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic)  int numAudioFiles, @JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic)  int? numTracks, @JsonKey(name: 'audioFiles')  List<Object?> audioFiles, @JsonKey(name: 'tracks')  List<AbsAudioTrackDto> tracks, @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters, @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic)  String? ebookFormat, @JsonKey(name: 'ebookFile')  AbsEbookFileDto? ebookFile, @JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic)  int? numEpisodes, @JsonKey(name: 'episodes')  List<AbsEpisodeDto>? episodes)?  $default,) {final _that = this;
switch (_that) {
case _AbsMediaDto() when $default != null:
return $default(_that.metadata,_that.coverPath,_that.duration,_that.tags,_that.numAudioFiles,_that.numTracks,_that.audioFiles,_that.tracks,_that.chapters,_that.ebookFormat,_that.ebookFile,_that.numEpisodes,_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsMediaDto implements AbsMediaDto {
  const _AbsMediaDto({@JsonKey(name: 'metadata') this.metadata = const AbsMediaMetadataDto(), @JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic) this.coverPath, @JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic)  List<String> tags = const <String>[], @JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic) this.numAudioFiles = 0, @JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic) this.numTracks, @JsonKey(name: 'audioFiles')  List<Object?> audioFiles = const <Object?>[], @JsonKey(name: 'tracks')  List<AbsAudioTrackDto> tracks = const <AbsAudioTrackDto>[], @JsonKey(name: 'chapters')  List<AbsChapterDto> chapters = const <AbsChapterDto>[], @JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) this.ebookFormat, @JsonKey(name: 'ebookFile') this.ebookFile, @JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic) this.numEpisodes, @JsonKey(name: 'episodes')  List<AbsEpisodeDto>? episodes}): _tags = tags,_audioFiles = audioFiles,_tracks = tracks,_chapters = chapters,_episodes = episodes;
  factory _AbsMediaDto.fromJson(Map<String, dynamic> json) => _$AbsMediaDtoFromJson(json);

@override@JsonKey(name: 'metadata') final  AbsMediaMetadataDto metadata;
@override@JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic) final  String? coverPath;
@override@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) final  double? duration;
 final  List<String> _tags;
@override@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic) final  int numAudioFiles;
@override@JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic) final  int? numTracks;
 final  List<Object?> _audioFiles;
@override@JsonKey(name: 'audioFiles') List<Object?> get audioFiles {
  if (_audioFiles is EqualUnmodifiableListView) return _audioFiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audioFiles);
}

 final  List<AbsAudioTrackDto> _tracks;
@override@JsonKey(name: 'tracks') List<AbsAudioTrackDto> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  List<AbsChapterDto> _chapters;
@override@JsonKey(name: 'chapters') List<AbsChapterDto> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) final  String? ebookFormat;
@override@JsonKey(name: 'ebookFile') final  AbsEbookFileDto? ebookFile;
@override@JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic) final  int? numEpisodes;
 final  List<AbsEpisodeDto>? _episodes;
@override@JsonKey(name: 'episodes') List<AbsEpisodeDto>? get episodes {
  final value = _episodes;
  if (value == null) return null;
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsMediaDtoCopyWith<_AbsMediaDto> get copyWith => __$AbsMediaDtoCopyWithImpl<_AbsMediaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsMediaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsMediaDto&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.duration, duration) || other.duration == duration)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.numAudioFiles, numAudioFiles) || other.numAudioFiles == numAudioFiles)&&(identical(other.numTracks, numTracks) || other.numTracks == numTracks)&&const DeepCollectionEquality().equals(other.audioFiles, _audioFiles)&&const DeepCollectionEquality().equals(other.tracks, _tracks)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.ebookFormat, ebookFormat) || other.ebookFormat == ebookFormat)&&(identical(other.ebookFile, ebookFile) || other.ebookFile == ebookFile)&&(identical(other.numEpisodes, numEpisodes) || other.numEpisodes == numEpisodes)&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,metadata,coverPath,duration,const DeepCollectionEquality().hash(_tags),numAudioFiles,numTracks,const DeepCollectionEquality().hash(_audioFiles),const DeepCollectionEquality().hash(_tracks),const DeepCollectionEquality().hash(_chapters),ebookFormat,ebookFile,numEpisodes,const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'AbsMediaDto(metadata: $metadata, coverPath: $coverPath, duration: $duration, tags: $tags, numAudioFiles: $numAudioFiles, numTracks: $numTracks, audioFiles: $audioFiles, tracks: $tracks, chapters: $chapters, ebookFormat: $ebookFormat, ebookFile: $ebookFile, numEpisodes: $numEpisodes, episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$AbsMediaDtoCopyWith<$Res> implements $AbsMediaDtoCopyWith<$Res> {
  factory _$AbsMediaDtoCopyWith(_AbsMediaDto value, $Res Function(_AbsMediaDto) _then) = __$AbsMediaDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'metadata') AbsMediaMetadataDto metadata,@JsonKey(name: 'coverPath', fromJson: jsonStringFromDynamic) String? coverPath,@JsonKey(name: 'duration', fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(name: 'tags', fromJson: jsonStringListFromDynamic) List<String> tags,@JsonKey(name: 'numAudioFiles', fromJson: jsonIntRequiredFromDynamic) int numAudioFiles,@JsonKey(name: 'numTracks', fromJson: jsonIntFromDynamic) int? numTracks,@JsonKey(name: 'audioFiles') List<Object?> audioFiles,@JsonKey(name: 'tracks') List<AbsAudioTrackDto> tracks,@JsonKey(name: 'chapters') List<AbsChapterDto> chapters,@JsonKey(name: 'ebookFormat', fromJson: jsonStringFromDynamic) String? ebookFormat,@JsonKey(name: 'ebookFile') AbsEbookFileDto? ebookFile,@JsonKey(name: 'numEpisodes', fromJson: jsonIntFromDynamic) int? numEpisodes,@JsonKey(name: 'episodes') List<AbsEpisodeDto>? episodes
});


@override $AbsMediaMetadataDtoCopyWith<$Res> get metadata;@override $AbsEbookFileDtoCopyWith<$Res>? get ebookFile;

}
/// @nodoc
class __$AbsMediaDtoCopyWithImpl<$Res>
    implements _$AbsMediaDtoCopyWith<$Res> {
  __$AbsMediaDtoCopyWithImpl(this._self, this._then);

  final _AbsMediaDto _self;
  final $Res Function(_AbsMediaDto) _then;

/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? metadata = null,Object? coverPath = freezed,Object? duration = freezed,Object? tags = null,Object? numAudioFiles = null,Object? numTracks = freezed,Object? audioFiles = null,Object? tracks = null,Object? chapters = null,Object? ebookFormat = freezed,Object? ebookFile = freezed,Object? numEpisodes = freezed,Object? episodes = freezed,}) {
  return _then(_AbsMediaDto(
metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as AbsMediaMetadataDto,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,numAudioFiles: null == numAudioFiles ? _self.numAudioFiles : numAudioFiles // ignore: cast_nullable_to_non_nullable
as int,numTracks: freezed == numTracks ? _self.numTracks : numTracks // ignore: cast_nullable_to_non_nullable
as int?,audioFiles: null == audioFiles ? _self._audioFiles : audioFiles // ignore: cast_nullable_to_non_nullable
as List<Object?>,tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<AbsAudioTrackDto>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AbsChapterDto>,ebookFormat: freezed == ebookFormat ? _self.ebookFormat : ebookFormat // ignore: cast_nullable_to_non_nullable
as String?,ebookFile: freezed == ebookFile ? _self.ebookFile : ebookFile // ignore: cast_nullable_to_non_nullable
as AbsEbookFileDto?,numEpisodes: freezed == numEpisodes ? _self.numEpisodes : numEpisodes // ignore: cast_nullable_to_non_nullable
as int?,episodes: freezed == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<AbsEpisodeDto>?,
  ));
}

/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsMediaMetadataDtoCopyWith<$Res> get metadata {
  
  return $AbsMediaMetadataDtoCopyWith<$Res>(_self.metadata, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}/// Create a copy of AbsMediaDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsEbookFileDtoCopyWith<$Res>? get ebookFile {
    if (_self.ebookFile == null) {
    return null;
  }

  return $AbsEbookFileDtoCopyWith<$Res>(_self.ebookFile!, (value) {
    return _then(_self.copyWith(ebookFile: value));
  });
}
}


/// @nodoc
mixin _$AbsCollapsedSeriesDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? get sequence;@JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic) List<String> get libraryItemIds;@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? get numBooks;
/// Create a copy of AbsCollapsedSeriesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsCollapsedSeriesDtoCopyWith<AbsCollapsedSeriesDto> get copyWith => _$AbsCollapsedSeriesDtoCopyWithImpl<AbsCollapsedSeriesDto>(this as AbsCollapsedSeriesDto, _$identity);

  /// Serializes this AbsCollapsedSeriesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsCollapsedSeriesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsCollapsedSeriesDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence)&&const DeepCollectionEquality().equals(other.libraryItemIds, _this.libraryItemIds)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsCollapsedSeriesDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sequence,const DeepCollectionEquality().hash(_this.libraryItemIds),_this.numBooks);
}

@override
String toString() {
  final _this = this as AbsCollapsedSeriesDto;
  return 'AbsCollapsedSeriesDto(id: ${_this.id}, name: ${_this.name}, sequence: ${_this.sequence}, libraryItemIds: ${_this.libraryItemIds}, numBooks: ${_this.numBooks})';
}


}

/// @nodoc
abstract mixin class $AbsCollapsedSeriesDtoCopyWith<$Res>  {
  factory $AbsCollapsedSeriesDtoCopyWith(AbsCollapsedSeriesDto value, $Res Function(AbsCollapsedSeriesDto) _then) = _$AbsCollapsedSeriesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? sequence,@JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic) List<String> libraryItemIds,@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks
});




}
/// @nodoc
class _$AbsCollapsedSeriesDtoCopyWithImpl<$Res>
    implements $AbsCollapsedSeriesDtoCopyWith<$Res> {
  _$AbsCollapsedSeriesDtoCopyWithImpl(this._self, this._then);

  final AbsCollapsedSeriesDto _self;
  final $Res Function(AbsCollapsedSeriesDto) _then;

/// Create a copy of AbsCollapsedSeriesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? sequence = freezed,Object? libraryItemIds = null,Object? numBooks = freezed,}) {
  return _then(AbsCollapsedSeriesDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,libraryItemIds: null == libraryItemIds ? _self.libraryItemIds : libraryItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,numBooks: freezed == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsCollapsedSeriesDto].
extension AbsCollapsedSeriesDtoPatterns on AbsCollapsedSeriesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsCollapsedSeriesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsCollapsedSeriesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsCollapsedSeriesDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsCollapsedSeriesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsCollapsedSeriesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsCollapsedSeriesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic)  String? sequence, @JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic)  List<String> libraryItemIds, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsCollapsedSeriesDto() when $default != null:
return $default(_that.id,_that.name,_that.sequence,_that.libraryItemIds,_that.numBooks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic)  String? sequence, @JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic)  List<String> libraryItemIds, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks)  $default,) {final _that = this;
switch (_that) {
case _AbsCollapsedSeriesDto():
return $default(_that.id,_that.name,_that.sequence,_that.libraryItemIds,_that.numBooks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic)  String? sequence, @JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic)  List<String> libraryItemIds, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks)?  $default,) {final _that = this;
switch (_that) {
case _AbsCollapsedSeriesDto() when $default != null:
return $default(_that.id,_that.name,_that.sequence,_that.libraryItemIds,_that.numBooks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsCollapsedSeriesDto implements AbsCollapsedSeriesDto {
  const _AbsCollapsedSeriesDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) this.sequence, @JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic)  List<String> libraryItemIds = const <String>[], @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) this.numBooks}): _libraryItemIds = libraryItemIds;
  factory _AbsCollapsedSeriesDto.fromJson(Map<String, dynamic> json) => _$AbsCollapsedSeriesDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) final  String? sequence;
 final  List<String> _libraryItemIds;
@override@JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic) List<String> get libraryItemIds {
  if (_libraryItemIds is EqualUnmodifiableListView) return _libraryItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_libraryItemIds);
}

@override@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) final  int? numBooks;

/// Create a copy of AbsCollapsedSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsCollapsedSeriesDtoCopyWith<_AbsCollapsedSeriesDto> get copyWith => __$AbsCollapsedSeriesDtoCopyWithImpl<_AbsCollapsedSeriesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsCollapsedSeriesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsCollapsedSeriesDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&const DeepCollectionEquality().equals(other.libraryItemIds, _libraryItemIds)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sequence,const DeepCollectionEquality().hash(_libraryItemIds),numBooks);
}

@override
String toString() {
    return 'AbsCollapsedSeriesDto(id: $id, name: $name, sequence: $sequence, libraryItemIds: $libraryItemIds, numBooks: $numBooks)';
}


}

/// @nodoc
abstract mixin class _$AbsCollapsedSeriesDtoCopyWith<$Res> implements $AbsCollapsedSeriesDtoCopyWith<$Res> {
  factory _$AbsCollapsedSeriesDtoCopyWith(_AbsCollapsedSeriesDto value, $Res Function(_AbsCollapsedSeriesDto) _then) = __$AbsCollapsedSeriesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'sequence', fromJson: jsonStringFromDynamic) String? sequence,@JsonKey(name: 'libraryItemIds', fromJson: jsonStringListFromDynamic) List<String> libraryItemIds,@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks
});




}
/// @nodoc
class __$AbsCollapsedSeriesDtoCopyWithImpl<$Res>
    implements _$AbsCollapsedSeriesDtoCopyWith<$Res> {
  __$AbsCollapsedSeriesDtoCopyWithImpl(this._self, this._then);

  final _AbsCollapsedSeriesDto _self;
  final $Res Function(_AbsCollapsedSeriesDto) _then;

/// Create a copy of AbsCollapsedSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? sequence = freezed,Object? libraryItemIds = null,Object? numBooks = freezed,}) {
  return _then(_AbsCollapsedSeriesDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,libraryItemIds: null == libraryItemIds ? _self._libraryItemIds : libraryItemIds // ignore: cast_nullable_to_non_nullable
as List<String>,numBooks: freezed == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsLibraryItemDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? get ino;@JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic) String? get relPath;@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? get mediaType;@JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic) bool? get isMissing;@JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic) bool? get isInvalid;@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? get size;@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? get addedAt;@JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic) int? get birthtimeMs;@JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic) int? get mtimeMs;@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? get updatedAt;@JsonKey(name: 'media') AbsMediaDto? get media;@JsonKey(name: 'collapsedSeries') AbsCollapsedSeriesDto? get collapsedSeries;
/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLibraryItemDtoCopyWith<AbsLibraryItemDto> get copyWith => _$AbsLibraryItemDtoCopyWithImpl<AbsLibraryItemDto>(this as AbsLibraryItemDto, _$identity);

  /// Serializes this AbsLibraryItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLibraryItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLibraryItemDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.ino, _this.ino) || other.ino == _this.ino)&&(identical(other.relPath, _this.relPath) || other.relPath == _this.relPath)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.isMissing, _this.isMissing) || other.isMissing == _this.isMissing)&&(identical(other.isInvalid, _this.isInvalid) || other.isInvalid == _this.isInvalid)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt)&&(identical(other.birthtimeMs, _this.birthtimeMs) || other.birthtimeMs == _this.birthtimeMs)&&(identical(other.mtimeMs, _this.mtimeMs) || other.mtimeMs == _this.mtimeMs)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.media, _this.media) || other.media == _this.media)&&(identical(other.collapsedSeries, _this.collapsedSeries) || other.collapsedSeries == _this.collapsedSeries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLibraryItemDto;
  return Object.hash(runtimeType,_this.id,_this.libraryId,_this.ino,_this.relPath,_this.mediaType,_this.isMissing,_this.isInvalid,_this.size,_this.addedAt,_this.birthtimeMs,_this.mtimeMs,_this.updatedAt,_this.media,_this.collapsedSeries);
}

@override
String toString() {
  final _this = this as AbsLibraryItemDto;
  return 'AbsLibraryItemDto(id: ${_this.id}, libraryId: ${_this.libraryId}, ino: ${_this.ino}, relPath: ${_this.relPath}, mediaType: ${_this.mediaType}, isMissing: ${_this.isMissing}, isInvalid: ${_this.isInvalid}, size: ${_this.size}, addedAt: ${_this.addedAt}, birthtimeMs: ${_this.birthtimeMs}, mtimeMs: ${_this.mtimeMs}, updatedAt: ${_this.updatedAt}, media: ${_this.media}, collapsedSeries: ${_this.collapsedSeries})';
}


}

/// @nodoc
abstract mixin class $AbsLibraryItemDtoCopyWith<$Res>  {
  factory $AbsLibraryItemDtoCopyWith(AbsLibraryItemDto value, $Res Function(AbsLibraryItemDto) _then) = _$AbsLibraryItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? ino,@JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic) String? relPath,@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,@JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic) bool? isMissing,@JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic) bool? isInvalid,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,@JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic) int? birthtimeMs,@JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic) int? mtimeMs,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,@JsonKey(name: 'media') AbsMediaDto? media,@JsonKey(name: 'collapsedSeries') AbsCollapsedSeriesDto? collapsedSeries
});


$AbsMediaDtoCopyWith<$Res>? get media;$AbsCollapsedSeriesDtoCopyWith<$Res>? get collapsedSeries;

}
/// @nodoc
class _$AbsLibraryItemDtoCopyWithImpl<$Res>
    implements $AbsLibraryItemDtoCopyWith<$Res> {
  _$AbsLibraryItemDtoCopyWithImpl(this._self, this._then);

  final AbsLibraryItemDto _self;
  final $Res Function(AbsLibraryItemDto) _then;

/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? libraryId = freezed,Object? ino = freezed,Object? relPath = freezed,Object? mediaType = freezed,Object? isMissing = freezed,Object? isInvalid = freezed,Object? size = freezed,Object? addedAt = freezed,Object? birthtimeMs = freezed,Object? mtimeMs = freezed,Object? updatedAt = freezed,Object? media = freezed,Object? collapsedSeries = freezed,}) {
  return _then(AbsLibraryItemDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,ino: freezed == ino ? _self.ino : ino // ignore: cast_nullable_to_non_nullable
as String?,relPath: freezed == relPath ? _self.relPath : relPath // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,isMissing: freezed == isMissing ? _self.isMissing : isMissing // ignore: cast_nullable_to_non_nullable
as bool?,isInvalid: freezed == isInvalid ? _self.isInvalid : isInvalid // ignore: cast_nullable_to_non_nullable
as bool?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as int?,birthtimeMs: freezed == birthtimeMs ? _self.birthtimeMs : birthtimeMs // ignore: cast_nullable_to_non_nullable
as int?,mtimeMs: freezed == mtimeMs ? _self.mtimeMs : mtimeMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as AbsMediaDto?,collapsedSeries: freezed == collapsedSeries ? _self.collapsedSeries : collapsedSeries // ignore: cast_nullable_to_non_nullable
as AbsCollapsedSeriesDto?,
  ));
}
/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsMediaDtoCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $AbsMediaDtoCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsCollapsedSeriesDtoCopyWith<$Res>? get collapsedSeries {
    if (_self.collapsedSeries == null) {
    return null;
  }

  return $AbsCollapsedSeriesDtoCopyWith<$Res>(_self.collapsedSeries!, (value) {
    return _then(_self.copyWith(collapsedSeries: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsLibraryItemDto].
extension AbsLibraryItemDtoPatterns on AbsLibraryItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLibraryItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLibraryItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLibraryItemDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLibraryItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'ino', fromJson: jsonStringFromDynamic)  String? ino, @JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic)  bool? isMissing, @JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic)  bool? isInvalid, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic)  int? birthtimeMs, @JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic)  int? mtimeMs, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'media')  AbsMediaDto? media, @JsonKey(name: 'collapsedSeries')  AbsCollapsedSeriesDto? collapsedSeries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLibraryItemDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.ino,_that.relPath,_that.mediaType,_that.isMissing,_that.isInvalid,_that.size,_that.addedAt,_that.birthtimeMs,_that.mtimeMs,_that.updatedAt,_that.media,_that.collapsedSeries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'ino', fromJson: jsonStringFromDynamic)  String? ino, @JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic)  bool? isMissing, @JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic)  bool? isInvalid, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic)  int? birthtimeMs, @JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic)  int? mtimeMs, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'media')  AbsMediaDto? media, @JsonKey(name: 'collapsedSeries')  AbsCollapsedSeriesDto? collapsedSeries)  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryItemDto():
return $default(_that.id,_that.libraryId,_that.ino,_that.relPath,_that.mediaType,_that.isMissing,_that.isInvalid,_that.size,_that.addedAt,_that.birthtimeMs,_that.mtimeMs,_that.updatedAt,_that.media,_that.collapsedSeries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(name: 'ino', fromJson: jsonStringFromDynamic)  String? ino, @JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic)  String? relPath, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic)  String? mediaType, @JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic)  bool? isMissing, @JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic)  bool? isInvalid, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic)  int? size, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic)  int? addedAt, @JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic)  int? birthtimeMs, @JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic)  int? mtimeMs, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic)  int? updatedAt, @JsonKey(name: 'media')  AbsMediaDto? media, @JsonKey(name: 'collapsedSeries')  AbsCollapsedSeriesDto? collapsedSeries)?  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryItemDto() when $default != null:
return $default(_that.id,_that.libraryId,_that.ino,_that.relPath,_that.mediaType,_that.isMissing,_that.isInvalid,_that.size,_that.addedAt,_that.birthtimeMs,_that.mtimeMs,_that.updatedAt,_that.media,_that.collapsedSeries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLibraryItemDto implements AbsLibraryItemDto {
  const _AbsLibraryItemDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) this.ino, @JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic) this.relPath, @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) this.mediaType, @JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic) this.isMissing, @JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic) this.isInvalid, @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) this.size, @JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) this.addedAt, @JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic) this.birthtimeMs, @JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic) this.mtimeMs, @JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) this.updatedAt, @JsonKey(name: 'media') this.media, @JsonKey(name: 'collapsedSeries') this.collapsedSeries});
  factory _AbsLibraryItemDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryItemDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) final  String? ino;
@override@JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic) final  String? relPath;
@override@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) final  String? mediaType;
@override@JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic) final  bool? isMissing;
@override@JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic) final  bool? isInvalid;
@override@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) final  int? size;
@override@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) final  int? addedAt;
@override@JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic) final  int? birthtimeMs;
@override@JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic) final  int? mtimeMs;
@override@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) final  int? updatedAt;
@override@JsonKey(name: 'media') final  AbsMediaDto? media;
@override@JsonKey(name: 'collapsedSeries') final  AbsCollapsedSeriesDto? collapsedSeries;

/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLibraryItemDtoCopyWith<_AbsLibraryItemDto> get copyWith => __$AbsLibraryItemDtoCopyWithImpl<_AbsLibraryItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLibraryItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLibraryItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.ino, ino) || other.ino == ino)&&(identical(other.relPath, relPath) || other.relPath == relPath)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.isMissing, isMissing) || other.isMissing == isMissing)&&(identical(other.isInvalid, isInvalid) || other.isInvalid == isInvalid)&&(identical(other.size, size) || other.size == size)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt)&&(identical(other.birthtimeMs, birthtimeMs) || other.birthtimeMs == birthtimeMs)&&(identical(other.mtimeMs, mtimeMs) || other.mtimeMs == mtimeMs)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.media, media) || other.media == media)&&(identical(other.collapsedSeries, collapsedSeries) || other.collapsedSeries == collapsedSeries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,libraryId,ino,relPath,mediaType,isMissing,isInvalid,size,addedAt,birthtimeMs,mtimeMs,updatedAt,media,collapsedSeries);
}

@override
String toString() {
    return 'AbsLibraryItemDto(id: $id, libraryId: $libraryId, ino: $ino, relPath: $relPath, mediaType: $mediaType, isMissing: $isMissing, isInvalid: $isInvalid, size: $size, addedAt: $addedAt, birthtimeMs: $birthtimeMs, mtimeMs: $mtimeMs, updatedAt: $updatedAt, media: $media, collapsedSeries: $collapsedSeries)';
}


}

/// @nodoc
abstract mixin class _$AbsLibraryItemDtoCopyWith<$Res> implements $AbsLibraryItemDtoCopyWith<$Res> {
  factory _$AbsLibraryItemDtoCopyWith(_AbsLibraryItemDto value, $Res Function(_AbsLibraryItemDto) _then) = __$AbsLibraryItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(name: 'ino', fromJson: jsonStringFromDynamic) String? ino,@JsonKey(name: 'relPath', fromJson: jsonStringFromDynamic) String? relPath,@JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,@JsonKey(name: 'isMissing', fromJson: jsonBoolFromDynamic) bool? isMissing,@JsonKey(name: 'isInvalid', fromJson: jsonBoolFromDynamic) bool? isInvalid,@JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,@JsonKey(name: 'addedAt', fromJson: jsonIntFromDynamic) int? addedAt,@JsonKey(name: 'birthtimeMs', fromJson: jsonIntFromDynamic) int? birthtimeMs,@JsonKey(name: 'mtimeMs', fromJson: jsonIntFromDynamic) int? mtimeMs,@JsonKey(name: 'updatedAt', fromJson: jsonIntFromDynamic) int? updatedAt,@JsonKey(name: 'media') AbsMediaDto? media,@JsonKey(name: 'collapsedSeries') AbsCollapsedSeriesDto? collapsedSeries
});


@override $AbsMediaDtoCopyWith<$Res>? get media;@override $AbsCollapsedSeriesDtoCopyWith<$Res>? get collapsedSeries;

}
/// @nodoc
class __$AbsLibraryItemDtoCopyWithImpl<$Res>
    implements _$AbsLibraryItemDtoCopyWith<$Res> {
  __$AbsLibraryItemDtoCopyWithImpl(this._self, this._then);

  final _AbsLibraryItemDto _self;
  final $Res Function(_AbsLibraryItemDto) _then;

/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? libraryId = freezed,Object? ino = freezed,Object? relPath = freezed,Object? mediaType = freezed,Object? isMissing = freezed,Object? isInvalid = freezed,Object? size = freezed,Object? addedAt = freezed,Object? birthtimeMs = freezed,Object? mtimeMs = freezed,Object? updatedAt = freezed,Object? media = freezed,Object? collapsedSeries = freezed,}) {
  return _then(_AbsLibraryItemDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,ino: freezed == ino ? _self.ino : ino // ignore: cast_nullable_to_non_nullable
as String?,relPath: freezed == relPath ? _self.relPath : relPath // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,isMissing: freezed == isMissing ? _self.isMissing : isMissing // ignore: cast_nullable_to_non_nullable
as bool?,isInvalid: freezed == isInvalid ? _self.isInvalid : isInvalid // ignore: cast_nullable_to_non_nullable
as bool?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as int?,birthtimeMs: freezed == birthtimeMs ? _self.birthtimeMs : birthtimeMs // ignore: cast_nullable_to_non_nullable
as int?,mtimeMs: freezed == mtimeMs ? _self.mtimeMs : mtimeMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as AbsMediaDto?,collapsedSeries: freezed == collapsedSeries ? _self.collapsedSeries : collapsedSeries // ignore: cast_nullable_to_non_nullable
as AbsCollapsedSeriesDto?,
  ));
}

/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsMediaDtoCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $AbsMediaDtoCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}/// Create a copy of AbsLibraryItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsCollapsedSeriesDtoCopyWith<$Res>? get collapsedSeries {
    if (_self.collapsedSeries == null) {
    return null;
  }

  return $AbsCollapsedSeriesDtoCopyWith<$Res>(_self.collapsedSeries!, (value) {
    return _then(_self.copyWith(collapsedSeries: value));
  });
}
}


/// @nodoc
mixin _$AbsLibraryItemsResponseDto {

@JsonKey(name: 'results') List<AbsLibraryItemDto> get results;@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? get total;@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? get limit;@JsonKey(name: 'page', fromJson: jsonIntFromDynamic) int? get page;
/// Create a copy of AbsLibraryItemsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsLibraryItemsResponseDtoCopyWith<AbsLibraryItemsResponseDto> get copyWith => _$AbsLibraryItemsResponseDtoCopyWithImpl<AbsLibraryItemsResponseDto>(this as AbsLibraryItemsResponseDto, _$identity);

  /// Serializes this AbsLibraryItemsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsLibraryItemsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsLibraryItemsResponseDto&&const DeepCollectionEquality().equals(other.results, _this.results)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.page, _this.page) || other.page == _this.page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsLibraryItemsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results),_this.total,_this.limit,_this.page);
}

@override
String toString() {
  final _this = this as AbsLibraryItemsResponseDto;
  return 'AbsLibraryItemsResponseDto(results: ${_this.results}, total: ${_this.total}, limit: ${_this.limit}, page: ${_this.page})';
}


}

/// @nodoc
abstract mixin class $AbsLibraryItemsResponseDtoCopyWith<$Res>  {
  factory $AbsLibraryItemsResponseDtoCopyWith(AbsLibraryItemsResponseDto value, $Res Function(AbsLibraryItemsResponseDto) _then) = _$AbsLibraryItemsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'results') List<AbsLibraryItemDto> results,@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,@JsonKey(name: 'page', fromJson: jsonIntFromDynamic) int? page
});




}
/// @nodoc
class _$AbsLibraryItemsResponseDtoCopyWithImpl<$Res>
    implements $AbsLibraryItemsResponseDtoCopyWith<$Res> {
  _$AbsLibraryItemsResponseDtoCopyWithImpl(this._self, this._then);

  final AbsLibraryItemsResponseDto _self;
  final $Res Function(AbsLibraryItemsResponseDto) _then;

/// Create a copy of AbsLibraryItemsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,Object? total = freezed,Object? limit = freezed,Object? page = freezed,}) {
  return _then(AbsLibraryItemsResponseDto(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsLibraryItemsResponseDto].
extension AbsLibraryItemsResponseDtoPatterns on AbsLibraryItemsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsLibraryItemsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsLibraryItemsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsLibraryItemsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryItemsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsLibraryItemsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsLibraryItemsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'results')  List<AbsLibraryItemDto> results, @JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'page', fromJson: jsonIntFromDynamic)  int? page)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsLibraryItemsResponseDto() when $default != null:
return $default(_that.results,_that.total,_that.limit,_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'results')  List<AbsLibraryItemDto> results, @JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'page', fromJson: jsonIntFromDynamic)  int? page)  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryItemsResponseDto():
return $default(_that.results,_that.total,_that.limit,_that.page);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'results')  List<AbsLibraryItemDto> results, @JsonKey(name: 'total', fromJson: jsonIntFromDynamic)  int? total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic)  int? limit, @JsonKey(name: 'page', fromJson: jsonIntFromDynamic)  int? page)?  $default,) {final _that = this;
switch (_that) {
case _AbsLibraryItemsResponseDto() when $default != null:
return $default(_that.results,_that.total,_that.limit,_that.page);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsLibraryItemsResponseDto implements AbsLibraryItemsResponseDto {
  const _AbsLibraryItemsResponseDto({@JsonKey(name: 'results')  List<AbsLibraryItemDto> results = const <AbsLibraryItemDto>[], @JsonKey(name: 'total', fromJson: jsonIntFromDynamic) this.total, @JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) this.limit, @JsonKey(name: 'page', fromJson: jsonIntFromDynamic) this.page}): _results = results;
  factory _AbsLibraryItemsResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryItemsResponseDtoFromJson(json);

 final  List<AbsLibraryItemDto> _results;
@override@JsonKey(name: 'results') List<AbsLibraryItemDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) final  int? total;
@override@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) final  int? limit;
@override@JsonKey(name: 'page', fromJson: jsonIntFromDynamic) final  int? page;

/// Create a copy of AbsLibraryItemsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsLibraryItemsResponseDtoCopyWith<_AbsLibraryItemsResponseDto> get copyWith => __$AbsLibraryItemsResponseDtoCopyWithImpl<_AbsLibraryItemsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsLibraryItemsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsLibraryItemsResponseDto&&const DeepCollectionEquality().equals(other.results, _results)&&(identical(other.total, total) || other.total == total)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.page, page) || other.page == page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results),total,limit,page);
}

@override
String toString() {
    return 'AbsLibraryItemsResponseDto(results: $results, total: $total, limit: $limit, page: $page)';
}


}

/// @nodoc
abstract mixin class _$AbsLibraryItemsResponseDtoCopyWith<$Res> implements $AbsLibraryItemsResponseDtoCopyWith<$Res> {
  factory _$AbsLibraryItemsResponseDtoCopyWith(_AbsLibraryItemsResponseDto value, $Res Function(_AbsLibraryItemsResponseDto) _then) = __$AbsLibraryItemsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'results') List<AbsLibraryItemDto> results,@JsonKey(name: 'total', fromJson: jsonIntFromDynamic) int? total,@JsonKey(name: 'limit', fromJson: jsonIntFromDynamic) int? limit,@JsonKey(name: 'page', fromJson: jsonIntFromDynamic) int? page
});




}
/// @nodoc
class __$AbsLibraryItemsResponseDtoCopyWithImpl<$Res>
    implements _$AbsLibraryItemsResponseDtoCopyWith<$Res> {
  __$AbsLibraryItemsResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsLibraryItemsResponseDto _self;
  final $Res Function(_AbsLibraryItemsResponseDto) _then;

/// Create a copy of AbsLibraryItemsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,Object? total = freezed,Object? limit = freezed,Object? page = freezed,}) {
  return _then(_AbsLibraryItemsResponseDto(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsSearchEntryDto {

@JsonKey(name: 'libraryItem') AbsLibraryItemDto? get libraryItem;
/// Create a copy of AbsSearchEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSearchEntryDtoCopyWith<AbsSearchEntryDto> get copyWith => _$AbsSearchEntryDtoCopyWithImpl<AbsSearchEntryDto>(this as AbsSearchEntryDto, _$identity);

  /// Serializes this AbsSearchEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSearchEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSearchEntryDto&&(identical(other.libraryItem, _this.libraryItem) || other.libraryItem == _this.libraryItem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSearchEntryDto;
  return Object.hash(runtimeType,_this.libraryItem);
}

@override
String toString() {
  final _this = this as AbsSearchEntryDto;
  return 'AbsSearchEntryDto(libraryItem: ${_this.libraryItem})';
}


}

/// @nodoc
abstract mixin class $AbsSearchEntryDtoCopyWith<$Res>  {
  factory $AbsSearchEntryDtoCopyWith(AbsSearchEntryDto value, $Res Function(AbsSearchEntryDto) _then) = _$AbsSearchEntryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'libraryItem') AbsLibraryItemDto? libraryItem
});


$AbsLibraryItemDtoCopyWith<$Res>? get libraryItem;

}
/// @nodoc
class _$AbsSearchEntryDtoCopyWithImpl<$Res>
    implements $AbsSearchEntryDtoCopyWith<$Res> {
  _$AbsSearchEntryDtoCopyWithImpl(this._self, this._then);

  final AbsSearchEntryDto _self;
  final $Res Function(AbsSearchEntryDto) _then;

/// Create a copy of AbsSearchEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryItem = freezed,}) {
  return _then(AbsSearchEntryDto(
libraryItem: freezed == libraryItem ? _self.libraryItem : libraryItem // ignore: cast_nullable_to_non_nullable
as AbsLibraryItemDto?,
  ));
}
/// Create a copy of AbsSearchEntryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsLibraryItemDtoCopyWith<$Res>? get libraryItem {
    if (_self.libraryItem == null) {
    return null;
  }

  return $AbsLibraryItemDtoCopyWith<$Res>(_self.libraryItem!, (value) {
    return _then(_self.copyWith(libraryItem: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsSearchEntryDto].
extension AbsSearchEntryDtoPatterns on AbsSearchEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSearchEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSearchEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSearchEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSearchEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSearchEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSearchEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraryItem')  AbsLibraryItemDto? libraryItem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSearchEntryDto() when $default != null:
return $default(_that.libraryItem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraryItem')  AbsLibraryItemDto? libraryItem)  $default,) {final _that = this;
switch (_that) {
case _AbsSearchEntryDto():
return $default(_that.libraryItem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'libraryItem')  AbsLibraryItemDto? libraryItem)?  $default,) {final _that = this;
switch (_that) {
case _AbsSearchEntryDto() when $default != null:
return $default(_that.libraryItem);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSearchEntryDto implements AbsSearchEntryDto {
  const _AbsSearchEntryDto({@JsonKey(name: 'libraryItem') this.libraryItem});
  factory _AbsSearchEntryDto.fromJson(Map<String, dynamic> json) => _$AbsSearchEntryDtoFromJson(json);

@override@JsonKey(name: 'libraryItem') final  AbsLibraryItemDto? libraryItem;

/// Create a copy of AbsSearchEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSearchEntryDtoCopyWith<_AbsSearchEntryDto> get copyWith => __$AbsSearchEntryDtoCopyWithImpl<_AbsSearchEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSearchEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSearchEntryDto&&(identical(other.libraryItem, libraryItem) || other.libraryItem == libraryItem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryItem);
}

@override
String toString() {
    return 'AbsSearchEntryDto(libraryItem: $libraryItem)';
}


}

/// @nodoc
abstract mixin class _$AbsSearchEntryDtoCopyWith<$Res> implements $AbsSearchEntryDtoCopyWith<$Res> {
  factory _$AbsSearchEntryDtoCopyWith(_AbsSearchEntryDto value, $Res Function(_AbsSearchEntryDto) _then) = __$AbsSearchEntryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'libraryItem') AbsLibraryItemDto? libraryItem
});


@override $AbsLibraryItemDtoCopyWith<$Res>? get libraryItem;

}
/// @nodoc
class __$AbsSearchEntryDtoCopyWithImpl<$Res>
    implements _$AbsSearchEntryDtoCopyWith<$Res> {
  __$AbsSearchEntryDtoCopyWithImpl(this._self, this._then);

  final _AbsSearchEntryDto _self;
  final $Res Function(_AbsSearchEntryDto) _then;

/// Create a copy of AbsSearchEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryItem = freezed,}) {
  return _then(_AbsSearchEntryDto(
libraryItem: freezed == libraryItem ? _self.libraryItem : libraryItem // ignore: cast_nullable_to_non_nullable
as AbsLibraryItemDto?,
  ));
}

/// Create a copy of AbsSearchEntryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsLibraryItemDtoCopyWith<$Res>? get libraryItem {
    if (_self.libraryItem == null) {
    return null;
  }

  return $AbsLibraryItemDtoCopyWith<$Res>(_self.libraryItem!, (value) {
    return _then(_self.copyWith(libraryItem: value));
  });
}
}


/// @nodoc
mixin _$AbsSearchEntityDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? get description;@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? get numBooks;@JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic) int? get numItems;
/// Create a copy of AbsSearchEntityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSearchEntityDtoCopyWith<AbsSearchEntityDto> get copyWith => _$AbsSearchEntityDtoCopyWithImpl<AbsSearchEntityDto>(this as AbsSearchEntityDto, _$identity);

  /// Serializes this AbsSearchEntityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSearchEntityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSearchEntityDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.numBooks, _this.numBooks) || other.numBooks == _this.numBooks)&&(identical(other.numItems, _this.numItems) || other.numItems == _this.numItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSearchEntityDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.numBooks,_this.numItems);
}

@override
String toString() {
  final _this = this as AbsSearchEntityDto;
  return 'AbsSearchEntityDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, numBooks: ${_this.numBooks}, numItems: ${_this.numItems})';
}


}

/// @nodoc
abstract mixin class $AbsSearchEntityDtoCopyWith<$Res>  {
  factory $AbsSearchEntityDtoCopyWith(AbsSearchEntityDto value, $Res Function(AbsSearchEntityDto) _then) = _$AbsSearchEntityDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,@JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic) int? numItems
});




}
/// @nodoc
class _$AbsSearchEntityDtoCopyWithImpl<$Res>
    implements $AbsSearchEntityDtoCopyWith<$Res> {
  _$AbsSearchEntityDtoCopyWithImpl(this._self, this._then);

  final AbsSearchEntityDto _self;
  final $Res Function(AbsSearchEntityDto) _then;

/// Create a copy of AbsSearchEntityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? description = freezed,Object? numBooks = freezed,Object? numItems = freezed,}) {
  return _then(AbsSearchEntityDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,numBooks: freezed == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int?,numItems: freezed == numItems ? _self.numItems : numItems // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsSearchEntityDto].
extension AbsSearchEntityDtoPatterns on AbsSearchEntityDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSearchEntityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSearchEntityDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSearchEntityDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSearchEntityDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSearchEntityDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSearchEntityDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks, @JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic)  int? numItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSearchEntityDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.numBooks,_that.numItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks, @JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic)  int? numItems)  $default,) {final _that = this;
switch (_that) {
case _AbsSearchEntityDto():
return $default(_that.id,_that.name,_that.description,_that.numBooks,_that.numItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic)  String? description, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic)  int? numBooks, @JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic)  int? numItems)?  $default,) {final _that = this;
switch (_that) {
case _AbsSearchEntityDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.numBooks,_that.numItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSearchEntityDto implements AbsSearchEntityDto {
  const _AbsSearchEntityDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) this.description, @JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) this.numBooks, @JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic) this.numItems});
  factory _AbsSearchEntityDto.fromJson(Map<String, dynamic> json) => _$AbsSearchEntityDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) final  String? description;
@override@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) final  int? numBooks;
@override@JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic) final  int? numItems;

/// Create a copy of AbsSearchEntityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSearchEntityDtoCopyWith<_AbsSearchEntityDto> get copyWith => __$AbsSearchEntityDtoCopyWithImpl<_AbsSearchEntityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSearchEntityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSearchEntityDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.numBooks, numBooks) || other.numBooks == numBooks)&&(identical(other.numItems, numItems) || other.numItems == numItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,numBooks,numItems);
}

@override
String toString() {
    return 'AbsSearchEntityDto(id: $id, name: $name, description: $description, numBooks: $numBooks, numItems: $numItems)';
}


}

/// @nodoc
abstract mixin class _$AbsSearchEntityDtoCopyWith<$Res> implements $AbsSearchEntityDtoCopyWith<$Res> {
  factory _$AbsSearchEntityDtoCopyWith(_AbsSearchEntityDto value, $Res Function(_AbsSearchEntityDto) _then) = __$AbsSearchEntityDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,@JsonKey(name: 'numBooks', fromJson: jsonIntFromDynamic) int? numBooks,@JsonKey(name: 'numItems', fromJson: jsonIntFromDynamic) int? numItems
});




}
/// @nodoc
class __$AbsSearchEntityDtoCopyWithImpl<$Res>
    implements _$AbsSearchEntityDtoCopyWith<$Res> {
  __$AbsSearchEntityDtoCopyWithImpl(this._self, this._then);

  final _AbsSearchEntityDto _self;
  final $Res Function(_AbsSearchEntityDto) _then;

/// Create a copy of AbsSearchEntityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? description = freezed,Object? numBooks = freezed,Object? numItems = freezed,}) {
  return _then(_AbsSearchEntityDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,numBooks: freezed == numBooks ? _self.numBooks : numBooks // ignore: cast_nullable_to_non_nullable
as int?,numItems: freezed == numItems ? _self.numItems : numItems // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AbsSearchSeriesDto {

@JsonKey(name: 'series') AbsSearchEntityDto? get series;@JsonKey(name: 'books') List<AbsLibraryItemDto> get books;
/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSearchSeriesDtoCopyWith<AbsSearchSeriesDto> get copyWith => _$AbsSearchSeriesDtoCopyWithImpl<AbsSearchSeriesDto>(this as AbsSearchSeriesDto, _$identity);

  /// Serializes this AbsSearchSeriesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSearchSeriesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSearchSeriesDto&&(identical(other.series, _this.series) || other.series == _this.series)&&const DeepCollectionEquality().equals(other.books, _this.books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSearchSeriesDto;
  return Object.hash(runtimeType,_this.series,const DeepCollectionEquality().hash(_this.books));
}

@override
String toString() {
  final _this = this as AbsSearchSeriesDto;
  return 'AbsSearchSeriesDto(series: ${_this.series}, books: ${_this.books})';
}


}

/// @nodoc
abstract mixin class $AbsSearchSeriesDtoCopyWith<$Res>  {
  factory $AbsSearchSeriesDtoCopyWith(AbsSearchSeriesDto value, $Res Function(AbsSearchSeriesDto) _then) = _$AbsSearchSeriesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'series') AbsSearchEntityDto? series,@JsonKey(name: 'books') List<AbsLibraryItemDto> books
});


$AbsSearchEntityDtoCopyWith<$Res>? get series;

}
/// @nodoc
class _$AbsSearchSeriesDtoCopyWithImpl<$Res>
    implements $AbsSearchSeriesDtoCopyWith<$Res> {
  _$AbsSearchSeriesDtoCopyWithImpl(this._self, this._then);

  final AbsSearchSeriesDto _self;
  final $Res Function(AbsSearchSeriesDto) _then;

/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? series = freezed,Object? books = null,}) {
  return _then(AbsSearchSeriesDto(
series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as AbsSearchEntityDto?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,
  ));
}
/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsSearchEntityDtoCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $AbsSearchEntityDtoCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbsSearchSeriesDto].
extension AbsSearchSeriesDtoPatterns on AbsSearchSeriesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSearchSeriesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSearchSeriesDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSearchSeriesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSearchSeriesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'series')  AbsSearchEntityDto? series, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
return $default(_that.series,_that.books);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'series')  AbsSearchEntityDto? series, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books)  $default,) {final _that = this;
switch (_that) {
case _AbsSearchSeriesDto():
return $default(_that.series,_that.books);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'series')  AbsSearchEntityDto? series, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books)?  $default,) {final _that = this;
switch (_that) {
case _AbsSearchSeriesDto() when $default != null:
return $default(_that.series,_that.books);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSearchSeriesDto implements AbsSearchSeriesDto {
  const _AbsSearchSeriesDto({@JsonKey(name: 'series') this.series, @JsonKey(name: 'books')  List<AbsLibraryItemDto> books = const <AbsLibraryItemDto>[]}): _books = books;
  factory _AbsSearchSeriesDto.fromJson(Map<String, dynamic> json) => _$AbsSearchSeriesDtoFromJson(json);

@override@JsonKey(name: 'series') final  AbsSearchEntityDto? series;
 final  List<AbsLibraryItemDto> _books;
@override@JsonKey(name: 'books') List<AbsLibraryItemDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}


/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSearchSeriesDtoCopyWith<_AbsSearchSeriesDto> get copyWith => __$AbsSearchSeriesDtoCopyWithImpl<_AbsSearchSeriesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSearchSeriesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSearchSeriesDto&&(identical(other.series, series) || other.series == series)&&const DeepCollectionEquality().equals(other.books, _books));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,series,const DeepCollectionEquality().hash(_books));
}

@override
String toString() {
    return 'AbsSearchSeriesDto(series: $series, books: $books)';
}


}

/// @nodoc
abstract mixin class _$AbsSearchSeriesDtoCopyWith<$Res> implements $AbsSearchSeriesDtoCopyWith<$Res> {
  factory _$AbsSearchSeriesDtoCopyWith(_AbsSearchSeriesDto value, $Res Function(_AbsSearchSeriesDto) _then) = __$AbsSearchSeriesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'series') AbsSearchEntityDto? series,@JsonKey(name: 'books') List<AbsLibraryItemDto> books
});


@override $AbsSearchEntityDtoCopyWith<$Res>? get series;

}
/// @nodoc
class __$AbsSearchSeriesDtoCopyWithImpl<$Res>
    implements _$AbsSearchSeriesDtoCopyWith<$Res> {
  __$AbsSearchSeriesDtoCopyWithImpl(this._self, this._then);

  final _AbsSearchSeriesDto _self;
  final $Res Function(_AbsSearchSeriesDto) _then;

/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? series = freezed,Object? books = null,}) {
  return _then(_AbsSearchSeriesDto(
series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as AbsSearchEntityDto?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<AbsLibraryItemDto>,
  ));
}

/// Create a copy of AbsSearchSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbsSearchEntityDtoCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $AbsSearchEntityDtoCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}
}


/// @nodoc
mixin _$AbsSearchResponseDto {

@JsonKey(name: 'book') List<AbsSearchEntryDto> get book;@JsonKey(name: 'podcast') List<AbsSearchEntryDto> get podcast;@JsonKey(name: 'authors') List<AbsSearchEntityDto> get authors;@JsonKey(name: 'narrators') List<AbsSearchEntityDto> get narrators; List<AbsSearchEntityDto> get tags; List<AbsSearchEntityDto> get genres;@JsonKey(name: 'series') List<AbsSearchSeriesDto> get series;
/// Create a copy of AbsSearchResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbsSearchResponseDtoCopyWith<AbsSearchResponseDto> get copyWith => _$AbsSearchResponseDtoCopyWithImpl<AbsSearchResponseDto>(this as AbsSearchResponseDto, _$identity);

  /// Serializes this AbsSearchResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbsSearchResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbsSearchResponseDto&&const DeepCollectionEquality().equals(other.book, _this.book)&&const DeepCollectionEquality().equals(other.podcast, _this.podcast)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.series, _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbsSearchResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.book),const DeepCollectionEquality().hash(_this.podcast),const DeepCollectionEquality().hash(_this.authors),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as AbsSearchResponseDto;
  return 'AbsSearchResponseDto(book: ${_this.book}, podcast: ${_this.podcast}, authors: ${_this.authors}, narrators: ${_this.narrators}, tags: ${_this.tags}, genres: ${_this.genres}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $AbsSearchResponseDtoCopyWith<$Res>  {
  factory $AbsSearchResponseDtoCopyWith(AbsSearchResponseDto value, $Res Function(AbsSearchResponseDto) _then) = _$AbsSearchResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'book') List<AbsSearchEntryDto> book,@JsonKey(name: 'podcast') List<AbsSearchEntryDto> podcast,@JsonKey(name: 'authors') List<AbsSearchEntityDto> authors,@JsonKey(name: 'narrators') List<AbsSearchEntityDto> narrators, List<AbsSearchEntityDto> tags, List<AbsSearchEntityDto> genres,@JsonKey(name: 'series') List<AbsSearchSeriesDto> series
});




}
/// @nodoc
class _$AbsSearchResponseDtoCopyWithImpl<$Res>
    implements $AbsSearchResponseDtoCopyWith<$Res> {
  _$AbsSearchResponseDtoCopyWithImpl(this._self, this._then);

  final AbsSearchResponseDto _self;
  final $Res Function(AbsSearchResponseDto) _then;

/// Create a copy of AbsSearchResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = null,Object? podcast = null,Object? authors = null,Object? narrators = null,Object? tags = null,Object? genres = null,Object? series = null,}) {
  return _then(AbsSearchResponseDto(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntryDto>,podcast: null == podcast ? _self.podcast : podcast // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntryDto>,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AbsSearchSeriesDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AbsSearchResponseDto].
extension AbsSearchResponseDtoPatterns on AbsSearchResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbsSearchResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbsSearchResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbsSearchResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AbsSearchResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbsSearchResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AbsSearchResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'book')  List<AbsSearchEntryDto> book, @JsonKey(name: 'podcast')  List<AbsSearchEntryDto> podcast, @JsonKey(name: 'authors')  List<AbsSearchEntityDto> authors, @JsonKey(name: 'narrators')  List<AbsSearchEntityDto> narrators,  List<AbsSearchEntityDto> tags,  List<AbsSearchEntityDto> genres, @JsonKey(name: 'series')  List<AbsSearchSeriesDto> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbsSearchResponseDto() when $default != null:
return $default(_that.book,_that.podcast,_that.authors,_that.narrators,_that.tags,_that.genres,_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'book')  List<AbsSearchEntryDto> book, @JsonKey(name: 'podcast')  List<AbsSearchEntryDto> podcast, @JsonKey(name: 'authors')  List<AbsSearchEntityDto> authors, @JsonKey(name: 'narrators')  List<AbsSearchEntityDto> narrators,  List<AbsSearchEntityDto> tags,  List<AbsSearchEntityDto> genres, @JsonKey(name: 'series')  List<AbsSearchSeriesDto> series)  $default,) {final _that = this;
switch (_that) {
case _AbsSearchResponseDto():
return $default(_that.book,_that.podcast,_that.authors,_that.narrators,_that.tags,_that.genres,_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'book')  List<AbsSearchEntryDto> book, @JsonKey(name: 'podcast')  List<AbsSearchEntryDto> podcast, @JsonKey(name: 'authors')  List<AbsSearchEntityDto> authors, @JsonKey(name: 'narrators')  List<AbsSearchEntityDto> narrators,  List<AbsSearchEntityDto> tags,  List<AbsSearchEntityDto> genres, @JsonKey(name: 'series')  List<AbsSearchSeriesDto> series)?  $default,) {final _that = this;
switch (_that) {
case _AbsSearchResponseDto() when $default != null:
return $default(_that.book,_that.podcast,_that.authors,_that.narrators,_that.tags,_that.genres,_that.series);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbsSearchResponseDto implements AbsSearchResponseDto {
  const _AbsSearchResponseDto({@JsonKey(name: 'book')  List<AbsSearchEntryDto> book = const <AbsSearchEntryDto>[], @JsonKey(name: 'podcast')  List<AbsSearchEntryDto> podcast = const <AbsSearchEntryDto>[], @JsonKey(name: 'authors')  List<AbsSearchEntityDto> authors = const <AbsSearchEntityDto>[], @JsonKey(name: 'narrators')  List<AbsSearchEntityDto> narrators = const <AbsSearchEntityDto>[],  List<AbsSearchEntityDto> tags = const <AbsSearchEntityDto>[],  List<AbsSearchEntityDto> genres = const <AbsSearchEntityDto>[], @JsonKey(name: 'series')  List<AbsSearchSeriesDto> series = const <AbsSearchSeriesDto>[]}): _book = book,_podcast = podcast,_authors = authors,_narrators = narrators,_tags = tags,_genres = genres,_series = series;
  factory _AbsSearchResponseDto.fromJson(Map<String, dynamic> json) => _$AbsSearchResponseDtoFromJson(json);

 final  List<AbsSearchEntryDto> _book;
@override@JsonKey(name: 'book') List<AbsSearchEntryDto> get book {
  if (_book is EqualUnmodifiableListView) return _book;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_book);
}

 final  List<AbsSearchEntryDto> _podcast;
@override@JsonKey(name: 'podcast') List<AbsSearchEntryDto> get podcast {
  if (_podcast is EqualUnmodifiableListView) return _podcast;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_podcast);
}

 final  List<AbsSearchEntityDto> _authors;
@override@JsonKey(name: 'authors') List<AbsSearchEntityDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<AbsSearchEntityDto> _narrators;
@override@JsonKey(name: 'narrators') List<AbsSearchEntityDto> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<AbsSearchEntityDto> _tags;
@override@JsonKey() List<AbsSearchEntityDto> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<AbsSearchEntityDto> _genres;
@override@JsonKey() List<AbsSearchEntityDto> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<AbsSearchSeriesDto> _series;
@override@JsonKey(name: 'series') List<AbsSearchSeriesDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of AbsSearchResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbsSearchResponseDtoCopyWith<_AbsSearchResponseDto> get copyWith => __$AbsSearchResponseDtoCopyWithImpl<_AbsSearchResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbsSearchResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbsSearchResponseDto&&const DeepCollectionEquality().equals(other.book, _book)&&const DeepCollectionEquality().equals(other.podcast, _podcast)&&const DeepCollectionEquality().equals(other.authors, _authors)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.series, _series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_book),const DeepCollectionEquality().hash(_podcast),const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'AbsSearchResponseDto(book: $book, podcast: $podcast, authors: $authors, narrators: $narrators, tags: $tags, genres: $genres, series: $series)';
}


}

/// @nodoc
abstract mixin class _$AbsSearchResponseDtoCopyWith<$Res> implements $AbsSearchResponseDtoCopyWith<$Res> {
  factory _$AbsSearchResponseDtoCopyWith(_AbsSearchResponseDto value, $Res Function(_AbsSearchResponseDto) _then) = __$AbsSearchResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'book') List<AbsSearchEntryDto> book,@JsonKey(name: 'podcast') List<AbsSearchEntryDto> podcast,@JsonKey(name: 'authors') List<AbsSearchEntityDto> authors,@JsonKey(name: 'narrators') List<AbsSearchEntityDto> narrators, List<AbsSearchEntityDto> tags, List<AbsSearchEntityDto> genres,@JsonKey(name: 'series') List<AbsSearchSeriesDto> series
});




}
/// @nodoc
class __$AbsSearchResponseDtoCopyWithImpl<$Res>
    implements _$AbsSearchResponseDtoCopyWith<$Res> {
  __$AbsSearchResponseDtoCopyWithImpl(this._self, this._then);

  final _AbsSearchResponseDto _self;
  final $Res Function(_AbsSearchResponseDto) _then;

/// Create a copy of AbsSearchResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = null,Object? podcast = null,Object? authors = null,Object? narrators = null,Object? tags = null,Object? genres = null,Object? series = null,}) {
  return _then(_AbsSearchResponseDto(
book: null == book ? _self._book : book // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntryDto>,podcast: null == podcast ? _self._podcast : podcast // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntryDto>,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<AbsSearchEntityDto>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AbsSearchSeriesDto>,
  ));
}


}

// dart format on
