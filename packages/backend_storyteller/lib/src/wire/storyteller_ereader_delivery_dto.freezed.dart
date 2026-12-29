// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_ereader_delivery_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerAddressDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get email;@JsonKey(name: 'default', fromJson: jsonBoolFromDynamic) bool? get isDefault;
/// Create a copy of StorytellerAddressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAddressDtoCopyWith<StorytellerAddressDto> get copyWith => _$StorytellerAddressDtoCopyWithImpl<StorytellerAddressDto>(this as StorytellerAddressDto, _$identity);

  /// Serializes this StorytellerAddressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAddressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAddressDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAddressDto;
  return Object.hash(runtimeType,_this.name,_this.email,_this.isDefault);
}

@override
String toString() {
  final _this = this as StorytellerAddressDto;
  return 'StorytellerAddressDto(name: ${_this.name}, email: ${_this.email}, isDefault: ${_this.isDefault})';
}


}

/// @nodoc
abstract mixin class $StorytellerAddressDtoCopyWith<$Res>  {
  factory $StorytellerAddressDtoCopyWith(StorytellerAddressDto value, $Res Function(StorytellerAddressDto) _then) = _$StorytellerAddressDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? email,@JsonKey(name: 'default', fromJson: jsonBoolFromDynamic) bool? isDefault
});




}
/// @nodoc
class _$StorytellerAddressDtoCopyWithImpl<$Res>
    implements $StorytellerAddressDtoCopyWith<$Res> {
  _$StorytellerAddressDtoCopyWithImpl(this._self, this._then);

  final StorytellerAddressDto _self;
  final $Res Function(StorytellerAddressDto) _then;

/// Create a copy of StorytellerAddressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? email = freezed,Object? isDefault = freezed,}) {
  return _then(StorytellerAddressDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isDefault: freezed == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAddressDto].
extension StorytellerAddressDtoPatterns on StorytellerAddressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAddressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAddressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAddressDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAddressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAddressDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAddressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? email, @JsonKey(name: 'default', fromJson: jsonBoolFromDynamic)  bool? isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAddressDto() when $default != null:
return $default(_that.name,_that.email,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? email, @JsonKey(name: 'default', fromJson: jsonBoolFromDynamic)  bool? isDefault)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAddressDto():
return $default(_that.name,_that.email,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? email, @JsonKey(name: 'default', fromJson: jsonBoolFromDynamic)  bool? isDefault)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAddressDto() when $default != null:
return $default(_that.name,_that.email,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAddressDto implements StorytellerAddressDto {
  const _StorytellerAddressDto({@JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.email, @JsonKey(name: 'default', fromJson: jsonBoolFromDynamic) this.isDefault});
  factory _StorytellerAddressDto.fromJson(Map<String, dynamic> json) => _$StorytellerAddressDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? email;
@override@JsonKey(name: 'default', fromJson: jsonBoolFromDynamic) final  bool? isDefault;

/// Create a copy of StorytellerAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAddressDtoCopyWith<_StorytellerAddressDto> get copyWith => __$StorytellerAddressDtoCopyWithImpl<_StorytellerAddressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAddressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAddressDto&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,email,isDefault);
}

@override
String toString() {
    return 'StorytellerAddressDto(name: $name, email: $email, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAddressDtoCopyWith<$Res> implements $StorytellerAddressDtoCopyWith<$Res> {
  factory _$StorytellerAddressDtoCopyWith(_StorytellerAddressDto value, $Res Function(_StorytellerAddressDto) _then) = __$StorytellerAddressDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? email,@JsonKey(name: 'default', fromJson: jsonBoolFromDynamic) bool? isDefault
});




}
/// @nodoc
class __$StorytellerAddressDtoCopyWithImpl<$Res>
    implements _$StorytellerAddressDtoCopyWith<$Res> {
  __$StorytellerAddressDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAddressDto _self;
  final $Res Function(_StorytellerAddressDto) _then;

/// Create a copy of StorytellerAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? email = freezed,Object? isDefault = freezed,}) {
  return _then(_StorytellerAddressDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isDefault: freezed == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$StorytellerPreferencesDto {

 List<StorytellerAddressDto> get kindleAddresses;
/// Create a copy of StorytellerPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerPreferencesDtoCopyWith<StorytellerPreferencesDto> get copyWith => _$StorytellerPreferencesDtoCopyWithImpl<StorytellerPreferencesDto>(this as StorytellerPreferencesDto, _$identity);

  /// Serializes this StorytellerPreferencesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerPreferencesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerPreferencesDto&&const DeepCollectionEquality().equals(other.kindleAddresses, _this.kindleAddresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerPreferencesDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.kindleAddresses));
}

@override
String toString() {
  final _this = this as StorytellerPreferencesDto;
  return 'StorytellerPreferencesDto(kindleAddresses: ${_this.kindleAddresses})';
}


}

/// @nodoc
abstract mixin class $StorytellerPreferencesDtoCopyWith<$Res>  {
  factory $StorytellerPreferencesDtoCopyWith(StorytellerPreferencesDto value, $Res Function(StorytellerPreferencesDto) _then) = _$StorytellerPreferencesDtoCopyWithImpl;
@useResult
$Res call({
 List<StorytellerAddressDto> kindleAddresses
});




}
/// @nodoc
class _$StorytellerPreferencesDtoCopyWithImpl<$Res>
    implements $StorytellerPreferencesDtoCopyWith<$Res> {
  _$StorytellerPreferencesDtoCopyWithImpl(this._self, this._then);

  final StorytellerPreferencesDto _self;
  final $Res Function(StorytellerPreferencesDto) _then;

/// Create a copy of StorytellerPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kindleAddresses = null,}) {
  return _then(StorytellerPreferencesDto(
kindleAddresses: null == kindleAddresses ? _self.kindleAddresses : kindleAddresses // ignore: cast_nullable_to_non_nullable
as List<StorytellerAddressDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerPreferencesDto].
extension StorytellerPreferencesDtoPatterns on StorytellerPreferencesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerPreferencesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerPreferencesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerPreferencesDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerPreferencesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerPreferencesDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerPreferencesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StorytellerAddressDto> kindleAddresses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerPreferencesDto() when $default != null:
return $default(_that.kindleAddresses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StorytellerAddressDto> kindleAddresses)  $default,) {final _that = this;
switch (_that) {
case _StorytellerPreferencesDto():
return $default(_that.kindleAddresses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StorytellerAddressDto> kindleAddresses)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerPreferencesDto() when $default != null:
return $default(_that.kindleAddresses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerPreferencesDto implements StorytellerPreferencesDto {
  const _StorytellerPreferencesDto({ List<StorytellerAddressDto> kindleAddresses = const <StorytellerAddressDto>[]}): _kindleAddresses = kindleAddresses;
  factory _StorytellerPreferencesDto.fromJson(Map<String, dynamic> json) => _$StorytellerPreferencesDtoFromJson(json);

 final  List<StorytellerAddressDto> _kindleAddresses;
@override@JsonKey() List<StorytellerAddressDto> get kindleAddresses {
  if (_kindleAddresses is EqualUnmodifiableListView) return _kindleAddresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kindleAddresses);
}


/// Create a copy of StorytellerPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerPreferencesDtoCopyWith<_StorytellerPreferencesDto> get copyWith => __$StorytellerPreferencesDtoCopyWithImpl<_StorytellerPreferencesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerPreferencesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerPreferencesDto&&const DeepCollectionEquality().equals(other.kindleAddresses, _kindleAddresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_kindleAddresses));
}

@override
String toString() {
    return 'StorytellerPreferencesDto(kindleAddresses: $kindleAddresses)';
}


}

/// @nodoc
abstract mixin class _$StorytellerPreferencesDtoCopyWith<$Res> implements $StorytellerPreferencesDtoCopyWith<$Res> {
  factory _$StorytellerPreferencesDtoCopyWith(_StorytellerPreferencesDto value, $Res Function(_StorytellerPreferencesDto) _then) = __$StorytellerPreferencesDtoCopyWithImpl;
@override @useResult
$Res call({
 List<StorytellerAddressDto> kindleAddresses
});




}
/// @nodoc
class __$StorytellerPreferencesDtoCopyWithImpl<$Res>
    implements _$StorytellerPreferencesDtoCopyWith<$Res> {
  __$StorytellerPreferencesDtoCopyWithImpl(this._self, this._then);

  final _StorytellerPreferencesDto _self;
  final $Res Function(_StorytellerPreferencesDto) _then;

/// Create a copy of StorytellerPreferencesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kindleAddresses = null,}) {
  return _then(_StorytellerPreferencesDto(
kindleAddresses: null == kindleAddresses ? _self._kindleAddresses : kindleAddresses // ignore: cast_nullable_to_non_nullable
as List<StorytellerAddressDto>,
  ));
}


}


/// @nodoc
mixin _$StorytellerDeliveryDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get sent;@JsonKey(fromJson: jsonIntFromDynamic) int? get skipped;
/// Create a copy of StorytellerDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerDeliveryDtoCopyWith<StorytellerDeliveryDto> get copyWith => _$StorytellerDeliveryDtoCopyWithImpl<StorytellerDeliveryDto>(this as StorytellerDeliveryDto, _$identity);

  /// Serializes this StorytellerDeliveryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerDeliveryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerDeliveryDto&&(identical(other.sent, _this.sent) || other.sent == _this.sent)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerDeliveryDto;
  return Object.hash(runtimeType,_this.sent,_this.skipped);
}

@override
String toString() {
  final _this = this as StorytellerDeliveryDto;
  return 'StorytellerDeliveryDto(sent: ${_this.sent}, skipped: ${_this.skipped})';
}


}

