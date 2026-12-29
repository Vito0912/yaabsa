// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_library_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloLibraryDto {

@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? get name;@JsonKey(name: 'kind', fromJson: jsonStringFromDynamic) String? get kind;@JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic) String? get defaultView;@JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic) int get sortOrder;
/// Create a copy of AudioSiloLibraryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloLibraryDtoCopyWith<AudioSiloLibraryDto> get copyWith => _$AudioSiloLibraryDtoCopyWithImpl<AudioSiloLibraryDto>(this as AudioSiloLibraryDto, _$identity);

  /// Serializes this AudioSiloLibraryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloLibraryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloLibraryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.defaultView, _this.defaultView) || other.defaultView == _this.defaultView)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloLibraryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.kind,_this.defaultView,_this.sortOrder);
}

@override
String toString() {
  final _this = this as AudioSiloLibraryDto;
  return 'AudioSiloLibraryDto(id: ${_this.id}, name: ${_this.name}, kind: ${_this.kind}, defaultView: ${_this.defaultView}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $AudioSiloLibraryDtoCopyWith<$Res>  {
  factory $AudioSiloLibraryDtoCopyWith(AudioSiloLibraryDto value, $Res Function(AudioSiloLibraryDto) _then) = _$AudioSiloLibraryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'kind', fromJson: jsonStringFromDynamic) String? kind,@JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic) String? defaultView,@JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic) int sortOrder
});




}
/// @nodoc
class _$AudioSiloLibraryDtoCopyWithImpl<$Res>
    implements $AudioSiloLibraryDtoCopyWith<$Res> {
  _$AudioSiloLibraryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloLibraryDto _self;
  final $Res Function(AudioSiloLibraryDto) _then;

/// Create a copy of AudioSiloLibraryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? kind = freezed,Object? defaultView = freezed,Object? sortOrder = null,}) {
  return _then(AudioSiloLibraryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,defaultView: freezed == defaultView ? _self.defaultView : defaultView // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloLibraryDto].
extension AudioSiloLibraryDtoPatterns on AudioSiloLibraryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloLibraryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloLibraryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloLibraryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLibraryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloLibraryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLibraryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'kind', fromJson: jsonStringFromDynamic)  String? kind, @JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic)  String? defaultView, @JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic)  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloLibraryDto() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.defaultView,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'kind', fromJson: jsonStringFromDynamic)  String? kind, @JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic)  String? defaultView, @JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic)  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLibraryDto():
return $default(_that.id,_that.name,_that.kind,_that.defaultView,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic)  String? name, @JsonKey(name: 'kind', fromJson: jsonStringFromDynamic)  String? kind, @JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic)  String? defaultView, @JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic)  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLibraryDto() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.defaultView,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloLibraryDto implements AudioSiloLibraryDto {
  const _AudioSiloLibraryDto({@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) this.name, @JsonKey(name: 'kind', fromJson: jsonStringFromDynamic) this.kind, @JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic) this.defaultView, @JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic) this.sortOrder = 0});
  factory _AudioSiloLibraryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLibraryDtoFromJson(json);

@override@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) final  String? name;
@override@JsonKey(name: 'kind', fromJson: jsonStringFromDynamic) final  String? kind;
@override@JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic) final  String? defaultView;
@override@JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic) final  int sortOrder;

/// Create a copy of AudioSiloLibraryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloLibraryDtoCopyWith<_AudioSiloLibraryDto> get copyWith => __$AudioSiloLibraryDtoCopyWithImpl<_AudioSiloLibraryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloLibraryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloLibraryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.defaultView, defaultView) || other.defaultView == defaultView)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,kind,defaultView,sortOrder);
}

