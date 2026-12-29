// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmark_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MediaBookmark {

 String? get id; String get itemId; double get timeSeconds; String get title; String? get label; String? get clientId; int? get createdAtEpochMs; bool get supportsLabels; bool get supportsOfflineMutations;
/// Create a copy of MediaBookmark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaBookmarkCopyWith<MediaBookmark> get copyWith => _$MediaBookmarkCopyWithImpl<MediaBookmark>(this as MediaBookmark, _$identity);

  /// Serializes this MediaBookmark to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaBookmark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaBookmark&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.timeSeconds, _this.timeSeconds) || other.timeSeconds == _this.timeSeconds)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.supportsLabels, _this.supportsLabels) || other.supportsLabels == _this.supportsLabels)&&(identical(other.supportsOfflineMutations, _this.supportsOfflineMutations) || other.supportsOfflineMutations == _this.supportsOfflineMutations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaBookmark;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.timeSeconds,_this.title,_this.label,_this.clientId,_this.createdAtEpochMs,_this.supportsLabels,_this.supportsOfflineMutations);
}

@override
String toString() {
  final _this = this as MediaBookmark;
  return 'MediaBookmark(id: ${_this.id}, itemId: ${_this.itemId}, timeSeconds: ${_this.timeSeconds}, title: ${_this.title}, label: ${_this.label}, clientId: ${_this.clientId}, createdAtEpochMs: ${_this.createdAtEpochMs}, supportsLabels: ${_this.supportsLabels}, supportsOfflineMutations: ${_this.supportsOfflineMutations})';
}


}

