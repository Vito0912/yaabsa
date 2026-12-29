// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_path_rewrite_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerRewriteDto {

 StorytellerPreviewDto? get preview; StorytellerRewriteResultDto? get result;
/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerRewriteDtoCopyWith<StorytellerRewriteDto> get copyWith => _$StorytellerRewriteDtoCopyWithImpl<StorytellerRewriteDto>(this as StorytellerRewriteDto, _$identity);

  /// Serializes this StorytellerRewriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerRewriteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerRewriteDto&&(identical(other.preview, _this.preview) || other.preview == _this.preview)&&(identical(other.result, _this.result) || other.result == _this.result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerRewriteDto;
  return Object.hash(runtimeType,_this.preview,_this.result);
}

@override
String toString() {
  final _this = this as StorytellerRewriteDto;
  return 'StorytellerRewriteDto(preview: ${_this.preview}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $StorytellerRewriteDtoCopyWith<$Res>  {
  factory $StorytellerRewriteDtoCopyWith(StorytellerRewriteDto value, $Res Function(StorytellerRewriteDto) _then) = _$StorytellerRewriteDtoCopyWithImpl;
@useResult
$Res call({
 StorytellerPreviewDto? preview, StorytellerRewriteResultDto? result
});


$StorytellerPreviewDtoCopyWith<$Res>? get preview;$StorytellerRewriteResultDtoCopyWith<$Res>? get result;

}
/// @nodoc
class _$StorytellerRewriteDtoCopyWithImpl<$Res>
    implements $StorytellerRewriteDtoCopyWith<$Res> {
  _$StorytellerRewriteDtoCopyWithImpl(this._self, this._then);

  final StorytellerRewriteDto _self;
  final $Res Function(StorytellerRewriteDto) _then;

/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,Object? result = freezed,}) {
  return _then(StorytellerRewriteDto(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as StorytellerPreviewDto?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as StorytellerRewriteResultDto?,
  ));
}
/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerPreviewDtoCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $StorytellerPreviewDtoCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerRewriteResultDtoCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $StorytellerRewriteResultDtoCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerRewriteDto].
extension StorytellerRewriteDtoPatterns on StorytellerRewriteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerRewriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerRewriteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerRewriteDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerRewriteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerRewriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerRewriteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StorytellerPreviewDto? preview,  StorytellerRewriteResultDto? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerRewriteDto() when $default != null:
return $default(_that.preview,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StorytellerPreviewDto? preview,  StorytellerRewriteResultDto? result)  $default,) {final _that = this;
switch (_that) {
case _StorytellerRewriteDto():
return $default(_that.preview,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StorytellerPreviewDto? preview,  StorytellerRewriteResultDto? result)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerRewriteDto() when $default != null:
return $default(_that.preview,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerRewriteDto implements StorytellerRewriteDto {
  const _StorytellerRewriteDto({this.preview, this.result});
  factory _StorytellerRewriteDto.fromJson(Map<String, dynamic> json) => _$StorytellerRewriteDtoFromJson(json);

@override final  StorytellerPreviewDto? preview;
@override final  StorytellerRewriteResultDto? result;

/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerRewriteDtoCopyWith<_StorytellerRewriteDto> get copyWith => __$StorytellerRewriteDtoCopyWithImpl<_StorytellerRewriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerRewriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerRewriteDto&&(identical(other.preview, preview) || other.preview == preview)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,preview,result);
}

@override
String toString() {
    return 'StorytellerRewriteDto(preview: $preview, result: $result)';
}


}

/// @nodoc
abstract mixin class _$StorytellerRewriteDtoCopyWith<$Res> implements $StorytellerRewriteDtoCopyWith<$Res> {
  factory _$StorytellerRewriteDtoCopyWith(_StorytellerRewriteDto value, $Res Function(_StorytellerRewriteDto) _then) = __$StorytellerRewriteDtoCopyWithImpl;
@override @useResult
$Res call({
 StorytellerPreviewDto? preview, StorytellerRewriteResultDto? result
});


@override $StorytellerPreviewDtoCopyWith<$Res>? get preview;@override $StorytellerRewriteResultDtoCopyWith<$Res>? get result;

}
/// @nodoc
class __$StorytellerRewriteDtoCopyWithImpl<$Res>
    implements _$StorytellerRewriteDtoCopyWith<$Res> {
  __$StorytellerRewriteDtoCopyWithImpl(this._self, this._then);

  final _StorytellerRewriteDto _self;
  final $Res Function(_StorytellerRewriteDto) _then;

/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,Object? result = freezed,}) {
  return _then(_StorytellerRewriteDto(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as StorytellerPreviewDto?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as StorytellerRewriteResultDto?,
  ));
}

