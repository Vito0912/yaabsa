// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_household_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloHouseSettingsDto {

@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic) bool? get shareListening;
/// Create a copy of AudioSiloHouseSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloHouseSettingsDtoCopyWith<AudioSiloHouseSettingsDto> get copyWith => _$AudioSiloHouseSettingsDtoCopyWithImpl<AudioSiloHouseSettingsDto>(this as AudioSiloHouseSettingsDto, _$identity);

  /// Serializes this AudioSiloHouseSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloHouseSettingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloHouseSettingsDto&&(identical(other.shareListening, _this.shareListening) || other.shareListening == _this.shareListening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloHouseSettingsDto;
  return Object.hash(runtimeType,_this.shareListening);
}

@override
String toString() {
  final _this = this as AudioSiloHouseSettingsDto;
  return 'AudioSiloHouseSettingsDto(shareListening: ${_this.shareListening})';
}


}

/// @nodoc
abstract mixin class $AudioSiloHouseSettingsDtoCopyWith<$Res>  {
  factory $AudioSiloHouseSettingsDtoCopyWith(AudioSiloHouseSettingsDto value, $Res Function(AudioSiloHouseSettingsDto) _then) = _$AudioSiloHouseSettingsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic) bool? shareListening
});




}
/// @nodoc
class _$AudioSiloHouseSettingsDtoCopyWithImpl<$Res>
    implements $AudioSiloHouseSettingsDtoCopyWith<$Res> {
  _$AudioSiloHouseSettingsDtoCopyWithImpl(this._self, this._then);

  final AudioSiloHouseSettingsDto _self;
  final $Res Function(AudioSiloHouseSettingsDto) _then;

/// Create a copy of AudioSiloHouseSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shareListening = freezed,}) {
  return _then(AudioSiloHouseSettingsDto(
shareListening: freezed == shareListening ? _self.shareListening : shareListening // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloHouseSettingsDto].
extension AudioSiloHouseSettingsDtoPatterns on AudioSiloHouseSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloHouseSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloHouseSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloHouseSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloHouseSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloHouseSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloHouseSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic)  bool? shareListening)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloHouseSettingsDto() when $default != null:
return $default(_that.shareListening);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic)  bool? shareListening)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloHouseSettingsDto():
return $default(_that.shareListening);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic)  bool? shareListening)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloHouseSettingsDto() when $default != null:
return $default(_that.shareListening);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloHouseSettingsDto implements AudioSiloHouseSettingsDto {
  const _AudioSiloHouseSettingsDto({@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic) this.shareListening});
  factory _AudioSiloHouseSettingsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloHouseSettingsDtoFromJson(json);

@override@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic) final  bool? shareListening;

/// Create a copy of AudioSiloHouseSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloHouseSettingsDtoCopyWith<_AudioSiloHouseSettingsDto> get copyWith => __$AudioSiloHouseSettingsDtoCopyWithImpl<_AudioSiloHouseSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloHouseSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloHouseSettingsDto&&(identical(other.shareListening, shareListening) || other.shareListening == shareListening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,shareListening);
}

@override
String toString() {
    return 'AudioSiloHouseSettingsDto(shareListening: $shareListening)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloHouseSettingsDtoCopyWith<$Res> implements $AudioSiloHouseSettingsDtoCopyWith<$Res> {
  factory _$AudioSiloHouseSettingsDtoCopyWith(_AudioSiloHouseSettingsDto value, $Res Function(_AudioSiloHouseSettingsDto) _then) = __$AudioSiloHouseSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic) bool? shareListening
});




}
/// @nodoc
class __$AudioSiloHouseSettingsDtoCopyWithImpl<$Res>
    implements _$AudioSiloHouseSettingsDtoCopyWith<$Res> {
  __$AudioSiloHouseSettingsDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloHouseSettingsDto _self;
  final $Res Function(_AudioSiloHouseSettingsDto) _then;

/// Create a copy of AudioSiloHouseSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shareListening = freezed,}) {
  return _then(_AudioSiloHouseSettingsDto(
shareListening: freezed == shareListening ? _self.shareListening : shareListening // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloListeningDto {

@JsonKey(fromJson: jsonBoolFromDynamic) bool? get sharing; List<AudioSiloListenerDto> get listening;
/// Create a copy of AudioSiloListeningDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloListeningDtoCopyWith<AudioSiloListeningDto> get copyWith => _$AudioSiloListeningDtoCopyWithImpl<AudioSiloListeningDto>(this as AudioSiloListeningDto, _$identity);

  /// Serializes this AudioSiloListeningDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloListeningDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloListeningDto&&(identical(other.sharing, _this.sharing) || other.sharing == _this.sharing)&&const DeepCollectionEquality().equals(other.listening, _this.listening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloListeningDto;
  return Object.hash(runtimeType,_this.sharing,const DeepCollectionEquality().hash(_this.listening));
}

@override
String toString() {
  final _this = this as AudioSiloListeningDto;
  return 'AudioSiloListeningDto(sharing: ${_this.sharing}, listening: ${_this.listening})';
}


}

/// @nodoc
abstract mixin class $AudioSiloListeningDtoCopyWith<$Res>  {
  factory $AudioSiloListeningDtoCopyWith(AudioSiloListeningDto value, $Res Function(AudioSiloListeningDto) _then) = _$AudioSiloListeningDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? sharing, List<AudioSiloListenerDto> listening
});




}
/// @nodoc
class _$AudioSiloListeningDtoCopyWithImpl<$Res>
    implements $AudioSiloListeningDtoCopyWith<$Res> {
  _$AudioSiloListeningDtoCopyWithImpl(this._self, this._then);

  final AudioSiloListeningDto _self;
  final $Res Function(AudioSiloListeningDto) _then;

/// Create a copy of AudioSiloListeningDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sharing = freezed,Object? listening = null,}) {
  return _then(AudioSiloListeningDto(
sharing: freezed == sharing ? _self.sharing : sharing // ignore: cast_nullable_to_non_nullable
as bool?,listening: null == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as List<AudioSiloListenerDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloListeningDto].
extension AudioSiloListeningDtoPatterns on AudioSiloListeningDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloListeningDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloListeningDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloListeningDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloListeningDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloListeningDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloListeningDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? sharing,  List<AudioSiloListenerDto> listening)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloListeningDto() when $default != null:
return $default(_that.sharing,_that.listening);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? sharing,  List<AudioSiloListenerDto> listening)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloListeningDto():
return $default(_that.sharing,_that.listening);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? sharing,  List<AudioSiloListenerDto> listening)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloListeningDto() when $default != null:
return $default(_that.sharing,_that.listening);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloListeningDto implements AudioSiloListeningDto {
  const _AudioSiloListeningDto({@JsonKey(fromJson: jsonBoolFromDynamic) this.sharing,  List<AudioSiloListenerDto> listening = const <AudioSiloListenerDto>[]}): _listening = listening;
  factory _AudioSiloListeningDto.fromJson(Map<String, dynamic> json) => _$AudioSiloListeningDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? sharing;
 final  List<AudioSiloListenerDto> _listening;
@override@JsonKey() List<AudioSiloListenerDto> get listening {
  if (_listening is EqualUnmodifiableListView) return _listening;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listening);
}


