// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloHistoryPageDto {

 List<AudioSiloHistoryDto> get history;@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? get nextCursor;
/// Create a copy of AudioSiloHistoryPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloHistoryPageDtoCopyWith<AudioSiloHistoryPageDto> get copyWith => _$AudioSiloHistoryPageDtoCopyWithImpl<AudioSiloHistoryPageDto>(this as AudioSiloHistoryPageDto, _$identity);

  /// Serializes this AudioSiloHistoryPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloHistoryPageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloHistoryPageDto&&const DeepCollectionEquality().equals(other.history, _this.history)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloHistoryPageDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.history),_this.nextCursor);
}

@override
String toString() {
  final _this = this as AudioSiloHistoryPageDto;
  return 'AudioSiloHistoryPageDto(history: ${_this.history}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $AudioSiloHistoryPageDtoCopyWith<$Res>  {
  factory $AudioSiloHistoryPageDtoCopyWith(AudioSiloHistoryPageDto value, $Res Function(AudioSiloHistoryPageDto) _then) = _$AudioSiloHistoryPageDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloHistoryDto> history,@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor
});




}
/// @nodoc
class _$AudioSiloHistoryPageDtoCopyWithImpl<$Res>
    implements $AudioSiloHistoryPageDtoCopyWith<$Res> {
  _$AudioSiloHistoryPageDtoCopyWithImpl(this._self, this._then);

  final AudioSiloHistoryPageDto _self;
  final $Res Function(AudioSiloHistoryPageDto) _then;

/// Create a copy of AudioSiloHistoryPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? history = null,Object? nextCursor = freezed,}) {
  return _then(AudioSiloHistoryPageDto(
history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<AudioSiloHistoryDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloHistoryPageDto].
extension AudioSiloHistoryPageDtoPatterns on AudioSiloHistoryPageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloHistoryPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloHistoryPageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloHistoryPageDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloHistoryPageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloHistoryPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloHistoryPageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloHistoryDto> history, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloHistoryPageDto() when $default != null:
return $default(_that.history,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloHistoryDto> history, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloHistoryPageDto():
return $default(_that.history,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloHistoryDto> history, @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString)  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloHistoryPageDto() when $default != null:
return $default(_that.history,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloHistoryPageDto implements AudioSiloHistoryPageDto {
  const _AudioSiloHistoryPageDto({ List<AudioSiloHistoryDto> history = const <AudioSiloHistoryDto>[], @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) this.nextCursor}): _history = history;
  factory _AudioSiloHistoryPageDto.fromJson(Map<String, dynamic> json) => _$AudioSiloHistoryPageDtoFromJson(json);

 final  List<AudioSiloHistoryDto> _history;
@override@JsonKey() List<AudioSiloHistoryDto> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) final  String? nextCursor;

/// Create a copy of AudioSiloHistoryPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloHistoryPageDtoCopyWith<_AudioSiloHistoryPageDto> get copyWith => __$AudioSiloHistoryPageDtoCopyWithImpl<_AudioSiloHistoryPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloHistoryPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloHistoryPageDto&&const DeepCollectionEquality().equals(other.history, _history)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_history),nextCursor);
}

@override
String toString() {
    return 'AudioSiloHistoryPageDto(history: $history, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloHistoryPageDtoCopyWith<$Res> implements $AudioSiloHistoryPageDtoCopyWith<$Res> {
  factory _$AudioSiloHistoryPageDtoCopyWith(_AudioSiloHistoryPageDto value, $Res Function(_AudioSiloHistoryPageDto) _then) = __$AudioSiloHistoryPageDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloHistoryDto> history,@JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor
});




}
/// @nodoc
class __$AudioSiloHistoryPageDtoCopyWithImpl<$Res>
    implements _$AudioSiloHistoryPageDtoCopyWith<$Res> {
  __$AudioSiloHistoryPageDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloHistoryPageDto _self;
  final $Res Function(_AudioSiloHistoryPageDto) _then;

/// Create a copy of AudioSiloHistoryPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? history = null,Object? nextCursor = freezed,}) {
  return _then(_AudioSiloHistoryPageDto(
history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<AudioSiloHistoryDto>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloHistoryDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonStringFromDynamic) String? get id;@JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic) double? get fromPos;@JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic) double? get toPos;@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? get startedAt;@JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString) String? get endedAt; AudioSiloBookDto? get book;
/// Create a copy of AudioSiloHistoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloHistoryDtoCopyWith<AudioSiloHistoryDto> get copyWith => _$AudioSiloHistoryDtoCopyWithImpl<AudioSiloHistoryDto>(this as AudioSiloHistoryDto, _$identity);

  /// Serializes this AudioSiloHistoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloHistoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloHistoryDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fromPos, _this.fromPos) || other.fromPos == _this.fromPos)&&(identical(other.toPos, _this.toPos) || other.toPos == _this.toPos)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.book, _this.book) || other.book == _this.book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloHistoryDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.id,_this.fromPos,_this.toPos,_this.startedAt,_this.endedAt,_this.book);
}

@override
String toString() {
  final _this = this as AudioSiloHistoryDto;
  return 'AudioSiloHistoryDto(libraryId: ${_this.libraryId}, path: ${_this.path}, id: ${_this.id}, fromPos: ${_this.fromPos}, toPos: ${_this.toPos}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, book: ${_this.book})';
}


}

/// @nodoc
abstract mixin class $AudioSiloHistoryDtoCopyWith<$Res>  {
  factory $AudioSiloHistoryDtoCopyWith(AudioSiloHistoryDto value, $Res Function(AudioSiloHistoryDto) _then) = _$AudioSiloHistoryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic) double? fromPos,@JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic) double? toPos,@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? startedAt,@JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString) String? endedAt, AudioSiloBookDto? book
});


$AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class _$AudioSiloHistoryDtoCopyWithImpl<$Res>
    implements $AudioSiloHistoryDtoCopyWith<$Res> {
  _$AudioSiloHistoryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloHistoryDto _self;
  final $Res Function(AudioSiloHistoryDto) _then;

/// Create a copy of AudioSiloHistoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? id = freezed,Object? fromPos = freezed,Object? toPos = freezed,Object? startedAt = freezed,Object? endedAt = freezed,Object? book = freezed,}) {
  return _then(AudioSiloHistoryDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,fromPos: freezed == fromPos ? _self.fromPos : fromPos // ignore: cast_nullable_to_non_nullable
as double?,toPos: freezed == toPos ? _self.toPos : toPos // ignore: cast_nullable_to_non_nullable
as double?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}
/// Create a copy of AudioSiloHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<$Res>? get book {
    if (_self.book == null) {
    return null;
  }

  return $AudioSiloBookDtoCopyWith<$Res>(_self.book!, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloHistoryDto].
extension AudioSiloHistoryDtoPatterns on AudioSiloHistoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloHistoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloHistoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloHistoryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloHistoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloHistoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloHistoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic)  double? fromPos, @JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic)  double? toPos, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString)  String? startedAt, @JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString)  String? endedAt,  AudioSiloBookDto? book)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloHistoryDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.id,_that.fromPos,_that.toPos,_that.startedAt,_that.endedAt,_that.book);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic)  double? fromPos, @JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic)  double? toPos, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString)  String? startedAt, @JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString)  String? endedAt,  AudioSiloBookDto? book)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloHistoryDto():
return $default(_that.libraryId,_that.path,_that.id,_that.fromPos,_that.toPos,_that.startedAt,_that.endedAt,_that.book);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonStringFromDynamic)  String? id, @JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic)  double? fromPos, @JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic)  double? toPos, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString)  String? startedAt, @JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString)  String? endedAt,  AudioSiloBookDto? book)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloHistoryDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.id,_that.fromPos,_that.toPos,_that.startedAt,_that.endedAt,_that.book);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloHistoryDto implements AudioSiloHistoryDto {
  const _AudioSiloHistoryDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonStringFromDynamic) this.id, @JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic) this.fromPos, @JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic) this.toPos, @JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) this.startedAt, @JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString) this.endedAt, this.book});
  factory _AudioSiloHistoryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloHistoryDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonStringFromDynamic) final  String? id;
@override@JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic) final  double? fromPos;
@override@JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic) final  double? toPos;
@override@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) final  String? startedAt;
@override@JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString) final  String? endedAt;
@override final  AudioSiloBookDto? book;

/// Create a copy of AudioSiloHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloHistoryDtoCopyWith<_AudioSiloHistoryDto> get copyWith => __$AudioSiloHistoryDtoCopyWithImpl<_AudioSiloHistoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloHistoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloHistoryDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.id, id) || other.id == id)&&(identical(other.fromPos, fromPos) || other.fromPos == fromPos)&&(identical(other.toPos, toPos) || other.toPos == toPos)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.book, book) || other.book == book));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,id,fromPos,toPos,startedAt,endedAt,book);
}

@override
String toString() {
    return 'AudioSiloHistoryDto(libraryId: $libraryId, path: $path, id: $id, fromPos: $fromPos, toPos: $toPos, startedAt: $startedAt, endedAt: $endedAt, book: $book)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloHistoryDtoCopyWith<$Res> implements $AudioSiloHistoryDtoCopyWith<$Res> {
  factory _$AudioSiloHistoryDtoCopyWith(_AudioSiloHistoryDto value, $Res Function(_AudioSiloHistoryDto) _then) = __$AudioSiloHistoryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonStringFromDynamic) String? id,@JsonKey(name: 'from_pos', fromJson: jsonDoubleFromDynamic) double? fromPos,@JsonKey(name: 'to_pos', fromJson: jsonDoubleFromDynamic) double? toPos,@JsonKey(name: 'started_at', fromJson: jsonNonEmptyString) String? startedAt,@JsonKey(name: 'ended_at', fromJson: jsonNonEmptyString) String? endedAt, AudioSiloBookDto? book
});


@override $AudioSiloBookDtoCopyWith<$Res>? get book;

}
/// @nodoc
class __$AudioSiloHistoryDtoCopyWithImpl<$Res>
    implements _$AudioSiloHistoryDtoCopyWith<$Res> {
  __$AudioSiloHistoryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloHistoryDto _self;
  final $Res Function(_AudioSiloHistoryDto) _then;

/// Create a copy of AudioSiloHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? id = freezed,Object? fromPos = freezed,Object? toPos = freezed,Object? startedAt = freezed,Object? endedAt = freezed,Object? book = freezed,}) {
  return _then(_AudioSiloHistoryDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,fromPos: freezed == fromPos ? _self.fromPos : fromPos // ignore: cast_nullable_to_non_nullable
as double?,toPos: freezed == toPos ? _self.toPos : toPos // ignore: cast_nullable_to_non_nullable
as double?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,
  ));
}

/// Create a copy of AudioSiloHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloBookDtoCopyWith<$Res>? get book {
    if (_self.book == null) {
    return null;
  }

  return $AudioSiloBookDtoCopyWith<$Res>(_self.book!, (value) {
    return _then(_self.copyWith(book: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloGoalStatusDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get year;@JsonKey(fromJson: jsonIntFromDynamic) int? get finished; AudioSiloGoalDto? get goal;
/// Create a copy of AudioSiloGoalStatusDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloGoalStatusDtoCopyWith<AudioSiloGoalStatusDto> get copyWith => _$AudioSiloGoalStatusDtoCopyWithImpl<AudioSiloGoalStatusDto>(this as AudioSiloGoalStatusDto, _$identity);

  /// Serializes this AudioSiloGoalStatusDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloGoalStatusDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloGoalStatusDto&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.finished, _this.finished) || other.finished == _this.finished)&&(identical(other.goal, _this.goal) || other.goal == _this.goal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloGoalStatusDto;
  return Object.hash(runtimeType,_this.year,_this.finished,_this.goal);
}

@override
String toString() {
  final _this = this as AudioSiloGoalStatusDto;
  return 'AudioSiloGoalStatusDto(year: ${_this.year}, finished: ${_this.finished}, goal: ${_this.goal})';
}


}

/// @nodoc
abstract mixin class $AudioSiloGoalStatusDtoCopyWith<$Res>  {
  factory $AudioSiloGoalStatusDtoCopyWith(AudioSiloGoalStatusDto value, $Res Function(AudioSiloGoalStatusDto) _then) = _$AudioSiloGoalStatusDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? year,@JsonKey(fromJson: jsonIntFromDynamic) int? finished, AudioSiloGoalDto? goal
});


$AudioSiloGoalDtoCopyWith<$Res>? get goal;

}
/// @nodoc
class _$AudioSiloGoalStatusDtoCopyWithImpl<$Res>
    implements $AudioSiloGoalStatusDtoCopyWith<$Res> {
  _$AudioSiloGoalStatusDtoCopyWithImpl(this._self, this._then);

  final AudioSiloGoalStatusDto _self;
  final $Res Function(AudioSiloGoalStatusDto) _then;

/// Create a copy of AudioSiloGoalStatusDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = freezed,Object? finished = freezed,Object? goal = freezed,}) {
  return _then(AudioSiloGoalStatusDto(
year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,finished: freezed == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as int?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as AudioSiloGoalDto?,
  ));
}
/// Create a copy of AudioSiloGoalStatusDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloGoalDtoCopyWith<$Res>? get goal {
    if (_self.goal == null) {
    return null;
  }

  return $AudioSiloGoalDtoCopyWith<$Res>(_self.goal!, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloGoalStatusDto].