@override
String toString() {
    return 'AudioSiloLibraryDto(id: $id, name: $name, kind: $kind, defaultView: $defaultView, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloLibraryDtoCopyWith<$Res> implements $AudioSiloLibraryDtoCopyWith<$Res> {
  factory _$AudioSiloLibraryDtoCopyWith(_AudioSiloLibraryDto value, $Res Function(_AudioSiloLibraryDto) _then) = __$AudioSiloLibraryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,@JsonKey(name: 'kind', fromJson: jsonStringFromDynamic) String? kind,@JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic) String? defaultView,@JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic) int sortOrder
});




}
/// @nodoc
class __$AudioSiloLibraryDtoCopyWithImpl<$Res>
    implements _$AudioSiloLibraryDtoCopyWith<$Res> {
  __$AudioSiloLibraryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloLibraryDto _self;
  final $Res Function(_AudioSiloLibraryDto) _then;

/// Create a copy of AudioSiloLibraryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? kind = freezed,Object? defaultView = freezed,Object? sortOrder = null,}) {
  return _then(_AudioSiloLibraryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,defaultView: freezed == defaultView ? _self.defaultView : defaultView // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AudioSiloLibrariesResponseDto {

@JsonKey(name: 'libraries') List<AudioSiloLibraryDto> get libraries;
/// Create a copy of AudioSiloLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloLibrariesResponseDtoCopyWith<AudioSiloLibrariesResponseDto> get copyWith => _$AudioSiloLibrariesResponseDtoCopyWithImpl<AudioSiloLibrariesResponseDto>(this as AudioSiloLibrariesResponseDto, _$identity);

  /// Serializes this AudioSiloLibrariesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloLibrariesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloLibrariesResponseDto&&const DeepCollectionEquality().equals(other.libraries, _this.libraries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloLibrariesResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.libraries));
}

@override
String toString() {
  final _this = this as AudioSiloLibrariesResponseDto;
  return 'AudioSiloLibrariesResponseDto(libraries: ${_this.libraries})';
}


}

/// @nodoc
abstract mixin class $AudioSiloLibrariesResponseDtoCopyWith<$Res>  {
  factory $AudioSiloLibrariesResponseDtoCopyWith(AudioSiloLibrariesResponseDto value, $Res Function(AudioSiloLibrariesResponseDto) _then) = _$AudioSiloLibrariesResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'libraries') List<AudioSiloLibraryDto> libraries
});




}
/// @nodoc
class _$AudioSiloLibrariesResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloLibrariesResponseDtoCopyWith<$Res> {
  _$AudioSiloLibrariesResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloLibrariesResponseDto _self;
  final $Res Function(AudioSiloLibrariesResponseDto) _then;

/// Create a copy of AudioSiloLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraries = null,}) {
  return _then(AudioSiloLibrariesResponseDto(
libraries: null == libraries ? _self.libraries : libraries // ignore: cast_nullable_to_non_nullable
as List<AudioSiloLibraryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloLibrariesResponseDto].
extension AudioSiloLibrariesResponseDtoPatterns on AudioSiloLibrariesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloLibrariesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloLibrariesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloLibrariesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLibrariesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloLibrariesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLibrariesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraries')  List<AudioSiloLibraryDto> libraries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloLibrariesResponseDto() when $default != null:
return $default(_that.libraries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'libraries')  List<AudioSiloLibraryDto> libraries)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLibrariesResponseDto():
return $default(_that.libraries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'libraries')  List<AudioSiloLibraryDto> libraries)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLibrariesResponseDto() when $default != null:
return $default(_that.libraries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloLibrariesResponseDto implements AudioSiloLibrariesResponseDto {
  const _AudioSiloLibrariesResponseDto({@JsonKey(name: 'libraries')  List<AudioSiloLibraryDto> libraries = const <AudioSiloLibraryDto>[]}): _libraries = libraries;
  factory _AudioSiloLibrariesResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLibrariesResponseDtoFromJson(json);

 final  List<AudioSiloLibraryDto> _libraries;
@override@JsonKey(name: 'libraries') List<AudioSiloLibraryDto> get libraries {
  if (_libraries is EqualUnmodifiableListView) return _libraries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_libraries);
}


/// Create a copy of AudioSiloLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloLibrariesResponseDtoCopyWith<_AudioSiloLibrariesResponseDto> get copyWith => __$AudioSiloLibrariesResponseDtoCopyWithImpl<_AudioSiloLibrariesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloLibrariesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloLibrariesResponseDto&&const DeepCollectionEquality().equals(other.libraries, _libraries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_libraries));
}

@override
String toString() {
    return 'AudioSiloLibrariesResponseDto(libraries: $libraries)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloLibrariesResponseDtoCopyWith<$Res> implements $AudioSiloLibrariesResponseDtoCopyWith<$Res> {
  factory _$AudioSiloLibrariesResponseDtoCopyWith(_AudioSiloLibrariesResponseDto value, $Res Function(_AudioSiloLibrariesResponseDto) _then) = __$AudioSiloLibrariesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'libraries') List<AudioSiloLibraryDto> libraries
});




}
/// @nodoc
class __$AudioSiloLibrariesResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloLibrariesResponseDtoCopyWith<$Res> {
  __$AudioSiloLibrariesResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloLibrariesResponseDto _self;
  final $Res Function(_AudioSiloLibrariesResponseDto) _then;

/// Create a copy of AudioSiloLibrariesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraries = null,}) {
  return _then(_AudioSiloLibrariesResponseDto(
libraries: null == libraries ? _self._libraries : libraries // ignore: cast_nullable_to_non_nullable
as List<AudioSiloLibraryDto>,
  ));
}


}

// dart format on