/// Create a copy of AudioSiloListeningDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloListeningDtoCopyWith<_AudioSiloListeningDto> get copyWith => __$AudioSiloListeningDtoCopyWithImpl<_AudioSiloListeningDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloListeningDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloListeningDto&&(identical(other.sharing, sharing) || other.sharing == sharing)&&const DeepCollectionEquality().equals(other.listening, _listening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sharing,const DeepCollectionEquality().hash(_listening));
}

@override
String toString() {
    return 'AudioSiloListeningDto(sharing: $sharing, listening: $listening)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloListeningDtoCopyWith<$Res> implements $AudioSiloListeningDtoCopyWith<$Res> {
  factory _$AudioSiloListeningDtoCopyWith(_AudioSiloListeningDto value, $Res Function(_AudioSiloListeningDto) _then) = __$AudioSiloListeningDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? sharing, List<AudioSiloListenerDto> listening
});




}
/// @nodoc
class __$AudioSiloListeningDtoCopyWithImpl<$Res>
    implements _$AudioSiloListeningDtoCopyWith<$Res> {
  __$AudioSiloListeningDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloListeningDto _self;
  final $Res Function(_AudioSiloListeningDto) _then;

/// Create a copy of AudioSiloListeningDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sharing = freezed,Object? listening = null,}) {
  return _then(_AudioSiloListeningDto(
sharing: freezed == sharing ? _self.sharing : sharing // ignore: cast_nullable_to_non_nullable
as bool?,listening: null == listening ? _self._listening : listening // ignore: cast_nullable_to_non_nullable
as List<AudioSiloListenerDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloListenerDto {

@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic) bool? get outsideGrant;@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? get userId;@JsonKey(fromJson: jsonNonEmptyString) String? get username;@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get author;@JsonKey(fromJson: jsonNonEmptyString) String? get state;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get position;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get duration;@JsonKey(fromJson: jsonNonEmptyString) String? get chapter;@JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic) int? get chapterIndex;@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? get updatedAt;@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? get coverVersion;
/// Create a copy of AudioSiloListenerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloListenerDtoCopyWith<AudioSiloListenerDto> get copyWith => _$AudioSiloListenerDtoCopyWithImpl<AudioSiloListenerDto>(this as AudioSiloListenerDto, _$identity);

  /// Serializes this AudioSiloListenerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloListenerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloListenerDto&&(identical(other.outsideGrant, _this.outsideGrant) || other.outsideGrant == _this.outsideGrant)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.chapterIndex, _this.chapterIndex) || other.chapterIndex == _this.chapterIndex)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.coverVersion, _this.coverVersion) || other.coverVersion == _this.coverVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloListenerDto;
  return Object.hash(runtimeType,_this.outsideGrant,_this.userId,_this.username,_this.libraryId,_this.path,_this.title,_this.author,_this.state,_this.position,_this.duration,_this.chapter,_this.chapterIndex,_this.updatedAt,_this.coverVersion);
}

@override
String toString() {
  final _this = this as AudioSiloListenerDto;
  return 'AudioSiloListenerDto(outsideGrant: ${_this.outsideGrant}, userId: ${_this.userId}, username: ${_this.username}, libraryId: ${_this.libraryId}, path: ${_this.path}, title: ${_this.title}, author: ${_this.author}, state: ${_this.state}, position: ${_this.position}, duration: ${_this.duration}, chapter: ${_this.chapter}, chapterIndex: ${_this.chapterIndex}, updatedAt: ${_this.updatedAt}, coverVersion: ${_this.coverVersion})';
}


}