/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerPreviewDtoCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $StorytellerPreviewDtoCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}/// Create a copy of StorytellerRewriteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerRewriteResultDtoCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $StorytellerRewriteResultDtoCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// @nodoc
mixin _$StorytellerPreviewDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get from;@JsonKey(fromJson: jsonNonEmptyString) String? get to; List<StorytellerColumnDto> get columns;@JsonKey(fromJson: jsonIntFromDynamic) int? get totalMatches;
/// Create a copy of StorytellerPreviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerPreviewDtoCopyWith<StorytellerPreviewDto> get copyWith => _$StorytellerPreviewDtoCopyWithImpl<StorytellerPreviewDto>(this as StorytellerPreviewDto, _$identity);

  /// Serializes this StorytellerPreviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerPreviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerPreviewDto&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&const DeepCollectionEquality().equals(other.columns, _this.columns)&&(identical(other.totalMatches, _this.totalMatches) || other.totalMatches == _this.totalMatches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerPreviewDto;
  return Object.hash(runtimeType,_this.from,_this.to,const DeepCollectionEquality().hash(_this.columns),_this.totalMatches);
}

@override
String toString() {
  final _this = this as StorytellerPreviewDto;
  return 'StorytellerPreviewDto(from: ${_this.from}, to: ${_this.to}, columns: ${_this.columns}, totalMatches: ${_this.totalMatches})';
}


}

/// @nodoc
abstract mixin class $StorytellerPreviewDtoCopyWith<$Res>  {
  factory $StorytellerPreviewDtoCopyWith(StorytellerPreviewDto value, $Res Function(StorytellerPreviewDto) _then) = _$StorytellerPreviewDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? from,@JsonKey(fromJson: jsonNonEmptyString) String? to, List<StorytellerColumnDto> columns,@JsonKey(fromJson: jsonIntFromDynamic) int? totalMatches
});




}
/// @nodoc
class _$StorytellerPreviewDtoCopyWithImpl<$Res>
    implements $StorytellerPreviewDtoCopyWith<$Res> {
  _$StorytellerPreviewDtoCopyWithImpl(this._self, this._then);

  final StorytellerPreviewDto _self;
  final $Res Function(StorytellerPreviewDto) _then;

/// Create a copy of StorytellerPreviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = freezed,Object? to = freezed,Object? columns = null,Object? totalMatches = freezed,}) {
  return _then(StorytellerPreviewDto(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<StorytellerColumnDto>,totalMatches: freezed == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerPreviewDto].
extension StorytellerPreviewDtoPatterns on StorytellerPreviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerPreviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerPreviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerPreviewDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerPreviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerPreviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerPreviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to,  List<StorytellerColumnDto> columns, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalMatches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerPreviewDto() when $default != null:
return $default(_that.from,_that.to,_that.columns,_that.totalMatches);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to,  List<StorytellerColumnDto> columns, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalMatches)  $default,) {final _that = this;
switch (_that) {
case _StorytellerPreviewDto():
return $default(_that.from,_that.to,_that.columns,_that.totalMatches);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to,  List<StorytellerColumnDto> columns, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalMatches)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerPreviewDto() when $default != null:
return $default(_that.from,_that.to,_that.columns,_that.totalMatches);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerPreviewDto implements StorytellerPreviewDto {
  const _StorytellerPreviewDto({@JsonKey(fromJson: jsonNonEmptyString) this.from, @JsonKey(fromJson: jsonNonEmptyString) this.to,  List<StorytellerColumnDto> columns = const <StorytellerColumnDto>[], @JsonKey(fromJson: jsonIntFromDynamic) this.totalMatches}): _columns = columns;
  factory _StorytellerPreviewDto.fromJson(Map<String, dynamic> json) => _$StorytellerPreviewDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? from;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? to;
 final  List<StorytellerColumnDto> _columns;
@override@JsonKey() List<StorytellerColumnDto> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? totalMatches;

/// Create a copy of StorytellerPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerPreviewDtoCopyWith<_StorytellerPreviewDto> get copyWith => __$StorytellerPreviewDtoCopyWithImpl<_StorytellerPreviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerPreviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerPreviewDto&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other.columns, _columns)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(_columns),totalMatches);
}

@override
String toString() {
    return 'StorytellerPreviewDto(from: $from, to: $to, columns: $columns, totalMatches: $totalMatches)';
}


}