extension AudioSiloGoalStatusDtoPatterns on AudioSiloGoalStatusDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloGoalStatusDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloGoalStatusDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloGoalStatusDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloGoalStatusDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloGoalStatusDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloGoalStatusDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? year, @JsonKey(fromJson: jsonIntFromDynamic)  int? finished,  AudioSiloGoalDto? goal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloGoalStatusDto() when $default != null:
return $default(_that.year,_that.finished,_that.goal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? year, @JsonKey(fromJson: jsonIntFromDynamic)  int? finished,  AudioSiloGoalDto? goal)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloGoalStatusDto():
return $default(_that.year,_that.finished,_that.goal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? year, @JsonKey(fromJson: jsonIntFromDynamic)  int? finished,  AudioSiloGoalDto? goal)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloGoalStatusDto() when $default != null:
return $default(_that.year,_that.finished,_that.goal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloGoalStatusDto implements AudioSiloGoalStatusDto {
  const _AudioSiloGoalStatusDto({@JsonKey(fromJson: jsonIntFromDynamic) this.year, @JsonKey(fromJson: jsonIntFromDynamic) this.finished, this.goal});
  factory _AudioSiloGoalStatusDto.fromJson(Map<String, dynamic> json) => _$AudioSiloGoalStatusDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? year;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? finished;
@override final  AudioSiloGoalDto? goal;

/// Create a copy of AudioSiloGoalStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloGoalStatusDtoCopyWith<_AudioSiloGoalStatusDto> get copyWith => __$AudioSiloGoalStatusDtoCopyWithImpl<_AudioSiloGoalStatusDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloGoalStatusDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloGoalStatusDto&&(identical(other.year, year) || other.year == year)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.goal, goal) || other.goal == goal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,finished,goal);
}

@override
String toString() {
    return 'AudioSiloGoalStatusDto(year: $year, finished: $finished, goal: $goal)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloGoalStatusDtoCopyWith<$Res> implements $AudioSiloGoalStatusDtoCopyWith<$Res> {
  factory _$AudioSiloGoalStatusDtoCopyWith(_AudioSiloGoalStatusDto value, $Res Function(_AudioSiloGoalStatusDto) _then) = __$AudioSiloGoalStatusDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? year,@JsonKey(fromJson: jsonIntFromDynamic) int? finished, AudioSiloGoalDto? goal
});


@override $AudioSiloGoalDtoCopyWith<$Res>? get goal;

}
/// @nodoc
class __$AudioSiloGoalStatusDtoCopyWithImpl<$Res>
    implements _$AudioSiloGoalStatusDtoCopyWith<$Res> {
  __$AudioSiloGoalStatusDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloGoalStatusDto _self;
  final $Res Function(_AudioSiloGoalStatusDto) _then;

/// Create a copy of AudioSiloGoalStatusDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = freezed,Object? finished = freezed,Object? goal = freezed,}) {
  return _then(_AudioSiloGoalStatusDto(
year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,finished: freezed == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as int?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as AudioSiloGoalDto?,
  ));
}

/// Create a copy of AudioSiloGoalStatusDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloGoalDtoCopyWith<$Res>? get goal {
    if (_self.goal == null) {
    return null;
  }

  return $AudioSiloGoalDtoCopyWith<$Res>(_self.goal!, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloGoalDto {

@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic) int? get booksPerYear;@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? get updatedAt;
/// Create a copy of AudioSiloGoalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloGoalDtoCopyWith<AudioSiloGoalDto> get copyWith => _$AudioSiloGoalDtoCopyWithImpl<AudioSiloGoalDto>(this as AudioSiloGoalDto, _$identity);

  /// Serializes this AudioSiloGoalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloGoalDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloGoalDto&&(identical(other.booksPerYear, _this.booksPerYear) || other.booksPerYear == _this.booksPerYear)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloGoalDto;
  return Object.hash(runtimeType,_this.booksPerYear,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AudioSiloGoalDto;
  return 'AudioSiloGoalDto(booksPerYear: ${_this.booksPerYear}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloGoalDtoCopyWith<$Res>  {
  factory $AudioSiloGoalDtoCopyWith(AudioSiloGoalDto value, $Res Function(AudioSiloGoalDto) _then) = _$AudioSiloGoalDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic) int? booksPerYear,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt
});




}
/// @nodoc
class _$AudioSiloGoalDtoCopyWithImpl<$Res>
    implements $AudioSiloGoalDtoCopyWith<$Res> {
  _$AudioSiloGoalDtoCopyWithImpl(this._self, this._then);

  final AudioSiloGoalDto _self;
  final $Res Function(AudioSiloGoalDto) _then;

/// Create a copy of AudioSiloGoalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booksPerYear = freezed,Object? updatedAt = freezed,}) {
  return _then(AudioSiloGoalDto(
booksPerYear: freezed == booksPerYear ? _self.booksPerYear : booksPerYear // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloGoalDto].
extension AudioSiloGoalDtoPatterns on AudioSiloGoalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloGoalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloGoalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloGoalDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloGoalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloGoalDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloGoalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic)  int? booksPerYear, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloGoalDto() when $default != null:
return $default(_that.booksPerYear,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic)  int? booksPerYear, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloGoalDto():
return $default(_that.booksPerYear,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic)  int? booksPerYear, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString)  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloGoalDto() when $default != null:
return $default(_that.booksPerYear,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloGoalDto implements AudioSiloGoalDto {
  const _AudioSiloGoalDto({@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic) this.booksPerYear, @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) this.updatedAt});
  factory _AudioSiloGoalDto.fromJson(Map<String, dynamic> json) => _$AudioSiloGoalDtoFromJson(json);

@override@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic) final  int? booksPerYear;
@override@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) final  String? updatedAt;

/// Create a copy of AudioSiloGoalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloGoalDtoCopyWith<_AudioSiloGoalDto> get copyWith => __$AudioSiloGoalDtoCopyWithImpl<_AudioSiloGoalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloGoalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloGoalDto&&(identical(other.booksPerYear, booksPerYear) || other.booksPerYear == booksPerYear)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,booksPerYear,updatedAt);
}