/// @nodoc
abstract mixin class $AudioSiloListenerDtoCopyWith<$Res>  {
  factory $AudioSiloListenerDtoCopyWith(AudioSiloListenerDto value, $Res Function(AudioSiloListenerDto) _then) = _$AudioSiloListenerDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic) bool? outsideGrant,@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? userId,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(fromJson: jsonDoubleFromDynamic) double? position,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(fromJson: jsonNonEmptyString) String? chapter,@JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic) int? chapterIndex,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion
});




}
/// @nodoc
class _$AudioSiloListenerDtoCopyWithImpl<$Res>
    implements $AudioSiloListenerDtoCopyWith<$Res> {
  _$AudioSiloListenerDtoCopyWithImpl(this._self, this._then);

  final AudioSiloListenerDto _self;
  final $Res Function(AudioSiloListenerDto) _then;

/// Create a copy of AudioSiloListenerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outsideGrant = freezed,Object? userId = freezed,Object? username = freezed,Object? libraryId = freezed,Object? path = freezed,Object? title = freezed,Object? author = freezed,Object? state = freezed,Object? position = freezed,Object? duration = freezed,Object? chapter = freezed,Object? chapterIndex = freezed,Object? updatedAt = freezed,Object? coverVersion = freezed,}) {
  return _then(AudioSiloListenerDto(
outsideGrant: freezed == outsideGrant ? _self.outsideGrant : outsideGrant // ignore: cast_nullable_to_non_nullable
as bool?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,chapterIndex: freezed == chapterIndex ? _self.chapterIndex : chapterIndex // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloListenerDto].
extension AudioSiloListenerDtoPatterns on AudioSiloListenerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloListenerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloListenerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloListenerDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloListenerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloListenerDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloListenerDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic)  bool? outsideGrant, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(fromJson: jsonNonEmptyString)  String? chapter, @JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic)  int? chapterIndex, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloListenerDto() when $default != null:
return $default(_that.outsideGrant,_that.userId,_that.username,_that.libraryId,_that.path,_that.title,_that.author,_that.state,_that.position,_that.duration,_that.chapter,_that.chapterIndex,_that.updatedAt,_that.coverVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic)  bool? outsideGrant, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(fromJson: jsonNonEmptyString)  String? chapter, @JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic)  int? chapterIndex, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloListenerDto():
return $default(_that.outsideGrant,_that.userId,_that.username,_that.libraryId,_that.path,_that.title,_that.author,_that.state,_that.position,_that.duration,_that.chapter,_that.chapterIndex,_that.updatedAt,_that.coverVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic)  bool? outsideGrant, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic)  String? userId, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonNonEmptyString)  String? state, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? position, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? duration, @JsonKey(fromJson: jsonNonEmptyString)  String? chapter, @JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic)  int? chapterIndex, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString)  String? coverVersion)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloListenerDto() when $default != null:
return $default(_that.outsideGrant,_that.userId,_that.username,_that.libraryId,_that.path,_that.title,_that.author,_that.state,_that.position,_that.duration,_that.chapter,_that.chapterIndex,_that.updatedAt,_that.coverVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloListenerDto implements AudioSiloListenerDto {
  const _AudioSiloListenerDto({@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic) this.outsideGrant, @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) this.userId, @JsonKey(fromJson: jsonNonEmptyString) this.username, @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.author, @JsonKey(fromJson: jsonNonEmptyString) this.state, @JsonKey(fromJson: jsonDoubleFromDynamic) this.position, @JsonKey(fromJson: jsonDoubleFromDynamic) this.duration, @JsonKey(fromJson: jsonNonEmptyString) this.chapter, @JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic) this.chapterIndex, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) this.updatedAt, @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) this.coverVersion});
  factory _AudioSiloListenerDto.fromJson(Map<String, dynamic> json) => _$AudioSiloListenerDtoFromJson(json);

@override@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic) final  bool? outsideGrant;
@override@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) final  String? userId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? username;
@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? author;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? state;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? position;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? duration;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? chapter;
@override@JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic) final  int? chapterIndex;
@override@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) final  String? updatedAt;
@override@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) final  String? coverVersion;

/// Create a copy of AudioSiloListenerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloListenerDtoCopyWith<_AudioSiloListenerDto> get copyWith => __$AudioSiloListenerDtoCopyWithImpl<_AudioSiloListenerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloListenerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloListenerDto&&(identical(other.outsideGrant, outsideGrant) || other.outsideGrant == outsideGrant)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.state, state) || other.state == state)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.chapterIndex, chapterIndex) || other.chapterIndex == chapterIndex)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.coverVersion, coverVersion) || other.coverVersion == coverVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,outsideGrant,userId,username,libraryId,path,title,author,state,position,duration,chapter,chapterIndex,updatedAt,coverVersion);
}

