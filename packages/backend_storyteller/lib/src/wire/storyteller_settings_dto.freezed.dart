// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_settings_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerSettingsDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get libraryName;@JsonKey(fromJson: jsonStringFromDynamic) String? get webUrl;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get opdsEnabled;@JsonKey(fromJson: jsonIntFromDynamic) int? get opdsPageSize;@JsonKey(fromJson: jsonStringFromDynamic) String? get epub2ImportStrategy;@JsonKey(fromJson: jsonStringFromDynamic) String? get importMode;@JsonKey(fromJson: jsonStringFromDynamic) String? get scanCronExpression;@JsonKey(fromJson: jsonIntFromDynamic) int? get parallelTranscodes;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get disablePasswordLogin;
/// Create a copy of StorytellerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerSettingsDtoCopyWith<StorytellerSettingsDto> get copyWith => _$StorytellerSettingsDtoCopyWithImpl<StorytellerSettingsDto>(this as StorytellerSettingsDto, _$identity);

  /// Serializes this StorytellerSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerSettingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerSettingsDto&&(identical(other.libraryName, _this.libraryName) || other.libraryName == _this.libraryName)&&(identical(other.webUrl, _this.webUrl) || other.webUrl == _this.webUrl)&&(identical(other.opdsEnabled, _this.opdsEnabled) || other.opdsEnabled == _this.opdsEnabled)&&(identical(other.opdsPageSize, _this.opdsPageSize) || other.opdsPageSize == _this.opdsPageSize)&&(identical(other.epub2ImportStrategy, _this.epub2ImportStrategy) || other.epub2ImportStrategy == _this.epub2ImportStrategy)&&(identical(other.importMode, _this.importMode) || other.importMode == _this.importMode)&&(identical(other.scanCronExpression, _this.scanCronExpression) || other.scanCronExpression == _this.scanCronExpression)&&(identical(other.parallelTranscodes, _this.parallelTranscodes) || other.parallelTranscodes == _this.parallelTranscodes)&&(identical(other.disablePasswordLogin, _this.disablePasswordLogin) || other.disablePasswordLogin == _this.disablePasswordLogin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerSettingsDto;
  return Object.hash(runtimeType,_this.libraryName,_this.webUrl,_this.opdsEnabled,_this.opdsPageSize,_this.epub2ImportStrategy,_this.importMode,_this.scanCronExpression,_this.parallelTranscodes,_this.disablePasswordLogin);
}

@override
String toString() {
  final _this = this as StorytellerSettingsDto;
  return 'StorytellerSettingsDto(libraryName: ${_this.libraryName}, webUrl: ${_this.webUrl}, opdsEnabled: ${_this.opdsEnabled}, opdsPageSize: ${_this.opdsPageSize}, epub2ImportStrategy: ${_this.epub2ImportStrategy}, importMode: ${_this.importMode}, scanCronExpression: ${_this.scanCronExpression}, parallelTranscodes: ${_this.parallelTranscodes}, disablePasswordLogin: ${_this.disablePasswordLogin})';
}


}

