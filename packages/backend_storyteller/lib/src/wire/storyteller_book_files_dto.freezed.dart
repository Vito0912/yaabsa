// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_book_files_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerTranscodedFileDto {

@JsonKey(name: 'name', fromJson: _parseRequiredFilename) String get filename; double? get duration; bool get present;
/// Create a copy of StorytellerTranscodedFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerTranscodedFileDtoCopyWith<StorytellerTranscodedFileDto> get copyWith => _$StorytellerTranscodedFileDtoCopyWithImpl<StorytellerTranscodedFileDto>(this as StorytellerTranscodedFileDto, _$identity);

  /// Serializes this StorytellerTranscodedFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerTranscodedFileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerTranscodedFileDto&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.present, _this.present) || other.present == _this.present));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerTranscodedFileDto;
  return Object.hash(runtimeType,_this.filename,_this.duration,_this.present);
}

@override
String toString() {
  final _this = this as StorytellerTranscodedFileDto;
  return 'StorytellerTranscodedFileDto(filename: ${_this.filename}, duration: ${_this.duration}, present: ${_this.present})';
}


}

/// @nodoc
abstract mixin class $StorytellerTranscodedFileDtoCopyWith<$Res>  {
  factory $StorytellerTranscodedFileDtoCopyWith(StorytellerTranscodedFileDto value, $Res Function(StorytellerTranscodedFileDto) _then) = _$StorytellerTranscodedFileDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name', fromJson: _parseRequiredFilename) String filename, double? duration, bool present
});




}
/// @nodoc
class _$StorytellerTranscodedFileDtoCopyWithImpl<$Res>
    implements $StorytellerTranscodedFileDtoCopyWith<$Res> {
  _$StorytellerTranscodedFileDtoCopyWithImpl(this._self, this._then);

  final StorytellerTranscodedFileDto _self;
  final $Res Function(StorytellerTranscodedFileDto) _then;

/// Create a copy of StorytellerTranscodedFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? duration = freezed,Object? present = null,}) {
  return _then(StorytellerTranscodedFileDto(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerTranscodedFileDto].
extension StorytellerTranscodedFileDtoPatterns on StorytellerTranscodedFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerTranscodedFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerTranscodedFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerTranscodedFileDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerTranscodedFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerTranscodedFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerTranscodedFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: _parseRequiredFilename)  String filename,  double? duration,  bool present)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerTranscodedFileDto() when $default != null:
return $default(_that.filename,_that.duration,_that.present);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name', fromJson: _parseRequiredFilename)  String filename,  double? duration,  bool present)  $default,) {final _that = this;
switch (_that) {
case _StorytellerTranscodedFileDto():
return $default(_that.filename,_that.duration,_that.present);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name', fromJson: _parseRequiredFilename)  String filename,  double? duration,  bool present)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerTranscodedFileDto() when $default != null:
return $default(_that.filename,_that.duration,_that.present);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerTranscodedFileDto implements StorytellerTranscodedFileDto {
  const _StorytellerTranscodedFileDto({@JsonKey(name: 'name', fromJson: _parseRequiredFilename) required this.filename, required this.duration, required this.present});
  factory _StorytellerTranscodedFileDto.fromJson(Map<String, dynamic> json) => _$StorytellerTranscodedFileDtoFromJson(json);

@override@JsonKey(name: 'name', fromJson: _parseRequiredFilename) final  String filename;
@override final  double? duration;
@override final  bool present;

/// Create a copy of StorytellerTranscodedFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerTranscodedFileDtoCopyWith<_StorytellerTranscodedFileDto> get copyWith => __$StorytellerTranscodedFileDtoCopyWithImpl<_StorytellerTranscodedFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerTranscodedFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerTranscodedFileDto&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.present, present) || other.present == present));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,filename,duration,present);
}

@override
String toString() {
    return 'StorytellerTranscodedFileDto(filename: $filename, duration: $duration, present: $present)';
}


}