@override
String toString() {
    return 'AudioSiloListenerDto(outsideGrant: $outsideGrant, userId: $userId, username: $username, libraryId: $libraryId, path: $path, title: $title, author: $author, state: $state, position: $position, duration: $duration, chapter: $chapter, chapterIndex: $chapterIndex, updatedAt: $updatedAt, coverVersion: $coverVersion)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloListenerDtoCopyWith<$Res> implements $AudioSiloListenerDtoCopyWith<$Res> {
  factory _$AudioSiloListenerDtoCopyWith(_AudioSiloListenerDto value, $Res Function(_AudioSiloListenerDto) _then) = __$AudioSiloListenerDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic) bool? outsideGrant,@JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? userId,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonNonEmptyString) String? state,@JsonKey(fromJson: jsonDoubleFromDynamic) double? position,@JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,@JsonKey(fromJson: jsonNonEmptyString) String? chapter,@JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic) int? chapterIndex,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,@JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion
});




}
/// @nodoc
class __$AudioSiloListenerDtoCopyWithImpl<$Res>
    implements _$AudioSiloListenerDtoCopyWith<$Res> {
  __$AudioSiloListenerDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloListenerDto _self;
  final $Res Function(_AudioSiloListenerDto) _then;

/// Create a copy of AudioSiloListenerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outsideGrant = freezed,Object? userId = freezed,Object? username = freezed,Object? libraryId = freezed,Object? path = freezed,Object? title = freezed,Object? author = freezed,Object? state = freezed,Object? position = freezed,Object? duration = freezed,Object? chapter = freezed,Object? chapterIndex = freezed,Object? updatedAt = freezed,Object? coverVersion = freezed,}) {
  return _then(_AudioSiloListenerDto(
outsideGrant: freezed == outsideGrant ? _self.outsideGrant : outsideGrant // ignore: cast_nullable_to_non_nullable
as bool?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as double?,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,chapterIndex: freezed == chapterIndex ? _self.chapterIndex : chapterIndex // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMembersDto {

@JsonKey(fromJson: jsonBoolFromDynamic) bool? get allowed;@JsonKey(fromJson: jsonNonEmptyString) String? get reason;@JsonKey(fromJson: jsonIntFromDynamic) int? get max; List<AudioSiloMemberDto> get members;
/// Create a copy of AudioSiloMembersDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMembersDtoCopyWith<AudioSiloMembersDto> get copyWith => _$AudioSiloMembersDtoCopyWithImpl<AudioSiloMembersDto>(this as AudioSiloMembersDto, _$identity);

  /// Serializes this AudioSiloMembersDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMembersDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMembersDto&&(identical(other.allowed, _this.allowed) || other.allowed == _this.allowed)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.max, _this.max) || other.max == _this.max)&&const DeepCollectionEquality().equals(other.members, _this.members));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMembersDto;
  return Object.hash(runtimeType,_this.allowed,_this.reason,_this.max,const DeepCollectionEquality().hash(_this.members));
}

@override
String toString() {
  final _this = this as AudioSiloMembersDto;
  return 'AudioSiloMembersDto(allowed: ${_this.allowed}, reason: ${_this.reason}, max: ${_this.max}, members: ${_this.members})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMembersDtoCopyWith<$Res>  {
  factory $AudioSiloMembersDtoCopyWith(AudioSiloMembersDto value, $Res Function(AudioSiloMembersDto) _then) = _$AudioSiloMembersDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? allowed,@JsonKey(fromJson: jsonNonEmptyString) String? reason,@JsonKey(fromJson: jsonIntFromDynamic) int? max, List<AudioSiloMemberDto> members
});




}
/// @nodoc
class _$AudioSiloMembersDtoCopyWithImpl<$Res>
    implements $AudioSiloMembersDtoCopyWith<$Res> {
  _$AudioSiloMembersDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMembersDto _self;
  final $Res Function(AudioSiloMembersDto) _then;

/// Create a copy of AudioSiloMembersDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowed = freezed,Object? reason = freezed,Object? max = freezed,Object? members = null,}) {
  return _then(AudioSiloMembersDto(
allowed: freezed == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int?,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMemberDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMembersDto].
extension AudioSiloMembersDtoPatterns on AudioSiloMembersDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMembersDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMembersDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMembersDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMembersDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMembersDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMembersDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? allowed, @JsonKey(fromJson: jsonNonEmptyString)  String? reason, @JsonKey(fromJson: jsonIntFromDynamic)  int? max,  List<AudioSiloMemberDto> members)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMembersDto() when $default != null:
return $default(_that.allowed,_that.reason,_that.max,_that.members);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? allowed, @JsonKey(fromJson: jsonNonEmptyString)  String? reason, @JsonKey(fromJson: jsonIntFromDynamic)  int? max,  List<AudioSiloMemberDto> members)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMembersDto():
return $default(_that.allowed,_that.reason,_that.max,_that.members);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? allowed, @JsonKey(fromJson: jsonNonEmptyString)  String? reason, @JsonKey(fromJson: jsonIntFromDynamic)  int? max,  List<AudioSiloMemberDto> members)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMembersDto() when $default != null:
return $default(_that.allowed,_that.reason,_that.max,_that.members);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMembersDto implements AudioSiloMembersDto {
  const _AudioSiloMembersDto({@JsonKey(fromJson: jsonBoolFromDynamic) this.allowed, @JsonKey(fromJson: jsonNonEmptyString) this.reason, @JsonKey(fromJson: jsonIntFromDynamic) this.max,  List<AudioSiloMemberDto> members = const <AudioSiloMemberDto>[]}): _members = members;
  factory _AudioSiloMembersDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMembersDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? allowed;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? reason;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? max;
 final  List<AudioSiloMemberDto> _members;
@override@JsonKey() List<AudioSiloMemberDto> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of AudioSiloMembersDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMembersDtoCopyWith<_AudioSiloMembersDto> get copyWith => __$AudioSiloMembersDtoCopyWithImpl<_AudioSiloMembersDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMembersDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMembersDto&&(identical(other.allowed, allowed) || other.allowed == allowed)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.max, max) || other.max == max)&&const DeepCollectionEquality().equals(other.members, _members));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowed,reason,max,const DeepCollectionEquality().hash(_members));
}