/// @nodoc
abstract mixin class _$StorytellerPreviewDtoCopyWith<$Res> implements $StorytellerPreviewDtoCopyWith<$Res> {
  factory _$StorytellerPreviewDtoCopyWith(_StorytellerPreviewDto value, $Res Function(_StorytellerPreviewDto) _then) = __$StorytellerPreviewDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? from,@JsonKey(fromJson: jsonNonEmptyString) String? to, List<StorytellerColumnDto> columns,@JsonKey(fromJson: jsonIntFromDynamic) int? totalMatches
});




}
/// @nodoc
class __$StorytellerPreviewDtoCopyWithImpl<$Res>
    implements _$StorytellerPreviewDtoCopyWith<$Res> {
  __$StorytellerPreviewDtoCopyWithImpl(this._self, this._then);

  final _StorytellerPreviewDto _self;
  final $Res Function(_StorytellerPreviewDto) _then;

/// Create a copy of StorytellerPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = freezed,Object? to = freezed,Object? columns = null,Object? totalMatches = freezed,}) {
  return _then(_StorytellerPreviewDto(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<StorytellerColumnDto>,totalMatches: freezed == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerColumnDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get table;@JsonKey(fromJson: jsonNonEmptyString) String? get column;@JsonKey(fromJson: jsonIntFromDynamic) int? get matchCount;@JsonKey(fromJson: jsonIntFromDynamic) int? get checkedCount;@JsonKey(fromJson: jsonIntFromDynamic) int? get existingCount; List<StorytellerSampleDto> get samples;
/// Create a copy of StorytellerColumnDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerColumnDtoCopyWith<StorytellerColumnDto> get copyWith => _$StorytellerColumnDtoCopyWithImpl<StorytellerColumnDto>(this as StorytellerColumnDto, _$identity);

  /// Serializes this StorytellerColumnDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerColumnDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerColumnDto&&(identical(other.table, _this.table) || other.table == _this.table)&&(identical(other.column, _this.column) || other.column == _this.column)&&(identical(other.matchCount, _this.matchCount) || other.matchCount == _this.matchCount)&&(identical(other.checkedCount, _this.checkedCount) || other.checkedCount == _this.checkedCount)&&(identical(other.existingCount, _this.existingCount) || other.existingCount == _this.existingCount)&&const DeepCollectionEquality().equals(other.samples, _this.samples));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerColumnDto;
  return Object.hash(runtimeType,_this.table,_this.column,_this.matchCount,_this.checkedCount,_this.existingCount,const DeepCollectionEquality().hash(_this.samples));
}

@override
String toString() {
  final _this = this as StorytellerColumnDto;
  return 'StorytellerColumnDto(table: ${_this.table}, column: ${_this.column}, matchCount: ${_this.matchCount}, checkedCount: ${_this.checkedCount}, existingCount: ${_this.existingCount}, samples: ${_this.samples})';
}


}

/// @nodoc
abstract mixin class $StorytellerColumnDtoCopyWith<$Res>  {
  factory $StorytellerColumnDtoCopyWith(StorytellerColumnDto value, $Res Function(StorytellerColumnDto) _then) = _$StorytellerColumnDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? table,@JsonKey(fromJson: jsonNonEmptyString) String? column,@JsonKey(fromJson: jsonIntFromDynamic) int? matchCount,@JsonKey(fromJson: jsonIntFromDynamic) int? checkedCount,@JsonKey(fromJson: jsonIntFromDynamic) int? existingCount, List<StorytellerSampleDto> samples
});




}
/// @nodoc
class _$StorytellerColumnDtoCopyWithImpl<$Res>
    implements $StorytellerColumnDtoCopyWith<$Res> {
  _$StorytellerColumnDtoCopyWithImpl(this._self, this._then);

  final StorytellerColumnDto _self;
  final $Res Function(StorytellerColumnDto) _then;

/// Create a copy of StorytellerColumnDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? table = freezed,Object? column = freezed,Object? matchCount = freezed,Object? checkedCount = freezed,Object? existingCount = freezed,Object? samples = null,}) {
  return _then(StorytellerColumnDto(
table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as String?,column: freezed == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String?,matchCount: freezed == matchCount ? _self.matchCount : matchCount // ignore: cast_nullable_to_non_nullable
as int?,checkedCount: freezed == checkedCount ? _self.checkedCount : checkedCount // ignore: cast_nullable_to_non_nullable
as int?,existingCount: freezed == existingCount ? _self.existingCount : existingCount // ignore: cast_nullable_to_non_nullable
as int?,samples: null == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as List<StorytellerSampleDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerColumnDto].
extension StorytellerColumnDtoPatterns on StorytellerColumnDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerColumnDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerColumnDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerColumnDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerColumnDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerColumnDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerColumnDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? table, @JsonKey(fromJson: jsonNonEmptyString)  String? column, @JsonKey(fromJson: jsonIntFromDynamic)  int? matchCount, @JsonKey(fromJson: jsonIntFromDynamic)  int? checkedCount, @JsonKey(fromJson: jsonIntFromDynamic)  int? existingCount,  List<StorytellerSampleDto> samples)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerColumnDto() when $default != null:
return $default(_that.table,_that.column,_that.matchCount,_that.checkedCount,_that.existingCount,_that.samples);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? table, @JsonKey(fromJson: jsonNonEmptyString)  String? column, @JsonKey(fromJson: jsonIntFromDynamic)  int? matchCount, @JsonKey(fromJson: jsonIntFromDynamic)  int? checkedCount, @JsonKey(fromJson: jsonIntFromDynamic)  int? existingCount,  List<StorytellerSampleDto> samples)  $default,) {final _that = this;
switch (_that) {
case _StorytellerColumnDto():
return $default(_that.table,_that.column,_that.matchCount,_that.checkedCount,_that.existingCount,_that.samples);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? table, @JsonKey(fromJson: jsonNonEmptyString)  String? column, @JsonKey(fromJson: jsonIntFromDynamic)  int? matchCount, @JsonKey(fromJson: jsonIntFromDynamic)  int? checkedCount, @JsonKey(fromJson: jsonIntFromDynamic)  int? existingCount,  List<StorytellerSampleDto> samples)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerColumnDto() when $default != null:
return $default(_that.table,_that.column,_that.matchCount,_that.checkedCount,_that.existingCount,_that.samples);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerColumnDto implements StorytellerColumnDto {
  const _StorytellerColumnDto({@JsonKey(fromJson: jsonNonEmptyString) this.table, @JsonKey(fromJson: jsonNonEmptyString) this.column, @JsonKey(fromJson: jsonIntFromDynamic) this.matchCount, @JsonKey(fromJson: jsonIntFromDynamic) this.checkedCount, @JsonKey(fromJson: jsonIntFromDynamic) this.existingCount,  List<StorytellerSampleDto> samples = const <StorytellerSampleDto>[]}): _samples = samples;
  factory _StorytellerColumnDto.fromJson(Map<String, dynamic> json) => _$StorytellerColumnDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? table;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? column;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? matchCount;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? checkedCount;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? existingCount;
 final  List<StorytellerSampleDto> _samples;
@override@JsonKey() List<StorytellerSampleDto> get samples {
  if (_samples is EqualUnmodifiableListView) return _samples;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_samples);
}


/// Create a copy of StorytellerColumnDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerColumnDtoCopyWith<_StorytellerColumnDto> get copyWith => __$StorytellerColumnDtoCopyWithImpl<_StorytellerColumnDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerColumnDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerColumnDto&&(identical(other.table, table) || other.table == table)&&(identical(other.column, column) || other.column == column)&&(identical(other.matchCount, matchCount) || other.matchCount == matchCount)&&(identical(other.checkedCount, checkedCount) || other.checkedCount == checkedCount)&&(identical(other.existingCount, existingCount) || other.existingCount == existingCount)&&const DeepCollectionEquality().equals(other.samples, _samples));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,table,column,matchCount,checkedCount,existingCount,const DeepCollectionEquality().hash(_samples));
}

