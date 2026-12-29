// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_playback_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerAudioLinkDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get href;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get type;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get duration;
/// Create a copy of StorytellerAudioLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAudioLinkDtoCopyWith<StorytellerAudioLinkDto> get copyWith => _$StorytellerAudioLinkDtoCopyWithImpl<StorytellerAudioLinkDto>(this as StorytellerAudioLinkDto, _$identity);

  /// Serializes this StorytellerAudioLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAudioLinkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAudioLinkDto&&(identical(other.href, _this.href) || other.href == _this.href)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAudioLinkDto;
  return Object.hash(runtimeType,_this.href,_this.title,_this.type,_this.duration);
}

@override
String toString() {
  final _this = this as StorytellerAudioLinkDto;
  return 'StorytellerAudioLinkDto(href: ${_this.href}, title: ${_this.title}, type: ${_this.type}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $StorytellerAudioLinkDtoCopyWith<$Res>  {
  factory $StorytellerAudioLinkDtoCopyWith(StorytellerAudioLinkDto value, $Res Function(StorytellerAudioLinkDto) _then) = _$StorytellerAudioLinkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? href,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? type,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration
});




}
/// @nodoc
class _$StorytellerAudioLinkDtoCopyWithImpl<$Res>
    implements $StorytellerAudioLinkDtoCopyWith<$Res> {
  _$StorytellerAudioLinkDtoCopyWithImpl(this._self, this._then);

  final StorytellerAudioLinkDto _self;
  final $Res Function(StorytellerAudioLinkDto) _then;

/// Create a copy of StorytellerAudioLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? href = freezed,Object? title = freezed,Object? type = freezed,Object? duration = freezed,}) {
  return _then(StorytellerAudioLinkDto(
href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAudioLinkDto].
extension StorytellerAudioLinkDtoPatterns on StorytellerAudioLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAudioLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAudioLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAudioLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAudioLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAudioLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAudioLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? href, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? type, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAudioLinkDto() when $default != null:
return $default(_that.href,_that.title,_that.type,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? href, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? type, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAudioLinkDto():
return $default(_that.href,_that.title,_that.type,_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? href, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? type, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAudioLinkDto() when $default != null:
return $default(_that.href,_that.title,_that.type,_that.duration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAudioLinkDto implements StorytellerAudioLinkDto {
  const _StorytellerAudioLinkDto({@JsonKey(fromJson: jsonNonEmptyString) this.href, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.type, @JsonKey(fromJson: jsonDoubleFromDynamic) this.duration});
  factory _StorytellerAudioLinkDto.fromJson(Map<String, dynamic> json) => _$StorytellerAudioLinkDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? href;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? type;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? duration;

/// Create a copy of StorytellerAudioLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAudioLinkDtoCopyWith<_StorytellerAudioLinkDto> get copyWith => __$StorytellerAudioLinkDtoCopyWithImpl<_StorytellerAudioLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAudioLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAudioLinkDto&&(identical(other.href, href) || other.href == href)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,href,title,type,duration);
}

@override
String toString() {
    return 'StorytellerAudioLinkDto(href: $href, title: $title, type: $type, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAudioLinkDtoCopyWith<$Res> implements $StorytellerAudioLinkDtoCopyWith<$Res> {
  factory _$StorytellerAudioLinkDtoCopyWith(_StorytellerAudioLinkDto value, $Res Function(_StorytellerAudioLinkDto) _then) = __$StorytellerAudioLinkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? href,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? type,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration
});




}
/// @nodoc
class __$StorytellerAudioLinkDtoCopyWithImpl<$Res>
    implements _$StorytellerAudioLinkDtoCopyWith<$Res> {
  __$StorytellerAudioLinkDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAudioLinkDto _self;
  final $Res Function(_StorytellerAudioLinkDto) _then;

/// Create a copy of StorytellerAudioLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? href = freezed,Object? title = freezed,Object? type = freezed,Object? duration = freezed,}) {
  return _then(_StorytellerAudioLinkDto(
href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$StorytellerAudioManifestDto {

 List<StorytellerAudioLinkDto> get readingOrder;
/// Create a copy of StorytellerAudioManifestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerAudioManifestDtoCopyWith<StorytellerAudioManifestDto> get copyWith => _$StorytellerAudioManifestDtoCopyWithImpl<StorytellerAudioManifestDto>(this as StorytellerAudioManifestDto, _$identity);

  /// Serializes this StorytellerAudioManifestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerAudioManifestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerAudioManifestDto&&const DeepCollectionEquality().equals(other.readingOrder, _this.readingOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerAudioManifestDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.readingOrder));
}

@override
String toString() {
  final _this = this as StorytellerAudioManifestDto;
  return 'StorytellerAudioManifestDto(readingOrder: ${_this.readingOrder})';
}


}

/// @nodoc
abstract mixin class $StorytellerAudioManifestDtoCopyWith<$Res>  {
  factory $StorytellerAudioManifestDtoCopyWith(StorytellerAudioManifestDto value, $Res Function(StorytellerAudioManifestDto) _then) = _$StorytellerAudioManifestDtoCopyWithImpl;
@useResult
$Res call({
 List<StorytellerAudioLinkDto> readingOrder
});




}
/// @nodoc
class _$StorytellerAudioManifestDtoCopyWithImpl<$Res>
    implements $StorytellerAudioManifestDtoCopyWith<$Res> {
  _$StorytellerAudioManifestDtoCopyWithImpl(this._self, this._then);

  final StorytellerAudioManifestDto _self;
  final $Res Function(StorytellerAudioManifestDto) _then;

/// Create a copy of StorytellerAudioManifestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? readingOrder = null,}) {
  return _then(StorytellerAudioManifestDto(
readingOrder: null == readingOrder ? _self.readingOrder : readingOrder // ignore: cast_nullable_to_non_nullable
as List<StorytellerAudioLinkDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerAudioManifestDto].
extension StorytellerAudioManifestDtoPatterns on StorytellerAudioManifestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerAudioManifestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerAudioManifestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerAudioManifestDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerAudioManifestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerAudioManifestDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerAudioManifestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StorytellerAudioLinkDto> readingOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerAudioManifestDto() when $default != null:
return $default(_that.readingOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StorytellerAudioLinkDto> readingOrder)  $default,) {final _that = this;
switch (_that) {
case _StorytellerAudioManifestDto():
return $default(_that.readingOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StorytellerAudioLinkDto> readingOrder)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerAudioManifestDto() when $default != null:
return $default(_that.readingOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerAudioManifestDto implements StorytellerAudioManifestDto {
  const _StorytellerAudioManifestDto({ List<StorytellerAudioLinkDto> readingOrder = const <StorytellerAudioLinkDto>[]}): _readingOrder = readingOrder;
  factory _StorytellerAudioManifestDto.fromJson(Map<String, dynamic> json) => _$StorytellerAudioManifestDtoFromJson(json);

 final  List<StorytellerAudioLinkDto> _readingOrder;
@override@JsonKey() List<StorytellerAudioLinkDto> get readingOrder {
  if (_readingOrder is EqualUnmodifiableListView) return _readingOrder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_readingOrder);
}


/// Create a copy of StorytellerAudioManifestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerAudioManifestDtoCopyWith<_StorytellerAudioManifestDto> get copyWith => __$StorytellerAudioManifestDtoCopyWithImpl<_StorytellerAudioManifestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerAudioManifestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerAudioManifestDto&&const DeepCollectionEquality().equals(other.readingOrder, _readingOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_readingOrder));
}

@override
String toString() {
    return 'StorytellerAudioManifestDto(readingOrder: $readingOrder)';
}


}

/// @nodoc
abstract mixin class _$StorytellerAudioManifestDtoCopyWith<$Res> implements $StorytellerAudioManifestDtoCopyWith<$Res> {
  factory _$StorytellerAudioManifestDtoCopyWith(_StorytellerAudioManifestDto value, $Res Function(_StorytellerAudioManifestDto) _then) = __$StorytellerAudioManifestDtoCopyWithImpl;
@override @useResult
$Res call({
 List<StorytellerAudioLinkDto> readingOrder
});




}
/// @nodoc
class __$StorytellerAudioManifestDtoCopyWithImpl<$Res>
    implements _$StorytellerAudioManifestDtoCopyWith<$Res> {
  __$StorytellerAudioManifestDtoCopyWithImpl(this._self, this._then);

  final _StorytellerAudioManifestDto _self;
  final $Res Function(_StorytellerAudioManifestDto) _then;

/// Create a copy of StorytellerAudioManifestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? readingOrder = null,}) {
  return _then(_StorytellerAudioManifestDto(
readingOrder: null == readingOrder ? _self._readingOrder : readingOrder // ignore: cast_nullable_to_non_nullable
as List<StorytellerAudioLinkDto>,
  ));
}


}

// dart format on
