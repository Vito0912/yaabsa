// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_logs_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerLogsResponseDto {

@JsonKey(fromJson: _parseLogLines) List<String> get lines;@JsonKey(fromJson: jsonNonEmptyString) String? get date;@JsonKey(fromJson: _parseAvailableDates) List<String> get availableDates;@JsonKey(fromJson: jsonIntFromDynamic) int? get totalBytes;
/// Create a copy of StorytellerLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerLogsResponseDtoCopyWith<StorytellerLogsResponseDto> get copyWith => _$StorytellerLogsResponseDtoCopyWithImpl<StorytellerLogsResponseDto>(this as StorytellerLogsResponseDto, _$identity);

  /// Serializes this StorytellerLogsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerLogsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerLogsResponseDto&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.availableDates, _this.availableDates)&&(identical(other.totalBytes, _this.totalBytes) || other.totalBytes == _this.totalBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerLogsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.lines),_this.date,const DeepCollectionEquality().hash(_this.availableDates),_this.totalBytes);
}

@override
String toString() {
  final _this = this as StorytellerLogsResponseDto;
  return 'StorytellerLogsResponseDto(lines: ${_this.lines}, date: ${_this.date}, availableDates: ${_this.availableDates}, totalBytes: ${_this.totalBytes})';
}


}

/// @nodoc
abstract mixin class $StorytellerLogsResponseDtoCopyWith<$Res>  {
  factory $StorytellerLogsResponseDtoCopyWith(StorytellerLogsResponseDto value, $Res Function(StorytellerLogsResponseDto) _then) = _$StorytellerLogsResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _parseLogLines) List<String> lines,@JsonKey(fromJson: jsonNonEmptyString) String? date,@JsonKey(fromJson: _parseAvailableDates) List<String> availableDates,@JsonKey(fromJson: jsonIntFromDynamic) int? totalBytes
});




}
/// @nodoc
class _$StorytellerLogsResponseDtoCopyWithImpl<$Res>
    implements $StorytellerLogsResponseDtoCopyWith<$Res> {
  _$StorytellerLogsResponseDtoCopyWithImpl(this._self, this._then);

  final StorytellerLogsResponseDto _self;
  final $Res Function(StorytellerLogsResponseDto) _then;

/// Create a copy of StorytellerLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lines = null,Object? date = freezed,Object? availableDates = null,Object? totalBytes = freezed,}) {
  return _then(StorytellerLogsResponseDto(
lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<String>,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,availableDates: null == availableDates ? _self.availableDates : availableDates // ignore: cast_nullable_to_non_nullable
as List<String>,totalBytes: freezed == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerLogsResponseDto].
extension StorytellerLogsResponseDtoPatterns on StorytellerLogsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerLogsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerLogsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerLogsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerLogsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerLogsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerLogsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _parseLogLines)  List<String> lines, @JsonKey(fromJson: jsonNonEmptyString)  String? date, @JsonKey(fromJson: _parseAvailableDates)  List<String> availableDates, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerLogsResponseDto() when $default != null:
return $default(_that.lines,_that.date,_that.availableDates,_that.totalBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _parseLogLines)  List<String> lines, @JsonKey(fromJson: jsonNonEmptyString)  String? date, @JsonKey(fromJson: _parseAvailableDates)  List<String> availableDates, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalBytes)  $default,) {final _that = this;
switch (_that) {
case _StorytellerLogsResponseDto():
return $default(_that.lines,_that.date,_that.availableDates,_that.totalBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _parseLogLines)  List<String> lines, @JsonKey(fromJson: jsonNonEmptyString)  String? date, @JsonKey(fromJson: _parseAvailableDates)  List<String> availableDates, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalBytes)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerLogsResponseDto() when $default != null:
return $default(_that.lines,_that.date,_that.availableDates,_that.totalBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerLogsResponseDto implements StorytellerLogsResponseDto {
  const _StorytellerLogsResponseDto({@JsonKey(fromJson: _parseLogLines)  List<String> lines = const <String>[], @JsonKey(fromJson: jsonNonEmptyString) this.date, @JsonKey(fromJson: _parseAvailableDates)  List<String> availableDates = const <String>[], @JsonKey(fromJson: jsonIntFromDynamic) this.totalBytes}): _lines = lines,_availableDates = availableDates;
  factory _StorytellerLogsResponseDto.fromJson(Map<String, dynamic> json) => _$StorytellerLogsResponseDtoFromJson(json);

 final  List<String> _lines;
@override@JsonKey(fromJson: _parseLogLines) List<String> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? date;
 final  List<String> _availableDates;
@override@JsonKey(fromJson: _parseAvailableDates) List<String> get availableDates {
  if (_availableDates is EqualUnmodifiableListView) return _availableDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableDates);
}

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? totalBytes;

/// Create a copy of StorytellerLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerLogsResponseDtoCopyWith<_StorytellerLogsResponseDto> get copyWith => __$StorytellerLogsResponseDtoCopyWithImpl<_StorytellerLogsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerLogsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerLogsResponseDto&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.availableDates, _availableDates)&&(identical(other.totalBytes, totalBytes) || other.totalBytes == totalBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_lines),date,const DeepCollectionEquality().hash(_availableDates),totalBytes);
}

@override
String toString() {
    return 'StorytellerLogsResponseDto(lines: $lines, date: $date, availableDates: $availableDates, totalBytes: $totalBytes)';
}


}

/// @nodoc
abstract mixin class _$StorytellerLogsResponseDtoCopyWith<$Res> implements $StorytellerLogsResponseDtoCopyWith<$Res> {
  factory _$StorytellerLogsResponseDtoCopyWith(_StorytellerLogsResponseDto value, $Res Function(_StorytellerLogsResponseDto) _then) = __$StorytellerLogsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _parseLogLines) List<String> lines,@JsonKey(fromJson: jsonNonEmptyString) String? date,@JsonKey(fromJson: _parseAvailableDates) List<String> availableDates,@JsonKey(fromJson: jsonIntFromDynamic) int? totalBytes
});




}
/// @nodoc
class __$StorytellerLogsResponseDtoCopyWithImpl<$Res>
    implements _$StorytellerLogsResponseDtoCopyWith<$Res> {
  __$StorytellerLogsResponseDtoCopyWithImpl(this._self, this._then);

  final _StorytellerLogsResponseDto _self;
  final $Res Function(_StorytellerLogsResponseDto) _then;

/// Create a copy of StorytellerLogsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lines = null,Object? date = freezed,Object? availableDates = null,Object? totalBytes = freezed,}) {
  return _then(_StorytellerLogsResponseDto(
lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<String>,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,availableDates: null == availableDates ? _self._availableDates : availableDates // ignore: cast_nullable_to_non_nullable
as List<String>,totalBytes: freezed == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
