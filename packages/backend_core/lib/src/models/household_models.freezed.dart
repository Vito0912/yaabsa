// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'household_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HouseholdSettings {

 bool get shareListening;
/// Create a copy of HouseholdSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HouseholdSettingsCopyWith<HouseholdSettings> get copyWith => _$HouseholdSettingsCopyWithImpl<HouseholdSettings>(this as HouseholdSettings, _$identity);

  /// Serializes this HouseholdSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HouseholdSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HouseholdSettings&&(identical(other.shareListening, _this.shareListening) || other.shareListening == _this.shareListening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HouseholdSettings;
  return Object.hash(runtimeType,_this.shareListening);
}

@override
String toString() {
  final _this = this as HouseholdSettings;
  return 'HouseholdSettings(shareListening: ${_this.shareListening})';
}


}

/// @nodoc
abstract mixin class $HouseholdSettingsCopyWith<$Res>  {
  factory $HouseholdSettingsCopyWith(HouseholdSettings value, $Res Function(HouseholdSettings) _then) = _$HouseholdSettingsCopyWithImpl;
@useResult
$Res call({
 bool shareListening
});




}
/// @nodoc
class _$HouseholdSettingsCopyWithImpl<$Res>
    implements $HouseholdSettingsCopyWith<$Res> {
  _$HouseholdSettingsCopyWithImpl(this._self, this._then);

  final HouseholdSettings _self;
  final $Res Function(HouseholdSettings) _then;

/// Create a copy of HouseholdSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shareListening = null,}) {
  return _then(HouseholdSettings(
shareListening: null == shareListening ? _self.shareListening : shareListening // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HouseholdSettings].
extension HouseholdSettingsPatterns on HouseholdSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HouseholdSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HouseholdSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HouseholdSettings value)  $default,){
final _that = this;
switch (_that) {
case _HouseholdSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HouseholdSettings value)?  $default,){
final _that = this;
switch (_that) {
case _HouseholdSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool shareListening)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HouseholdSettings() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool shareListening)  $default,) {final _that = this;
switch (_that) {
case _HouseholdSettings():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool shareListening)?  $default,) {final _that = this;
switch (_that) {
case _HouseholdSettings() when $default != null:
return $default(_that.shareListening);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HouseholdSettings implements HouseholdSettings {
  const _HouseholdSettings({this.shareListening = false});
  factory _HouseholdSettings.fromJson(Map<String, dynamic> json) => _$HouseholdSettingsFromJson(json);

@override@JsonKey() final  bool shareListening;

/// Create a copy of HouseholdSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HouseholdSettingsCopyWith<_HouseholdSettings> get copyWith => __$HouseholdSettingsCopyWithImpl<_HouseholdSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HouseholdSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HouseholdSettings&&(identical(other.shareListening, shareListening) || other.shareListening == shareListening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,shareListening);
}

@override
String toString() {
    return 'HouseholdSettings(shareListening: $shareListening)';
}


}

/// @nodoc
abstract mixin class _$HouseholdSettingsCopyWith<$Res> implements $HouseholdSettingsCopyWith<$Res> {
  factory _$HouseholdSettingsCopyWith(_HouseholdSettings value, $Res Function(_HouseholdSettings) _then) = __$HouseholdSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool shareListening
});




}
/// @nodoc
class __$HouseholdSettingsCopyWithImpl<$Res>
    implements _$HouseholdSettingsCopyWith<$Res> {
  __$HouseholdSettingsCopyWithImpl(this._self, this._then);

  final _HouseholdSettings _self;
  final $Res Function(_HouseholdSettings) _then;

/// Create a copy of HouseholdSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shareListening = null,}) {
  return _then(_HouseholdSettings(
shareListening: null == shareListening ? _self.shareListening : shareListening // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$HouseholdListeningEntry {

 String get userId; String get username; String? get itemId; String get title; String? get author; String get state; double get positionSeconds; double? get durationSeconds; String? get chapterTitle; int? get chapterIndex; int? get updatedAtEpochMs; CoverAsset? get cover; bool get outsideGrant;
/// Create a copy of HouseholdListeningEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HouseholdListeningEntryCopyWith<HouseholdListeningEntry> get copyWith => _$HouseholdListeningEntryCopyWithImpl<HouseholdListeningEntry>(this as HouseholdListeningEntry, _$identity);

  /// Serializes this HouseholdListeningEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HouseholdListeningEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HouseholdListeningEntry&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.positionSeconds, _this.positionSeconds) || other.positionSeconds == _this.positionSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.chapterTitle, _this.chapterTitle) || other.chapterTitle == _this.chapterTitle)&&(identical(other.chapterIndex, _this.chapterIndex) || other.chapterIndex == _this.chapterIndex)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.outsideGrant, _this.outsideGrant) || other.outsideGrant == _this.outsideGrant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HouseholdListeningEntry;
  return Object.hash(runtimeType,_this.userId,_this.username,_this.itemId,_this.title,_this.author,_this.state,_this.positionSeconds,_this.durationSeconds,_this.chapterTitle,_this.chapterIndex,_this.updatedAtEpochMs,_this.cover,_this.outsideGrant);
}

@override
String toString() {
  final _this = this as HouseholdListeningEntry;
  return 'HouseholdListeningEntry(userId: ${_this.userId}, username: ${_this.username}, itemId: ${_this.itemId}, title: ${_this.title}, author: ${_this.author}, state: ${_this.state}, positionSeconds: ${_this.positionSeconds}, durationSeconds: ${_this.durationSeconds}, chapterTitle: ${_this.chapterTitle}, chapterIndex: ${_this.chapterIndex}, updatedAtEpochMs: ${_this.updatedAtEpochMs}, cover: ${_this.cover}, outsideGrant: ${_this.outsideGrant})';
}


}

/// @nodoc
abstract mixin class $HouseholdListeningEntryCopyWith<$Res>  {
  factory $HouseholdListeningEntryCopyWith(HouseholdListeningEntry value, $Res Function(HouseholdListeningEntry) _then) = _$HouseholdListeningEntryCopyWithImpl;
@useResult
$Res call({
 String userId, String username, String? itemId, String title, String? author, String state, double positionSeconds, double? durationSeconds, String? chapterTitle, int? chapterIndex, int? updatedAtEpochMs, CoverAsset? cover, bool outsideGrant
});


$CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class _$HouseholdListeningEntryCopyWithImpl<$Res>
    implements $HouseholdListeningEntryCopyWith<$Res> {
  _$HouseholdListeningEntryCopyWithImpl(this._self, this._then);

  final HouseholdListeningEntry _self;
  final $Res Function(HouseholdListeningEntry) _then;

/// Create a copy of HouseholdListeningEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? username = null,Object? itemId = freezed,Object? title = null,Object? author = freezed,Object? state = null,Object? positionSeconds = null,Object? durationSeconds = freezed,Object? chapterTitle = freezed,Object? chapterIndex = freezed,Object? updatedAtEpochMs = freezed,Object? cover = freezed,Object? outsideGrant = null,}) {
  return _then(HouseholdListeningEntry(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,positionSeconds: null == positionSeconds ? _self.positionSeconds : positionSeconds // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,chapterTitle: freezed == chapterTitle ? _self.chapterTitle : chapterTitle // ignore: cast_nullable_to_non_nullable
as String?,chapterIndex: freezed == chapterIndex ? _self.chapterIndex : chapterIndex // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,outsideGrant: null == outsideGrant ? _self.outsideGrant : outsideGrant // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HouseholdListeningEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [HouseholdListeningEntry].
extension HouseholdListeningEntryPatterns on HouseholdListeningEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HouseholdListeningEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HouseholdListeningEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HouseholdListeningEntry value)  $default,){
final _that = this;
switch (_that) {
case _HouseholdListeningEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HouseholdListeningEntry value)?  $default,){
final _that = this;
switch (_that) {
case _HouseholdListeningEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String username,  String? itemId,  String title,  String? author,  String state,  double positionSeconds,  double? durationSeconds,  String? chapterTitle,  int? chapterIndex,  int? updatedAtEpochMs,  CoverAsset? cover,  bool outsideGrant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HouseholdListeningEntry() when $default != null:
return $default(_that.userId,_that.username,_that.itemId,_that.title,_that.author,_that.state,_that.positionSeconds,_that.durationSeconds,_that.chapterTitle,_that.chapterIndex,_that.updatedAtEpochMs,_that.cover,_that.outsideGrant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String username,  String? itemId,  String title,  String? author,  String state,  double positionSeconds,  double? durationSeconds,  String? chapterTitle,  int? chapterIndex,  int? updatedAtEpochMs,  CoverAsset? cover,  bool outsideGrant)  $default,) {final _that = this;
switch (_that) {
case _HouseholdListeningEntry():
return $default(_that.userId,_that.username,_that.itemId,_that.title,_that.author,_that.state,_that.positionSeconds,_that.durationSeconds,_that.chapterTitle,_that.chapterIndex,_that.updatedAtEpochMs,_that.cover,_that.outsideGrant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String username,  String? itemId,  String title,  String? author,  String state,  double positionSeconds,  double? durationSeconds,  String? chapterTitle,  int? chapterIndex,  int? updatedAtEpochMs,  CoverAsset? cover,  bool outsideGrant)?  $default,) {final _that = this;
switch (_that) {
case _HouseholdListeningEntry() when $default != null:
return $default(_that.userId,_that.username,_that.itemId,_that.title,_that.author,_that.state,_that.positionSeconds,_that.durationSeconds,_that.chapterTitle,_that.chapterIndex,_that.updatedAtEpochMs,_that.cover,_that.outsideGrant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HouseholdListeningEntry implements HouseholdListeningEntry {
  const _HouseholdListeningEntry({required this.userId, required this.username, this.itemId, required this.title, this.author, required this.state, this.positionSeconds = 0, this.durationSeconds, this.chapterTitle, this.chapterIndex, this.updatedAtEpochMs, this.cover, this.outsideGrant = false});
  factory _HouseholdListeningEntry.fromJson(Map<String, dynamic> json) => _$HouseholdListeningEntryFromJson(json);

@override final  String userId;
@override final  String username;
@override final  String? itemId;
@override final  String title;
@override final  String? author;
@override final  String state;
@override@JsonKey() final  double positionSeconds;
@override final  double? durationSeconds;
@override final  String? chapterTitle;
@override final  int? chapterIndex;
@override final  int? updatedAtEpochMs;
@override final  CoverAsset? cover;
@override@JsonKey() final  bool outsideGrant;

/// Create a copy of HouseholdListeningEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HouseholdListeningEntryCopyWith<_HouseholdListeningEntry> get copyWith => __$HouseholdListeningEntryCopyWithImpl<_HouseholdListeningEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HouseholdListeningEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HouseholdListeningEntry&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.state, state) || other.state == state)&&(identical(other.positionSeconds, positionSeconds) || other.positionSeconds == positionSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.chapterTitle, chapterTitle) || other.chapterTitle == chapterTitle)&&(identical(other.chapterIndex, chapterIndex) || other.chapterIndex == chapterIndex)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.outsideGrant, outsideGrant) || other.outsideGrant == outsideGrant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,username,itemId,title,author,state,positionSeconds,durationSeconds,chapterTitle,chapterIndex,updatedAtEpochMs,cover,outsideGrant);
}

@override
String toString() {
    return 'HouseholdListeningEntry(userId: $userId, username: $username, itemId: $itemId, title: $title, author: $author, state: $state, positionSeconds: $positionSeconds, durationSeconds: $durationSeconds, chapterTitle: $chapterTitle, chapterIndex: $chapterIndex, updatedAtEpochMs: $updatedAtEpochMs, cover: $cover, outsideGrant: $outsideGrant)';
}


}

/// @nodoc
abstract mixin class _$HouseholdListeningEntryCopyWith<$Res> implements $HouseholdListeningEntryCopyWith<$Res> {
  factory _$HouseholdListeningEntryCopyWith(_HouseholdListeningEntry value, $Res Function(_HouseholdListeningEntry) _then) = __$HouseholdListeningEntryCopyWithImpl;
@override @useResult
$Res call({
 String userId, String username, String? itemId, String title, String? author, String state, double positionSeconds, double? durationSeconds, String? chapterTitle, int? chapterIndex, int? updatedAtEpochMs, CoverAsset? cover, bool outsideGrant
});


@override $CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class __$HouseholdListeningEntryCopyWithImpl<$Res>
    implements _$HouseholdListeningEntryCopyWith<$Res> {
  __$HouseholdListeningEntryCopyWithImpl(this._self, this._then);

  final _HouseholdListeningEntry _self;
  final $Res Function(_HouseholdListeningEntry) _then;

/// Create a copy of HouseholdListeningEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? username = null,Object? itemId = freezed,Object? title = null,Object? author = freezed,Object? state = null,Object? positionSeconds = null,Object? durationSeconds = freezed,Object? chapterTitle = freezed,Object? chapterIndex = freezed,Object? updatedAtEpochMs = freezed,Object? cover = freezed,Object? outsideGrant = null,}) {
  return _then(_HouseholdListeningEntry(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,positionSeconds: null == positionSeconds ? _self.positionSeconds : positionSeconds // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,chapterTitle: freezed == chapterTitle ? _self.chapterTitle : chapterTitle // ignore: cast_nullable_to_non_nullable
as String?,chapterIndex: freezed == chapterIndex ? _self.chapterIndex : chapterIndex // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,outsideGrant: null == outsideGrant ? _self.outsideGrant : outsideGrant // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HouseholdListeningEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$HouseholdListeningOverview {

 bool get sharing; List<HouseholdListeningEntry> get entries;
/// Create a copy of HouseholdListeningOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HouseholdListeningOverviewCopyWith<HouseholdListeningOverview> get copyWith => _$HouseholdListeningOverviewCopyWithImpl<HouseholdListeningOverview>(this as HouseholdListeningOverview, _$identity);

  /// Serializes this HouseholdListeningOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HouseholdListeningOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HouseholdListeningOverview&&(identical(other.sharing, _this.sharing) || other.sharing == _this.sharing)&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HouseholdListeningOverview;
  return Object.hash(runtimeType,_this.sharing,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as HouseholdListeningOverview;
  return 'HouseholdListeningOverview(sharing: ${_this.sharing}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $HouseholdListeningOverviewCopyWith<$Res>  {
  factory $HouseholdListeningOverviewCopyWith(HouseholdListeningOverview value, $Res Function(HouseholdListeningOverview) _then) = _$HouseholdListeningOverviewCopyWithImpl;
@useResult
$Res call({
 bool sharing, List<HouseholdListeningEntry> entries
});




}
/// @nodoc
class _$HouseholdListeningOverviewCopyWithImpl<$Res>
    implements $HouseholdListeningOverviewCopyWith<$Res> {
  _$HouseholdListeningOverviewCopyWithImpl(this._self, this._then);

  final HouseholdListeningOverview _self;
  final $Res Function(HouseholdListeningOverview) _then;

/// Create a copy of HouseholdListeningOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sharing = null,Object? entries = null,}) {
  return _then(HouseholdListeningOverview(
sharing: null == sharing ? _self.sharing : sharing // ignore: cast_nullable_to_non_nullable
as bool,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<HouseholdListeningEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [HouseholdListeningOverview].
extension HouseholdListeningOverviewPatterns on HouseholdListeningOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HouseholdListeningOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HouseholdListeningOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HouseholdListeningOverview value)  $default,){
final _that = this;
switch (_that) {
case _HouseholdListeningOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HouseholdListeningOverview value)?  $default,){
final _that = this;
switch (_that) {
case _HouseholdListeningOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool sharing,  List<HouseholdListeningEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HouseholdListeningOverview() when $default != null:
return $default(_that.sharing,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool sharing,  List<HouseholdListeningEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _HouseholdListeningOverview():
return $default(_that.sharing,_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool sharing,  List<HouseholdListeningEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _HouseholdListeningOverview() when $default != null:
return $default(_that.sharing,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HouseholdListeningOverview implements HouseholdListeningOverview {
  const _HouseholdListeningOverview({this.sharing = false,  List<HouseholdListeningEntry> entries = const <HouseholdListeningEntry>[]}): _entries = entries;
  factory _HouseholdListeningOverview.fromJson(Map<String, dynamic> json) => _$HouseholdListeningOverviewFromJson(json);

@override@JsonKey() final  bool sharing;
 final  List<HouseholdListeningEntry> _entries;
@override@JsonKey() List<HouseholdListeningEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of HouseholdListeningOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HouseholdListeningOverviewCopyWith<_HouseholdListeningOverview> get copyWith => __$HouseholdListeningOverviewCopyWithImpl<_HouseholdListeningOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HouseholdListeningOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HouseholdListeningOverview&&(identical(other.sharing, sharing) || other.sharing == sharing)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sharing,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'HouseholdListeningOverview(sharing: $sharing, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$HouseholdListeningOverviewCopyWith<$Res> implements $HouseholdListeningOverviewCopyWith<$Res> {
  factory _$HouseholdListeningOverviewCopyWith(_HouseholdListeningOverview value, $Res Function(_HouseholdListeningOverview) _then) = __$HouseholdListeningOverviewCopyWithImpl;
@override @useResult
$Res call({
 bool sharing, List<HouseholdListeningEntry> entries
});




}
/// @nodoc
class __$HouseholdListeningOverviewCopyWithImpl<$Res>
    implements _$HouseholdListeningOverviewCopyWith<$Res> {
  __$HouseholdListeningOverviewCopyWithImpl(this._self, this._then);

  final _HouseholdListeningOverview _self;
  final $Res Function(_HouseholdListeningOverview) _then;

/// Create a copy of HouseholdListeningOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sharing = null,Object? entries = null,}) {
  return _then(_HouseholdListeningOverview(
sharing: null == sharing ? _self.sharing : sharing // ignore: cast_nullable_to_non_nullable
as bool,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<HouseholdListeningEntry>,
  ));
}


}


/// @nodoc
mixin _$HouseholdMember {

 String get id; String get name; String get kind; String get access; bool get disabled; List<String> get sharedCollectionIds; int? get lastListenedAtEpochMs;
/// Create a copy of HouseholdMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HouseholdMemberCopyWith<HouseholdMember> get copyWith => _$HouseholdMemberCopyWithImpl<HouseholdMember>(this as HouseholdMember, _$identity);

  /// Serializes this HouseholdMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HouseholdMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HouseholdMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.disabled, _this.disabled) || other.disabled == _this.disabled)&&const DeepCollectionEquality().equals(other.sharedCollectionIds, _this.sharedCollectionIds)&&(identical(other.lastListenedAtEpochMs, _this.lastListenedAtEpochMs) || other.lastListenedAtEpochMs == _this.lastListenedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HouseholdMember;
  return Object.hash(runtimeType,_this.id,_this.name,_this.kind,_this.access,_this.disabled,const DeepCollectionEquality().hash(_this.sharedCollectionIds),_this.lastListenedAtEpochMs);
}

@override
String toString() {
  final _this = this as HouseholdMember;
  return 'HouseholdMember(id: ${_this.id}, name: ${_this.name}, kind: ${_this.kind}, access: ${_this.access}, disabled: ${_this.disabled}, sharedCollectionIds: ${_this.sharedCollectionIds}, lastListenedAtEpochMs: ${_this.lastListenedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $HouseholdMemberCopyWith<$Res>  {
  factory $HouseholdMemberCopyWith(HouseholdMember value, $Res Function(HouseholdMember) _then) = _$HouseholdMemberCopyWithImpl;
@useResult
$Res call({
 String id, String name, String kind, String access, bool disabled, List<String> sharedCollectionIds, int? lastListenedAtEpochMs
});




}
/// @nodoc
class _$HouseholdMemberCopyWithImpl<$Res>
    implements $HouseholdMemberCopyWith<$Res> {
  _$HouseholdMemberCopyWithImpl(this._self, this._then);

  final HouseholdMember _self;
  final $Res Function(HouseholdMember) _then;

/// Create a copy of HouseholdMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? access = null,Object? disabled = null,Object? sharedCollectionIds = null,Object? lastListenedAtEpochMs = freezed,}) {
  return _then(HouseholdMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as String,disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,sharedCollectionIds: null == sharedCollectionIds ? _self.sharedCollectionIds : sharedCollectionIds // ignore: cast_nullable_to_non_nullable
as List<String>,lastListenedAtEpochMs: freezed == lastListenedAtEpochMs ? _self.lastListenedAtEpochMs : lastListenedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HouseholdMember].
extension HouseholdMemberPatterns on HouseholdMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HouseholdMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HouseholdMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HouseholdMember value)  $default,){
final _that = this;
switch (_that) {
case _HouseholdMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HouseholdMember value)?  $default,){
final _that = this;
switch (_that) {
case _HouseholdMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String kind,  String access,  bool disabled,  List<String> sharedCollectionIds,  int? lastListenedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HouseholdMember() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.access,_that.disabled,_that.sharedCollectionIds,_that.lastListenedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String kind,  String access,  bool disabled,  List<String> sharedCollectionIds,  int? lastListenedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _HouseholdMember():
return $default(_that.id,_that.name,_that.kind,_that.access,_that.disabled,_that.sharedCollectionIds,_that.lastListenedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String kind,  String access,  bool disabled,  List<String> sharedCollectionIds,  int? lastListenedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _HouseholdMember() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.access,_that.disabled,_that.sharedCollectionIds,_that.lastListenedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HouseholdMember implements HouseholdMember {
  const _HouseholdMember({required this.id, required this.name, required this.kind, required this.access, this.disabled = false,  List<String> sharedCollectionIds = const <String>[], this.lastListenedAtEpochMs}): _sharedCollectionIds = sharedCollectionIds;
  factory _HouseholdMember.fromJson(Map<String, dynamic> json) => _$HouseholdMemberFromJson(json);

@override final  String id;
@override final  String name;
@override final  String kind;
@override final  String access;
@override@JsonKey() final  bool disabled;
 final  List<String> _sharedCollectionIds;
@override@JsonKey() List<String> get sharedCollectionIds {
  if (_sharedCollectionIds is EqualUnmodifiableListView) return _sharedCollectionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sharedCollectionIds);
}

@override final  int? lastListenedAtEpochMs;

/// Create a copy of HouseholdMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HouseholdMemberCopyWith<_HouseholdMember> get copyWith => __$HouseholdMemberCopyWithImpl<_HouseholdMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HouseholdMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HouseholdMember&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.access, access) || other.access == access)&&(identical(other.disabled, disabled) || other.disabled == disabled)&&const DeepCollectionEquality().equals(other.sharedCollectionIds, _sharedCollectionIds)&&(identical(other.lastListenedAtEpochMs, lastListenedAtEpochMs) || other.lastListenedAtEpochMs == lastListenedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,kind,access,disabled,const DeepCollectionEquality().hash(_sharedCollectionIds),lastListenedAtEpochMs);
}

@override
String toString() {
    return 'HouseholdMember(id: $id, name: $name, kind: $kind, access: $access, disabled: $disabled, sharedCollectionIds: $sharedCollectionIds, lastListenedAtEpochMs: $lastListenedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$HouseholdMemberCopyWith<$Res> implements $HouseholdMemberCopyWith<$Res> {
  factory _$HouseholdMemberCopyWith(_HouseholdMember value, $Res Function(_HouseholdMember) _then) = __$HouseholdMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String kind, String access, bool disabled, List<String> sharedCollectionIds, int? lastListenedAtEpochMs
});




}
/// @nodoc
class __$HouseholdMemberCopyWithImpl<$Res>
    implements _$HouseholdMemberCopyWith<$Res> {
  __$HouseholdMemberCopyWithImpl(this._self, this._then);

  final _HouseholdMember _self;
  final $Res Function(_HouseholdMember) _then;

/// Create a copy of HouseholdMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? access = null,Object? disabled = null,Object? sharedCollectionIds = null,Object? lastListenedAtEpochMs = freezed,}) {
  return _then(_HouseholdMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as String,disabled: null == disabled ? _self.disabled : disabled // ignore: cast_nullable_to_non_nullable
as bool,sharedCollectionIds: null == sharedCollectionIds ? _self._sharedCollectionIds : sharedCollectionIds // ignore: cast_nullable_to_non_nullable
as List<String>,lastListenedAtEpochMs: freezed == lastListenedAtEpochMs ? _self.lastListenedAtEpochMs : lastListenedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$HouseholdMembersOverview {

 bool get allowed; String? get reason; int? get maxMembers; List<HouseholdMember> get members;
/// Create a copy of HouseholdMembersOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HouseholdMembersOverviewCopyWith<HouseholdMembersOverview> get copyWith => _$HouseholdMembersOverviewCopyWithImpl<HouseholdMembersOverview>(this as HouseholdMembersOverview, _$identity);

  /// Serializes this HouseholdMembersOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HouseholdMembersOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HouseholdMembersOverview&&(identical(other.allowed, _this.allowed) || other.allowed == _this.allowed)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.maxMembers, _this.maxMembers) || other.maxMembers == _this.maxMembers)&&const DeepCollectionEquality().equals(other.members, _this.members));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HouseholdMembersOverview;
  return Object.hash(runtimeType,_this.allowed,_this.reason,_this.maxMembers,const DeepCollectionEquality().hash(_this.members));
}

@override
String toString() {
  final _this = this as HouseholdMembersOverview;
  return 'HouseholdMembersOverview(allowed: ${_this.allowed}, reason: ${_this.reason}, maxMembers: ${_this.maxMembers}, members: ${_this.members})';
}


}

/// @nodoc
abstract mixin class $HouseholdMembersOverviewCopyWith<$Res>  {
  factory $HouseholdMembersOverviewCopyWith(HouseholdMembersOverview value, $Res Function(HouseholdMembersOverview) _then) = _$HouseholdMembersOverviewCopyWithImpl;
@useResult
$Res call({
 bool allowed, String? reason, int? maxMembers, List<HouseholdMember> members
});




}
/// @nodoc
class _$HouseholdMembersOverviewCopyWithImpl<$Res>
    implements $HouseholdMembersOverviewCopyWith<$Res> {
  _$HouseholdMembersOverviewCopyWithImpl(this._self, this._then);

  final HouseholdMembersOverview _self;
  final $Res Function(HouseholdMembersOverview) _then;

/// Create a copy of HouseholdMembersOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allowed = null,Object? reason = freezed,Object? maxMembers = freezed,Object? members = null,}) {
  return _then(HouseholdMembersOverview(
allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,maxMembers: freezed == maxMembers ? _self.maxMembers : maxMembers // ignore: cast_nullable_to_non_nullable
as int?,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<HouseholdMember>,
  ));
}

}


/// Adds pattern-matching-related methods to [HouseholdMembersOverview].
extension HouseholdMembersOverviewPatterns on HouseholdMembersOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HouseholdMembersOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HouseholdMembersOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HouseholdMembersOverview value)  $default,){
final _that = this;
switch (_that) {
case _HouseholdMembersOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HouseholdMembersOverview value)?  $default,){
final _that = this;
switch (_that) {
case _HouseholdMembersOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool allowed,  String? reason,  int? maxMembers,  List<HouseholdMember> members)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HouseholdMembersOverview() when $default != null:
return $default(_that.allowed,_that.reason,_that.maxMembers,_that.members);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool allowed,  String? reason,  int? maxMembers,  List<HouseholdMember> members)  $default,) {final _that = this;
switch (_that) {
case _HouseholdMembersOverview():
return $default(_that.allowed,_that.reason,_that.maxMembers,_that.members);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool allowed,  String? reason,  int? maxMembers,  List<HouseholdMember> members)?  $default,) {final _that = this;
switch (_that) {
case _HouseholdMembersOverview() when $default != null:
return $default(_that.allowed,_that.reason,_that.maxMembers,_that.members);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HouseholdMembersOverview implements HouseholdMembersOverview {
  const _HouseholdMembersOverview({this.allowed = false, this.reason, this.maxMembers,  List<HouseholdMember> members = const <HouseholdMember>[]}): _members = members;
  factory _HouseholdMembersOverview.fromJson(Map<String, dynamic> json) => _$HouseholdMembersOverviewFromJson(json);

@override@JsonKey() final  bool allowed;
@override final  String? reason;
@override final  int? maxMembers;
 final  List<HouseholdMember> _members;
@override@JsonKey() List<HouseholdMember> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of HouseholdMembersOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HouseholdMembersOverviewCopyWith<_HouseholdMembersOverview> get copyWith => __$HouseholdMembersOverviewCopyWithImpl<_HouseholdMembersOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HouseholdMembersOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HouseholdMembersOverview&&(identical(other.allowed, allowed) || other.allowed == allowed)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.maxMembers, maxMembers) || other.maxMembers == maxMembers)&&const DeepCollectionEquality().equals(other.members, _members));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,allowed,reason,maxMembers,const DeepCollectionEquality().hash(_members));
}

@override
String toString() {
    return 'HouseholdMembersOverview(allowed: $allowed, reason: $reason, maxMembers: $maxMembers, members: $members)';
}


}

/// @nodoc
abstract mixin class _$HouseholdMembersOverviewCopyWith<$Res> implements $HouseholdMembersOverviewCopyWith<$Res> {
  factory _$HouseholdMembersOverviewCopyWith(_HouseholdMembersOverview value, $Res Function(_HouseholdMembersOverview) _then) = __$HouseholdMembersOverviewCopyWithImpl;
@override @useResult
$Res call({
 bool allowed, String? reason, int? maxMembers, List<HouseholdMember> members
});




}
/// @nodoc
class __$HouseholdMembersOverviewCopyWithImpl<$Res>
    implements _$HouseholdMembersOverviewCopyWith<$Res> {
  __$HouseholdMembersOverviewCopyWithImpl(this._self, this._then);

  final _HouseholdMembersOverview _self;
  final $Res Function(_HouseholdMembersOverview) _then;

/// Create a copy of HouseholdMembersOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allowed = null,Object? reason = freezed,Object? maxMembers = freezed,Object? members = null,}) {
  return _then(_HouseholdMembersOverview(
allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,maxMembers: freezed == maxMembers ? _self.maxMembers : maxMembers // ignore: cast_nullable_to_non_nullable
as int?,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<HouseholdMember>,
  ));
}


}

// dart format on