/// @nodoc
abstract mixin class $StorytellerDeliveryDtoCopyWith<$Res>  {
  factory $StorytellerDeliveryDtoCopyWith(StorytellerDeliveryDto value, $Res Function(StorytellerDeliveryDto) _then) = _$StorytellerDeliveryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? sent,@JsonKey(fromJson: jsonIntFromDynamic) int? skipped
});




}
/// @nodoc
class _$StorytellerDeliveryDtoCopyWithImpl<$Res>
    implements $StorytellerDeliveryDtoCopyWith<$Res> {
  _$StorytellerDeliveryDtoCopyWithImpl(this._self, this._then);

  final StorytellerDeliveryDto _self;
  final $Res Function(StorytellerDeliveryDto) _then;

/// Create a copy of StorytellerDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sent = freezed,Object? skipped = freezed,}) {
  return _then(StorytellerDeliveryDto(
sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int?,skipped: freezed == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerDeliveryDto].
extension StorytellerDeliveryDtoPatterns on StorytellerDeliveryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerDeliveryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerDeliveryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerDeliveryDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerDeliveryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerDeliveryDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerDeliveryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? sent, @JsonKey(fromJson: jsonIntFromDynamic)  int? skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerDeliveryDto() when $default != null:
return $default(_that.sent,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? sent, @JsonKey(fromJson: jsonIntFromDynamic)  int? skipped)  $default,) {final _that = this;
switch (_that) {
case _StorytellerDeliveryDto():
return $default(_that.sent,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? sent, @JsonKey(fromJson: jsonIntFromDynamic)  int? skipped)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerDeliveryDto() when $default != null:
return $default(_that.sent,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerDeliveryDto implements StorytellerDeliveryDto {
  const _StorytellerDeliveryDto({@JsonKey(fromJson: jsonIntFromDynamic) this.sent, @JsonKey(fromJson: jsonIntFromDynamic) this.skipped});
  factory _StorytellerDeliveryDto.fromJson(Map<String, dynamic> json) => _$StorytellerDeliveryDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? sent;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? skipped;

/// Create a copy of StorytellerDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerDeliveryDtoCopyWith<_StorytellerDeliveryDto> get copyWith => __$StorytellerDeliveryDtoCopyWithImpl<_StorytellerDeliveryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerDeliveryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerDeliveryDto&&(identical(other.sent, sent) || other.sent == sent)&&(identical(other.skipped, skipped) || other.skipped == skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sent,skipped);
}

@override
String toString() {
    return 'StorytellerDeliveryDto(sent: $sent, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$StorytellerDeliveryDtoCopyWith<$Res> implements $StorytellerDeliveryDtoCopyWith<$Res> {
  factory _$StorytellerDeliveryDtoCopyWith(_StorytellerDeliveryDto value, $Res Function(_StorytellerDeliveryDto) _then) = __$StorytellerDeliveryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? sent,@JsonKey(fromJson: jsonIntFromDynamic) int? skipped
});




}
/// @nodoc
class __$StorytellerDeliveryDtoCopyWithImpl<$Res>
    implements _$StorytellerDeliveryDtoCopyWith<$Res> {
  __$StorytellerDeliveryDtoCopyWithImpl(this._self, this._then);

  final _StorytellerDeliveryDto _self;
  final $Res Function(_StorytellerDeliveryDto) _then;

/// Create a copy of StorytellerDeliveryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sent = freezed,Object? skipped = freezed,}) {
  return _then(_StorytellerDeliveryDto(
sent: freezed == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as int?,skipped: freezed == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
