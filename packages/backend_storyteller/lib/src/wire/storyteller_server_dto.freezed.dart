// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_server_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerPublicServerDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get publicKey;@JsonKey(fromJson: jsonNonEmptyString) String? get publicUrl;@JsonKey(fromJson: jsonStringListFromDynamic) List<String> get capabilities;
/// Create a copy of StorytellerPublicServerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerPublicServerDtoCopyWith<StorytellerPublicServerDto> get copyWith => _$StorytellerPublicServerDtoCopyWithImpl<StorytellerPublicServerDto>(this as StorytellerPublicServerDto, _$identity);

  /// Serializes this StorytellerPublicServerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerPublicServerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerPublicServerDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.publicKey, _this.publicKey) || other.publicKey == _this.publicKey)&&(identical(other.publicUrl, _this.publicUrl) || other.publicUrl == _this.publicUrl)&&const DeepCollectionEquality().equals(other.capabilities, _this.capabilities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerPublicServerDto;
  return Object.hash(runtimeType,_this.id,_this.publicKey,_this.publicUrl,const DeepCollectionEquality().hash(_this.capabilities));
}

@override
String toString() {
  final _this = this as StorytellerPublicServerDto;
  return 'StorytellerPublicServerDto(id: ${_this.id}, publicKey: ${_this.publicKey}, publicUrl: ${_this.publicUrl}, capabilities: ${_this.capabilities})';
}


}

/// @nodoc
abstract mixin class $StorytellerPublicServerDtoCopyWith<$Res>  {
  factory $StorytellerPublicServerDtoCopyWith(StorytellerPublicServerDto value, $Res Function(StorytellerPublicServerDto) _then) = _$StorytellerPublicServerDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? publicKey,@JsonKey(fromJson: jsonNonEmptyString) String? publicUrl,@JsonKey(fromJson: jsonStringListFromDynamic) List<String> capabilities
});




}
/// @nodoc
class _$StorytellerPublicServerDtoCopyWithImpl<$Res>
    implements $StorytellerPublicServerDtoCopyWith<$Res> {
  _$StorytellerPublicServerDtoCopyWithImpl(this._self, this._then);

  final StorytellerPublicServerDto _self;
  final $Res Function(StorytellerPublicServerDto) _then;

/// Create a copy of StorytellerPublicServerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? publicKey = freezed,Object? publicUrl = freezed,Object? capabilities = null,}) {
  return _then(StorytellerPublicServerDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,publicKey: freezed == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String?,publicUrl: freezed == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String?,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerPublicServerDto].
extension StorytellerPublicServerDtoPatterns on StorytellerPublicServerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerPublicServerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerPublicServerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerPublicServerDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerPublicServerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerPublicServerDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerPublicServerDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? publicKey, @JsonKey(fromJson: jsonNonEmptyString)  String? publicUrl, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> capabilities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerPublicServerDto() when $default != null:
return $default(_that.id,_that.publicKey,_that.publicUrl,_that.capabilities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? publicKey, @JsonKey(fromJson: jsonNonEmptyString)  String? publicUrl, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> capabilities)  $default,) {final _that = this;
switch (_that) {
case _StorytellerPublicServerDto():
return $default(_that.id,_that.publicKey,_that.publicUrl,_that.capabilities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? publicKey, @JsonKey(fromJson: jsonNonEmptyString)  String? publicUrl, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> capabilities)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerPublicServerDto() when $default != null:
return $default(_that.id,_that.publicKey,_that.publicUrl,_that.capabilities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerPublicServerDto implements StorytellerPublicServerDto {
  const _StorytellerPublicServerDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.publicKey, @JsonKey(fromJson: jsonNonEmptyString) this.publicUrl, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> capabilities = const <String>[]}): _capabilities = capabilities;
  factory _StorytellerPublicServerDto.fromJson(Map<String, dynamic> json) => _$StorytellerPublicServerDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? publicKey;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? publicUrl;
 final  List<String> _capabilities;
@override@JsonKey(fromJson: jsonStringListFromDynamic) List<String> get capabilities {
  if (_capabilities is EqualUnmodifiableListView) return _capabilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capabilities);
}


/// Create a copy of StorytellerPublicServerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerPublicServerDtoCopyWith<_StorytellerPublicServerDto> get copyWith => __$StorytellerPublicServerDtoCopyWithImpl<_StorytellerPublicServerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerPublicServerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerPublicServerDto&&(identical(other.id, id) || other.id == id)&&(identical(other.publicKey, publicKey) || other.publicKey == publicKey)&&(identical(other.publicUrl, publicUrl) || other.publicUrl == publicUrl)&&const DeepCollectionEquality().equals(other.capabilities, _capabilities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,publicKey,publicUrl,const DeepCollectionEquality().hash(_capabilities));
}