@override
String toString() {
    return 'AudioSiloMembersDto(allowed: $allowed, reason: $reason, max: $max, members: $members)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMembersDtoCopyWith<$Res> implements $AudioSiloMembersDtoCopyWith<$Res> {
  factory _$AudioSiloMembersDtoCopyWith(_AudioSiloMembersDto value, $Res Function(_AudioSiloMembersDto) _then) = __$AudioSiloMembersDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? allowed,@JsonKey(fromJson: jsonNonEmptyString) String? reason,@JsonKey(fromJson: jsonIntFromDynamic) int? max, List<AudioSiloMemberDto> members
});




}
/// @nodoc
class __$AudioSiloMembersDtoCopyWithImpl<$Res>
    implements _$AudioSiloMembersDtoCopyWith<$Res> {
  __$AudioSiloMembersDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMembersDto _self;
  final $Res Function(_AudioSiloMembersDto) _then;

/// Create a copy of AudioSiloMembersDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowed = freezed,Object? reason = freezed,Object? max = freezed,Object? members = null,}) {
  return _then(_AudioSiloMembersDto(
allowed: freezed == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int?,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMemberDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloCreatedMemberDto {

 AudioSiloMemberDto get member;
/// Create a copy of AudioSiloCreatedMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCreatedMemberDtoCopyWith<AudioSiloCreatedMemberDto> get copyWith => _$AudioSiloCreatedMemberDtoCopyWithImpl<AudioSiloCreatedMemberDto>(this as AudioSiloCreatedMemberDto, _$identity);

  /// Serializes this AudioSiloCreatedMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCreatedMemberDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCreatedMemberDto&&(identical(other.member, _this.member) || other.member == _this.member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCreatedMemberDto;
  return Object.hash(runtimeType,_this.member);
}

@override
String toString() {
  final _this = this as AudioSiloCreatedMemberDto;
  return 'AudioSiloCreatedMemberDto(member: ${_this.member})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCreatedMemberDtoCopyWith<$Res>  {
  factory $AudioSiloCreatedMemberDtoCopyWith(AudioSiloCreatedMemberDto value, $Res Function(AudioSiloCreatedMemberDto) _then) = _$AudioSiloCreatedMemberDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloMemberDto member
});


$AudioSiloMemberDtoCopyWith<$Res> get member;

}
/// @nodoc
class _$AudioSiloCreatedMemberDtoCopyWithImpl<$Res>
    implements $AudioSiloCreatedMemberDtoCopyWith<$Res> {
  _$AudioSiloCreatedMemberDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCreatedMemberDto _self;
  final $Res Function(AudioSiloCreatedMemberDto) _then;

/// Create a copy of AudioSiloCreatedMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? member = null,}) {
  return _then(AudioSiloCreatedMemberDto(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as AudioSiloMemberDto,
  ));
}
/// Create a copy of AudioSiloCreatedMemberDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMemberDtoCopyWith<$Res> get member {
  
  return $AudioSiloMemberDtoCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloCreatedMemberDto].
extension AudioSiloCreatedMemberDtoPatterns on AudioSiloCreatedMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCreatedMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCreatedMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCreatedMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCreatedMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCreatedMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCreatedMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloMemberDto member)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCreatedMemberDto() when $default != null:
return $default(_that.member);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloMemberDto member)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCreatedMemberDto():
return $default(_that.member);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloMemberDto member)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCreatedMemberDto() when $default != null:
return $default(_that.member);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCreatedMemberDto implements AudioSiloCreatedMemberDto {
  const _AudioSiloCreatedMemberDto({required this.member});
  factory _AudioSiloCreatedMemberDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCreatedMemberDtoFromJson(json);

@override final  AudioSiloMemberDto member;

/// Create a copy of AudioSiloCreatedMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCreatedMemberDtoCopyWith<_AudioSiloCreatedMemberDto> get copyWith => __$AudioSiloCreatedMemberDtoCopyWithImpl<_AudioSiloCreatedMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCreatedMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCreatedMemberDto&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,member);
}

@override
String toString() {
    return 'AudioSiloCreatedMemberDto(member: $member)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCreatedMemberDtoCopyWith<$Res> implements $AudioSiloCreatedMemberDtoCopyWith<$Res> {
  factory _$AudioSiloCreatedMemberDtoCopyWith(_AudioSiloCreatedMemberDto value, $Res Function(_AudioSiloCreatedMemberDto) _then) = __$AudioSiloCreatedMemberDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloMemberDto member
});


@override $AudioSiloMemberDtoCopyWith<$Res> get member;

}
/// @nodoc
class __$AudioSiloCreatedMemberDtoCopyWithImpl<$Res>
    implements _$AudioSiloCreatedMemberDtoCopyWith<$Res> {
  __$AudioSiloCreatedMemberDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCreatedMemberDto _self;
  final $Res Function(_AudioSiloCreatedMemberDto) _then;

/// Create a copy of AudioSiloCreatedMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? member = null,}) {
  return _then(_AudioSiloCreatedMemberDto(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as AudioSiloMemberDto,
  ));
}

/// Create a copy of AudioSiloCreatedMemberDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMemberDtoCopyWith<$Res> get member {
  
  return $AudioSiloMemberDtoCopyWith<$Res>(_self.member, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloMemberDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get username;@JsonKey(fromJson: jsonNonEmptyString) String? get kind;@JsonKey(fromJson: jsonNonEmptyString) String? get access;@JsonKey(fromJson: jsonIntFromDynamic) int? get devices; List<AudioSiloMemberCollectionDto> get collections;@JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString) String? get lastListenedAt;