@override
String toString() {
    return 'AudioSiloGoalDto(booksPerYear: $booksPerYear, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloGoalDtoCopyWith<$Res> implements $AudioSiloGoalDtoCopyWith<$Res> {
  factory _$AudioSiloGoalDtoCopyWith(_AudioSiloGoalDto value, $Res Function(_AudioSiloGoalDto) _then) = __$AudioSiloGoalDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'books_per_year', fromJson: jsonIntFromDynamic) int? booksPerYear,@JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt
});




}
/// @nodoc
class __$AudioSiloGoalDtoCopyWithImpl<$Res>
    implements _$AudioSiloGoalDtoCopyWith<$Res> {
  __$AudioSiloGoalDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloGoalDto _self;
  final $Res Function(_AudioSiloGoalDto) _then;

/// Create a copy of AudioSiloGoalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booksPerYear = freezed,Object? updatedAt = freezed,}) {
  return _then(_AudioSiloGoalDto(
booksPerYear: freezed == booksPerYear ? _self.booksPerYear : booksPerYear // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloStatsResponseDto {

 AudioSiloStatsDto get stats;
/// Create a copy of AudioSiloStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloStatsResponseDtoCopyWith<AudioSiloStatsResponseDto> get copyWith => _$AudioSiloStatsResponseDtoCopyWithImpl<AudioSiloStatsResponseDto>(this as AudioSiloStatsResponseDto, _$identity);

  /// Serializes this AudioSiloStatsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloStatsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloStatsResponseDto&&(identical(other.stats, _this.stats) || other.stats == _this.stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloStatsResponseDto;
  return Object.hash(runtimeType,_this.stats);
}

@override
String toString() {
  final _this = this as AudioSiloStatsResponseDto;
  return 'AudioSiloStatsResponseDto(stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $AudioSiloStatsResponseDtoCopyWith<$Res>  {
  factory $AudioSiloStatsResponseDtoCopyWith(AudioSiloStatsResponseDto value, $Res Function(AudioSiloStatsResponseDto) _then) = _$AudioSiloStatsResponseDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloStatsDto stats
});


$AudioSiloStatsDtoCopyWith<$Res> get stats;

}
/// @nodoc
class _$AudioSiloStatsResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloStatsResponseDtoCopyWith<$Res> {
  _$AudioSiloStatsResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloStatsResponseDto _self;
  final $Res Function(AudioSiloStatsResponseDto) _then;

/// Create a copy of AudioSiloStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stats = null,}) {
  return _then(AudioSiloStatsResponseDto(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as AudioSiloStatsDto,
  ));
}
/// Create a copy of AudioSiloStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloStatsDtoCopyWith<$Res> get stats {
  
  return $AudioSiloStatsDtoCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloStatsResponseDto].
extension AudioSiloStatsResponseDtoPatterns on AudioSiloStatsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloStatsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloStatsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloStatsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloStatsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloStatsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloStatsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloStatsDto stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloStatsResponseDto() when $default != null:
return $default(_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloStatsDto stats)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloStatsResponseDto():
return $default(_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloStatsDto stats)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloStatsResponseDto() when $default != null:
return $default(_that.stats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloStatsResponseDto implements AudioSiloStatsResponseDto {
  const _AudioSiloStatsResponseDto({required this.stats});
  factory _AudioSiloStatsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloStatsResponseDtoFromJson(json);

@override final  AudioSiloStatsDto stats;

/// Create a copy of AudioSiloStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloStatsResponseDtoCopyWith<_AudioSiloStatsResponseDto> get copyWith => __$AudioSiloStatsResponseDtoCopyWithImpl<_AudioSiloStatsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloStatsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloStatsResponseDto&&(identical(other.stats, stats) || other.stats == stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stats);
}

@override
String toString() {
    return 'AudioSiloStatsResponseDto(stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloStatsResponseDtoCopyWith<$Res> implements $AudioSiloStatsResponseDtoCopyWith<$Res> {
  factory _$AudioSiloStatsResponseDtoCopyWith(_AudioSiloStatsResponseDto value, $Res Function(_AudioSiloStatsResponseDto) _then) = __$AudioSiloStatsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloStatsDto stats
});


@override $AudioSiloStatsDtoCopyWith<$Res> get stats;

}
/// @nodoc
class __$AudioSiloStatsResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloStatsResponseDtoCopyWith<$Res> {
  __$AudioSiloStatsResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloStatsResponseDto _self;
  final $Res Function(_AudioSiloStatsResponseDto) _then;

/// Create a copy of AudioSiloStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stats = null,}) {
  return _then(_AudioSiloStatsResponseDto(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as AudioSiloStatsDto,
  ));
}

/// Create a copy of AudioSiloStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloStatsDtoCopyWith<$Res> get stats {
  
  return $AudioSiloStatsDtoCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloStatsDto {

 AudioSiloTotalsDto get totals; List<AudioSiloDayDto> get days;@JsonKey(name: 'hour_weekday') List<List<double>> get hourWeekday;@JsonKey(name: 'top_books') List<AudioSiloTopBookDto> get topBooks;@JsonKey(name: 'top_authors') List<AudioSiloTopAuthorDto> get topAuthors;
/// Create a copy of AudioSiloStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloStatsDtoCopyWith<AudioSiloStatsDto> get copyWith => _$AudioSiloStatsDtoCopyWithImpl<AudioSiloStatsDto>(this as AudioSiloStatsDto, _$identity);

  /// Serializes this AudioSiloStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloStatsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloStatsDto&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.hourWeekday, _this.hourWeekday)&&const DeepCollectionEquality().equals(other.topBooks, _this.topBooks)&&const DeepCollectionEquality().equals(other.topAuthors, _this.topAuthors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloStatsDto;
  return Object.hash(runtimeType,_this.totals,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.hourWeekday),const DeepCollectionEquality().hash(_this.topBooks),const DeepCollectionEquality().hash(_this.topAuthors));
}

@override
String toString() {
  final _this = this as AudioSiloStatsDto;
  return 'AudioSiloStatsDto(totals: ${_this.totals}, days: ${_this.days}, hourWeekday: ${_this.hourWeekday}, topBooks: ${_this.topBooks}, topAuthors: ${_this.topAuthors})';
}


}

/// @nodoc
abstract mixin class $AudioSiloStatsDtoCopyWith<$Res>  {
  factory $AudioSiloStatsDtoCopyWith(AudioSiloStatsDto value, $Res Function(AudioSiloStatsDto) _then) = _$AudioSiloStatsDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloTotalsDto totals, List<AudioSiloDayDto> days,@JsonKey(name: 'hour_weekday') List<List<double>> hourWeekday,@JsonKey(name: 'top_books') List<AudioSiloTopBookDto> topBooks,@JsonKey(name: 'top_authors') List<AudioSiloTopAuthorDto> topAuthors
});


$AudioSiloTotalsDtoCopyWith<$Res> get totals;

}
/// @nodoc
class _$AudioSiloStatsDtoCopyWithImpl<$Res>
    implements $AudioSiloStatsDtoCopyWith<$Res> {
  _$AudioSiloStatsDtoCopyWithImpl(this._self, this._then);

  final AudioSiloStatsDto _self;
  final $Res Function(AudioSiloStatsDto) _then;

/// Create a copy of AudioSiloStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totals = null,Object? days = null,Object? hourWeekday = null,Object? topBooks = null,Object? topAuthors = null,}) {
  return _then(AudioSiloStatsDto(
totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as AudioSiloTotalsDto,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<AudioSiloDayDto>,hourWeekday: null == hourWeekday ? _self.hourWeekday : hourWeekday // ignore: cast_nullable_to_non_nullable
as List<List<double>>,topBooks: null == topBooks ? _self.topBooks : topBooks // ignore: cast_nullable_to_non_nullable
as List<AudioSiloTopBookDto>,topAuthors: null == topAuthors ? _self.topAuthors : topAuthors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloTopAuthorDto>,
  ));
}
/// Create a copy of AudioSiloStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloTotalsDtoCopyWith<$Res> get totals {
  
  return $AudioSiloTotalsDtoCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloStatsDto].
