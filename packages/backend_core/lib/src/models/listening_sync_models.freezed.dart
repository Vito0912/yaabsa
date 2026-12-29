// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listening_sync_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListeningSyncEvent {

 String get id; String get kind; String get itemId; double? get fromPositionSeconds; double? get toPositionSeconds; double? get durationSeconds; double? get playbackSpeed; String? get startedAtIso; String? get endedAtIso; String? get atIso; String? get startReason; int? get baseVersion;
/// Create a copy of ListeningSyncEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningSyncEventCopyWith<ListeningSyncEvent> get copyWith => _$ListeningSyncEventCopyWithImpl<ListeningSyncEvent>(this as ListeningSyncEvent, _$identity);

  /// Serializes this ListeningSyncEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningSyncEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningSyncEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.fromPositionSeconds, _this.fromPositionSeconds) || other.fromPositionSeconds == _this.fromPositionSeconds)&&(identical(other.toPositionSeconds, _this.toPositionSeconds) || other.toPositionSeconds == _this.toPositionSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.playbackSpeed, _this.playbackSpeed) || other.playbackSpeed == _this.playbackSpeed)&&(identical(other.startedAtIso, _this.startedAtIso) || other.startedAtIso == _this.startedAtIso)&&(identical(other.endedAtIso, _this.endedAtIso) || other.endedAtIso == _this.endedAtIso)&&(identical(other.atIso, _this.atIso) || other.atIso == _this.atIso)&&(identical(other.startReason, _this.startReason) || other.startReason == _this.startReason)&&(identical(other.baseVersion, _this.baseVersion) || other.baseVersion == _this.baseVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningSyncEvent;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.itemId,_this.fromPositionSeconds,_this.toPositionSeconds,_this.durationSeconds,_this.playbackSpeed,_this.startedAtIso,_this.endedAtIso,_this.atIso,_this.startReason,_this.baseVersion);
}

@override
String toString() {
  final _this = this as ListeningSyncEvent;
  return 'ListeningSyncEvent(id: ${_this.id}, kind: ${_this.kind}, itemId: ${_this.itemId}, fromPositionSeconds: ${_this.fromPositionSeconds}, toPositionSeconds: ${_this.toPositionSeconds}, durationSeconds: ${_this.durationSeconds}, playbackSpeed: ${_this.playbackSpeed}, startedAtIso: ${_this.startedAtIso}, endedAtIso: ${_this.endedAtIso}, atIso: ${_this.atIso}, startReason: ${_this.startReason}, baseVersion: ${_this.baseVersion})';
}


}