/// @nodoc
abstract mixin class _$StorytellerTranscodedFileDtoCopyWith<$Res> implements $StorytellerTranscodedFileDtoCopyWith<$Res> {
  factory _$StorytellerTranscodedFileDtoCopyWith(_StorytellerTranscodedFileDto value, $Res Function(_StorytellerTranscodedFileDto) _then) = __$StorytellerTranscodedFileDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name', fromJson: _parseRequiredFilename) String filename, double? duration, bool present
});




}
/// @nodoc
class __$StorytellerTranscodedFileDtoCopyWithImpl<$Res>
    implements _$StorytellerTranscodedFileDtoCopyWith<$Res> {
  __$StorytellerTranscodedFileDtoCopyWithImpl(this._self, this._then);

  final _StorytellerTranscodedFileDto _self;
  final $Res Function(_StorytellerTranscodedFileDto) _then;

/// Create a copy of StorytellerTranscodedFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? duration = freezed,Object? present = null,}) {
  return _then(_StorytellerTranscodedFileDto(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StorytellerEpubUpgradeDto {

 EpubUpgradeOutcome? get ebook; EpubUpgradeOutcome? get readaloud;
/// Create a copy of StorytellerEpubUpgradeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerEpubUpgradeDtoCopyWith<StorytellerEpubUpgradeDto> get copyWith => _$StorytellerEpubUpgradeDtoCopyWithImpl<StorytellerEpubUpgradeDto>(this as StorytellerEpubUpgradeDto, _$identity);

  /// Serializes this StorytellerEpubUpgradeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerEpubUpgradeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerEpubUpgradeDto&&(identical(other.ebook, _this.ebook) || other.ebook == _this.ebook)&&(identical(other.readaloud, _this.readaloud) || other.readaloud == _this.readaloud));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerEpubUpgradeDto;
  return Object.hash(runtimeType,_this.ebook,_this.readaloud);
}

@override
String toString() {
  final _this = this as StorytellerEpubUpgradeDto;
  return 'StorytellerEpubUpgradeDto(ebook: ${_this.ebook}, readaloud: ${_this.readaloud})';
}


}

/// @nodoc
abstract mixin class $StorytellerEpubUpgradeDtoCopyWith<$Res>  {
  factory $StorytellerEpubUpgradeDtoCopyWith(StorytellerEpubUpgradeDto value, $Res Function(StorytellerEpubUpgradeDto) _then) = _$StorytellerEpubUpgradeDtoCopyWithImpl;
@useResult
$Res call({
 EpubUpgradeOutcome? ebook, EpubUpgradeOutcome? readaloud
});




}
/// @nodoc
class _$StorytellerEpubUpgradeDtoCopyWithImpl<$Res>
    implements $StorytellerEpubUpgradeDtoCopyWith<$Res> {
  _$StorytellerEpubUpgradeDtoCopyWithImpl(this._self, this._then);

  final StorytellerEpubUpgradeDto _self;
  final $Res Function(StorytellerEpubUpgradeDto) _then;

/// Create a copy of StorytellerEpubUpgradeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ebook = freezed,Object? readaloud = freezed,}) {
  return _then(StorytellerEpubUpgradeDto(
ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as EpubUpgradeOutcome?,readaloud: freezed == readaloud ? _self.readaloud : readaloud // ignore: cast_nullable_to_non_nullable
as EpubUpgradeOutcome?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerEpubUpgradeDto].
extension StorytellerEpubUpgradeDtoPatterns on StorytellerEpubUpgradeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerEpubUpgradeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerEpubUpgradeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerEpubUpgradeDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerEpubUpgradeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerEpubUpgradeDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerEpubUpgradeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EpubUpgradeOutcome? ebook,  EpubUpgradeOutcome? readaloud)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerEpubUpgradeDto() when $default != null:
return $default(_that.ebook,_that.readaloud);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EpubUpgradeOutcome? ebook,  EpubUpgradeOutcome? readaloud)  $default,) {final _that = this;
switch (_that) {
case _StorytellerEpubUpgradeDto():
return $default(_that.ebook,_that.readaloud);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EpubUpgradeOutcome? ebook,  EpubUpgradeOutcome? readaloud)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerEpubUpgradeDto() when $default != null:
return $default(_that.ebook,_that.readaloud);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerEpubUpgradeDto implements StorytellerEpubUpgradeDto {
  const _StorytellerEpubUpgradeDto({this.ebook, this.readaloud});
  factory _StorytellerEpubUpgradeDto.fromJson(Map<String, dynamic> json) => _$StorytellerEpubUpgradeDtoFromJson(json);

@override final  EpubUpgradeOutcome? ebook;
@override final  EpubUpgradeOutcome? readaloud;

/// Create a copy of StorytellerEpubUpgradeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerEpubUpgradeDtoCopyWith<_StorytellerEpubUpgradeDto> get copyWith => __$StorytellerEpubUpgradeDtoCopyWithImpl<_StorytellerEpubUpgradeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerEpubUpgradeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerEpubUpgradeDto&&(identical(other.ebook, ebook) || other.ebook == ebook)&&(identical(other.readaloud, readaloud) || other.readaloud == readaloud));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ebook,readaloud);
}

@override
String toString() {
    return 'StorytellerEpubUpgradeDto(ebook: $ebook, readaloud: $readaloud)';
}


}

/// @nodoc
abstract mixin class _$StorytellerEpubUpgradeDtoCopyWith<$Res> implements $StorytellerEpubUpgradeDtoCopyWith<$Res> {
  factory _$StorytellerEpubUpgradeDtoCopyWith(_StorytellerEpubUpgradeDto value, $Res Function(_StorytellerEpubUpgradeDto) _then) = __$StorytellerEpubUpgradeDtoCopyWithImpl;
@override @useResult
$Res call({
 EpubUpgradeOutcome? ebook, EpubUpgradeOutcome? readaloud
});




}
/// @nodoc
class __$StorytellerEpubUpgradeDtoCopyWithImpl<$Res>
    implements _$StorytellerEpubUpgradeDtoCopyWith<$Res> {
  __$StorytellerEpubUpgradeDtoCopyWithImpl(this._self, this._then);

  final _StorytellerEpubUpgradeDto _self;
  final $Res Function(_StorytellerEpubUpgradeDto) _then;

/// Create a copy of StorytellerEpubUpgradeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ebook = freezed,Object? readaloud = freezed,}) {
  return _then(_StorytellerEpubUpgradeDto(
ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as EpubUpgradeOutcome?,readaloud: freezed == readaloud ? _self.readaloud : readaloud // ignore: cast_nullable_to_non_nullable
as EpubUpgradeOutcome?,
  ));
}


}

// dart format on