extension AudioSiloStatsDtoPatterns on AudioSiloStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloTotalsDto totals,  List<AudioSiloDayDto> days, @JsonKey(name: 'hour_weekday')  List<List<double>> hourWeekday, @JsonKey(name: 'top_books')  List<AudioSiloTopBookDto> topBooks, @JsonKey(name: 'top_authors')  List<AudioSiloTopAuthorDto> topAuthors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloStatsDto() when $default != null:
return $default(_that.totals,_that.days,_that.hourWeekday,_that.topBooks,_that.topAuthors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloTotalsDto totals,  List<AudioSiloDayDto> days, @JsonKey(name: 'hour_weekday')  List<List<double>> hourWeekday, @JsonKey(name: 'top_books')  List<AudioSiloTopBookDto> topBooks, @JsonKey(name: 'top_authors')  List<AudioSiloTopAuthorDto> topAuthors)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloStatsDto():
return $default(_that.totals,_that.days,_that.hourWeekday,_that.topBooks,_that.topAuthors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloTotalsDto totals,  List<AudioSiloDayDto> days, @JsonKey(name: 'hour_weekday')  List<List<double>> hourWeekday, @JsonKey(name: 'top_books')  List<AudioSiloTopBookDto> topBooks, @JsonKey(name: 'top_authors')  List<AudioSiloTopAuthorDto> topAuthors)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloStatsDto() when $default != null:
return $default(_that.totals,_that.days,_that.hourWeekday,_that.topBooks,_that.topAuthors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloStatsDto implements AudioSiloStatsDto {
  const _AudioSiloStatsDto({required this.totals,  List<AudioSiloDayDto> days = const <AudioSiloDayDto>[], @JsonKey(name: 'hour_weekday')  List<List<double>> hourWeekday = const <List<double>>[], @JsonKey(name: 'top_books')  List<AudioSiloTopBookDto> topBooks = const <AudioSiloTopBookDto>[], @JsonKey(name: 'top_authors')  List<AudioSiloTopAuthorDto> topAuthors = const <AudioSiloTopAuthorDto>[]}): _days = days,_hourWeekday = hourWeekday,_topBooks = topBooks,_topAuthors = topAuthors;
  factory _AudioSiloStatsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloStatsDtoFromJson(json);

@override final  AudioSiloTotalsDto totals;
 final  List<AudioSiloDayDto> _days;
@override@JsonKey() List<AudioSiloDayDto> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<List<double>> _hourWeekday;
@override@JsonKey(name: 'hour_weekday') List<List<double>> get hourWeekday {
  if (_hourWeekday is EqualUnmodifiableListView) return _hourWeekday;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hourWeekday);
}

 final  List<AudioSiloTopBookDto> _topBooks;
@override@JsonKey(name: 'top_books') List<AudioSiloTopBookDto> get topBooks {
  if (_topBooks is EqualUnmodifiableListView) return _topBooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topBooks);
}

 final  List<AudioSiloTopAuthorDto> _topAuthors;
@override@JsonKey(name: 'top_authors') List<AudioSiloTopAuthorDto> get topAuthors {
  if (_topAuthors is EqualUnmodifiableListView) return _topAuthors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topAuthors);
}


/// Create a copy of AudioSiloStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloStatsDtoCopyWith<_AudioSiloStatsDto> get copyWith => __$AudioSiloStatsDtoCopyWithImpl<_AudioSiloStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloStatsDto&&(identical(other.totals, totals) || other.totals == totals)&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.hourWeekday, _hourWeekday)&&const DeepCollectionEquality().equals(other.topBooks, _topBooks)&&const DeepCollectionEquality().equals(other.topAuthors, _topAuthors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totals,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_hourWeekday),const DeepCollectionEquality().hash(_topBooks),const DeepCollectionEquality().hash(_topAuthors));
}

@override
String toString() {
    return 'AudioSiloStatsDto(totals: $totals, days: $days, hourWeekday: $hourWeekday, topBooks: $topBooks, topAuthors: $topAuthors)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloStatsDtoCopyWith<$Res> implements $AudioSiloStatsDtoCopyWith<$Res> {
  factory _$AudioSiloStatsDtoCopyWith(_AudioSiloStatsDto value, $Res Function(_AudioSiloStatsDto) _then) = __$AudioSiloStatsDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloTotalsDto totals, List<AudioSiloDayDto> days,@JsonKey(name: 'hour_weekday') List<List<double>> hourWeekday,@JsonKey(name: 'top_books') List<AudioSiloTopBookDto> topBooks,@JsonKey(name: 'top_authors') List<AudioSiloTopAuthorDto> topAuthors
});


@override $AudioSiloTotalsDtoCopyWith<$Res> get totals;

}
/// @nodoc
class __$AudioSiloStatsDtoCopyWithImpl<$Res>
    implements _$AudioSiloStatsDtoCopyWith<$Res> {
  __$AudioSiloStatsDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloStatsDto _self;
  final $Res Function(_AudioSiloStatsDto) _then;

/// Create a copy of AudioSiloStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totals = null,Object? days = null,Object? hourWeekday = null,Object? topBooks = null,Object? topAuthors = null,}) {
  return _then(_AudioSiloStatsDto(
totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as AudioSiloTotalsDto,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<AudioSiloDayDto>,hourWeekday: null == hourWeekday ? _self._hourWeekday : hourWeekday // ignore: cast_nullable_to_non_nullable
as List<List<double>>,topBooks: null == topBooks ? _self._topBooks : topBooks // ignore: cast_nullable_to_non_nullable
as List<AudioSiloTopBookDto>,topAuthors: null == topAuthors ? _self._topAuthors : topAuthors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloTopAuthorDto>,
  ));
}

/// Create a copy of AudioSiloStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloTotalsDtoCopyWith<$Res> get totals {
  
  return $AudioSiloTotalsDtoCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloTotalsDto {

@JsonKey(fromJson: jsonDoubleFromDynamic) double? get listened;@JsonKey(fromJson: jsonIntFromDynamic) int? get finished;
/// Create a copy of AudioSiloTotalsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloTotalsDtoCopyWith<AudioSiloTotalsDto> get copyWith => _$AudioSiloTotalsDtoCopyWithImpl<AudioSiloTotalsDto>(this as AudioSiloTotalsDto, _$identity);

  /// Serializes this AudioSiloTotalsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloTotalsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloTotalsDto&&(identical(other.listened, _this.listened) || other.listened == _this.listened)&&(identical(other.finished, _this.finished) || other.finished == _this.finished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloTotalsDto;
  return Object.hash(runtimeType,_this.listened,_this.finished);
}

@override
String toString() {
  final _this = this as AudioSiloTotalsDto;
  return 'AudioSiloTotalsDto(listened: ${_this.listened}, finished: ${_this.finished})';
}


}

