// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alignment_decisions_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AlignmentDecisionItem {

 String get id; String get label; bool get excluded; bool get approved; String get kind;
/// Create a copy of AlignmentDecisionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlignmentDecisionItemCopyWith<AlignmentDecisionItem> get copyWith => _$AlignmentDecisionItemCopyWithImpl<AlignmentDecisionItem>(this as AlignmentDecisionItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AlignmentDecisionItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlignmentDecisionItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.excluded, _this.excluded) || other.excluded == _this.excluded)&&(identical(other.approved, _this.approved) || other.approved == _this.approved)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as AlignmentDecisionItem;
  return Object.hash(runtimeType,_this.id,_this.label,_this.excluded,_this.approved,_this.kind);
}

@override
String toString() {
  final _this = this as AlignmentDecisionItem;
  return 'AlignmentDecisionItem(id: ${_this.id}, label: ${_this.label}, excluded: ${_this.excluded}, approved: ${_this.approved}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $AlignmentDecisionItemCopyWith<$Res>  {
  factory $AlignmentDecisionItemCopyWith(AlignmentDecisionItem value, $Res Function(AlignmentDecisionItem) _then) = _$AlignmentDecisionItemCopyWithImpl;
@useResult
$Res call({
 String id, String label, bool excluded, bool approved, String kind
});




}
/// @nodoc
class _$AlignmentDecisionItemCopyWithImpl<$Res>
    implements $AlignmentDecisionItemCopyWith<$Res> {
  _$AlignmentDecisionItemCopyWithImpl(this._self, this._then);

  final AlignmentDecisionItem _self;
  final $Res Function(AlignmentDecisionItem) _then;

/// Create a copy of AlignmentDecisionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? excluded = null,Object? approved = null,Object? kind = null,}) {
  return _then(AlignmentDecisionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as bool,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AlignmentDecisionItem].
extension AlignmentDecisionItemPatterns on AlignmentDecisionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlignmentDecisionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlignmentDecisionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlignmentDecisionItem value)  $default,){
final _that = this;
switch (_that) {
case _AlignmentDecisionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlignmentDecisionItem value)?  $default,){
final _that = this;
switch (_that) {
case _AlignmentDecisionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  bool excluded,  bool approved,  String kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlignmentDecisionItem() when $default != null:
return $default(_that.id,_that.label,_that.excluded,_that.approved,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  bool excluded,  bool approved,  String kind)  $default,) {final _that = this;
switch (_that) {
case _AlignmentDecisionItem():
return $default(_that.id,_that.label,_that.excluded,_that.approved,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  bool excluded,  bool approved,  String kind)?  $default,) {final _that = this;
switch (_that) {
case _AlignmentDecisionItem() when $default != null:
return $default(_that.id,_that.label,_that.excluded,_that.approved,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _AlignmentDecisionItem implements AlignmentDecisionItem {
  const _AlignmentDecisionItem({required this.id, required this.label, required this.excluded, this.approved = false, this.kind = ''});
  

@override final  String id;
@override final  String label;
@override final  bool excluded;
@override@JsonKey() final  bool approved;
@override@JsonKey() final  String kind;

/// Create a copy of AlignmentDecisionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlignmentDecisionItemCopyWith<_AlignmentDecisionItem> get copyWith => __$AlignmentDecisionItemCopyWithImpl<_AlignmentDecisionItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlignmentDecisionItem&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.excluded, excluded) || other.excluded == excluded)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,label,excluded,approved,kind);
}

@override
String toString() {
    return 'AlignmentDecisionItem(id: $id, label: $label, excluded: $excluded, approved: $approved, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$AlignmentDecisionItemCopyWith<$Res> implements $AlignmentDecisionItemCopyWith<$Res> {
  factory _$AlignmentDecisionItemCopyWith(_AlignmentDecisionItem value, $Res Function(_AlignmentDecisionItem) _then) = __$AlignmentDecisionItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, bool excluded, bool approved, String kind
});




}
/// @nodoc
class __$AlignmentDecisionItemCopyWithImpl<$Res>
    implements _$AlignmentDecisionItemCopyWith<$Res> {
  __$AlignmentDecisionItemCopyWithImpl(this._self, this._then);

  final _AlignmentDecisionItem _self;
  final $Res Function(_AlignmentDecisionItem) _then;

/// Create a copy of AlignmentDecisionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? excluded = null,Object? approved = null,Object? kind = null,}) {
  return _then(_AlignmentDecisionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as bool,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AlignmentAudioExclusion {

 String get track; double? get startSeconds; double? get endSeconds;
/// Create a copy of AlignmentAudioExclusion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlignmentAudioExclusionCopyWith<AlignmentAudioExclusion> get copyWith => _$AlignmentAudioExclusionCopyWithImpl<AlignmentAudioExclusion>(this as AlignmentAudioExclusion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AlignmentAudioExclusion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlignmentAudioExclusion&&(identical(other.track, _this.track) || other.track == _this.track)&&(identical(other.startSeconds, _this.startSeconds) || other.startSeconds == _this.startSeconds)&&(identical(other.endSeconds, _this.endSeconds) || other.endSeconds == _this.endSeconds));
}


@override
int get hashCode {
  final _this = this as AlignmentAudioExclusion;
  return Object.hash(runtimeType,_this.track,_this.startSeconds,_this.endSeconds);
}

@override
String toString() {
  final _this = this as AlignmentAudioExclusion;
  return 'AlignmentAudioExclusion(track: ${_this.track}, startSeconds: ${_this.startSeconds}, endSeconds: ${_this.endSeconds})';
}


}

/// @nodoc
abstract mixin class $AlignmentAudioExclusionCopyWith<$Res>  {
  factory $AlignmentAudioExclusionCopyWith(AlignmentAudioExclusion value, $Res Function(AlignmentAudioExclusion) _then) = _$AlignmentAudioExclusionCopyWithImpl;
@useResult
$Res call({
 String track, double? startSeconds, double? endSeconds
});




}
/// @nodoc
class _$AlignmentAudioExclusionCopyWithImpl<$Res>
    implements $AlignmentAudioExclusionCopyWith<$Res> {
  _$AlignmentAudioExclusionCopyWithImpl(this._self, this._then);

  final AlignmentAudioExclusion _self;
  final $Res Function(AlignmentAudioExclusion) _then;

/// Create a copy of AlignmentAudioExclusion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? track = null,Object? startSeconds = freezed,Object? endSeconds = freezed,}) {
  return _then(AlignmentAudioExclusion(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,startSeconds: freezed == startSeconds ? _self.startSeconds : startSeconds // ignore: cast_nullable_to_non_nullable
as double?,endSeconds: freezed == endSeconds ? _self.endSeconds : endSeconds // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlignmentAudioExclusion].
extension AlignmentAudioExclusionPatterns on AlignmentAudioExclusion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlignmentAudioExclusion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlignmentAudioExclusion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlignmentAudioExclusion value)  $default,){
final _that = this;
switch (_that) {
case _AlignmentAudioExclusion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlignmentAudioExclusion value)?  $default,){
final _that = this;
switch (_that) {
case _AlignmentAudioExclusion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String track,  double? startSeconds,  double? endSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlignmentAudioExclusion() when $default != null:
return $default(_that.track,_that.startSeconds,_that.endSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String track,  double? startSeconds,  double? endSeconds)  $default,) {final _that = this;
switch (_that) {
case _AlignmentAudioExclusion():
return $default(_that.track,_that.startSeconds,_that.endSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String track,  double? startSeconds,  double? endSeconds)?  $default,) {final _that = this;
switch (_that) {
case _AlignmentAudioExclusion() when $default != null:
return $default(_that.track,_that.startSeconds,_that.endSeconds);case _:
  return null;

}
}

}

/// @nodoc


class _AlignmentAudioExclusion implements AlignmentAudioExclusion {
  const _AlignmentAudioExclusion({required this.track, this.startSeconds, this.endSeconds});
  

@override final  String track;
@override final  double? startSeconds;
@override final  double? endSeconds;

/// Create a copy of AlignmentAudioExclusion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlignmentAudioExclusionCopyWith<_AlignmentAudioExclusion> get copyWith => __$AlignmentAudioExclusionCopyWithImpl<_AlignmentAudioExclusion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlignmentAudioExclusion&&(identical(other.track, track) || other.track == track)&&(identical(other.startSeconds, startSeconds) || other.startSeconds == startSeconds)&&(identical(other.endSeconds, endSeconds) || other.endSeconds == endSeconds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,track,startSeconds,endSeconds);
}

@override
String toString() {
    return 'AlignmentAudioExclusion(track: $track, startSeconds: $startSeconds, endSeconds: $endSeconds)';
}


}

/// @nodoc
abstract mixin class _$AlignmentAudioExclusionCopyWith<$Res> implements $AlignmentAudioExclusionCopyWith<$Res> {
  factory _$AlignmentAudioExclusionCopyWith(_AlignmentAudioExclusion value, $Res Function(_AlignmentAudioExclusion) _then) = __$AlignmentAudioExclusionCopyWithImpl;
@override @useResult
$Res call({
 String track, double? startSeconds, double? endSeconds
});




}
/// @nodoc
class __$AlignmentAudioExclusionCopyWithImpl<$Res>
    implements _$AlignmentAudioExclusionCopyWith<$Res> {
  __$AlignmentAudioExclusionCopyWithImpl(this._self, this._then);

  final _AlignmentAudioExclusion _self;
  final $Res Function(_AlignmentAudioExclusion) _then;

/// Create a copy of AlignmentAudioExclusion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? track = null,Object? startSeconds = freezed,Object? endSeconds = freezed,}) {
  return _then(_AlignmentAudioExclusion(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,startSeconds: freezed == startSeconds ? _self.startSeconds : startSeconds // ignore: cast_nullable_to_non_nullable
as double?,endSeconds: freezed == endSeconds ? _self.endSeconds : endSeconds // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$AlignmentDecisions {

 List<AlignmentDecisionItem> get chapters; List<AlignmentAudioExclusion> get audio;
/// Create a copy of AlignmentDecisions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlignmentDecisionsCopyWith<AlignmentDecisions> get copyWith => _$AlignmentDecisionsCopyWithImpl<AlignmentDecisions>(this as AlignmentDecisions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AlignmentDecisions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlignmentDecisions&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&const DeepCollectionEquality().equals(other.audio, _this.audio));
}


@override
int get hashCode {
  final _this = this as AlignmentDecisions;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chapters),const DeepCollectionEquality().hash(_this.audio));
}

@override
String toString() {
  final _this = this as AlignmentDecisions;
  return 'AlignmentDecisions(chapters: ${_this.chapters}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $AlignmentDecisionsCopyWith<$Res>  {
  factory $AlignmentDecisionsCopyWith(AlignmentDecisions value, $Res Function(AlignmentDecisions) _then) = _$AlignmentDecisionsCopyWithImpl;
@useResult
$Res call({
 List<AlignmentDecisionItem> chapters, List<AlignmentAudioExclusion> audio
});




}
/// @nodoc
class _$AlignmentDecisionsCopyWithImpl<$Res>
    implements $AlignmentDecisionsCopyWith<$Res> {
  _$AlignmentDecisionsCopyWithImpl(this._self, this._then);

  final AlignmentDecisions _self;
  final $Res Function(AlignmentDecisions) _then;

/// Create a copy of AlignmentDecisions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapters = null,Object? audio = null,}) {
  return _then(AlignmentDecisions(
chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AlignmentDecisionItem>,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as List<AlignmentAudioExclusion>,
  ));
}

}


/// Adds pattern-matching-related methods to [AlignmentDecisions].
extension AlignmentDecisionsPatterns on AlignmentDecisions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlignmentDecisions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlignmentDecisions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlignmentDecisions value)  $default,){
final _that = this;
switch (_that) {
case _AlignmentDecisions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlignmentDecisions value)?  $default,){
final _that = this;
switch (_that) {
case _AlignmentDecisions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AlignmentDecisionItem> chapters,  List<AlignmentAudioExclusion> audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlignmentDecisions() when $default != null:
return $default(_that.chapters,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AlignmentDecisionItem> chapters,  List<AlignmentAudioExclusion> audio)  $default,) {final _that = this;
switch (_that) {
case _AlignmentDecisions():
return $default(_that.chapters,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AlignmentDecisionItem> chapters,  List<AlignmentAudioExclusion> audio)?  $default,) {final _that = this;
switch (_that) {
case _AlignmentDecisions() when $default != null:
return $default(_that.chapters,_that.audio);case _:
  return null;

}
}

}

/// @nodoc


class _AlignmentDecisions implements AlignmentDecisions {
  const _AlignmentDecisions({ List<AlignmentDecisionItem> chapters = const <AlignmentDecisionItem>[],  List<AlignmentAudioExclusion> audio = const <AlignmentAudioExclusion>[]}): _chapters = chapters,_audio = audio;
  

 final  List<AlignmentDecisionItem> _chapters;
@override@JsonKey() List<AlignmentDecisionItem> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

 final  List<AlignmentAudioExclusion> _audio;
@override@JsonKey() List<AlignmentAudioExclusion> get audio {
  if (_audio is EqualUnmodifiableListView) return _audio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audio);
}


/// Create a copy of AlignmentDecisions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlignmentDecisionsCopyWith<_AlignmentDecisions> get copyWith => __$AlignmentDecisionsCopyWithImpl<_AlignmentDecisions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlignmentDecisions&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&const DeepCollectionEquality().equals(other.audio, _audio));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chapters),const DeepCollectionEquality().hash(_audio));
}

@override
String toString() {
    return 'AlignmentDecisions(chapters: $chapters, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$AlignmentDecisionsCopyWith<$Res> implements $AlignmentDecisionsCopyWith<$Res> {
  factory _$AlignmentDecisionsCopyWith(_AlignmentDecisions value, $Res Function(_AlignmentDecisions) _then) = __$AlignmentDecisionsCopyWithImpl;
@override @useResult
$Res call({
 List<AlignmentDecisionItem> chapters, List<AlignmentAudioExclusion> audio
});




}
/// @nodoc
class __$AlignmentDecisionsCopyWithImpl<$Res>
    implements _$AlignmentDecisionsCopyWith<$Res> {
  __$AlignmentDecisionsCopyWithImpl(this._self, this._then);

  final _AlignmentDecisions _self;
  final $Res Function(_AlignmentDecisions) _then;

/// Create a copy of AlignmentDecisions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapters = null,Object? audio = null,}) {
  return _then(_AlignmentDecisions(
chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<AlignmentDecisionItem>,audio: null == audio ? _self._audio : audio // ignore: cast_nullable_to_non_nullable
as List<AlignmentAudioExclusion>,
  ));
}


}

// dart format on