/// @nodoc
abstract mixin class $MediaBookmarkCopyWith<$Res>  {
  factory $MediaBookmarkCopyWith(MediaBookmark value, $Res Function(MediaBookmark) _then) = _$MediaBookmarkCopyWithImpl;
@useResult
$Res call({
 String? id, String itemId, double timeSeconds, String title, String? label, String? clientId, int? createdAtEpochMs, bool supportsLabels, bool supportsOfflineMutations
});




}
/// @nodoc
class _$MediaBookmarkCopyWithImpl<$Res>
    implements $MediaBookmarkCopyWith<$Res> {
  _$MediaBookmarkCopyWithImpl(this._self, this._then);

  final MediaBookmark _self;
  final $Res Function(MediaBookmark) _then;

/// Create a copy of MediaBookmark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? itemId = null,Object? timeSeconds = null,Object? title = null,Object? label = freezed,Object? clientId = freezed,Object? createdAtEpochMs = freezed,Object? supportsLabels = null,Object? supportsOfflineMutations = null,}) {
  return _then(MediaBookmark(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,timeSeconds: null == timeSeconds ? _self.timeSeconds : timeSeconds // ignore: cast_nullable_to_non_nullable
as double,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,supportsLabels: null == supportsLabels ? _self.supportsLabels : supportsLabels // ignore: cast_nullable_to_non_nullable
as bool,supportsOfflineMutations: null == supportsOfflineMutations ? _self.supportsOfflineMutations : supportsOfflineMutations // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaBookmark].
extension MediaBookmarkPatterns on MediaBookmark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaBookmark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaBookmark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaBookmark value)  $default,){
final _that = this;
switch (_that) {
case _MediaBookmark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaBookmark value)?  $default,){
final _that = this;
switch (_that) {
case _MediaBookmark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String itemId,  double timeSeconds,  String title,  String? label,  String? clientId,  int? createdAtEpochMs,  bool supportsLabels,  bool supportsOfflineMutations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaBookmark() when $default != null:
return $default(_that.id,_that.itemId,_that.timeSeconds,_that.title,_that.label,_that.clientId,_that.createdAtEpochMs,_that.supportsLabels,_that.supportsOfflineMutations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String itemId,  double timeSeconds,  String title,  String? label,  String? clientId,  int? createdAtEpochMs,  bool supportsLabels,  bool supportsOfflineMutations)  $default,) {final _that = this;
switch (_that) {
case _MediaBookmark():
return $default(_that.id,_that.itemId,_that.timeSeconds,_that.title,_that.label,_that.clientId,_that.createdAtEpochMs,_that.supportsLabels,_that.supportsOfflineMutations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String itemId,  double timeSeconds,  String title,  String? label,  String? clientId,  int? createdAtEpochMs,  bool supportsLabels,  bool supportsOfflineMutations)?  $default,) {final _that = this;
switch (_that) {
case _MediaBookmark() when $default != null:
return $default(_that.id,_that.itemId,_that.timeSeconds,_that.title,_that.label,_that.clientId,_that.createdAtEpochMs,_that.supportsLabels,_that.supportsOfflineMutations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaBookmark implements MediaBookmark {
  const _MediaBookmark({this.id, required this.itemId, required this.timeSeconds, required this.title, this.label, this.clientId, this.createdAtEpochMs, this.supportsLabels = true, this.supportsOfflineMutations = true});
  factory _MediaBookmark.fromJson(Map<String, dynamic> json) => _$MediaBookmarkFromJson(json);

@override final  String? id;
@override final  String itemId;
@override final  double timeSeconds;
@override final  String title;
@override final  String? label;
@override final  String? clientId;
@override final  int? createdAtEpochMs;
@override@JsonKey() final  bool supportsLabels;
@override@JsonKey() final  bool supportsOfflineMutations;

/// Create a copy of MediaBookmark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaBookmarkCopyWith<_MediaBookmark> get copyWith => __$MediaBookmarkCopyWithImpl<_MediaBookmark>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaBookmarkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaBookmark&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.timeSeconds, timeSeconds) || other.timeSeconds == timeSeconds)&&(identical(other.title, title) || other.title == title)&&(identical(other.label, label) || other.label == label)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.supportsLabels, supportsLabels) || other.supportsLabels == supportsLabels)&&(identical(other.supportsOfflineMutations, supportsOfflineMutations) || other.supportsOfflineMutations == supportsOfflineMutations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,timeSeconds,title,label,clientId,createdAtEpochMs,supportsLabels,supportsOfflineMutations);
}

@override
String toString() {
    return 'MediaBookmark(id: $id, itemId: $itemId, timeSeconds: $timeSeconds, title: $title, label: $label, clientId: $clientId, createdAtEpochMs: $createdAtEpochMs, supportsLabels: $supportsLabels, supportsOfflineMutations: $supportsOfflineMutations)';
}


}

/// @nodoc
abstract mixin class _$MediaBookmarkCopyWith<$Res> implements $MediaBookmarkCopyWith<$Res> {
  factory _$MediaBookmarkCopyWith(_MediaBookmark value, $Res Function(_MediaBookmark) _then) = __$MediaBookmarkCopyWithImpl;
@override @useResult
$Res call({
 String? id, String itemId, double timeSeconds, String title, String? label, String? clientId, int? createdAtEpochMs, bool supportsLabels, bool supportsOfflineMutations
});




}
/// @nodoc
class __$MediaBookmarkCopyWithImpl<$Res>
    implements _$MediaBookmarkCopyWith<$Res> {
  __$MediaBookmarkCopyWithImpl(this._self, this._then);

  final _MediaBookmark _self;
  final $Res Function(_MediaBookmark) _then;

/// Create a copy of MediaBookmark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? itemId = null,Object? timeSeconds = null,Object? title = null,Object? label = freezed,Object? clientId = freezed,Object? createdAtEpochMs = freezed,Object? supportsLabels = null,Object? supportsOfflineMutations = null,}) {
  return _then(_MediaBookmark(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,timeSeconds: null == timeSeconds ? _self.timeSeconds : timeSeconds // ignore: cast_nullable_to_non_nullable
as double,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,supportsLabels: null == supportsLabels ? _self.supportsLabels : supportsLabels // ignore: cast_nullable_to_non_nullable
as bool,supportsOfflineMutations: null == supportsOfflineMutations ? _self.supportsOfflineMutations : supportsOfflineMutations // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