/// @nodoc
abstract mixin class $AudioSiloTotalsDtoCopyWith<$Res>  {
  factory $AudioSiloTotalsDtoCopyWith(AudioSiloTotalsDto value, $Res Function(AudioSiloTotalsDto) _then) = _$AudioSiloTotalsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened,@JsonKey(fromJson: jsonIntFromDynamic) int? finished
});




}
/// @nodoc
class _$AudioSiloTotalsDtoCopyWithImpl<$Res>
    implements $AudioSiloTotalsDtoCopyWith<$Res> {
  _$AudioSiloTotalsDtoCopyWithImpl(this._self, this._then);

  final AudioSiloTotalsDto _self;
  final $Res Function(AudioSiloTotalsDto) _then;

/// Create a copy of AudioSiloTotalsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listened = freezed,Object? finished = freezed,}) {
  return _then(AudioSiloTotalsDto(
listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,finished: freezed == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloTotalsDto].
extension AudioSiloTotalsDtoPatterns on AudioSiloTotalsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloTotalsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloTotalsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloTotalsDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloTotalsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloTotalsDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloTotalsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened, @JsonKey(fromJson: jsonIntFromDynamic)  int? finished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloTotalsDto() when $default != null:
return $default(_that.listened,_that.finished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened, @JsonKey(fromJson: jsonIntFromDynamic)  int? finished)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloTotalsDto():
return $default(_that.listened,_that.finished);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened, @JsonKey(fromJson: jsonIntFromDynamic)  int? finished)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloTotalsDto() when $default != null:
return $default(_that.listened,_that.finished);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloTotalsDto implements AudioSiloTotalsDto {
  const _AudioSiloTotalsDto({@JsonKey(fromJson: jsonDoubleFromDynamic) this.listened, @JsonKey(fromJson: jsonIntFromDynamic) this.finished});
  factory _AudioSiloTotalsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloTotalsDtoFromJson(json);

@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? listened;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? finished;

/// Create a copy of AudioSiloTotalsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloTotalsDtoCopyWith<_AudioSiloTotalsDto> get copyWith => __$AudioSiloTotalsDtoCopyWithImpl<_AudioSiloTotalsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloTotalsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloTotalsDto&&(identical(other.listened, listened) || other.listened == listened)&&(identical(other.finished, finished) || other.finished == finished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,listened,finished);
}

@override
String toString() {
    return 'AudioSiloTotalsDto(listened: $listened, finished: $finished)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloTotalsDtoCopyWith<$Res> implements $AudioSiloTotalsDtoCopyWith<$Res> {
  factory _$AudioSiloTotalsDtoCopyWith(_AudioSiloTotalsDto value, $Res Function(_AudioSiloTotalsDto) _then) = __$AudioSiloTotalsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened,@JsonKey(fromJson: jsonIntFromDynamic) int? finished
});




}
/// @nodoc
class __$AudioSiloTotalsDtoCopyWithImpl<$Res>
    implements _$AudioSiloTotalsDtoCopyWith<$Res> {
  __$AudioSiloTotalsDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloTotalsDto _self;
  final $Res Function(_AudioSiloTotalsDto) _then;

/// Create a copy of AudioSiloTotalsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listened = freezed,Object? finished = freezed,}) {
  return _then(_AudioSiloTotalsDto(
listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,finished: freezed == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloDayDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get date;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get listened;
/// Create a copy of AudioSiloDayDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloDayDtoCopyWith<AudioSiloDayDto> get copyWith => _$AudioSiloDayDtoCopyWithImpl<AudioSiloDayDto>(this as AudioSiloDayDto, _$identity);

  /// Serializes this AudioSiloDayDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloDayDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloDayDto&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.listened, _this.listened) || other.listened == _this.listened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloDayDto;
  return Object.hash(runtimeType,_this.date,_this.listened);
}

@override
String toString() {
  final _this = this as AudioSiloDayDto;
  return 'AudioSiloDayDto(date: ${_this.date}, listened: ${_this.listened})';
}


}

/// @nodoc
abstract mixin class $AudioSiloDayDtoCopyWith<$Res>  {
  factory $AudioSiloDayDtoCopyWith(AudioSiloDayDto value, $Res Function(AudioSiloDayDto) _then) = _$AudioSiloDayDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? date,@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened
});




}
/// @nodoc
class _$AudioSiloDayDtoCopyWithImpl<$Res>
    implements $AudioSiloDayDtoCopyWith<$Res> {
  _$AudioSiloDayDtoCopyWithImpl(this._self, this._then);

  final AudioSiloDayDto _self;
  final $Res Function(AudioSiloDayDto) _then;

/// Create a copy of AudioSiloDayDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? listened = freezed,}) {
  return _then(AudioSiloDayDto(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloDayDto].
extension AudioSiloDayDtoPatterns on AudioSiloDayDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloDayDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloDayDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloDayDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDayDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloDayDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDayDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? date, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloDayDto() when $default != null:
return $default(_that.date,_that.listened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? date, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDayDto():
return $default(_that.date,_that.listened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? date, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDayDto() when $default != null:
return $default(_that.date,_that.listened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloDayDto implements AudioSiloDayDto {
  const _AudioSiloDayDto({@JsonKey(fromJson: jsonNonEmptyString) this.date, @JsonKey(fromJson: jsonDoubleFromDynamic) this.listened});
  factory _AudioSiloDayDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDayDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? date;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? listened;

/// Create a copy of AudioSiloDayDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloDayDtoCopyWith<_AudioSiloDayDto> get copyWith => __$AudioSiloDayDtoCopyWithImpl<_AudioSiloDayDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloDayDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloDayDto&&(identical(other.date, date) || other.date == date)&&(identical(other.listened, listened) || other.listened == listened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,listened);
}

@override
String toString() {
    return 'AudioSiloDayDto(date: $date, listened: $listened)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloDayDtoCopyWith<$Res> implements $AudioSiloDayDtoCopyWith<$Res> {
  factory _$AudioSiloDayDtoCopyWith(_AudioSiloDayDto value, $Res Function(_AudioSiloDayDto) _then) = __$AudioSiloDayDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? date,@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened
});




}
/// @nodoc
class __$AudioSiloDayDtoCopyWithImpl<$Res>
    implements _$AudioSiloDayDtoCopyWith<$Res> {
  __$AudioSiloDayDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloDayDto _self;
  final $Res Function(_AudioSiloDayDto) _then;

/// Create a copy of AudioSiloDayDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? listened = freezed,}) {
  return _then(_AudioSiloDayDto(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloTopBookDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get author;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get listened;
/// Create a copy of AudioSiloTopBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloTopBookDtoCopyWith<AudioSiloTopBookDto> get copyWith => _$AudioSiloTopBookDtoCopyWithImpl<AudioSiloTopBookDto>(this as AudioSiloTopBookDto, _$identity);

  /// Serializes this AudioSiloTopBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloTopBookDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloTopBookDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.listened, _this.listened) || other.listened == _this.listened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloTopBookDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path,_this.title,_this.author,_this.listened);
}

@override
String toString() {
  final _this = this as AudioSiloTopBookDto;
  return 'AudioSiloTopBookDto(libraryId: ${_this.libraryId}, path: ${_this.path}, title: ${_this.title}, author: ${_this.author}, listened: ${_this.listened})';
}


}

/// @nodoc
abstract mixin class $AudioSiloTopBookDtoCopyWith<$Res>  {
  factory $AudioSiloTopBookDtoCopyWith(AudioSiloTopBookDto value, $Res Function(AudioSiloTopBookDto) _then) = _$AudioSiloTopBookDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened
});




}
/// @nodoc
class _$AudioSiloTopBookDtoCopyWithImpl<$Res>
    implements $AudioSiloTopBookDtoCopyWith<$Res> {
  _$AudioSiloTopBookDtoCopyWithImpl(this._self, this._then);

  final AudioSiloTopBookDto _self;
  final $Res Function(AudioSiloTopBookDto) _then;

/// Create a copy of AudioSiloTopBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,Object? title = freezed,Object? author = freezed,Object? listened = freezed,}) {
  return _then(AudioSiloTopBookDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloTopBookDto].
extension AudioSiloTopBookDtoPatterns on AudioSiloTopBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloTopBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloTopBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloTopBookDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloTopBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloTopBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloTopBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloTopBookDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.title,_that.author,_that.listened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloTopBookDto():
return $default(_that.libraryId,_that.path,_that.title,_that.author,_that.listened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? author, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloTopBookDto() when $default != null:
return $default(_that.libraryId,_that.path,_that.title,_that.author,_that.listened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloTopBookDto implements AudioSiloTopBookDto {
  const _AudioSiloTopBookDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.author, @JsonKey(fromJson: jsonDoubleFromDynamic) this.listened});
  factory _AudioSiloTopBookDto.fromJson(Map<String, dynamic> json) => _$AudioSiloTopBookDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? author;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? listened;

/// Create a copy of AudioSiloTopBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloTopBookDtoCopyWith<_AudioSiloTopBookDto> get copyWith => __$AudioSiloTopBookDtoCopyWithImpl<_AudioSiloTopBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloTopBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloTopBookDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.listened, listened) || other.listened == listened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path,title,author,listened);
}

@override
String toString() {
    return 'AudioSiloTopBookDto(libraryId: $libraryId, path: $path, title: $title, author: $author, listened: $listened)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloTopBookDtoCopyWith<$Res> implements $AudioSiloTopBookDtoCopyWith<$Res> {
  factory _$AudioSiloTopBookDtoCopyWith(_AudioSiloTopBookDto value, $Res Function(_AudioSiloTopBookDto) _then) = __$AudioSiloTopBookDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? author,@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened
});




}
/// @nodoc
class __$AudioSiloTopBookDtoCopyWithImpl<$Res>
    implements _$AudioSiloTopBookDtoCopyWith<$Res> {
  __$AudioSiloTopBookDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloTopBookDto _self;
  final $Res Function(_AudioSiloTopBookDto) _then;

/// Create a copy of AudioSiloTopBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,Object? title = freezed,Object? author = freezed,Object? listened = freezed,}) {
  return _then(_AudioSiloTopBookDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloTopAuthorDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonDoubleFromDynamic) double? get listened;
/// Create a copy of AudioSiloTopAuthorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloTopAuthorDtoCopyWith<AudioSiloTopAuthorDto> get copyWith => _$AudioSiloTopAuthorDtoCopyWithImpl<AudioSiloTopAuthorDto>(this as AudioSiloTopAuthorDto, _$identity);

  /// Serializes this AudioSiloTopAuthorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloTopAuthorDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloTopAuthorDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.listened, _this.listened) || other.listened == _this.listened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloTopAuthorDto;
  return Object.hash(runtimeType,_this.name,_this.listened);
}

@override
String toString() {
  final _this = this as AudioSiloTopAuthorDto;
  return 'AudioSiloTopAuthorDto(name: ${_this.name}, listened: ${_this.listened})';
}


}