/// Create a copy of AudioSiloMemberDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMemberDtoCopyWith<AudioSiloMemberDto> get copyWith => _$AudioSiloMemberDtoCopyWithImpl<AudioSiloMemberDto>(this as AudioSiloMemberDto, _$identity);

  /// Serializes this AudioSiloMemberDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMemberDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMemberDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.devices, _this.devices) || other.devices == _this.devices)&&const DeepCollectionEquality().equals(other.collections, _this.collections)&&(identical(other.lastListenedAt, _this.lastListenedAt) || other.lastListenedAt == _this.lastListenedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMemberDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.username,_this.kind,_this.access,_this.devices,const DeepCollectionEquality().hash(_this.collections),_this.lastListenedAt);
}

@override
String toString() {
  final _this = this as AudioSiloMemberDto;
  return 'AudioSiloMemberDto(id: ${_this.id}, name: ${_this.name}, username: ${_this.username}, kind: ${_this.kind}, access: ${_this.access}, devices: ${_this.devices}, collections: ${_this.collections}, lastListenedAt: ${_this.lastListenedAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMemberDtoCopyWith<$Res>  {
  factory $AudioSiloMemberDtoCopyWith(AudioSiloMemberDto value, $Res Function(AudioSiloMemberDto) _then) = _$AudioSiloMemberDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(fromJson: jsonNonEmptyString) String? kind,@JsonKey(fromJson: jsonNonEmptyString) String? access,@JsonKey(fromJson: jsonIntFromDynamic) int? devices, List<AudioSiloMemberCollectionDto> collections,@JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString) String? lastListenedAt
});




}
/// @nodoc
class _$AudioSiloMemberDtoCopyWithImpl<$Res>
    implements $AudioSiloMemberDtoCopyWith<$Res> {
  _$AudioSiloMemberDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMemberDto _self;
  final $Res Function(AudioSiloMemberDto) _then;

/// Create a copy of AudioSiloMemberDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? username = freezed,Object? kind = freezed,Object? access = freezed,Object? devices = freezed,Object? collections = null,Object? lastListenedAt = freezed,}) {
  return _then(AudioSiloMemberDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,access: freezed == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as String?,devices: freezed == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int?,collections: null == collections ? _self.collections : collections // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMemberCollectionDto>,lastListenedAt: freezed == lastListenedAt ? _self.lastListenedAt : lastListenedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMemberDto].
extension AudioSiloMemberDtoPatterns on AudioSiloMemberDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMemberDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMemberDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMemberDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMemberDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(fromJson: jsonNonEmptyString)  String? access, @JsonKey(fromJson: jsonIntFromDynamic)  int? devices,  List<AudioSiloMemberCollectionDto> collections, @JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString)  String? lastListenedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMemberDto() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.kind,_that.access,_that.devices,_that.collections,_that.lastListenedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(fromJson: jsonNonEmptyString)  String? access, @JsonKey(fromJson: jsonIntFromDynamic)  int? devices,  List<AudioSiloMemberCollectionDto> collections, @JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString)  String? lastListenedAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberDto():
return $default(_that.id,_that.name,_that.username,_that.kind,_that.access,_that.devices,_that.collections,_that.lastListenedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? username, @JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(fromJson: jsonNonEmptyString)  String? access, @JsonKey(fromJson: jsonIntFromDynamic)  int? devices,  List<AudioSiloMemberCollectionDto> collections, @JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString)  String? lastListenedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberDto() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.kind,_that.access,_that.devices,_that.collections,_that.lastListenedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMemberDto implements AudioSiloMemberDto {
  const _AudioSiloMemberDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.username, @JsonKey(fromJson: jsonNonEmptyString) this.kind, @JsonKey(fromJson: jsonNonEmptyString) this.access, @JsonKey(fromJson: jsonIntFromDynamic) this.devices,  List<AudioSiloMemberCollectionDto> collections = const <AudioSiloMemberCollectionDto>[], @JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString) this.lastListenedAt}): _collections = collections;
  factory _AudioSiloMemberDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? username;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? kind;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? access;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? devices;
 final  List<AudioSiloMemberCollectionDto> _collections;
@override@JsonKey() List<AudioSiloMemberCollectionDto> get collections {
  if (_collections is EqualUnmodifiableListView) return _collections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collections);
}

@override@JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString) final  String? lastListenedAt;

/// Create a copy of AudioSiloMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMemberDtoCopyWith<_AudioSiloMemberDto> get copyWith => __$AudioSiloMemberDtoCopyWithImpl<_AudioSiloMemberDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMemberDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMemberDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.access, access) || other.access == access)&&(identical(other.devices, devices) || other.devices == devices)&&const DeepCollectionEquality().equals(other.collections, _collections)&&(identical(other.lastListenedAt, lastListenedAt) || other.lastListenedAt == lastListenedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,username,kind,access,devices,const DeepCollectionEquality().hash(_collections),lastListenedAt);
}

