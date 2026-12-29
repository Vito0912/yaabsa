// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_storage_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerStorageUsageDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get bytes;
/// Create a copy of StorytellerStorageUsageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<StorytellerStorageUsageDto> get copyWith => _$StorytellerStorageUsageDtoCopyWithImpl<StorytellerStorageUsageDto>(this as StorytellerStorageUsageDto, _$identity);

  /// Serializes this StorytellerStorageUsageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerStorageUsageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerStorageUsageDto&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerStorageUsageDto;
  return Object.hash(runtimeType,_this.bytes);
}

@override
String toString() {
  final _this = this as StorytellerStorageUsageDto;
  return 'StorytellerStorageUsageDto(bytes: ${_this.bytes})';
}


}

/// @nodoc
abstract mixin class $StorytellerStorageUsageDtoCopyWith<$Res>  {
  factory $StorytellerStorageUsageDtoCopyWith(StorytellerStorageUsageDto value, $Res Function(StorytellerStorageUsageDto) _then) = _$StorytellerStorageUsageDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? bytes
});




}
/// @nodoc
class _$StorytellerStorageUsageDtoCopyWithImpl<$Res>
    implements $StorytellerStorageUsageDtoCopyWith<$Res> {
  _$StorytellerStorageUsageDtoCopyWithImpl(this._self, this._then);

  final StorytellerStorageUsageDto _self;
  final $Res Function(StorytellerStorageUsageDto) _then;

/// Create a copy of StorytellerStorageUsageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bytes = freezed,}) {
  return _then(StorytellerStorageUsageDto(
bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerStorageUsageDto].
extension StorytellerStorageUsageDtoPatterns on StorytellerStorageUsageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerStorageUsageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerStorageUsageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerStorageUsageDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerStorageUsageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerStorageUsageDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerStorageUsageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerStorageUsageDto() when $default != null:
return $default(_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? bytes)  $default,) {final _that = this;
switch (_that) {
case _StorytellerStorageUsageDto():
return $default(_that.bytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? bytes)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerStorageUsageDto() when $default != null:
return $default(_that.bytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerStorageUsageDto implements StorytellerStorageUsageDto {
  const _StorytellerStorageUsageDto({@JsonKey(fromJson: jsonIntFromDynamic) this.bytes});
  factory _StorytellerStorageUsageDto.fromJson(Map<String, dynamic> json) => _$StorytellerStorageUsageDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? bytes;

/// Create a copy of StorytellerStorageUsageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerStorageUsageDtoCopyWith<_StorytellerStorageUsageDto> get copyWith => __$StorytellerStorageUsageDtoCopyWithImpl<_StorytellerStorageUsageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerStorageUsageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerStorageUsageDto&&(identical(other.bytes, bytes) || other.bytes == bytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bytes);
}

@override
String toString() {
    return 'StorytellerStorageUsageDto(bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$StorytellerStorageUsageDtoCopyWith<$Res> implements $StorytellerStorageUsageDtoCopyWith<$Res> {
  factory _$StorytellerStorageUsageDtoCopyWith(_StorytellerStorageUsageDto value, $Res Function(_StorytellerStorageUsageDto) _then) = __$StorytellerStorageUsageDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? bytes
});




}
/// @nodoc
class __$StorytellerStorageUsageDtoCopyWithImpl<$Res>
    implements _$StorytellerStorageUsageDtoCopyWith<$Res> {
  __$StorytellerStorageUsageDtoCopyWithImpl(this._self, this._then);

  final _StorytellerStorageUsageDto _self;
  final $Res Function(_StorytellerStorageUsageDto) _then;

/// Create a copy of StorytellerStorageUsageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bytes = freezed,}) {
  return _then(_StorytellerStorageUsageDto(
bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerStorageDto {

 StorytellerStorageUsageDto get imageCache; StorytellerStorageUsageDto get uploads; StorytellerStorageUsageDto get logs;
/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerStorageDtoCopyWith<StorytellerStorageDto> get copyWith => _$StorytellerStorageDtoCopyWithImpl<StorytellerStorageDto>(this as StorytellerStorageDto, _$identity);

  /// Serializes this StorytellerStorageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerStorageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerStorageDto&&(identical(other.imageCache, _this.imageCache) || other.imageCache == _this.imageCache)&&(identical(other.uploads, _this.uploads) || other.uploads == _this.uploads)&&(identical(other.logs, _this.logs) || other.logs == _this.logs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerStorageDto;
  return Object.hash(runtimeType,_this.imageCache,_this.uploads,_this.logs);
}

@override
String toString() {
  final _this = this as StorytellerStorageDto;
  return 'StorytellerStorageDto(imageCache: ${_this.imageCache}, uploads: ${_this.uploads}, logs: ${_this.logs})';
}


}

/// @nodoc
abstract mixin class $StorytellerStorageDtoCopyWith<$Res>  {
  factory $StorytellerStorageDtoCopyWith(StorytellerStorageDto value, $Res Function(StorytellerStorageDto) _then) = _$StorytellerStorageDtoCopyWithImpl;
@useResult
$Res call({
 StorytellerStorageUsageDto imageCache, StorytellerStorageUsageDto uploads, StorytellerStorageUsageDto logs
});


$StorytellerStorageUsageDtoCopyWith<$Res> get imageCache;$StorytellerStorageUsageDtoCopyWith<$Res> get uploads;$StorytellerStorageUsageDtoCopyWith<$Res> get logs;

}
/// @nodoc
class _$StorytellerStorageDtoCopyWithImpl<$Res>
    implements $StorytellerStorageDtoCopyWith<$Res> {
  _$StorytellerStorageDtoCopyWithImpl(this._self, this._then);

  final StorytellerStorageDto _self;
  final $Res Function(StorytellerStorageDto) _then;

/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageCache = null,Object? uploads = null,Object? logs = null,}) {
  return _then(StorytellerStorageDto(
imageCache: null == imageCache ? _self.imageCache : imageCache // ignore: cast_nullable_to_non_nullable
as StorytellerStorageUsageDto,uploads: null == uploads ? _self.uploads : uploads // ignore: cast_nullable_to_non_nullable
as StorytellerStorageUsageDto,logs: null == logs ? _self.logs : logs // ignore: cast_nullable_to_non_nullable
as StorytellerStorageUsageDto,
  ));
}
/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<$Res> get imageCache {
  
  return $StorytellerStorageUsageDtoCopyWith<$Res>(_self.imageCache, (value) {
    return _then(_self.copyWith(imageCache: value));
  });
}/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<$Res> get uploads {
  
  return $StorytellerStorageUsageDtoCopyWith<$Res>(_self.uploads, (value) {
    return _then(_self.copyWith(uploads: value));
  });
}/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<$Res> get logs {
  
  return $StorytellerStorageUsageDtoCopyWith<$Res>(_self.logs, (value) {
    return _then(_self.copyWith(logs: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerStorageDto].
extension StorytellerStorageDtoPatterns on StorytellerStorageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerStorageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerStorageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerStorageDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerStorageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerStorageDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerStorageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StorytellerStorageUsageDto imageCache,  StorytellerStorageUsageDto uploads,  StorytellerStorageUsageDto logs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerStorageDto() when $default != null:
return $default(_that.imageCache,_that.uploads,_that.logs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StorytellerStorageUsageDto imageCache,  StorytellerStorageUsageDto uploads,  StorytellerStorageUsageDto logs)  $default,) {final _that = this;
switch (_that) {
case _StorytellerStorageDto():
return $default(_that.imageCache,_that.uploads,_that.logs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StorytellerStorageUsageDto imageCache,  StorytellerStorageUsageDto uploads,  StorytellerStorageUsageDto logs)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerStorageDto() when $default != null:
return $default(_that.imageCache,_that.uploads,_that.logs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerStorageDto implements StorytellerStorageDto {
  const _StorytellerStorageDto({required this.imageCache, required this.uploads, required this.logs});
  factory _StorytellerStorageDto.fromJson(Map<String, dynamic> json) => _$StorytellerStorageDtoFromJson(json);

@override final  StorytellerStorageUsageDto imageCache;
@override final  StorytellerStorageUsageDto uploads;
@override final  StorytellerStorageUsageDto logs;

/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerStorageDtoCopyWith<_StorytellerStorageDto> get copyWith => __$StorytellerStorageDtoCopyWithImpl<_StorytellerStorageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerStorageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerStorageDto&&(identical(other.imageCache, imageCache) || other.imageCache == imageCache)&&(identical(other.uploads, uploads) || other.uploads == uploads)&&(identical(other.logs, logs) || other.logs == logs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imageCache,uploads,logs);
}

@override
String toString() {
    return 'StorytellerStorageDto(imageCache: $imageCache, uploads: $uploads, logs: $logs)';
}


}

/// @nodoc
abstract mixin class _$StorytellerStorageDtoCopyWith<$Res> implements $StorytellerStorageDtoCopyWith<$Res> {
  factory _$StorytellerStorageDtoCopyWith(_StorytellerStorageDto value, $Res Function(_StorytellerStorageDto) _then) = __$StorytellerStorageDtoCopyWithImpl;
@override @useResult
$Res call({
 StorytellerStorageUsageDto imageCache, StorytellerStorageUsageDto uploads, StorytellerStorageUsageDto logs
});


@override $StorytellerStorageUsageDtoCopyWith<$Res> get imageCache;@override $StorytellerStorageUsageDtoCopyWith<$Res> get uploads;@override $StorytellerStorageUsageDtoCopyWith<$Res> get logs;

}
/// @nodoc
class __$StorytellerStorageDtoCopyWithImpl<$Res>
    implements _$StorytellerStorageDtoCopyWith<$Res> {
  __$StorytellerStorageDtoCopyWithImpl(this._self, this._then);

  final _StorytellerStorageDto _self;
  final $Res Function(_StorytellerStorageDto) _then;

/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageCache = null,Object? uploads = null,Object? logs = null,}) {
  return _then(_StorytellerStorageDto(
imageCache: null == imageCache ? _self.imageCache : imageCache // ignore: cast_nullable_to_non_nullable
as StorytellerStorageUsageDto,uploads: null == uploads ? _self.uploads : uploads // ignore: cast_nullable_to_non_nullable
as StorytellerStorageUsageDto,logs: null == logs ? _self.logs : logs // ignore: cast_nullable_to_non_nullable
as StorytellerStorageUsageDto,
  ));
}

/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<$Res> get imageCache {
  
  return $StorytellerStorageUsageDtoCopyWith<$Res>(_self.imageCache, (value) {
    return _then(_self.copyWith(imageCache: value));
  });
}/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<$Res> get uploads {
  
  return $StorytellerStorageUsageDtoCopyWith<$Res>(_self.uploads, (value) {
    return _then(_self.copyWith(uploads: value));
  });
}/// Create a copy of StorytellerStorageDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerStorageUsageDtoCopyWith<$Res> get logs {
  
  return $StorytellerStorageUsageDtoCopyWith<$Res>(_self.logs, (value) {
    return _then(_self.copyWith(logs: value));
  });
}
}


/// @nodoc
mixin _$StorytellerPathsDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get anchor;@JsonKey(fromJson: jsonNonEmptyString) String? get currentDataDir;
/// Create a copy of StorytellerPathsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerPathsDtoCopyWith<StorytellerPathsDto> get copyWith => _$StorytellerPathsDtoCopyWithImpl<StorytellerPathsDto>(this as StorytellerPathsDto, _$identity);

  /// Serializes this StorytellerPathsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerPathsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerPathsDto&&(identical(other.anchor, _this.anchor) || other.anchor == _this.anchor)&&(identical(other.currentDataDir, _this.currentDataDir) || other.currentDataDir == _this.currentDataDir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerPathsDto;
  return Object.hash(runtimeType,_this.anchor,_this.currentDataDir);
}

@override
String toString() {
  final _this = this as StorytellerPathsDto;
  return 'StorytellerPathsDto(anchor: ${_this.anchor}, currentDataDir: ${_this.currentDataDir})';
}


}

/// @nodoc
abstract mixin class $StorytellerPathsDtoCopyWith<$Res>  {
  factory $StorytellerPathsDtoCopyWith(StorytellerPathsDto value, $Res Function(StorytellerPathsDto) _then) = _$StorytellerPathsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? anchor,@JsonKey(fromJson: jsonNonEmptyString) String? currentDataDir
});




}
/// @nodoc
class _$StorytellerPathsDtoCopyWithImpl<$Res>
    implements $StorytellerPathsDtoCopyWith<$Res> {
  _$StorytellerPathsDtoCopyWithImpl(this._self, this._then);

  final StorytellerPathsDto _self;
  final $Res Function(StorytellerPathsDto) _then;

/// Create a copy of StorytellerPathsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? anchor = freezed,Object? currentDataDir = freezed,}) {
  return _then(StorytellerPathsDto(
anchor: freezed == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String?,currentDataDir: freezed == currentDataDir ? _self.currentDataDir : currentDataDir // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerPathsDto].
extension StorytellerPathsDtoPatterns on StorytellerPathsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerPathsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerPathsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerPathsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerPathsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerPathsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerPathsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? anchor, @JsonKey(fromJson: jsonNonEmptyString)  String? currentDataDir)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerPathsDto() when $default != null:
return $default(_that.anchor,_that.currentDataDir);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? anchor, @JsonKey(fromJson: jsonNonEmptyString)  String? currentDataDir)  $default,) {final _that = this;
switch (_that) {
case _StorytellerPathsDto():
return $default(_that.anchor,_that.currentDataDir);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? anchor, @JsonKey(fromJson: jsonNonEmptyString)  String? currentDataDir)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerPathsDto() when $default != null:
return $default(_that.anchor,_that.currentDataDir);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerPathsDto implements StorytellerPathsDto {
  const _StorytellerPathsDto({@JsonKey(fromJson: jsonNonEmptyString) this.anchor, @JsonKey(fromJson: jsonNonEmptyString) this.currentDataDir});
  factory _StorytellerPathsDto.fromJson(Map<String, dynamic> json) => _$StorytellerPathsDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? anchor;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? currentDataDir;

/// Create a copy of StorytellerPathsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerPathsDtoCopyWith<_StorytellerPathsDto> get copyWith => __$StorytellerPathsDtoCopyWithImpl<_StorytellerPathsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerPathsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerPathsDto&&(identical(other.anchor, anchor) || other.anchor == anchor)&&(identical(other.currentDataDir, currentDataDir) || other.currentDataDir == currentDataDir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,anchor,currentDataDir);
}

@override
String toString() {
    return 'StorytellerPathsDto(anchor: $anchor, currentDataDir: $currentDataDir)';
}


}

/// @nodoc
abstract mixin class _$StorytellerPathsDtoCopyWith<$Res> implements $StorytellerPathsDtoCopyWith<$Res> {
  factory _$StorytellerPathsDtoCopyWith(_StorytellerPathsDto value, $Res Function(_StorytellerPathsDto) _then) = __$StorytellerPathsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? anchor,@JsonKey(fromJson: jsonNonEmptyString) String? currentDataDir
});




}
/// @nodoc
class __$StorytellerPathsDtoCopyWithImpl<$Res>
    implements _$StorytellerPathsDtoCopyWith<$Res> {
  __$StorytellerPathsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerPathsDto _self;
  final $Res Function(_StorytellerPathsDto) _then;

/// Create a copy of StorytellerPathsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? anchor = freezed,Object? currentDataDir = freezed,}) {
  return _then(_StorytellerPathsDto(
anchor: freezed == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String?,currentDataDir: freezed == currentDataDir ? _self.currentDataDir : currentDataDir // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