/// @nodoc
abstract mixin class $ListeningSyncEventCopyWith<$Res>  {
  factory $ListeningSyncEventCopyWith(ListeningSyncEvent value, $Res Function(ListeningSyncEvent) _then) = _$ListeningSyncEventCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String itemId, double? fromPositionSeconds, double? toPositionSeconds, double? durationSeconds, double? playbackSpeed, String? startedAtIso, String? endedAtIso, String? atIso, String? startReason, int? baseVersion
});




}
/// @nodoc
class _$ListeningSyncEventCopyWithImpl<$Res>
    implements $ListeningSyncEventCopyWith<$Res> {
  _$ListeningSyncEventCopyWithImpl(this._self, this._then);

  final ListeningSyncEvent _self;
  final $Res Function(ListeningSyncEvent) _then;

/// Create a copy of ListeningSyncEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? itemId = null,Object? fromPositionSeconds = freezed,Object? toPositionSeconds = freezed,Object? durationSeconds = freezed,Object? playbackSpeed = freezed,Object? startedAtIso = freezed,Object? endedAtIso = freezed,Object? atIso = freezed,Object? startReason = freezed,Object? baseVersion = freezed,}) {
  return _then(ListeningSyncEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,fromPositionSeconds: freezed == fromPositionSeconds ? _self.fromPositionSeconds : fromPositionSeconds // ignore: cast_nullable_to_non_nullable
as double?,toPositionSeconds: freezed == toPositionSeconds ? _self.toPositionSeconds : toPositionSeconds // ignore: cast_nullable_to_non_nullable
as double?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,playbackSpeed: freezed == playbackSpeed ? _self.playbackSpeed : playbackSpeed // ignore: cast_nullable_to_non_nullable
as double?,startedAtIso: freezed == startedAtIso ? _self.startedAtIso : startedAtIso // ignore: cast_nullable_to_non_nullable
as String?,endedAtIso: freezed == endedAtIso ? _self.endedAtIso : endedAtIso // ignore: cast_nullable_to_non_nullable
as String?,atIso: freezed == atIso ? _self.atIso : atIso // ignore: cast_nullable_to_non_nullable
as String?,startReason: freezed == startReason ? _self.startReason : startReason // ignore: cast_nullable_to_non_nullable
as String?,baseVersion: freezed == baseVersion ? _self.baseVersion : baseVersion // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningSyncEvent].
extension ListeningSyncEventPatterns on ListeningSyncEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningSyncEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningSyncEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningSyncEvent value)  $default,){
final _that = this;
switch (_that) {
case _ListeningSyncEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningSyncEvent value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningSyncEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String itemId,  double? fromPositionSeconds,  double? toPositionSeconds,  double? durationSeconds,  double? playbackSpeed,  String? startedAtIso,  String? endedAtIso,  String? atIso,  String? startReason,  int? baseVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningSyncEvent() when $default != null:
return $default(_that.id,_that.kind,_that.itemId,_that.fromPositionSeconds,_that.toPositionSeconds,_that.durationSeconds,_that.playbackSpeed,_that.startedAtIso,_that.endedAtIso,_that.atIso,_that.startReason,_that.baseVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String itemId,  double? fromPositionSeconds,  double? toPositionSeconds,  double? durationSeconds,  double? playbackSpeed,  String? startedAtIso,  String? endedAtIso,  String? atIso,  String? startReason,  int? baseVersion)  $default,) {final _that = this;
switch (_that) {
case _ListeningSyncEvent():
return $default(_that.id,_that.kind,_that.itemId,_that.fromPositionSeconds,_that.toPositionSeconds,_that.durationSeconds,_that.playbackSpeed,_that.startedAtIso,_that.endedAtIso,_that.atIso,_that.startReason,_that.baseVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String itemId,  double? fromPositionSeconds,  double? toPositionSeconds,  double? durationSeconds,  double? playbackSpeed,  String? startedAtIso,  String? endedAtIso,  String? atIso,  String? startReason,  int? baseVersion)?  $default,) {final _that = this;
switch (_that) {
case _ListeningSyncEvent() when $default != null:
return $default(_that.id,_that.kind,_that.itemId,_that.fromPositionSeconds,_that.toPositionSeconds,_that.durationSeconds,_that.playbackSpeed,_that.startedAtIso,_that.endedAtIso,_that.atIso,_that.startReason,_that.baseVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningSyncEvent implements ListeningSyncEvent {
  const _ListeningSyncEvent({required this.id, required this.kind, required this.itemId, this.fromPositionSeconds, this.toPositionSeconds, this.durationSeconds, this.playbackSpeed, this.startedAtIso, this.endedAtIso, this.atIso, this.startReason, this.baseVersion});
  factory _ListeningSyncEvent.fromJson(Map<String, dynamic> json) => _$ListeningSyncEventFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String itemId;
@override final  double? fromPositionSeconds;
@override final  double? toPositionSeconds;
@override final  double? durationSeconds;
@override final  double? playbackSpeed;
@override final  String? startedAtIso;
@override final  String? endedAtIso;
@override final  String? atIso;
@override final  String? startReason;
@override final  int? baseVersion;

/// Create a copy of ListeningSyncEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningSyncEventCopyWith<_ListeningSyncEvent> get copyWith => __$ListeningSyncEventCopyWithImpl<_ListeningSyncEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningSyncEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningSyncEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.fromPositionSeconds, fromPositionSeconds) || other.fromPositionSeconds == fromPositionSeconds)&&(identical(other.toPositionSeconds, toPositionSeconds) || other.toPositionSeconds == toPositionSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.playbackSpeed, playbackSpeed) || other.playbackSpeed == playbackSpeed)&&(identical(other.startedAtIso, startedAtIso) || other.startedAtIso == startedAtIso)&&(identical(other.endedAtIso, endedAtIso) || other.endedAtIso == endedAtIso)&&(identical(other.atIso, atIso) || other.atIso == atIso)&&(identical(other.startReason, startReason) || other.startReason == startReason)&&(identical(other.baseVersion, baseVersion) || other.baseVersion == baseVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,itemId,fromPositionSeconds,toPositionSeconds,durationSeconds,playbackSpeed,startedAtIso,endedAtIso,atIso,startReason,baseVersion);
}

@override
String toString() {
    return 'ListeningSyncEvent(id: $id, kind: $kind, itemId: $itemId, fromPositionSeconds: $fromPositionSeconds, toPositionSeconds: $toPositionSeconds, durationSeconds: $durationSeconds, playbackSpeed: $playbackSpeed, startedAtIso: $startedAtIso, endedAtIso: $endedAtIso, atIso: $atIso, startReason: $startReason, baseVersion: $baseVersion)';
}


}

/// @nodoc
abstract mixin class _$ListeningSyncEventCopyWith<$Res> implements $ListeningSyncEventCopyWith<$Res> {
  factory _$ListeningSyncEventCopyWith(_ListeningSyncEvent value, $Res Function(_ListeningSyncEvent) _then) = __$ListeningSyncEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String itemId, double? fromPositionSeconds, double? toPositionSeconds, double? durationSeconds, double? playbackSpeed, String? startedAtIso, String? endedAtIso, String? atIso, String? startReason, int? baseVersion
});




}
/// @nodoc
class __$ListeningSyncEventCopyWithImpl<$Res>
    implements _$ListeningSyncEventCopyWith<$Res> {
  __$ListeningSyncEventCopyWithImpl(this._self, this._then);

  final _ListeningSyncEvent _self;
  final $Res Function(_ListeningSyncEvent) _then;

/// Create a copy of ListeningSyncEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? itemId = null,Object? fromPositionSeconds = freezed,Object? toPositionSeconds = freezed,Object? durationSeconds = freezed,Object? playbackSpeed = freezed,Object? startedAtIso = freezed,Object? endedAtIso = freezed,Object? atIso = freezed,Object? startReason = freezed,Object? baseVersion = freezed,}) {
  return _then(_ListeningSyncEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,fromPositionSeconds: freezed == fromPositionSeconds ? _self.fromPositionSeconds : fromPositionSeconds // ignore: cast_nullable_to_non_nullable
as double?,toPositionSeconds: freezed == toPositionSeconds ? _self.toPositionSeconds : toPositionSeconds // ignore: cast_nullable_to_non_nullable
as double?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,playbackSpeed: freezed == playbackSpeed ? _self.playbackSpeed : playbackSpeed // ignore: cast_nullable_to_non_nullable
as double?,startedAtIso: freezed == startedAtIso ? _self.startedAtIso : startedAtIso // ignore: cast_nullable_to_non_nullable
as String?,endedAtIso: freezed == endedAtIso ? _self.endedAtIso : endedAtIso // ignore: cast_nullable_to_non_nullable
as String?,atIso: freezed == atIso ? _self.atIso : atIso // ignore: cast_nullable_to_non_nullable
as String?,startReason: freezed == startReason ? _self.startReason : startReason // ignore: cast_nullable_to_non_nullable
as String?,baseVersion: freezed == baseVersion ? _self.baseVersion : baseVersion // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ListeningSyncResultItem {

 String get id; String get status; bool get acknowledged; int? get version; String? get error;
/// Create a copy of ListeningSyncResultItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningSyncResultItemCopyWith<ListeningSyncResultItem> get copyWith => _$ListeningSyncResultItemCopyWithImpl<ListeningSyncResultItem>(this as ListeningSyncResultItem, _$identity);

  /// Serializes this ListeningSyncResultItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningSyncResultItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningSyncResultItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.acknowledged, _this.acknowledged) || other.acknowledged == _this.acknowledged)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningSyncResultItem;
  return Object.hash(runtimeType,_this.id,_this.status,_this.acknowledged,_this.version,_this.error);
}

@override
String toString() {
  final _this = this as ListeningSyncResultItem;
  return 'ListeningSyncResultItem(id: ${_this.id}, status: ${_this.status}, acknowledged: ${_this.acknowledged}, version: ${_this.version}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ListeningSyncResultItemCopyWith<$Res>  {
  factory $ListeningSyncResultItemCopyWith(ListeningSyncResultItem value, $Res Function(ListeningSyncResultItem) _then) = _$ListeningSyncResultItemCopyWithImpl;
@useResult
$Res call({
 String id, String status, bool acknowledged, int? version, String? error
});




}
/// @nodoc
class _$ListeningSyncResultItemCopyWithImpl<$Res>
    implements $ListeningSyncResultItemCopyWith<$Res> {
  _$ListeningSyncResultItemCopyWithImpl(this._self, this._then);

  final ListeningSyncResultItem _self;
  final $Res Function(ListeningSyncResultItem) _then;

/// Create a copy of ListeningSyncResultItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? acknowledged = null,Object? version = freezed,Object? error = freezed,}) {
  return _then(ListeningSyncResultItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,acknowledged: null == acknowledged ? _self.acknowledged : acknowledged // ignore: cast_nullable_to_non_nullable
as bool,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningSyncResultItem].
extension ListeningSyncResultItemPatterns on ListeningSyncResultItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningSyncResultItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningSyncResultItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningSyncResultItem value)  $default,){
final _that = this;
switch (_that) {
case _ListeningSyncResultItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningSyncResultItem value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningSyncResultItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status,  bool acknowledged,  int? version,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningSyncResultItem() when $default != null:
return $default(_that.id,_that.status,_that.acknowledged,_that.version,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status,  bool acknowledged,  int? version,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ListeningSyncResultItem():
return $default(_that.id,_that.status,_that.acknowledged,_that.version,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status,  bool acknowledged,  int? version,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ListeningSyncResultItem() when $default != null:
return $default(_that.id,_that.status,_that.acknowledged,_that.version,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningSyncResultItem implements ListeningSyncResultItem {
  const _ListeningSyncResultItem({required this.id, required this.status, this.acknowledged = false, this.version, this.error});
  factory _ListeningSyncResultItem.fromJson(Map<String, dynamic> json) => _$ListeningSyncResultItemFromJson(json);

@override final  String id;
@override final  String status;
@override@JsonKey() final  bool acknowledged;
@override final  int? version;
@override final  String? error;

/// Create a copy of ListeningSyncResultItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningSyncResultItemCopyWith<_ListeningSyncResultItem> get copyWith => __$ListeningSyncResultItemCopyWithImpl<_ListeningSyncResultItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningSyncResultItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningSyncResultItem&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.acknowledged, acknowledged) || other.acknowledged == acknowledged)&&(identical(other.version, version) || other.version == version)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,acknowledged,version,error);
}

@override
String toString() {
    return 'ListeningSyncResultItem(id: $id, status: $status, acknowledged: $acknowledged, version: $version, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ListeningSyncResultItemCopyWith<$Res> implements $ListeningSyncResultItemCopyWith<$Res> {
  factory _$ListeningSyncResultItemCopyWith(_ListeningSyncResultItem value, $Res Function(_ListeningSyncResultItem) _then) = __$ListeningSyncResultItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String status, bool acknowledged, int? version, String? error
});




}
/// @nodoc
class __$ListeningSyncResultItemCopyWithImpl<$Res>
    implements _$ListeningSyncResultItemCopyWith<$Res> {
  __$ListeningSyncResultItemCopyWithImpl(this._self, this._then);

  final _ListeningSyncResultItem _self;
  final $Res Function(_ListeningSyncResultItem) _then;

/// Create a copy of ListeningSyncResultItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? acknowledged = null,Object? version = freezed,Object? error = freezed,}) {
  return _then(_ListeningSyncResultItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,acknowledged: null == acknowledged ? _self.acknowledged : acknowledged // ignore: cast_nullable_to_non_nullable
as bool,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ListeningSyncBatchResult {

 String? get serverTimeIso; List<ListeningSyncResultItem> get results;
/// Create a copy of ListeningSyncBatchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningSyncBatchResultCopyWith<ListeningSyncBatchResult> get copyWith => _$ListeningSyncBatchResultCopyWithImpl<ListeningSyncBatchResult>(this as ListeningSyncBatchResult, _$identity);

  /// Serializes this ListeningSyncBatchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningSyncBatchResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningSyncBatchResult&&(identical(other.serverTimeIso, _this.serverTimeIso) || other.serverTimeIso == _this.serverTimeIso)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningSyncBatchResult;
  return Object.hash(runtimeType,_this.serverTimeIso,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as ListeningSyncBatchResult;
  return 'ListeningSyncBatchResult(serverTimeIso: ${_this.serverTimeIso}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $ListeningSyncBatchResultCopyWith<$Res>  {
  factory $ListeningSyncBatchResultCopyWith(ListeningSyncBatchResult value, $Res Function(ListeningSyncBatchResult) _then) = _$ListeningSyncBatchResultCopyWithImpl;
@useResult
$Res call({
 String? serverTimeIso, List<ListeningSyncResultItem> results
});




}
/// @nodoc
class _$ListeningSyncBatchResultCopyWithImpl<$Res>
    implements $ListeningSyncBatchResultCopyWith<$Res> {
  _$ListeningSyncBatchResultCopyWithImpl(this._self, this._then);

  final ListeningSyncBatchResult _self;
  final $Res Function(ListeningSyncBatchResult) _then;

/// Create a copy of ListeningSyncBatchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTimeIso = freezed,Object? results = null,}) {
  return _then(ListeningSyncBatchResult(
serverTimeIso: freezed == serverTimeIso ? _self.serverTimeIso : serverTimeIso // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ListeningSyncResultItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningSyncBatchResult].
extension ListeningSyncBatchResultPatterns on ListeningSyncBatchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningSyncBatchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningSyncBatchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningSyncBatchResult value)  $default,){
final _that = this;
switch (_that) {
case _ListeningSyncBatchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningSyncBatchResult value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningSyncBatchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? serverTimeIso,  List<ListeningSyncResultItem> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningSyncBatchResult() when $default != null:
return $default(_that.serverTimeIso,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? serverTimeIso,  List<ListeningSyncResultItem> results)  $default,) {final _that = this;
switch (_that) {
case _ListeningSyncBatchResult():
return $default(_that.serverTimeIso,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? serverTimeIso,  List<ListeningSyncResultItem> results)?  $default,) {final _that = this;
switch (_that) {
case _ListeningSyncBatchResult() when $default != null:
return $default(_that.serverTimeIso,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningSyncBatchResult implements ListeningSyncBatchResult {
  const _ListeningSyncBatchResult({this.serverTimeIso,  List<ListeningSyncResultItem> results = const <ListeningSyncResultItem>[]}): _results = results;
  factory _ListeningSyncBatchResult.fromJson(Map<String, dynamic> json) => _$ListeningSyncBatchResultFromJson(json);

@override final  String? serverTimeIso;
 final  List<ListeningSyncResultItem> _results;
@override@JsonKey() List<ListeningSyncResultItem> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of ListeningSyncBatchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningSyncBatchResultCopyWith<_ListeningSyncBatchResult> get copyWith => __$ListeningSyncBatchResultCopyWithImpl<_ListeningSyncBatchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningSyncBatchResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningSyncBatchResult&&(identical(other.serverTimeIso, serverTimeIso) || other.serverTimeIso == serverTimeIso)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTimeIso,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'ListeningSyncBatchResult(serverTimeIso: $serverTimeIso, results: $results)';
}


}

/// @nodoc
abstract mixin class _$ListeningSyncBatchResultCopyWith<$Res> implements $ListeningSyncBatchResultCopyWith<$Res> {
  factory _$ListeningSyncBatchResultCopyWith(_ListeningSyncBatchResult value, $Res Function(_ListeningSyncBatchResult) _then) = __$ListeningSyncBatchResultCopyWithImpl;
@override @useResult
$Res call({
 String? serverTimeIso, List<ListeningSyncResultItem> results
});




}
/// @nodoc
class __$ListeningSyncBatchResultCopyWithImpl<$Res>
    implements _$ListeningSyncBatchResultCopyWith<$Res> {
  __$ListeningSyncBatchResultCopyWithImpl(this._self, this._then);

  final _ListeningSyncBatchResult _self;
  final $Res Function(_ListeningSyncBatchResult) _then;

/// Create a copy of ListeningSyncBatchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTimeIso = freezed,Object? results = null,}) {
  return _then(_ListeningSyncBatchResult(
serverTimeIso: freezed == serverTimeIso ? _self.serverTimeIso : serverTimeIso // ignore: cast_nullable_to_non_nullable
as String?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ListeningSyncResultItem>,
  ));
}


}

// dart format on