/// @nodoc
abstract mixin class $AudioSiloTopAuthorDtoCopyWith<$Res>  {
  factory $AudioSiloTopAuthorDtoCopyWith(AudioSiloTopAuthorDto value, $Res Function(AudioSiloTopAuthorDto) _then) = _$AudioSiloTopAuthorDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened
});




}
/// @nodoc
class _$AudioSiloTopAuthorDtoCopyWithImpl<$Res>
    implements $AudioSiloTopAuthorDtoCopyWith<$Res> {
  _$AudioSiloTopAuthorDtoCopyWithImpl(this._self, this._then);

  final AudioSiloTopAuthorDto _self;
  final $Res Function(AudioSiloTopAuthorDto) _then;

/// Create a copy of AudioSiloTopAuthorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? listened = freezed,}) {
  return _then(AudioSiloTopAuthorDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloTopAuthorDto].
extension AudioSiloTopAuthorDtoPatterns on AudioSiloTopAuthorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloTopAuthorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloTopAuthorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloTopAuthorDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloTopAuthorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloTopAuthorDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloTopAuthorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloTopAuthorDto() when $default != null:
return $default(_that.name,_that.listened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloTopAuthorDto():
return $default(_that.name,_that.listened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonDoubleFromDynamic)  double? listened)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloTopAuthorDto() when $default != null:
return $default(_that.name,_that.listened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloTopAuthorDto implements AudioSiloTopAuthorDto {
  const _AudioSiloTopAuthorDto({@JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonDoubleFromDynamic) this.listened});
  factory _AudioSiloTopAuthorDto.fromJson(Map<String, dynamic> json) => _$AudioSiloTopAuthorDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonDoubleFromDynamic) final  double? listened;

/// Create a copy of AudioSiloTopAuthorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloTopAuthorDtoCopyWith<_AudioSiloTopAuthorDto> get copyWith => __$AudioSiloTopAuthorDtoCopyWithImpl<_AudioSiloTopAuthorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloTopAuthorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloTopAuthorDto&&(identical(other.name, name) || other.name == name)&&(identical(other.listened, listened) || other.listened == listened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,listened);
}