/// @nodoc
abstract mixin class $StorytellerSettingsDtoCopyWith<$Res>  {
  factory $StorytellerSettingsDtoCopyWith(StorytellerSettingsDto value, $Res Function(StorytellerSettingsDto) _then) = _$StorytellerSettingsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? libraryName,@JsonKey(fromJson: jsonStringFromDynamic) String? webUrl,@JsonKey(fromJson: jsonBoolFromDynamic) bool? opdsEnabled,@JsonKey(fromJson: jsonIntFromDynamic) int? opdsPageSize,@JsonKey(fromJson: jsonStringFromDynamic) String? epub2ImportStrategy,@JsonKey(fromJson: jsonStringFromDynamic) String? importMode,@JsonKey(fromJson: jsonStringFromDynamic) String? scanCronExpression,@JsonKey(fromJson: jsonIntFromDynamic) int? parallelTranscodes,@JsonKey(fromJson: jsonBoolFromDynamic) bool? disablePasswordLogin
});




}
/// @nodoc
class _$StorytellerSettingsDtoCopyWithImpl<$Res>
    implements $StorytellerSettingsDtoCopyWith<$Res> {
  _$StorytellerSettingsDtoCopyWithImpl(this._self, this._then);

  final StorytellerSettingsDto _self;
  final $Res Function(StorytellerSettingsDto) _then;

/// Create a copy of StorytellerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryName = freezed,Object? webUrl = freezed,Object? opdsEnabled = freezed,Object? opdsPageSize = freezed,Object? epub2ImportStrategy = freezed,Object? importMode = freezed,Object? scanCronExpression = freezed,Object? parallelTranscodes = freezed,Object? disablePasswordLogin = freezed,}) {
  return _then(StorytellerSettingsDto(
libraryName: freezed == libraryName ? _self.libraryName : libraryName // ignore: cast_nullable_to_non_nullable
as String?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,opdsEnabled: freezed == opdsEnabled ? _self.opdsEnabled : opdsEnabled // ignore: cast_nullable_to_non_nullable
as bool?,opdsPageSize: freezed == opdsPageSize ? _self.opdsPageSize : opdsPageSize // ignore: cast_nullable_to_non_nullable
as int?,epub2ImportStrategy: freezed == epub2ImportStrategy ? _self.epub2ImportStrategy : epub2ImportStrategy // ignore: cast_nullable_to_non_nullable
as String?,importMode: freezed == importMode ? _self.importMode : importMode // ignore: cast_nullable_to_non_nullable
as String?,scanCronExpression: freezed == scanCronExpression ? _self.scanCronExpression : scanCronExpression // ignore: cast_nullable_to_non_nullable
as String?,parallelTranscodes: freezed == parallelTranscodes ? _self.parallelTranscodes : parallelTranscodes // ignore: cast_nullable_to_non_nullable
as int?,disablePasswordLogin: freezed == disablePasswordLogin ? _self.disablePasswordLogin : disablePasswordLogin // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerSettingsDto].
extension StorytellerSettingsDtoPatterns on StorytellerSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? libraryName, @JsonKey(fromJson: jsonStringFromDynamic)  String? webUrl, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? opdsEnabled, @JsonKey(fromJson: jsonIntFromDynamic)  int? opdsPageSize, @JsonKey(fromJson: jsonStringFromDynamic)  String? epub2ImportStrategy, @JsonKey(fromJson: jsonStringFromDynamic)  String? importMode, @JsonKey(fromJson: jsonStringFromDynamic)  String? scanCronExpression, @JsonKey(fromJson: jsonIntFromDynamic)  int? parallelTranscodes, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? disablePasswordLogin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerSettingsDto() when $default != null:
return $default(_that.libraryName,_that.webUrl,_that.opdsEnabled,_that.opdsPageSize,_that.epub2ImportStrategy,_that.importMode,_that.scanCronExpression,_that.parallelTranscodes,_that.disablePasswordLogin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? libraryName, @JsonKey(fromJson: jsonStringFromDynamic)  String? webUrl, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? opdsEnabled, @JsonKey(fromJson: jsonIntFromDynamic)  int? opdsPageSize, @JsonKey(fromJson: jsonStringFromDynamic)  String? epub2ImportStrategy, @JsonKey(fromJson: jsonStringFromDynamic)  String? importMode, @JsonKey(fromJson: jsonStringFromDynamic)  String? scanCronExpression, @JsonKey(fromJson: jsonIntFromDynamic)  int? parallelTranscodes, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? disablePasswordLogin)  $default,) {final _that = this;
switch (_that) {
case _StorytellerSettingsDto():
return $default(_that.libraryName,_that.webUrl,_that.opdsEnabled,_that.opdsPageSize,_that.epub2ImportStrategy,_that.importMode,_that.scanCronExpression,_that.parallelTranscodes,_that.disablePasswordLogin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? libraryName, @JsonKey(fromJson: jsonStringFromDynamic)  String? webUrl, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? opdsEnabled, @JsonKey(fromJson: jsonIntFromDynamic)  int? opdsPageSize, @JsonKey(fromJson: jsonStringFromDynamic)  String? epub2ImportStrategy, @JsonKey(fromJson: jsonStringFromDynamic)  String? importMode, @JsonKey(fromJson: jsonStringFromDynamic)  String? scanCronExpression, @JsonKey(fromJson: jsonIntFromDynamic)  int? parallelTranscodes, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? disablePasswordLogin)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerSettingsDto() when $default != null:
return $default(_that.libraryName,_that.webUrl,_that.opdsEnabled,_that.opdsPageSize,_that.epub2ImportStrategy,_that.importMode,_that.scanCronExpression,_that.parallelTranscodes,_that.disablePasswordLogin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerSettingsDto implements StorytellerSettingsDto {
  const _StorytellerSettingsDto({@JsonKey(fromJson: jsonStringFromDynamic) this.libraryName, @JsonKey(fromJson: jsonStringFromDynamic) this.webUrl, @JsonKey(fromJson: jsonBoolFromDynamic) this.opdsEnabled, @JsonKey(fromJson: jsonIntFromDynamic) this.opdsPageSize, @JsonKey(fromJson: jsonStringFromDynamic) this.epub2ImportStrategy, @JsonKey(fromJson: jsonStringFromDynamic) this.importMode, @JsonKey(fromJson: jsonStringFromDynamic) this.scanCronExpression, @JsonKey(fromJson: jsonIntFromDynamic) this.parallelTranscodes, @JsonKey(fromJson: jsonBoolFromDynamic) this.disablePasswordLogin});
  factory _StorytellerSettingsDto.fromJson(Map<String, dynamic> json) => _$StorytellerSettingsDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? libraryName;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? webUrl;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? opdsEnabled;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? opdsPageSize;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? epub2ImportStrategy;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? importMode;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? scanCronExpression;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? parallelTranscodes;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? disablePasswordLogin;

/// Create a copy of StorytellerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerSettingsDtoCopyWith<_StorytellerSettingsDto> get copyWith => __$StorytellerSettingsDtoCopyWithImpl<_StorytellerSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerSettingsDto&&(identical(other.libraryName, libraryName) || other.libraryName == libraryName)&&(identical(other.webUrl, webUrl) || other.webUrl == webUrl)&&(identical(other.opdsEnabled, opdsEnabled) || other.opdsEnabled == opdsEnabled)&&(identical(other.opdsPageSize, opdsPageSize) || other.opdsPageSize == opdsPageSize)&&(identical(other.epub2ImportStrategy, epub2ImportStrategy) || other.epub2ImportStrategy == epub2ImportStrategy)&&(identical(other.importMode, importMode) || other.importMode == importMode)&&(identical(other.scanCronExpression, scanCronExpression) || other.scanCronExpression == scanCronExpression)&&(identical(other.parallelTranscodes, parallelTranscodes) || other.parallelTranscodes == parallelTranscodes)&&(identical(other.disablePasswordLogin, disablePasswordLogin) || other.disablePasswordLogin == disablePasswordLogin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryName,webUrl,opdsEnabled,opdsPageSize,epub2ImportStrategy,importMode,scanCronExpression,parallelTranscodes,disablePasswordLogin);
}

@override
String toString() {
    return 'StorytellerSettingsDto(libraryName: $libraryName, webUrl: $webUrl, opdsEnabled: $opdsEnabled, opdsPageSize: $opdsPageSize, epub2ImportStrategy: $epub2ImportStrategy, importMode: $importMode, scanCronExpression: $scanCronExpression, parallelTranscodes: $parallelTranscodes, disablePasswordLogin: $disablePasswordLogin)';
}


}

/// @nodoc
abstract mixin class _$StorytellerSettingsDtoCopyWith<$Res> implements $StorytellerSettingsDtoCopyWith<$Res> {
  factory _$StorytellerSettingsDtoCopyWith(_StorytellerSettingsDto value, $Res Function(_StorytellerSettingsDto) _then) = __$StorytellerSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? libraryName,@JsonKey(fromJson: jsonStringFromDynamic) String? webUrl,@JsonKey(fromJson: jsonBoolFromDynamic) bool? opdsEnabled,@JsonKey(fromJson: jsonIntFromDynamic) int? opdsPageSize,@JsonKey(fromJson: jsonStringFromDynamic) String? epub2ImportStrategy,@JsonKey(fromJson: jsonStringFromDynamic) String? importMode,@JsonKey(fromJson: jsonStringFromDynamic) String? scanCronExpression,@JsonKey(fromJson: jsonIntFromDynamic) int? parallelTranscodes,@JsonKey(fromJson: jsonBoolFromDynamic) bool? disablePasswordLogin
});




}
/// @nodoc
class __$StorytellerSettingsDtoCopyWithImpl<$Res>
    implements _$StorytellerSettingsDtoCopyWith<$Res> {
  __$StorytellerSettingsDtoCopyWithImpl(this._self, this._then);

  final _StorytellerSettingsDto _self;
  final $Res Function(_StorytellerSettingsDto) _then;

/// Create a copy of StorytellerSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryName = freezed,Object? webUrl = freezed,Object? opdsEnabled = freezed,Object? opdsPageSize = freezed,Object? epub2ImportStrategy = freezed,Object? importMode = freezed,Object? scanCronExpression = freezed,Object? parallelTranscodes = freezed,Object? disablePasswordLogin = freezed,}) {
  return _then(_StorytellerSettingsDto(
libraryName: freezed == libraryName ? _self.libraryName : libraryName // ignore: cast_nullable_to_non_nullable
as String?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,opdsEnabled: freezed == opdsEnabled ? _self.opdsEnabled : opdsEnabled // ignore: cast_nullable_to_non_nullable
as bool?,opdsPageSize: freezed == opdsPageSize ? _self.opdsPageSize : opdsPageSize // ignore: cast_nullable_to_non_nullable
as int?,epub2ImportStrategy: freezed == epub2ImportStrategy ? _self.epub2ImportStrategy : epub2ImportStrategy // ignore: cast_nullable_to_non_nullable
as String?,importMode: freezed == importMode ? _self.importMode : importMode // ignore: cast_nullable_to_non_nullable
as String?,scanCronExpression: freezed == scanCronExpression ? _self.scanCronExpression : scanCronExpression // ignore: cast_nullable_to_non_nullable
as String?,parallelTranscodes: freezed == parallelTranscodes ? _self.parallelTranscodes : parallelTranscodes // ignore: cast_nullable_to_non_nullable
as int?,disablePasswordLogin: freezed == disablePasswordLogin ? _self.disablePasswordLogin : disablePasswordLogin // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$StorytellerOrphansImagesDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get bytes;@JsonKey(fromJson: jsonIntFromDynamic) int? get count;
/// Create a copy of StorytellerOrphansImagesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerOrphansImagesDtoCopyWith<StorytellerOrphansImagesDto> get copyWith => _$StorytellerOrphansImagesDtoCopyWithImpl<StorytellerOrphansImagesDto>(this as StorytellerOrphansImagesDto, _$identity);

  /// Serializes this StorytellerOrphansImagesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerOrphansImagesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerOrphansImagesDto&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerOrphansImagesDto;
  return Object.hash(runtimeType,_this.bytes,_this.count);
}

@override
String toString() {
  final _this = this as StorytellerOrphansImagesDto;
  return 'StorytellerOrphansImagesDto(bytes: ${_this.bytes}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $StorytellerOrphansImagesDtoCopyWith<$Res>  {
  factory $StorytellerOrphansImagesDtoCopyWith(StorytellerOrphansImagesDto value, $Res Function(StorytellerOrphansImagesDto) _then) = _$StorytellerOrphansImagesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? bytes,@JsonKey(fromJson: jsonIntFromDynamic) int? count
});




}
/// @nodoc
class _$StorytellerOrphansImagesDtoCopyWithImpl<$Res>
    implements $StorytellerOrphansImagesDtoCopyWith<$Res> {
  _$StorytellerOrphansImagesDtoCopyWithImpl(this._self, this._then);

  final StorytellerOrphansImagesDto _self;
  final $Res Function(StorytellerOrphansImagesDto) _then;

/// Create a copy of StorytellerOrphansImagesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bytes = freezed,Object? count = freezed,}) {
  return _then(StorytellerOrphansImagesDto(
bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerOrphansImagesDto].
extension StorytellerOrphansImagesDtoPatterns on StorytellerOrphansImagesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerOrphansImagesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerOrphansImagesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerOrphansImagesDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerOrphansImagesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerOrphansImagesDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerOrphansImagesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? bytes, @JsonKey(fromJson: jsonIntFromDynamic)  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerOrphansImagesDto() when $default != null:
return $default(_that.bytes,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? bytes, @JsonKey(fromJson: jsonIntFromDynamic)  int? count)  $default,) {final _that = this;
switch (_that) {
case _StorytellerOrphansImagesDto():
return $default(_that.bytes,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? bytes, @JsonKey(fromJson: jsonIntFromDynamic)  int? count)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerOrphansImagesDto() when $default != null:
return $default(_that.bytes,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerOrphansImagesDto implements StorytellerOrphansImagesDto {
  const _StorytellerOrphansImagesDto({@JsonKey(fromJson: jsonIntFromDynamic) this.bytes, @JsonKey(fromJson: jsonIntFromDynamic) this.count});
  factory _StorytellerOrphansImagesDto.fromJson(Map<String, dynamic> json) => _$StorytellerOrphansImagesDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? bytes;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? count;

/// Create a copy of StorytellerOrphansImagesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerOrphansImagesDtoCopyWith<_StorytellerOrphansImagesDto> get copyWith => __$StorytellerOrphansImagesDtoCopyWithImpl<_StorytellerOrphansImagesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerOrphansImagesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerOrphansImagesDto&&(identical(other.bytes, bytes) || other.bytes == bytes)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bytes,count);
}

@override
String toString() {
    return 'StorytellerOrphansImagesDto(bytes: $bytes, count: $count)';
}


}

/// @nodoc
abstract mixin class _$StorytellerOrphansImagesDtoCopyWith<$Res> implements $StorytellerOrphansImagesDtoCopyWith<$Res> {
  factory _$StorytellerOrphansImagesDtoCopyWith(_StorytellerOrphansImagesDto value, $Res Function(_StorytellerOrphansImagesDto) _then) = __$StorytellerOrphansImagesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? bytes,@JsonKey(fromJson: jsonIntFromDynamic) int? count
});




}
/// @nodoc
class __$StorytellerOrphansImagesDtoCopyWithImpl<$Res>
    implements _$StorytellerOrphansImagesDtoCopyWith<$Res> {
  __$StorytellerOrphansImagesDtoCopyWithImpl(this._self, this._then);

  final _StorytellerOrphansImagesDto _self;
  final $Res Function(_StorytellerOrphansImagesDto) _then;

/// Create a copy of StorytellerOrphansImagesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bytes = freezed,Object? count = freezed,}) {
  return _then(_StorytellerOrphansImagesDto(
bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerOrphansDto {

@JsonKey(fromJson: _parseFolders) List<String> get folders;@JsonKey(fromJson: _parseOrphansImages) StorytellerOrphansImagesDto get images;
/// Create a copy of StorytellerOrphansDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerOrphansDtoCopyWith<StorytellerOrphansDto> get copyWith => _$StorytellerOrphansDtoCopyWithImpl<StorytellerOrphansDto>(this as StorytellerOrphansDto, _$identity);

  /// Serializes this StorytellerOrphansDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerOrphansDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerOrphansDto&&const DeepCollectionEquality().equals(other.folders, _this.folders)&&(identical(other.images, _this.images) || other.images == _this.images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerOrphansDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.folders),_this.images);
}

@override
String toString() {
  final _this = this as StorytellerOrphansDto;
  return 'StorytellerOrphansDto(folders: ${_this.folders}, images: ${_this.images})';
}


}

/// @nodoc
abstract mixin class $StorytellerOrphansDtoCopyWith<$Res>  {
  factory $StorytellerOrphansDtoCopyWith(StorytellerOrphansDto value, $Res Function(StorytellerOrphansDto) _then) = _$StorytellerOrphansDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _parseFolders) List<String> folders,@JsonKey(fromJson: _parseOrphansImages) StorytellerOrphansImagesDto images
});


$StorytellerOrphansImagesDtoCopyWith<$Res> get images;

}
/// @nodoc
class _$StorytellerOrphansDtoCopyWithImpl<$Res>
    implements $StorytellerOrphansDtoCopyWith<$Res> {
  _$StorytellerOrphansDtoCopyWithImpl(this._self, this._then);

  final StorytellerOrphansDto _self;
  final $Res Function(StorytellerOrphansDto) _then;

/// Create a copy of StorytellerOrphansDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? folders = null,Object? images = null,}) {
  return _then(StorytellerOrphansDto(
folders: null == folders ? _self.folders : folders // ignore: cast_nullable_to_non_nullable
as List<String>,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as StorytellerOrphansImagesDto,
  ));
}
/// Create a copy of StorytellerOrphansDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerOrphansImagesDtoCopyWith<$Res> get images {
  
  return $StorytellerOrphansImagesDtoCopyWith<$Res>(_self.images, (value) {
    return _then(_self.copyWith(images: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerOrphansDto].
extension StorytellerOrphansDtoPatterns on StorytellerOrphansDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerOrphansDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerOrphansDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerOrphansDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerOrphansDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerOrphansDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerOrphansDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _parseFolders)  List<String> folders, @JsonKey(fromJson: _parseOrphansImages)  StorytellerOrphansImagesDto images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerOrphansDto() when $default != null:
return $default(_that.folders,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _parseFolders)  List<String> folders, @JsonKey(fromJson: _parseOrphansImages)  StorytellerOrphansImagesDto images)  $default,) {final _that = this;
switch (_that) {
case _StorytellerOrphansDto():
return $default(_that.folders,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _parseFolders)  List<String> folders, @JsonKey(fromJson: _parseOrphansImages)  StorytellerOrphansImagesDto images)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerOrphansDto() when $default != null:
return $default(_that.folders,_that.images);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerOrphansDto implements StorytellerOrphansDto {
  const _StorytellerOrphansDto({@JsonKey(fromJson: _parseFolders)  List<String> folders = const <String>[], @JsonKey(fromJson: _parseOrphansImages) this.images = const StorytellerOrphansImagesDto()}): _folders = folders;
  factory _StorytellerOrphansDto.fromJson(Map<String, dynamic> json) => _$StorytellerOrphansDtoFromJson(json);

 final  List<String> _folders;
@override@JsonKey(fromJson: _parseFolders) List<String> get folders {
  if (_folders is EqualUnmodifiableListView) return _folders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_folders);
}

@override@JsonKey(fromJson: _parseOrphansImages) final  StorytellerOrphansImagesDto images;

/// Create a copy of StorytellerOrphansDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerOrphansDtoCopyWith<_StorytellerOrphansDto> get copyWith => __$StorytellerOrphansDtoCopyWithImpl<_StorytellerOrphansDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerOrphansDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerOrphansDto&&const DeepCollectionEquality().equals(other.folders, _folders)&&(identical(other.images, images) || other.images == images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_folders),images);
}

@override
String toString() {
    return 'StorytellerOrphansDto(folders: $folders, images: $images)';
}


}

/// @nodoc
abstract mixin class _$StorytellerOrphansDtoCopyWith<$Res> implements $StorytellerOrphansDtoCopyWith<$Res> {
  factory _$StorytellerOrphansDtoCopyWith(_StorytellerOrphansDto value, $Res Function(_StorytellerOrphansDto) _then) = __$StorytellerOrphansDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _parseFolders) List<String> folders,@JsonKey(fromJson: _parseOrphansImages) StorytellerOrphansImagesDto images
});


@override $StorytellerOrphansImagesDtoCopyWith<$Res> get images;

}
/// @nodoc
class __$StorytellerOrphansDtoCopyWithImpl<$Res>
    implements _$StorytellerOrphansDtoCopyWith<$Res> {
  __$StorytellerOrphansDtoCopyWithImpl(this._self, this._then);

  final _StorytellerOrphansDto _self;
  final $Res Function(_StorytellerOrphansDto) _then;

/// Create a copy of StorytellerOrphansDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? folders = null,Object? images = null,}) {
  return _then(_StorytellerOrphansDto(
folders: null == folders ? _self._folders : folders // ignore: cast_nullable_to_non_nullable
as List<String>,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as StorytellerOrphansImagesDto,
  ));
}

/// Create a copy of StorytellerOrphansDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerOrphansImagesDtoCopyWith<$Res> get images {
  
  return $StorytellerOrphansImagesDtoCopyWith<$Res>(_self.images, (value) {
    return _then(_self.copyWith(images: value));
  });
}
}

// dart format on
