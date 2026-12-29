// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_progress_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimedProgress {

 double get positionSeconds; double get durationSeconds;
/// Create a copy of TimedProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimedProgressCopyWith<TimedProgress> get copyWith => _$TimedProgressCopyWithImpl<TimedProgress>(this as TimedProgress, _$identity);

  /// Serializes this TimedProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimedProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimedProgress&&(identical(other.positionSeconds, _this.positionSeconds) || other.positionSeconds == _this.positionSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimedProgress;
  return Object.hash(runtimeType,_this.positionSeconds,_this.durationSeconds);
}

@override
String toString() {
  final _this = this as TimedProgress;
  return 'TimedProgress(positionSeconds: ${_this.positionSeconds}, durationSeconds: ${_this.durationSeconds})';
}


}

/// @nodoc
abstract mixin class $TimedProgressCopyWith<$Res>  {
  factory $TimedProgressCopyWith(TimedProgress value, $Res Function(TimedProgress) _then) = _$TimedProgressCopyWithImpl;
@useResult
$Res call({
 double positionSeconds, double durationSeconds
});




}
/// @nodoc
class _$TimedProgressCopyWithImpl<$Res>
    implements $TimedProgressCopyWith<$Res> {
  _$TimedProgressCopyWithImpl(this._self, this._then);

  final TimedProgress _self;
  final $Res Function(TimedProgress) _then;

/// Create a copy of TimedProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? positionSeconds = null,Object? durationSeconds = null,}) {
  return _then(TimedProgress(
positionSeconds: null == positionSeconds ? _self.positionSeconds : positionSeconds // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TimedProgress].
extension TimedProgressPatterns on TimedProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimedProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimedProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimedProgress value)  $default,){
final _that = this;
switch (_that) {
case _TimedProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimedProgress value)?  $default,){
final _that = this;
switch (_that) {
case _TimedProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double positionSeconds,  double durationSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimedProgress() when $default != null:
return $default(_that.positionSeconds,_that.durationSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double positionSeconds,  double durationSeconds)  $default,) {final _that = this;
switch (_that) {
case _TimedProgress():
return $default(_that.positionSeconds,_that.durationSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double positionSeconds,  double durationSeconds)?  $default,) {final _that = this;
switch (_that) {
case _TimedProgress() when $default != null:
return $default(_that.positionSeconds,_that.durationSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimedProgress extends TimedProgress {
  const _TimedProgress({this.positionSeconds = 0, this.durationSeconds = 0}): super._();
  factory _TimedProgress.fromJson(Map<String, dynamic> json) => _$TimedProgressFromJson(json);

@override@JsonKey() final  double positionSeconds;
@override@JsonKey() final  double durationSeconds;

/// Create a copy of TimedProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimedProgressCopyWith<_TimedProgress> get copyWith => __$TimedProgressCopyWithImpl<_TimedProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimedProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimedProgress&&(identical(other.positionSeconds, positionSeconds) || other.positionSeconds == positionSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,positionSeconds,durationSeconds);
}

@override
String toString() {
    return 'TimedProgress(positionSeconds: $positionSeconds, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class _$TimedProgressCopyWith<$Res> implements $TimedProgressCopyWith<$Res> {
  factory _$TimedProgressCopyWith(_TimedProgress value, $Res Function(_TimedProgress) _then) = __$TimedProgressCopyWithImpl;
@override @useResult
$Res call({
 double positionSeconds, double durationSeconds
});




}
/// @nodoc
class __$TimedProgressCopyWithImpl<$Res>
    implements _$TimedProgressCopyWith<$Res> {
  __$TimedProgressCopyWithImpl(this._self, this._then);

  final _TimedProgress _self;
  final $Res Function(_TimedProgress) _then;

/// Create a copy of TimedProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? positionSeconds = null,Object? durationSeconds = null,}) {
  return _then(_TimedProgress(
positionSeconds: null == positionSeconds ? _self.positionSeconds : positionSeconds // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$DocumentProgress {

 String? get location; double get fraction;
/// Create a copy of DocumentProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentProgressCopyWith<DocumentProgress> get copyWith => _$DocumentProgressCopyWithImpl<DocumentProgress>(this as DocumentProgress, _$identity);

  /// Serializes this DocumentProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DocumentProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentProgress&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.fraction, _this.fraction) || other.fraction == _this.fraction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DocumentProgress;
  return Object.hash(runtimeType,_this.location,_this.fraction);
}

@override
String toString() {
  final _this = this as DocumentProgress;
  return 'DocumentProgress(location: ${_this.location}, fraction: ${_this.fraction})';
}


}

/// @nodoc
abstract mixin class $DocumentProgressCopyWith<$Res>  {
  factory $DocumentProgressCopyWith(DocumentProgress value, $Res Function(DocumentProgress) _then) = _$DocumentProgressCopyWithImpl;
@useResult
$Res call({
 String? location, double fraction
});




}
/// @nodoc
class _$DocumentProgressCopyWithImpl<$Res>
    implements $DocumentProgressCopyWith<$Res> {
  _$DocumentProgressCopyWithImpl(this._self, this._then);

  final DocumentProgress _self;
  final $Res Function(DocumentProgress) _then;

/// Create a copy of DocumentProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? location = freezed,Object? fraction = null,}) {
  return _then(DocumentProgress(
location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentProgress].
extension DocumentProgressPatterns on DocumentProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentProgress value)  $default,){
final _that = this;
switch (_that) {
case _DocumentProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentProgress value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? location,  double fraction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentProgress() when $default != null:
return $default(_that.location,_that.fraction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? location,  double fraction)  $default,) {final _that = this;
switch (_that) {
case _DocumentProgress():
return $default(_that.location,_that.fraction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? location,  double fraction)?  $default,) {final _that = this;
switch (_that) {
case _DocumentProgress() when $default != null:
return $default(_that.location,_that.fraction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentProgress implements DocumentProgress {
  const _DocumentProgress({this.location, this.fraction = 0});
  factory _DocumentProgress.fromJson(Map<String, dynamic> json) => _$DocumentProgressFromJson(json);

@override final  String? location;
@override@JsonKey() final  double fraction;

/// Create a copy of DocumentProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentProgressCopyWith<_DocumentProgress> get copyWith => __$DocumentProgressCopyWithImpl<_DocumentProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentProgress&&(identical(other.location, location) || other.location == location)&&(identical(other.fraction, fraction) || other.fraction == fraction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,location,fraction);
}

@override
String toString() {
    return 'DocumentProgress(location: $location, fraction: $fraction)';
}


}

/// @nodoc
abstract mixin class _$DocumentProgressCopyWith<$Res> implements $DocumentProgressCopyWith<$Res> {
  factory _$DocumentProgressCopyWith(_DocumentProgress value, $Res Function(_DocumentProgress) _then) = __$DocumentProgressCopyWithImpl;
@override @useResult
$Res call({
 String? location, double fraction
});




}
/// @nodoc
class __$DocumentProgressCopyWithImpl<$Res>
    implements _$DocumentProgressCopyWith<$Res> {
  __$DocumentProgressCopyWithImpl(this._self, this._then);

  final _DocumentProgress _self;
  final $Res Function(_DocumentProgress) _then;

/// Create a copy of DocumentProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? location = freezed,Object? fraction = null,}) {
  return _then(_DocumentProgress(
location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,fraction: null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$MediaProgressRecord {

 String? get id; String get itemId; String? get episodeId; TimedProgress? get timed; DocumentProgress? get document; double? get reportedFraction; bool get isFinished; bool get hideFromContinueListening; int? get startedAtEpochMs; int? get finishedAtEpochMs; int? get updatedAtEpochMs;
/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaProgressRecordCopyWith<MediaProgressRecord> get copyWith => _$MediaProgressRecordCopyWithImpl<MediaProgressRecord>(this as MediaProgressRecord, _$identity);

  /// Serializes this MediaProgressRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaProgressRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaProgressRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.timed, _this.timed) || other.timed == _this.timed)&&(identical(other.document, _this.document) || other.document == _this.document)&&(identical(other.reportedFraction, _this.reportedFraction) || other.reportedFraction == _this.reportedFraction)&&(identical(other.isFinished, _this.isFinished) || other.isFinished == _this.isFinished)&&(identical(other.hideFromContinueListening, _this.hideFromContinueListening) || other.hideFromContinueListening == _this.hideFromContinueListening)&&(identical(other.startedAtEpochMs, _this.startedAtEpochMs) || other.startedAtEpochMs == _this.startedAtEpochMs)&&(identical(other.finishedAtEpochMs, _this.finishedAtEpochMs) || other.finishedAtEpochMs == _this.finishedAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaProgressRecord;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.episodeId,_this.timed,_this.document,_this.reportedFraction,_this.isFinished,_this.hideFromContinueListening,_this.startedAtEpochMs,_this.finishedAtEpochMs,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as MediaProgressRecord;
  return 'MediaProgressRecord(id: ${_this.id}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, timed: ${_this.timed}, document: ${_this.document}, reportedFraction: ${_this.reportedFraction}, isFinished: ${_this.isFinished}, hideFromContinueListening: ${_this.hideFromContinueListening}, startedAtEpochMs: ${_this.startedAtEpochMs}, finishedAtEpochMs: ${_this.finishedAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $MediaProgressRecordCopyWith<$Res>  {
  factory $MediaProgressRecordCopyWith(MediaProgressRecord value, $Res Function(MediaProgressRecord) _then) = _$MediaProgressRecordCopyWithImpl;
@useResult
$Res call({
 String? id, String itemId, String? episodeId, TimedProgress? timed, DocumentProgress? document, double? reportedFraction, bool isFinished, bool hideFromContinueListening, int? startedAtEpochMs, int? finishedAtEpochMs, int? updatedAtEpochMs
});


$TimedProgressCopyWith<$Res>? get timed;$DocumentProgressCopyWith<$Res>? get document;

}
/// @nodoc
class _$MediaProgressRecordCopyWithImpl<$Res>
    implements $MediaProgressRecordCopyWith<$Res> {
  _$MediaProgressRecordCopyWithImpl(this._self, this._then);

  final MediaProgressRecord _self;
  final $Res Function(MediaProgressRecord) _then;

/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? itemId = null,Object? episodeId = freezed,Object? timed = freezed,Object? document = freezed,Object? reportedFraction = freezed,Object? isFinished = null,Object? hideFromContinueListening = null,Object? startedAtEpochMs = freezed,Object? finishedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(MediaProgressRecord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,timed: freezed == timed ? _self.timed : timed // ignore: cast_nullable_to_non_nullable
as TimedProgress?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as DocumentProgress?,reportedFraction: freezed == reportedFraction ? _self.reportedFraction : reportedFraction // ignore: cast_nullable_to_non_nullable
as double?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,hideFromContinueListening: null == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool,startedAtEpochMs: freezed == startedAtEpochMs ? _self.startedAtEpochMs : startedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,finishedAtEpochMs: freezed == finishedAtEpochMs ? _self.finishedAtEpochMs : finishedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimedProgressCopyWith<$Res>? get timed {
    if (_self.timed == null) {
    return null;
  }

  return $TimedProgressCopyWith<$Res>(_self.timed!, (value) {
    return _then(_self.copyWith(timed: value));
  });
}/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentProgressCopyWith<$Res>? get document {
    if (_self.document == null) {
    return null;
  }

  return $DocumentProgressCopyWith<$Res>(_self.document!, (value) {
    return _then(_self.copyWith(document: value));
  });
}
}


/// Adds pattern-matching-related methods to [MediaProgressRecord].
extension MediaProgressRecordPatterns on MediaProgressRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaProgressRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaProgressRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaProgressRecord value)  $default,){
final _that = this;
switch (_that) {
case _MediaProgressRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaProgressRecord value)?  $default,){
final _that = this;
switch (_that) {
case _MediaProgressRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String itemId,  String? episodeId,  TimedProgress? timed,  DocumentProgress? document,  double? reportedFraction,  bool isFinished,  bool hideFromContinueListening,  int? startedAtEpochMs,  int? finishedAtEpochMs,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaProgressRecord() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.timed,_that.document,_that.reportedFraction,_that.isFinished,_that.hideFromContinueListening,_that.startedAtEpochMs,_that.finishedAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String itemId,  String? episodeId,  TimedProgress? timed,  DocumentProgress? document,  double? reportedFraction,  bool isFinished,  bool hideFromContinueListening,  int? startedAtEpochMs,  int? finishedAtEpochMs,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _MediaProgressRecord():
return $default(_that.id,_that.itemId,_that.episodeId,_that.timed,_that.document,_that.reportedFraction,_that.isFinished,_that.hideFromContinueListening,_that.startedAtEpochMs,_that.finishedAtEpochMs,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String itemId,  String? episodeId,  TimedProgress? timed,  DocumentProgress? document,  double? reportedFraction,  bool isFinished,  bool hideFromContinueListening,  int? startedAtEpochMs,  int? finishedAtEpochMs,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _MediaProgressRecord() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.timed,_that.document,_that.reportedFraction,_that.isFinished,_that.hideFromContinueListening,_that.startedAtEpochMs,_that.finishedAtEpochMs,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaProgressRecord extends MediaProgressRecord {
  const _MediaProgressRecord({this.id, required this.itemId, this.episodeId, this.timed, this.document, this.reportedFraction, this.isFinished = false, this.hideFromContinueListening = false, this.startedAtEpochMs, this.finishedAtEpochMs, this.updatedAtEpochMs}): super._();
  factory _MediaProgressRecord.fromJson(Map<String, dynamic> json) => _$MediaProgressRecordFromJson(json);

@override final  String? id;
@override final  String itemId;
@override final  String? episodeId;
@override final  TimedProgress? timed;
@override final  DocumentProgress? document;
@override final  double? reportedFraction;
@override@JsonKey() final  bool isFinished;
@override@JsonKey() final  bool hideFromContinueListening;
@override final  int? startedAtEpochMs;
@override final  int? finishedAtEpochMs;
@override final  int? updatedAtEpochMs;

/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaProgressRecordCopyWith<_MediaProgressRecord> get copyWith => __$MediaProgressRecordCopyWithImpl<_MediaProgressRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaProgressRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaProgressRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.timed, timed) || other.timed == timed)&&(identical(other.document, document) || other.document == document)&&(identical(other.reportedFraction, reportedFraction) || other.reportedFraction == reportedFraction)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished)&&(identical(other.hideFromContinueListening, hideFromContinueListening) || other.hideFromContinueListening == hideFromContinueListening)&&(identical(other.startedAtEpochMs, startedAtEpochMs) || other.startedAtEpochMs == startedAtEpochMs)&&(identical(other.finishedAtEpochMs, finishedAtEpochMs) || other.finishedAtEpochMs == finishedAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,episodeId,timed,document,reportedFraction,isFinished,hideFromContinueListening,startedAtEpochMs,finishedAtEpochMs,updatedAtEpochMs);
}

@override
String toString() {
    return 'MediaProgressRecord(id: $id, itemId: $itemId, episodeId: $episodeId, timed: $timed, document: $document, reportedFraction: $reportedFraction, isFinished: $isFinished, hideFromContinueListening: $hideFromContinueListening, startedAtEpochMs: $startedAtEpochMs, finishedAtEpochMs: $finishedAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$MediaProgressRecordCopyWith<$Res> implements $MediaProgressRecordCopyWith<$Res> {
  factory _$MediaProgressRecordCopyWith(_MediaProgressRecord value, $Res Function(_MediaProgressRecord) _then) = __$MediaProgressRecordCopyWithImpl;
@override @useResult
$Res call({
 String? id, String itemId, String? episodeId, TimedProgress? timed, DocumentProgress? document, double? reportedFraction, bool isFinished, bool hideFromContinueListening, int? startedAtEpochMs, int? finishedAtEpochMs, int? updatedAtEpochMs
});


@override $TimedProgressCopyWith<$Res>? get timed;@override $DocumentProgressCopyWith<$Res>? get document;

}
/// @nodoc
class __$MediaProgressRecordCopyWithImpl<$Res>
    implements _$MediaProgressRecordCopyWith<$Res> {
  __$MediaProgressRecordCopyWithImpl(this._self, this._then);

  final _MediaProgressRecord _self;
  final $Res Function(_MediaProgressRecord) _then;

/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? itemId = null,Object? episodeId = freezed,Object? timed = freezed,Object? document = freezed,Object? reportedFraction = freezed,Object? isFinished = null,Object? hideFromContinueListening = null,Object? startedAtEpochMs = freezed,Object? finishedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(_MediaProgressRecord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,timed: freezed == timed ? _self.timed : timed // ignore: cast_nullable_to_non_nullable
as TimedProgress?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as DocumentProgress?,reportedFraction: freezed == reportedFraction ? _self.reportedFraction : reportedFraction // ignore: cast_nullable_to_non_nullable
as double?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,hideFromContinueListening: null == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool,startedAtEpochMs: freezed == startedAtEpochMs ? _self.startedAtEpochMs : startedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,finishedAtEpochMs: freezed == finishedAtEpochMs ? _self.finishedAtEpochMs : finishedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimedProgressCopyWith<$Res>? get timed {
    if (_self.timed == null) {
    return null;
  }

  return $TimedProgressCopyWith<$Res>(_self.timed!, (value) {
    return _then(_self.copyWith(timed: value));
  });
}/// Create a copy of MediaProgressRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentProgressCopyWith<$Res>? get document {
    if (_self.document == null) {
    return null;
  }

  return $DocumentProgressCopyWith<$Res>(_self.document!, (value) {
    return _then(_self.copyWith(document: value));
  });
}
}


/// @nodoc
mixin _$ProgressUpdateRequest {

 String get itemId; String? get episodeId; String? get sessionId; TimedProgress? get timed; DocumentProgress? get document; double? get timeListenedDeltaSeconds; bool? get isFinished; bool? get hideFromContinueListening; int? get updatedAtEpochMs;
/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressUpdateRequestCopyWith<ProgressUpdateRequest> get copyWith => _$ProgressUpdateRequestCopyWithImpl<ProgressUpdateRequest>(this as ProgressUpdateRequest, _$identity);

  /// Serializes this ProgressUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProgressUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressUpdateRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.timed, _this.timed) || other.timed == _this.timed)&&(identical(other.document, _this.document) || other.document == _this.document)&&(identical(other.timeListenedDeltaSeconds, _this.timeListenedDeltaSeconds) || other.timeListenedDeltaSeconds == _this.timeListenedDeltaSeconds)&&(identical(other.isFinished, _this.isFinished) || other.isFinished == _this.isFinished)&&(identical(other.hideFromContinueListening, _this.hideFromContinueListening) || other.hideFromContinueListening == _this.hideFromContinueListening)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProgressUpdateRequest;
  return Object.hash(runtimeType,_this.itemId,_this.episodeId,_this.sessionId,_this.timed,_this.document,_this.timeListenedDeltaSeconds,_this.isFinished,_this.hideFromContinueListening,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as ProgressUpdateRequest;
  return 'ProgressUpdateRequest(itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, sessionId: ${_this.sessionId}, timed: ${_this.timed}, document: ${_this.document}, timeListenedDeltaSeconds: ${_this.timeListenedDeltaSeconds}, isFinished: ${_this.isFinished}, hideFromContinueListening: ${_this.hideFromContinueListening}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $ProgressUpdateRequestCopyWith<$Res>  {
  factory $ProgressUpdateRequestCopyWith(ProgressUpdateRequest value, $Res Function(ProgressUpdateRequest) _then) = _$ProgressUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String itemId, String? episodeId, String? sessionId, TimedProgress? timed, DocumentProgress? document, double? timeListenedDeltaSeconds, bool? isFinished, bool? hideFromContinueListening, int? updatedAtEpochMs
});


$TimedProgressCopyWith<$Res>? get timed;$DocumentProgressCopyWith<$Res>? get document;

}
/// @nodoc
class _$ProgressUpdateRequestCopyWithImpl<$Res>
    implements $ProgressUpdateRequestCopyWith<$Res> {
  _$ProgressUpdateRequestCopyWithImpl(this._self, this._then);

  final ProgressUpdateRequest _self;
  final $Res Function(ProgressUpdateRequest) _then;

/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? episodeId = freezed,Object? sessionId = freezed,Object? timed = freezed,Object? document = freezed,Object? timeListenedDeltaSeconds = freezed,Object? isFinished = freezed,Object? hideFromContinueListening = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(ProgressUpdateRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,timed: freezed == timed ? _self.timed : timed // ignore: cast_nullable_to_non_nullable
as TimedProgress?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as DocumentProgress?,timeListenedDeltaSeconds: freezed == timeListenedDeltaSeconds ? _self.timeListenedDeltaSeconds : timeListenedDeltaSeconds // ignore: cast_nullable_to_non_nullable
as double?,isFinished: freezed == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool?,hideFromContinueListening: freezed == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimedProgressCopyWith<$Res>? get timed {
    if (_self.timed == null) {
    return null;
  }

  return $TimedProgressCopyWith<$Res>(_self.timed!, (value) {
    return _then(_self.copyWith(timed: value));
  });
}/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentProgressCopyWith<$Res>? get document {
    if (_self.document == null) {
    return null;
  }

  return $DocumentProgressCopyWith<$Res>(_self.document!, (value) {
    return _then(_self.copyWith(document: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProgressUpdateRequest].
extension ProgressUpdateRequestPatterns on ProgressUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProgressUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String? episodeId,  String? sessionId,  TimedProgress? timed,  DocumentProgress? document,  double? timeListenedDeltaSeconds,  bool? isFinished,  bool? hideFromContinueListening,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressUpdateRequest() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.sessionId,_that.timed,_that.document,_that.timeListenedDeltaSeconds,_that.isFinished,_that.hideFromContinueListening,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String? episodeId,  String? sessionId,  TimedProgress? timed,  DocumentProgress? document,  double? timeListenedDeltaSeconds,  bool? isFinished,  bool? hideFromContinueListening,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _ProgressUpdateRequest():
return $default(_that.itemId,_that.episodeId,_that.sessionId,_that.timed,_that.document,_that.timeListenedDeltaSeconds,_that.isFinished,_that.hideFromContinueListening,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String? episodeId,  String? sessionId,  TimedProgress? timed,  DocumentProgress? document,  double? timeListenedDeltaSeconds,  bool? isFinished,  bool? hideFromContinueListening,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _ProgressUpdateRequest() when $default != null:
return $default(_that.itemId,_that.episodeId,_that.sessionId,_that.timed,_that.document,_that.timeListenedDeltaSeconds,_that.isFinished,_that.hideFromContinueListening,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressUpdateRequest implements ProgressUpdateRequest {
  const _ProgressUpdateRequest({required this.itemId, this.episodeId, this.sessionId, this.timed, this.document, this.timeListenedDeltaSeconds, this.isFinished, this.hideFromContinueListening, this.updatedAtEpochMs});
  factory _ProgressUpdateRequest.fromJson(Map<String, dynamic> json) => _$ProgressUpdateRequestFromJson(json);

@override final  String itemId;
@override final  String? episodeId;
@override final  String? sessionId;
@override final  TimedProgress? timed;
@override final  DocumentProgress? document;
@override final  double? timeListenedDeltaSeconds;
@override final  bool? isFinished;
@override final  bool? hideFromContinueListening;
@override final  int? updatedAtEpochMs;

/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressUpdateRequestCopyWith<_ProgressUpdateRequest> get copyWith => __$ProgressUpdateRequestCopyWithImpl<_ProgressUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressUpdateRequest&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.timed, timed) || other.timed == timed)&&(identical(other.document, document) || other.document == document)&&(identical(other.timeListenedDeltaSeconds, timeListenedDeltaSeconds) || other.timeListenedDeltaSeconds == timeListenedDeltaSeconds)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished)&&(identical(other.hideFromContinueListening, hideFromContinueListening) || other.hideFromContinueListening == hideFromContinueListening)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,episodeId,sessionId,timed,document,timeListenedDeltaSeconds,isFinished,hideFromContinueListening,updatedAtEpochMs);
}

@override
String toString() {
    return 'ProgressUpdateRequest(itemId: $itemId, episodeId: $episodeId, sessionId: $sessionId, timed: $timed, document: $document, timeListenedDeltaSeconds: $timeListenedDeltaSeconds, isFinished: $isFinished, hideFromContinueListening: $hideFromContinueListening, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$ProgressUpdateRequestCopyWith<$Res> implements $ProgressUpdateRequestCopyWith<$Res> {
  factory _$ProgressUpdateRequestCopyWith(_ProgressUpdateRequest value, $Res Function(_ProgressUpdateRequest) _then) = __$ProgressUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String? episodeId, String? sessionId, TimedProgress? timed, DocumentProgress? document, double? timeListenedDeltaSeconds, bool? isFinished, bool? hideFromContinueListening, int? updatedAtEpochMs
});


@override $TimedProgressCopyWith<$Res>? get timed;@override $DocumentProgressCopyWith<$Res>? get document;

}
/// @nodoc
class __$ProgressUpdateRequestCopyWithImpl<$Res>
    implements _$ProgressUpdateRequestCopyWith<$Res> {
  __$ProgressUpdateRequestCopyWithImpl(this._self, this._then);

  final _ProgressUpdateRequest _self;
  final $Res Function(_ProgressUpdateRequest) _then;

/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? episodeId = freezed,Object? sessionId = freezed,Object? timed = freezed,Object? document = freezed,Object? timeListenedDeltaSeconds = freezed,Object? isFinished = freezed,Object? hideFromContinueListening = freezed,Object? updatedAtEpochMs = freezed,}) {
  return _then(_ProgressUpdateRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,timed: freezed == timed ? _self.timed : timed // ignore: cast_nullable_to_non_nullable
as TimedProgress?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as DocumentProgress?,timeListenedDeltaSeconds: freezed == timeListenedDeltaSeconds ? _self.timeListenedDeltaSeconds : timeListenedDeltaSeconds // ignore: cast_nullable_to_non_nullable
as double?,isFinished: freezed == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool?,hideFromContinueListening: freezed == hideFromContinueListening ? _self.hideFromContinueListening : hideFromContinueListening // ignore: cast_nullable_to_non_nullable
as bool?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimedProgressCopyWith<$Res>? get timed {
    if (_self.timed == null) {
    return null;
  }

  return $TimedProgressCopyWith<$Res>(_self.timed!, (value) {
    return _then(_self.copyWith(timed: value));
  });
}/// Create a copy of ProgressUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DocumentProgressCopyWith<$Res>? get document {
    if (_self.document == null) {
    return null;
  }

  return $DocumentProgressCopyWith<$Res>(_self.document!, (value) {
    return _then(_self.copyWith(document: value));
  });
}
}

// dart format on