@override
String toString() {
    return 'StorytellerColumnDto(table: $table, column: $column, matchCount: $matchCount, checkedCount: $checkedCount, existingCount: $existingCount, samples: $samples)';
}


}

/// @nodoc
abstract mixin class _$StorytellerColumnDtoCopyWith<$Res> implements $StorytellerColumnDtoCopyWith<$Res> {
  factory _$StorytellerColumnDtoCopyWith(_StorytellerColumnDto value, $Res Function(_StorytellerColumnDto) _then) = __$StorytellerColumnDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? table,@JsonKey(fromJson: jsonNonEmptyString) String? column,@JsonKey(fromJson: jsonIntFromDynamic) int? matchCount,@JsonKey(fromJson: jsonIntFromDynamic) int? checkedCount,@JsonKey(fromJson: jsonIntFromDynamic) int? existingCount, List<StorytellerSampleDto> samples
});




}
/// @nodoc
class __$StorytellerColumnDtoCopyWithImpl<$Res>
    implements _$StorytellerColumnDtoCopyWith<$Res> {
  __$StorytellerColumnDtoCopyWithImpl(this._self, this._then);

  final _StorytellerColumnDto _self;
  final $Res Function(_StorytellerColumnDto) _then;

/// Create a copy of StorytellerColumnDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? table = freezed,Object? column = freezed,Object? matchCount = freezed,Object? checkedCount = freezed,Object? existingCount = freezed,Object? samples = null,}) {
  return _then(_StorytellerColumnDto(
table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as String?,column: freezed == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String?,matchCount: freezed == matchCount ? _self.matchCount : matchCount // ignore: cast_nullable_to_non_nullable
as int?,checkedCount: freezed == checkedCount ? _self.checkedCount : checkedCount // ignore: cast_nullable_to_non_nullable
as int?,existingCount: freezed == existingCount ? _self.existingCount : existingCount // ignore: cast_nullable_to_non_nullable
as int?,samples: null == samples ? _self._samples : samples // ignore: cast_nullable_to_non_nullable
as List<StorytellerSampleDto>,
  ));
}


}