@override
String toString() {
    return 'StorytellerPublicServerDto(id: $id, publicKey: $publicKey, publicUrl: $publicUrl, capabilities: $capabilities)';
}


}

/// @nodoc
abstract mixin class _$StorytellerPublicServerDtoCopyWith<$Res> implements $StorytellerPublicServerDtoCopyWith<$Res> {
  factory _$StorytellerPublicServerDtoCopyWith(_StorytellerPublicServerDto value, $Res Function(_StorytellerPublicServerDto) _then) = __$StorytellerPublicServerDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? publicKey,@JsonKey(fromJson: jsonNonEmptyString) String? publicUrl,@JsonKey(fromJson: jsonStringListFromDynamic) List<String> capabilities
});




}
/// @nodoc
class __$StorytellerPublicServerDtoCopyWithImpl<$Res>
    implements _$StorytellerPublicServerDtoCopyWith<$Res> {
  __$StorytellerPublicServerDtoCopyWithImpl(this._self, this._then);

  final _StorytellerPublicServerDto _self;
  final $Res Function(_StorytellerPublicServerDto) _then;

/// Create a copy of StorytellerPublicServerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? publicKey = freezed,Object? publicUrl = freezed,Object? capabilities = null,}) {
  return _then(_StorytellerPublicServerDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,publicKey: freezed == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String?,publicUrl: freezed == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String?,capabilities: null == capabilities ? _self._capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$StorytellerServerDetailsDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get version;
/// Create a copy of StorytellerServerDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerServerDetailsDtoCopyWith<StorytellerServerDetailsDto> get copyWith => _$StorytellerServerDetailsDtoCopyWithImpl<StorytellerServerDetailsDto>(this as StorytellerServerDetailsDto, _$identity);

  /// Serializes this StorytellerServerDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerServerDetailsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerServerDetailsDto&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerServerDetailsDto;
  return Object.hash(runtimeType,_this.version);
}

@override
String toString() {
  final _this = this as StorytellerServerDetailsDto;
  return 'StorytellerServerDetailsDto(version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $StorytellerServerDetailsDtoCopyWith<$Res>  {
  factory $StorytellerServerDetailsDtoCopyWith(StorytellerServerDetailsDto value, $Res Function(StorytellerServerDetailsDto) _then) = _$StorytellerServerDetailsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? version
});




}
/// @nodoc
class _$StorytellerServerDetailsDtoCopyWithImpl<$Res>
    implements $StorytellerServerDetailsDtoCopyWith<$Res> {
  _$StorytellerServerDetailsDtoCopyWithImpl(this._self, this._then);

  final StorytellerServerDetailsDto _self;
  final $Res Function(StorytellerServerDetailsDto) _then;

/// Create a copy of StorytellerServerDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = freezed,}) {
  return _then(StorytellerServerDetailsDto(
version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerServerDetailsDto].
extension StorytellerServerDetailsDtoPatterns on StorytellerServerDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerServerDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerServerDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerServerDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerServerDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerServerDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerServerDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerServerDetailsDto() when $default != null:
return $default(_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? version)  $default,) {final _that = this;
switch (_that) {
case _StorytellerServerDetailsDto():
return $default(_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? version)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerServerDetailsDto() when $default != null:
return $default(_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerServerDetailsDto implements StorytellerServerDetailsDto {
  const _StorytellerServerDetailsDto({@JsonKey(fromJson: jsonNonEmptyString) this.version});
  factory _StorytellerServerDetailsDto.fromJson(Map<String, dynamic> json) => _$StorytellerServerDetailsDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? version;

/// Create a copy of StorytellerServerDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerServerDetailsDtoCopyWith<_StorytellerServerDetailsDto> get copyWith => __$StorytellerServerDetailsDtoCopyWithImpl<_StorytellerServerDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerServerDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerServerDetailsDto&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version);
}

@override
String toString() {
    return 'StorytellerServerDetailsDto(version: $version)';
}


}

/// @nodoc
abstract mixin class _$StorytellerServerDetailsDtoCopyWith<$Res> implements $StorytellerServerDetailsDtoCopyWith<$Res> {
  factory _$StorytellerServerDetailsDtoCopyWith(_StorytellerServerDetailsDto value, $Res Function(_StorytellerServerDetailsDto) _then) = __$StorytellerServerDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? version
});




}
/// @nodoc
class __$StorytellerServerDetailsDtoCopyWithImpl<$Res>
    implements _$StorytellerServerDetailsDtoCopyWith<$Res> {
  __$StorytellerServerDetailsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerServerDetailsDto _self;
  final $Res Function(_StorytellerServerDetailsDto) _then;

/// Create a copy of StorytellerServerDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = freezed,}) {
  return _then(_StorytellerServerDetailsDto(
version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