@override
String toString() {
    return 'AudioSiloMemberDto(id: $id, name: $name, username: $username, kind: $kind, access: $access, devices: $devices, collections: $collections, lastListenedAt: $lastListenedAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMemberDtoCopyWith<$Res> implements $AudioSiloMemberDtoCopyWith<$Res> {
  factory _$AudioSiloMemberDtoCopyWith(_AudioSiloMemberDto value, $Res Function(_AudioSiloMemberDto) _then) = __$AudioSiloMemberDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? username,@JsonKey(fromJson: jsonNonEmptyString) String? kind,@JsonKey(fromJson: jsonNonEmptyString) String? access,@JsonKey(fromJson: jsonIntFromDynamic) int? devices, List<AudioSiloMemberCollectionDto> collections,@JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString) String? lastListenedAt
});




}
/// @nodoc
class __$AudioSiloMemberDtoCopyWithImpl<$Res>
    implements _$AudioSiloMemberDtoCopyWith<$Res> {
  __$AudioSiloMemberDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMemberDto _self;
  final $Res Function(_AudioSiloMemberDto) _then;

/// Create a copy of AudioSiloMemberDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? username = freezed,Object? kind = freezed,Object? access = freezed,Object? devices = freezed,Object? collections = null,Object? lastListenedAt = freezed,}) {
  return _then(_AudioSiloMemberDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,access: freezed == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as String?,devices: freezed == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int?,collections: null == collections ? _self._collections : collections // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMemberCollectionDto>,lastListenedAt: freezed == lastListenedAt ? _self.lastListenedAt : lastListenedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMemberCollectionDto {

@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonIntFromDynamic) int? get items;
/// Create a copy of AudioSiloMemberCollectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMemberCollectionDtoCopyWith<AudioSiloMemberCollectionDto> get copyWith => _$AudioSiloMemberCollectionDtoCopyWithImpl<AudioSiloMemberCollectionDto>(this as AudioSiloMemberCollectionDto, _$identity);

  /// Serializes this AudioSiloMemberCollectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMemberCollectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMemberCollectionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.items, _this.items) || other.items == _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMemberCollectionDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.items);
}

@override
String toString() {
  final _this = this as AudioSiloMemberCollectionDto;
  return 'AudioSiloMemberCollectionDto(id: ${_this.id}, name: ${_this.name}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMemberCollectionDtoCopyWith<$Res>  {
  factory $AudioSiloMemberCollectionDtoCopyWith(AudioSiloMemberCollectionDto value, $Res Function(AudioSiloMemberCollectionDto) _then) = _$AudioSiloMemberCollectionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonIntFromDynamic) int? items
});




}
/// @nodoc
class _$AudioSiloMemberCollectionDtoCopyWithImpl<$Res>
    implements $AudioSiloMemberCollectionDtoCopyWith<$Res> {
  _$AudioSiloMemberCollectionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMemberCollectionDto _self;
  final $Res Function(AudioSiloMemberCollectionDto) _then;

/// Create a copy of AudioSiloMemberCollectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? items = freezed,}) {
  return _then(AudioSiloMemberCollectionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMemberCollectionDto].
extension AudioSiloMemberCollectionDtoPatterns on AudioSiloMemberCollectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMemberCollectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMemberCollectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMemberCollectionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberCollectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMemberCollectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberCollectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonIntFromDynamic)  int? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMemberCollectionDto() when $default != null:
return $default(_that.id,_that.name,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonIntFromDynamic)  int? items)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberCollectionDto():
return $default(_that.id,_that.name,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonIntFromDynamic)  int? items)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberCollectionDto() when $default != null:
return $default(_that.id,_that.name,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMemberCollectionDto implements AudioSiloMemberCollectionDto {
  const _AudioSiloMemberCollectionDto({@JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonIntFromDynamic) this.items});
  factory _AudioSiloMemberCollectionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberCollectionDtoFromJson(json);

@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? items;

/// Create a copy of AudioSiloMemberCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMemberCollectionDtoCopyWith<_AudioSiloMemberCollectionDto> get copyWith => __$AudioSiloMemberCollectionDtoCopyWithImpl<_AudioSiloMemberCollectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMemberCollectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMemberCollectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.items, items) || other.items == items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,items);
}