/// @nodoc
mixin _$StorytellerSampleDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get before;@JsonKey(fromJson: jsonNonEmptyString) String? get after;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get targetExists;
/// Create a copy of StorytellerSampleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerSampleDtoCopyWith<StorytellerSampleDto> get copyWith => _$StorytellerSampleDtoCopyWithImpl<StorytellerSampleDto>(this as StorytellerSampleDto, _$identity);

  /// Serializes this StorytellerSampleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerSampleDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerSampleDto&&(identical(other.before, _this.before) || other.before == _this.before)&&(identical(other.after, _this.after) || other.after == _this.after)&&(identical(other.targetExists, _this.targetExists) || other.targetExists == _this.targetExists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerSampleDto;
  return Object.hash(runtimeType,_this.before,_this.after,_this.targetExists);
}

@override
String toString() {
  final _this = this as StorytellerSampleDto;
  return 'StorytellerSampleDto(before: ${_this.before}, after: ${_this.after}, targetExists: ${_this.targetExists})';
}


}

/// @nodoc
abstract mixin class $StorytellerSampleDtoCopyWith<$Res>  {
  factory $StorytellerSampleDtoCopyWith(StorytellerSampleDto value, $Res Function(StorytellerSampleDto) _then) = _$StorytellerSampleDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? before,@JsonKey(fromJson: jsonNonEmptyString) String? after,@JsonKey(fromJson: jsonBoolFromDynamic) bool? targetExists
});




}
/// @nodoc
class _$StorytellerSampleDtoCopyWithImpl<$Res>
    implements $StorytellerSampleDtoCopyWith<$Res> {
  _$StorytellerSampleDtoCopyWithImpl(this._self, this._then);

  final StorytellerSampleDto _self;
  final $Res Function(StorytellerSampleDto) _then;

/// Create a copy of StorytellerSampleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? before = freezed,Object? after = freezed,Object? targetExists = freezed,}) {
  return _then(StorytellerSampleDto(
before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as String?,after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as String?,targetExists: freezed == targetExists ? _self.targetExists : targetExists // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerSampleDto].
extension StorytellerSampleDtoPatterns on StorytellerSampleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerSampleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerSampleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerSampleDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerSampleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerSampleDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerSampleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? before, @JsonKey(fromJson: jsonNonEmptyString)  String? after, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? targetExists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerSampleDto() when $default != null:
return $default(_that.before,_that.after,_that.targetExists);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? before, @JsonKey(fromJson: jsonNonEmptyString)  String? after, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? targetExists)  $default,) {final _that = this;
switch (_that) {
case _StorytellerSampleDto():
return $default(_that.before,_that.after,_that.targetExists);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? before, @JsonKey(fromJson: jsonNonEmptyString)  String? after, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? targetExists)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerSampleDto() when $default != null:
return $default(_that.before,_that.after,_that.targetExists);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerSampleDto implements StorytellerSampleDto {
  const _StorytellerSampleDto({@JsonKey(fromJson: jsonNonEmptyString) this.before, @JsonKey(fromJson: jsonNonEmptyString) this.after, @JsonKey(fromJson: jsonBoolFromDynamic) this.targetExists});
  factory _StorytellerSampleDto.fromJson(Map<String, dynamic> json) => _$StorytellerSampleDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? before;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? after;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? targetExists;

/// Create a copy of StorytellerSampleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerSampleDtoCopyWith<_StorytellerSampleDto> get copyWith => __$StorytellerSampleDtoCopyWithImpl<_StorytellerSampleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerSampleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerSampleDto&&(identical(other.before, before) || other.before == before)&&(identical(other.after, after) || other.after == after)&&(identical(other.targetExists, targetExists) || other.targetExists == targetExists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,before,after,targetExists);
}

@override
String toString() {
    return 'StorytellerSampleDto(before: $before, after: $after, targetExists: $targetExists)';
}


}

/// @nodoc
abstract mixin class _$StorytellerSampleDtoCopyWith<$Res> implements $StorytellerSampleDtoCopyWith<$Res> {
  factory _$StorytellerSampleDtoCopyWith(_StorytellerSampleDto value, $Res Function(_StorytellerSampleDto) _then) = __$StorytellerSampleDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? before,@JsonKey(fromJson: jsonNonEmptyString) String? after,@JsonKey(fromJson: jsonBoolFromDynamic) bool? targetExists
});




}
/// @nodoc
class __$StorytellerSampleDtoCopyWithImpl<$Res>
    implements _$StorytellerSampleDtoCopyWith<$Res> {
  __$StorytellerSampleDtoCopyWithImpl(this._self, this._then);

  final _StorytellerSampleDto _self;
  final $Res Function(_StorytellerSampleDto) _then;

/// Create a copy of StorytellerSampleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? before = freezed,Object? after = freezed,Object? targetExists = freezed,}) {
  return _then(_StorytellerSampleDto(
before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as String?,after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as String?,targetExists: freezed == targetExists ? _self.targetExists : targetExists // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$StorytellerRewriteResultDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get from;@JsonKey(fromJson: jsonNonEmptyString) String? get to; List<StorytellerUpdateDto> get updated;@JsonKey(fromJson: jsonIntFromDynamic) int? get totalUpdated;
/// Create a copy of StorytellerRewriteResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerRewriteResultDtoCopyWith<StorytellerRewriteResultDto> get copyWith => _$StorytellerRewriteResultDtoCopyWithImpl<StorytellerRewriteResultDto>(this as StorytellerRewriteResultDto, _$identity);

  /// Serializes this StorytellerRewriteResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerRewriteResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerRewriteResultDto&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&const DeepCollectionEquality().equals(other.updated, _this.updated)&&(identical(other.totalUpdated, _this.totalUpdated) || other.totalUpdated == _this.totalUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerRewriteResultDto;
  return Object.hash(runtimeType,_this.from,_this.to,const DeepCollectionEquality().hash(_this.updated),_this.totalUpdated);
}

@override
String toString() {
  final _this = this as StorytellerRewriteResultDto;
  return 'StorytellerRewriteResultDto(from: ${_this.from}, to: ${_this.to}, updated: ${_this.updated}, totalUpdated: ${_this.totalUpdated})';
}


}

/// @nodoc
abstract mixin class $StorytellerRewriteResultDtoCopyWith<$Res>  {
  factory $StorytellerRewriteResultDtoCopyWith(StorytellerRewriteResultDto value, $Res Function(StorytellerRewriteResultDto) _then) = _$StorytellerRewriteResultDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? from,@JsonKey(fromJson: jsonNonEmptyString) String? to, List<StorytellerUpdateDto> updated,@JsonKey(fromJson: jsonIntFromDynamic) int? totalUpdated
});




}
/// @nodoc
class _$StorytellerRewriteResultDtoCopyWithImpl<$Res>
    implements $StorytellerRewriteResultDtoCopyWith<$Res> {
  _$StorytellerRewriteResultDtoCopyWithImpl(this._self, this._then);

  final StorytellerRewriteResultDto _self;
  final $Res Function(StorytellerRewriteResultDto) _then;

/// Create a copy of StorytellerRewriteResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = freezed,Object? to = freezed,Object? updated = null,Object? totalUpdated = freezed,}) {
  return _then(StorytellerRewriteResultDto(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as List<StorytellerUpdateDto>,totalUpdated: freezed == totalUpdated ? _self.totalUpdated : totalUpdated // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerRewriteResultDto].
extension StorytellerRewriteResultDtoPatterns on StorytellerRewriteResultDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerRewriteResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerRewriteResultDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerRewriteResultDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerRewriteResultDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerRewriteResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerRewriteResultDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to,  List<StorytellerUpdateDto> updated, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalUpdated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerRewriteResultDto() when $default != null:
return $default(_that.from,_that.to,_that.updated,_that.totalUpdated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to,  List<StorytellerUpdateDto> updated, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalUpdated)  $default,) {final _that = this;
switch (_that) {
case _StorytellerRewriteResultDto():
return $default(_that.from,_that.to,_that.updated,_that.totalUpdated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? from, @JsonKey(fromJson: jsonNonEmptyString)  String? to,  List<StorytellerUpdateDto> updated, @JsonKey(fromJson: jsonIntFromDynamic)  int? totalUpdated)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerRewriteResultDto() when $default != null:
return $default(_that.from,_that.to,_that.updated,_that.totalUpdated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerRewriteResultDto implements StorytellerRewriteResultDto {
  const _StorytellerRewriteResultDto({@JsonKey(fromJson: jsonNonEmptyString) this.from, @JsonKey(fromJson: jsonNonEmptyString) this.to,  List<StorytellerUpdateDto> updated = const <StorytellerUpdateDto>[], @JsonKey(fromJson: jsonIntFromDynamic) this.totalUpdated}): _updated = updated;
  factory _StorytellerRewriteResultDto.fromJson(Map<String, dynamic> json) => _$StorytellerRewriteResultDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? from;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? to;
 final  List<StorytellerUpdateDto> _updated;
@override@JsonKey() List<StorytellerUpdateDto> get updated {
  if (_updated is EqualUnmodifiableListView) return _updated;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_updated);
}

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? totalUpdated;

/// Create a copy of StorytellerRewriteResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerRewriteResultDtoCopyWith<_StorytellerRewriteResultDto> get copyWith => __$StorytellerRewriteResultDtoCopyWithImpl<_StorytellerRewriteResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerRewriteResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerRewriteResultDto&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other.updated, _updated)&&(identical(other.totalUpdated, totalUpdated) || other.totalUpdated == totalUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(_updated),totalUpdated);
}

@override
String toString() {
    return 'StorytellerRewriteResultDto(from: $from, to: $to, updated: $updated, totalUpdated: $totalUpdated)';
}


}

/// @nodoc
abstract mixin class _$StorytellerRewriteResultDtoCopyWith<$Res> implements $StorytellerRewriteResultDtoCopyWith<$Res> {
  factory _$StorytellerRewriteResultDtoCopyWith(_StorytellerRewriteResultDto value, $Res Function(_StorytellerRewriteResultDto) _then) = __$StorytellerRewriteResultDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? from,@JsonKey(fromJson: jsonNonEmptyString) String? to, List<StorytellerUpdateDto> updated,@JsonKey(fromJson: jsonIntFromDynamic) int? totalUpdated
});




}
/// @nodoc
class __$StorytellerRewriteResultDtoCopyWithImpl<$Res>
    implements _$StorytellerRewriteResultDtoCopyWith<$Res> {
  __$StorytellerRewriteResultDtoCopyWithImpl(this._self, this._then);

  final _StorytellerRewriteResultDto _self;
  final $Res Function(_StorytellerRewriteResultDto) _then;

/// Create a copy of StorytellerRewriteResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = freezed,Object? to = freezed,Object? updated = null,Object? totalUpdated = freezed,}) {
  return _then(_StorytellerRewriteResultDto(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,updated: null == updated ? _self._updated : updated // ignore: cast_nullable_to_non_nullable
as List<StorytellerUpdateDto>,totalUpdated: freezed == totalUpdated ? _self.totalUpdated : totalUpdated // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$StorytellerUpdateDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get table;@JsonKey(fromJson: jsonNonEmptyString) String? get column;@JsonKey(fromJson: jsonIntFromDynamic) int? get count;
/// Create a copy of StorytellerUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerUpdateDtoCopyWith<StorytellerUpdateDto> get copyWith => _$StorytellerUpdateDtoCopyWithImpl<StorytellerUpdateDto>(this as StorytellerUpdateDto, _$identity);

  /// Serializes this StorytellerUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerUpdateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerUpdateDto&&(identical(other.table, _this.table) || other.table == _this.table)&&(identical(other.column, _this.column) || other.column == _this.column)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerUpdateDto;
  return Object.hash(runtimeType,_this.table,_this.column,_this.count);
}

@override
String toString() {
  final _this = this as StorytellerUpdateDto;
  return 'StorytellerUpdateDto(table: ${_this.table}, column: ${_this.column}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $StorytellerUpdateDtoCopyWith<$Res>  {
  factory $StorytellerUpdateDtoCopyWith(StorytellerUpdateDto value, $Res Function(StorytellerUpdateDto) _then) = _$StorytellerUpdateDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? table,@JsonKey(fromJson: jsonNonEmptyString) String? column,@JsonKey(fromJson: jsonIntFromDynamic) int? count
});




}
/// @nodoc
class _$StorytellerUpdateDtoCopyWithImpl<$Res>
    implements $StorytellerUpdateDtoCopyWith<$Res> {
  _$StorytellerUpdateDtoCopyWithImpl(this._self, this._then);

  final StorytellerUpdateDto _self;
  final $Res Function(StorytellerUpdateDto) _then;

/// Create a copy of StorytellerUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? table = freezed,Object? column = freezed,Object? count = freezed,}) {
  return _then(StorytellerUpdateDto(
table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as String?,column: freezed == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerUpdateDto].
extension StorytellerUpdateDtoPatterns on StorytellerUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? table, @JsonKey(fromJson: jsonNonEmptyString)  String? column, @JsonKey(fromJson: jsonIntFromDynamic)  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerUpdateDto() when $default != null:
return $default(_that.table,_that.column,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? table, @JsonKey(fromJson: jsonNonEmptyString)  String? column, @JsonKey(fromJson: jsonIntFromDynamic)  int? count)  $default,) {final _that = this;
switch (_that) {
case _StorytellerUpdateDto():
return $default(_that.table,_that.column,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? table, @JsonKey(fromJson: jsonNonEmptyString)  String? column, @JsonKey(fromJson: jsonIntFromDynamic)  int? count)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerUpdateDto() when $default != null:
return $default(_that.table,_that.column,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerUpdateDto implements StorytellerUpdateDto {
  const _StorytellerUpdateDto({@JsonKey(fromJson: jsonNonEmptyString) this.table, @JsonKey(fromJson: jsonNonEmptyString) this.column, @JsonKey(fromJson: jsonIntFromDynamic) this.count});
  factory _StorytellerUpdateDto.fromJson(Map<String, dynamic> json) => _$StorytellerUpdateDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? table;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? column;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? count;

/// Create a copy of StorytellerUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerUpdateDtoCopyWith<_StorytellerUpdateDto> get copyWith => __$StorytellerUpdateDtoCopyWithImpl<_StorytellerUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerUpdateDto&&(identical(other.table, table) || other.table == table)&&(identical(other.column, column) || other.column == column)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,table,column,count);
}

@override
String toString() {
    return 'StorytellerUpdateDto(table: $table, column: $column, count: $count)';
}


}

/// @nodoc
abstract mixin class _$StorytellerUpdateDtoCopyWith<$Res> implements $StorytellerUpdateDtoCopyWith<$Res> {
  factory _$StorytellerUpdateDtoCopyWith(_StorytellerUpdateDto value, $Res Function(_StorytellerUpdateDto) _then) = __$StorytellerUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? table,@JsonKey(fromJson: jsonNonEmptyString) String? column,@JsonKey(fromJson: jsonIntFromDynamic) int? count
});




}
/// @nodoc
class __$StorytellerUpdateDtoCopyWithImpl<$Res>
    implements _$StorytellerUpdateDtoCopyWith<$Res> {
  __$StorytellerUpdateDtoCopyWithImpl(this._self, this._then);

  final _StorytellerUpdateDto _self;
  final $Res Function(_StorytellerUpdateDto) _then;

/// Create a copy of StorytellerUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? table = freezed,Object? column = freezed,Object? count = freezed,}) {
  return _then(_StorytellerUpdateDto(
table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as String?,column: freezed == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