@override
String toString() {
    return 'AudioSiloTopAuthorDto(name: $name, listened: $listened)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloTopAuthorDtoCopyWith<$Res> implements $AudioSiloTopAuthorDtoCopyWith<$Res> {
  factory _$AudioSiloTopAuthorDtoCopyWith(_AudioSiloTopAuthorDto value, $Res Function(_AudioSiloTopAuthorDto) _then) = __$AudioSiloTopAuthorDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonDoubleFromDynamic) double? listened
});




}
/// @nodoc
class __$AudioSiloTopAuthorDtoCopyWithImpl<$Res>
    implements _$AudioSiloTopAuthorDtoCopyWith<$Res> {
  __$AudioSiloTopAuthorDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloTopAuthorDto _self;
  final $Res Function(_AudioSiloTopAuthorDto) _then;

/// Create a copy of AudioSiloTopAuthorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? listened = freezed,}) {
  return _then(_AudioSiloTopAuthorDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,listened: freezed == listened ? _self.listened : listened // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloDailyListeningDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get range;@JsonKey(fromJson: jsonNonEmptyString) String? get from;@JsonKey(fromJson: jsonNonEmptyString) String? get to;@JsonKey(fromJson: jsonNonEmptyString) String? get timezone;@JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic) int? get utcOffset; List<AudioSiloDayDto> get days;
/// Create a copy of AudioSiloDailyListeningDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloDailyListeningDtoCopyWith<AudioSiloDailyListeningDto> get copyWith => _$AudioSiloDailyListeningDtoCopyWithImpl<AudioSiloDailyListeningDto>(this as AudioSiloDailyListeningDto, _$identity);

  /// Serializes this AudioSiloDailyListeningDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloDailyListeningDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloDailyListeningDto&&(identical(other.range, _this.range) || other.range == _this.range)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.utcOffset, _this.utcOffset) || other.utcOffset == _this.utcOffset)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloDailyListeningDto;
  return Object.hash(runtimeType,_this.range,_this.from,_this.to,_this.timezone,_this.utcOffset,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as AudioSiloDailyListeningDto;
  return 'AudioSiloDailyListeningDto(range: ${_this.range}, from: ${_this.from}, to: ${_this.to}, timezone: ${_this.timezone}, utcOffset: ${_this.utcOffset}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $AudioSiloDailyListeningDtoCopyWith<$Res>  {
  factory $AudioSiloDailyListeningDtoCopyWith(AudioSiloDailyListeningDto value, $Res Function(AudioSiloDailyListeningDto) _then) = _$AudioSiloDailyListeningDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? range,@JsonKey(fromJson: jsonNonEmptyString) String? from,@JsonKey(fromJson: jsonNonEmptyString) String? to,@JsonKey(fromJson: jsonNonEmptyString) String? timezone,@JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic) int? utcOffset, List<AudioSiloDayDto> days
});




}
/// @nodoc
class _$AudioSiloDailyListeningDtoCopyWithImpl<$Res>
    implements $AudioSiloDailyListeningDtoCopyWith<$Res> {
  _$AudioSiloDailyListeningDtoCopyWithImpl(this._self, this._then);

  final AudioSiloDailyListeningDto _self;
  final $Res Function(AudioSiloDailyListeningDto) _then;

/// Create a copy of AudioSiloDailyListeningDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? range = freezed,Object? from = freezed,Object? to = freezed,Object? timezone = freezed,Object? utcOffset = freezed,Object? days = null,}) {
  return _then(AudioSiloDailyListeningDto(
range: freezed == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,utcOffset: freezed == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as int?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<AudioSiloDayDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloDailyListeningDto].
extension AudioSiloDailyListeningDtoPatterns on AudioSiloDailyListeningDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloDailyListeningDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloDailyListeningDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloDailyListeningDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDailyListeningDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloDailyListeningDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDailyListeningDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? range, @JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to, @JsonKey(fromJson: jsonNonEmptyString)  String? timezone, @JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic)  int? utcOffset,  List<AudioSiloDayDto> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloDailyListeningDto() when $default != null:
return $default(_that.range,_that.from,_that.to,_that.timezone,_that.utcOffset,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? range, @JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to, @JsonKey(fromJson: jsonNonEmptyString)  String? timezone, @JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic)  int? utcOffset,  List<AudioSiloDayDto> days)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDailyListeningDto():
return $default(_that.range,_that.from,_that.to,_that.timezone,_that.utcOffset,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? range, @JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to, @JsonKey(fromJson: jsonNonEmptyString)  String? timezone, @JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic)  int? utcOffset,  List<AudioSiloDayDto> days)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDailyListeningDto() when $default != null:
return $default(_that.range,_that.from,_that.to,_that.timezone,_that.utcOffset,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloDailyListeningDto implements AudioSiloDailyListeningDto {
  const _AudioSiloDailyListeningDto({@JsonKey(fromJson: jsonNonEmptyString) this.range, @JsonKey(fromJson: jsonNonEmptyString) this.from, @JsonKey(fromJson: jsonNonEmptyString) this.to, @JsonKey(fromJson: jsonNonEmptyString) this.timezone, @JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic) this.utcOffset,  List<AudioSiloDayDto> days = const <AudioSiloDayDto>[]}): _days = days;
  factory _AudioSiloDailyListeningDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDailyListeningDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? range;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? from;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? to;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? timezone;
@override@JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic) final  int? utcOffset;
 final  List<AudioSiloDayDto> _days;
@override@JsonKey() List<AudioSiloDayDto> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of AudioSiloDailyListeningDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloDailyListeningDtoCopyWith<_AudioSiloDailyListeningDto> get copyWith => __$AudioSiloDailyListeningDtoCopyWithImpl<_AudioSiloDailyListeningDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloDailyListeningDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloDailyListeningDto&&(identical(other.range, range) || other.range == range)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.utcOffset, utcOffset) || other.utcOffset == utcOffset)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,range,from,to,timezone,utcOffset,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'AudioSiloDailyListeningDto(range: $range, from: $from, to: $to, timezone: $timezone, utcOffset: $utcOffset, days: $days)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloDailyListeningDtoCopyWith<$Res> implements $AudioSiloDailyListeningDtoCopyWith<$Res> {
  factory _$AudioSiloDailyListeningDtoCopyWith(_AudioSiloDailyListeningDto value, $Res Function(_AudioSiloDailyListeningDto) _then) = __$AudioSiloDailyListeningDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? range,@JsonKey(fromJson: jsonNonEmptyString) String? from,@JsonKey(fromJson: jsonNonEmptyString) String? to,@JsonKey(fromJson: jsonNonEmptyString) String? timezone,@JsonKey(name: 'utc_offset', fromJson: jsonIntFromDynamic) int? utcOffset, List<AudioSiloDayDto> days
});




}
/// @nodoc
class __$AudioSiloDailyListeningDtoCopyWithImpl<$Res>
    implements _$AudioSiloDailyListeningDtoCopyWith<$Res> {
  __$AudioSiloDailyListeningDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloDailyListeningDto _self;
  final $Res Function(_AudioSiloDailyListeningDto) _then;

/// Create a copy of AudioSiloDailyListeningDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = freezed,Object? from = freezed,Object? to = freezed,Object? timezone = freezed,Object? utcOffset = freezed,Object? days = null,}) {
  return _then(_AudioSiloDailyListeningDto(
range: freezed == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as String?,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,utcOffset: freezed == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as int?,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<AudioSiloDayDto>,
  ));
}


}

// dart format on