@override
String toString() {
    return 'AudioSiloMemberCollectionDto(id: $id, name: $name, items: $items)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMemberCollectionDtoCopyWith<$Res> implements $AudioSiloMemberCollectionDtoCopyWith<$Res> {
  factory _$AudioSiloMemberCollectionDtoCopyWith(_AudioSiloMemberCollectionDto value, $Res Function(_AudioSiloMemberCollectionDto) _then) = __$AudioSiloMemberCollectionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonIntFromDynamic) int? items
});




}
/// @nodoc
class __$AudioSiloMemberCollectionDtoCopyWithImpl<$Res>
    implements _$AudioSiloMemberCollectionDtoCopyWith<$Res> {
  __$AudioSiloMemberCollectionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMemberCollectionDto _self;
  final $Res Function(_AudioSiloMemberCollectionDto) _then;

/// Create a copy of AudioSiloMemberCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? items = freezed,}) {
  return _then(_AudioSiloMemberCollectionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMemberSessionDto {

@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? get token;@JsonKey(name: 'user') AudioSiloUserDto? get user;@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? get serverId;@JsonKey(name: 'addresses') AudioSiloAddressesDto? get addresses;
/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMemberSessionDtoCopyWith<AudioSiloMemberSessionDto> get copyWith => _$AudioSiloMemberSessionDtoCopyWithImpl<AudioSiloMemberSessionDto>(this as AudioSiloMemberSessionDto, _$identity);

  /// Serializes this AudioSiloMemberSessionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMemberSessionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMemberSessionDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.serverId, _this.serverId) || other.serverId == _this.serverId)&&(identical(other.addresses, _this.addresses) || other.addresses == _this.addresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMemberSessionDto;
  return Object.hash(runtimeType,_this.token,_this.user,_this.serverId,_this.addresses);
}

@override
String toString() {
  final _this = this as AudioSiloMemberSessionDto;
  return 'AudioSiloMemberSessionDto(token: ${_this.token}, user: ${_this.user}, serverId: ${_this.serverId}, addresses: ${_this.addresses})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMemberSessionDtoCopyWith<$Res>  {
  factory $AudioSiloMemberSessionDtoCopyWith(AudioSiloMemberSessionDto value, $Res Function(AudioSiloMemberSessionDto) _then) = _$AudioSiloMemberSessionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,@JsonKey(name: 'user') AudioSiloUserDto? user,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,@JsonKey(name: 'addresses') AudioSiloAddressesDto? addresses
});


$AudioSiloUserDtoCopyWith<$Res>? get user;$AudioSiloAddressesDtoCopyWith<$Res>? get addresses;

}
/// @nodoc
class _$AudioSiloMemberSessionDtoCopyWithImpl<$Res>
    implements $AudioSiloMemberSessionDtoCopyWith<$Res> {
  _$AudioSiloMemberSessionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMemberSessionDto _self;
  final $Res Function(AudioSiloMemberSessionDto) _then;

/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? user = freezed,Object? serverId = freezed,Object? addresses = freezed,}) {
  return _then(AudioSiloMemberSessionDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AudioSiloUserDto?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as AudioSiloAddressesDto?,
  ));
}
/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloUserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AudioSiloUserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAddressesDtoCopyWith<$Res>? get addresses {
    if (_self.addresses == null) {
    return null;
  }

  return $AudioSiloAddressesDtoCopyWith<$Res>(_self.addresses!, (value) {
    return _then(_self.copyWith(addresses: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloMemberSessionDto].
extension AudioSiloMemberSessionDtoPatterns on AudioSiloMemberSessionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMemberSessionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMemberSessionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMemberSessionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberSessionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMemberSessionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMemberSessionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'user')  AudioSiloUserDto? user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'addresses')  AudioSiloAddressesDto? addresses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMemberSessionDto() when $default != null:
return $default(_that.token,_that.user,_that.serverId,_that.addresses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'user')  AudioSiloUserDto? user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'addresses')  AudioSiloAddressesDto? addresses)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberSessionDto():
return $default(_that.token,_that.user,_that.serverId,_that.addresses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token', fromJson: jsonStringFromDynamic)  String? token, @JsonKey(name: 'user')  AudioSiloUserDto? user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic)  String? serverId, @JsonKey(name: 'addresses')  AudioSiloAddressesDto? addresses)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMemberSessionDto() when $default != null:
return $default(_that.token,_that.user,_that.serverId,_that.addresses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMemberSessionDto implements AudioSiloMemberSessionDto {
  const _AudioSiloMemberSessionDto({@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) this.token, @JsonKey(name: 'user') this.user, @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) this.serverId, @JsonKey(name: 'addresses') this.addresses});
  factory _AudioSiloMemberSessionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberSessionDtoFromJson(json);

@override@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) final  String? token;
@override@JsonKey(name: 'user') final  AudioSiloUserDto? user;
@override@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) final  String? serverId;
@override@JsonKey(name: 'addresses') final  AudioSiloAddressesDto? addresses;

/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMemberSessionDtoCopyWith<_AudioSiloMemberSessionDto> get copyWith => __$AudioSiloMemberSessionDtoCopyWithImpl<_AudioSiloMemberSessionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMemberSessionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMemberSessionDto&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user)&&(identical(other.serverId, serverId) || other.serverId == serverId)&&(identical(other.addresses, addresses) || other.addresses == addresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,user,serverId,addresses);
}

@override
String toString() {
    return 'AudioSiloMemberSessionDto(token: $token, user: $user, serverId: $serverId, addresses: $addresses)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMemberSessionDtoCopyWith<$Res> implements $AudioSiloMemberSessionDtoCopyWith<$Res> {
  factory _$AudioSiloMemberSessionDtoCopyWith(_AudioSiloMemberSessionDto value, $Res Function(_AudioSiloMemberSessionDto) _then) = __$AudioSiloMemberSessionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,@JsonKey(name: 'user') AudioSiloUserDto? user,@JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,@JsonKey(name: 'addresses') AudioSiloAddressesDto? addresses
});


@override $AudioSiloUserDtoCopyWith<$Res>? get user;@override $AudioSiloAddressesDtoCopyWith<$Res>? get addresses;

}
/// @nodoc
class __$AudioSiloMemberSessionDtoCopyWithImpl<$Res>
    implements _$AudioSiloMemberSessionDtoCopyWith<$Res> {
  __$AudioSiloMemberSessionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMemberSessionDto _self;
  final $Res Function(_AudioSiloMemberSessionDto) _then;

/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? user = freezed,Object? serverId = freezed,Object? addresses = freezed,}) {
  return _then(_AudioSiloMemberSessionDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AudioSiloUserDto?,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as String?,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as AudioSiloAddressesDto?,
  ));
}

/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloUserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AudioSiloUserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AudioSiloMemberSessionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAddressesDtoCopyWith<$Res>? get addresses {
    if (_self.addresses == null) {
    return null;
  }

  return $AudioSiloAddressesDtoCopyWith<$Res>(_self.addresses!, (value) {
    return _then(_self.copyWith(addresses: value));
  });
}
}

// dart format on
