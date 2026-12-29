// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_meta_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloEnrichmentDto {

@JsonKey(fromJson: jsonBoolFromDynamic) bool? get matched; AudioSiloMetaWorkDto? get work; List<AudioSiloMetaWorkDto> get previous; List<AudioSiloMetaSeriesDto> get series;@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? get webUrl;
/// Create a copy of AudioSiloEnrichmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloEnrichmentDtoCopyWith<AudioSiloEnrichmentDto> get copyWith => _$AudioSiloEnrichmentDtoCopyWithImpl<AudioSiloEnrichmentDto>(this as AudioSiloEnrichmentDto, _$identity);

  /// Serializes this AudioSiloEnrichmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloEnrichmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloEnrichmentDto&&(identical(other.matched, _this.matched) || other.matched == _this.matched)&&(identical(other.work, _this.work) || other.work == _this.work)&&const DeepCollectionEquality().equals(other.previous, _this.previous)&&const DeepCollectionEquality().equals(other.series, _this.series)&&(identical(other.webUrl, _this.webUrl) || other.webUrl == _this.webUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloEnrichmentDto;
  return Object.hash(runtimeType,_this.matched,_this.work,const DeepCollectionEquality().hash(_this.previous),const DeepCollectionEquality().hash(_this.series),_this.webUrl);
}

@override
String toString() {
  final _this = this as AudioSiloEnrichmentDto;
  return 'AudioSiloEnrichmentDto(matched: ${_this.matched}, work: ${_this.work}, previous: ${_this.previous}, series: ${_this.series}, webUrl: ${_this.webUrl})';
}


}

/// @nodoc
abstract mixin class $AudioSiloEnrichmentDtoCopyWith<$Res>  {
  factory $AudioSiloEnrichmentDtoCopyWith(AudioSiloEnrichmentDto value, $Res Function(AudioSiloEnrichmentDto) _then) = _$AudioSiloEnrichmentDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? matched, AudioSiloMetaWorkDto? work, List<AudioSiloMetaWorkDto> previous, List<AudioSiloMetaSeriesDto> series,@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? webUrl
});


$AudioSiloMetaWorkDtoCopyWith<$Res>? get work;

}
/// @nodoc
class _$AudioSiloEnrichmentDtoCopyWithImpl<$Res>
    implements $AudioSiloEnrichmentDtoCopyWith<$Res> {
  _$AudioSiloEnrichmentDtoCopyWithImpl(this._self, this._then);

  final AudioSiloEnrichmentDto _self;
  final $Res Function(AudioSiloEnrichmentDto) _then;

/// Create a copy of AudioSiloEnrichmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? matched = freezed,Object? work = freezed,Object? previous = null,Object? series = null,Object? webUrl = freezed,}) {
  return _then(AudioSiloEnrichmentDto(
matched: freezed == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool?,work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaWorkDto?,previous: null == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaWorkDto>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaSeriesDto>,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloEnrichmentDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloMetaWorkDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloEnrichmentDto].
extension AudioSiloEnrichmentDtoPatterns on AudioSiloEnrichmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloEnrichmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloEnrichmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloEnrichmentDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEnrichmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloEnrichmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloEnrichmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? matched,  AudioSiloMetaWorkDto? work,  List<AudioSiloMetaWorkDto> previous,  List<AudioSiloMetaSeriesDto> series, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString)  String? webUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloEnrichmentDto() when $default != null:
return $default(_that.matched,_that.work,_that.previous,_that.series,_that.webUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? matched,  AudioSiloMetaWorkDto? work,  List<AudioSiloMetaWorkDto> previous,  List<AudioSiloMetaSeriesDto> series, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString)  String? webUrl)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEnrichmentDto():
return $default(_that.matched,_that.work,_that.previous,_that.series,_that.webUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? matched,  AudioSiloMetaWorkDto? work,  List<AudioSiloMetaWorkDto> previous,  List<AudioSiloMetaSeriesDto> series, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString)  String? webUrl)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloEnrichmentDto() when $default != null:
return $default(_that.matched,_that.work,_that.previous,_that.series,_that.webUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloEnrichmentDto implements AudioSiloEnrichmentDto {
  const _AudioSiloEnrichmentDto({@JsonKey(fromJson: jsonBoolFromDynamic) this.matched, this.work,  List<AudioSiloMetaWorkDto> previous = const <AudioSiloMetaWorkDto>[],  List<AudioSiloMetaSeriesDto> series = const <AudioSiloMetaSeriesDto>[], @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) this.webUrl}): _previous = previous,_series = series;
  factory _AudioSiloEnrichmentDto.fromJson(Map<String, dynamic> json) => _$AudioSiloEnrichmentDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? matched;
@override final  AudioSiloMetaWorkDto? work;
 final  List<AudioSiloMetaWorkDto> _previous;
@override@JsonKey() List<AudioSiloMetaWorkDto> get previous {
  if (_previous is EqualUnmodifiableListView) return _previous;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_previous);
}

 final  List<AudioSiloMetaSeriesDto> _series;
@override@JsonKey() List<AudioSiloMetaSeriesDto> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) final  String? webUrl;

/// Create a copy of AudioSiloEnrichmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloEnrichmentDtoCopyWith<_AudioSiloEnrichmentDto> get copyWith => __$AudioSiloEnrichmentDtoCopyWithImpl<_AudioSiloEnrichmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloEnrichmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloEnrichmentDto&&(identical(other.matched, matched) || other.matched == matched)&&(identical(other.work, work) || other.work == work)&&const DeepCollectionEquality().equals(other.previous, _previous)&&const DeepCollectionEquality().equals(other.series, _series)&&(identical(other.webUrl, webUrl) || other.webUrl == webUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,matched,work,const DeepCollectionEquality().hash(_previous),const DeepCollectionEquality().hash(_series),webUrl);
}

@override
String toString() {
    return 'AudioSiloEnrichmentDto(matched: $matched, work: $work, previous: $previous, series: $series, webUrl: $webUrl)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloEnrichmentDtoCopyWith<$Res> implements $AudioSiloEnrichmentDtoCopyWith<$Res> {
  factory _$AudioSiloEnrichmentDtoCopyWith(_AudioSiloEnrichmentDto value, $Res Function(_AudioSiloEnrichmentDto) _then) = __$AudioSiloEnrichmentDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? matched, AudioSiloMetaWorkDto? work, List<AudioSiloMetaWorkDto> previous, List<AudioSiloMetaSeriesDto> series,@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? webUrl
});


@override $AudioSiloMetaWorkDtoCopyWith<$Res>? get work;

}
/// @nodoc
class __$AudioSiloEnrichmentDtoCopyWithImpl<$Res>
    implements _$AudioSiloEnrichmentDtoCopyWith<$Res> {
  __$AudioSiloEnrichmentDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloEnrichmentDto _self;
  final $Res Function(_AudioSiloEnrichmentDto) _then;

/// Create a copy of AudioSiloEnrichmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? matched = freezed,Object? work = freezed,Object? previous = null,Object? series = null,Object? webUrl = freezed,}) {
  return _then(_AudioSiloEnrichmentDto(
matched: freezed == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool?,work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaWorkDto?,previous: null == previous ? _self._previous : previous // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaWorkDto>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<AudioSiloMetaSeriesDto>,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloEnrichmentDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloMetaWorkDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloWorkResponseDto {

 AudioSiloMetaWorkDto? get work;
/// Create a copy of AudioSiloWorkResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloWorkResponseDtoCopyWith<AudioSiloWorkResponseDto> get copyWith => _$AudioSiloWorkResponseDtoCopyWithImpl<AudioSiloWorkResponseDto>(this as AudioSiloWorkResponseDto, _$identity);

  /// Serializes this AudioSiloWorkResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloWorkResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloWorkResponseDto&&(identical(other.work, _this.work) || other.work == _this.work));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloWorkResponseDto;
  return Object.hash(runtimeType,_this.work);
}

@override
String toString() {
  final _this = this as AudioSiloWorkResponseDto;
  return 'AudioSiloWorkResponseDto(work: ${_this.work})';
}


}

/// @nodoc
abstract mixin class $AudioSiloWorkResponseDtoCopyWith<$Res>  {
  factory $AudioSiloWorkResponseDtoCopyWith(AudioSiloWorkResponseDto value, $Res Function(AudioSiloWorkResponseDto) _then) = _$AudioSiloWorkResponseDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloMetaWorkDto? work
});


$AudioSiloMetaWorkDtoCopyWith<$Res>? get work;

}
/// @nodoc
class _$AudioSiloWorkResponseDtoCopyWithImpl<$Res>
    implements $AudioSiloWorkResponseDtoCopyWith<$Res> {
  _$AudioSiloWorkResponseDtoCopyWithImpl(this._self, this._then);

  final AudioSiloWorkResponseDto _self;
  final $Res Function(AudioSiloWorkResponseDto) _then;

/// Create a copy of AudioSiloWorkResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? work = freezed,}) {
  return _then(AudioSiloWorkResponseDto(
work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaWorkDto?,
  ));
}
/// Create a copy of AudioSiloWorkResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloMetaWorkDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloWorkResponseDto].
extension AudioSiloWorkResponseDtoPatterns on AudioSiloWorkResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloWorkResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloWorkResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloWorkResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloWorkResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloWorkResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloWorkResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloMetaWorkDto? work)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloWorkResponseDto() when $default != null:
return $default(_that.work);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloMetaWorkDto? work)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloWorkResponseDto():
return $default(_that.work);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloMetaWorkDto? work)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloWorkResponseDto() when $default != null:
return $default(_that.work);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloWorkResponseDto implements AudioSiloWorkResponseDto {
  const _AudioSiloWorkResponseDto({this.work});
  factory _AudioSiloWorkResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloWorkResponseDtoFromJson(json);

@override final  AudioSiloMetaWorkDto? work;

/// Create a copy of AudioSiloWorkResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloWorkResponseDtoCopyWith<_AudioSiloWorkResponseDto> get copyWith => __$AudioSiloWorkResponseDtoCopyWithImpl<_AudioSiloWorkResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloWorkResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloWorkResponseDto&&(identical(other.work, work) || other.work == work));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,work);
}

@override
String toString() {
    return 'AudioSiloWorkResponseDto(work: $work)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloWorkResponseDtoCopyWith<$Res> implements $AudioSiloWorkResponseDtoCopyWith<$Res> {
  factory _$AudioSiloWorkResponseDtoCopyWith(_AudioSiloWorkResponseDto value, $Res Function(_AudioSiloWorkResponseDto) _then) = __$AudioSiloWorkResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloMetaWorkDto? work
});


@override $AudioSiloMetaWorkDtoCopyWith<$Res>? get work;

}
/// @nodoc
class __$AudioSiloWorkResponseDtoCopyWithImpl<$Res>
    implements _$AudioSiloWorkResponseDtoCopyWith<$Res> {
  __$AudioSiloWorkResponseDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloWorkResponseDto _self;
  final $Res Function(_AudioSiloWorkResponseDto) _then;

/// Create a copy of AudioSiloWorkResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? work = freezed,}) {
  return _then(_AudioSiloWorkResponseDto(
work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaWorkDto?,
  ));
}

/// Create a copy of AudioSiloWorkResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloMetaWorkDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloMetaWorkDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get description;@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? get coverUrl; List<AudioSiloCharacterDto> get characters; List<AudioSiloRecapDto> get recaps;@JsonKey(name: 'recap_summary') AudioSiloSummaryDto? get recapSummary;@JsonKey(name: 'community_description') AudioSiloDescriptionDto? get communityDescription; AudioSiloAttributionDto? get attribution; AudioSiloGeneratedDto? get generated;@JsonKey(name: 'generated_description') AudioSiloDescriptionDto? get generatedDescription;
/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaWorkDtoCopyWith<AudioSiloMetaWorkDto> get copyWith => _$AudioSiloMetaWorkDtoCopyWithImpl<AudioSiloMetaWorkDto>(this as AudioSiloMetaWorkDto, _$identity);

  /// Serializes this AudioSiloMetaWorkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaWorkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaWorkDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&const DeepCollectionEquality().equals(other.recaps, _this.recaps)&&(identical(other.recapSummary, _this.recapSummary) || other.recapSummary == _this.recapSummary)&&(identical(other.communityDescription, _this.communityDescription) || other.communityDescription == _this.communityDescription)&&(identical(other.attribution, _this.attribution) || other.attribution == _this.attribution)&&(identical(other.generated, _this.generated) || other.generated == _this.generated)&&(identical(other.generatedDescription, _this.generatedDescription) || other.generatedDescription == _this.generatedDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaWorkDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.coverUrl,const DeepCollectionEquality().hash(_this.characters),const DeepCollectionEquality().hash(_this.recaps),_this.recapSummary,_this.communityDescription,_this.attribution,_this.generated,_this.generatedDescription);
}

@override
String toString() {
  final _this = this as AudioSiloMetaWorkDto;
  return 'AudioSiloMetaWorkDto(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, coverUrl: ${_this.coverUrl}, characters: ${_this.characters}, recaps: ${_this.recaps}, recapSummary: ${_this.recapSummary}, communityDescription: ${_this.communityDescription}, attribution: ${_this.attribution}, generated: ${_this.generated}, generatedDescription: ${_this.generatedDescription})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaWorkDtoCopyWith<$Res>  {
  factory $AudioSiloMetaWorkDtoCopyWith(AudioSiloMetaWorkDto value, $Res Function(AudioSiloMetaWorkDto) _then) = _$AudioSiloMetaWorkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? coverUrl, List<AudioSiloCharacterDto> characters, List<AudioSiloRecapDto> recaps,@JsonKey(name: 'recap_summary') AudioSiloSummaryDto? recapSummary,@JsonKey(name: 'community_description') AudioSiloDescriptionDto? communityDescription, AudioSiloAttributionDto? attribution, AudioSiloGeneratedDto? generated,@JsonKey(name: 'generated_description') AudioSiloDescriptionDto? generatedDescription
});


$AudioSiloSummaryDtoCopyWith<$Res>? get recapSummary;$AudioSiloDescriptionDtoCopyWith<$Res>? get communityDescription;$AudioSiloAttributionDtoCopyWith<$Res>? get attribution;$AudioSiloGeneratedDtoCopyWith<$Res>? get generated;$AudioSiloDescriptionDtoCopyWith<$Res>? get generatedDescription;

}
/// @nodoc
class _$AudioSiloMetaWorkDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaWorkDtoCopyWith<$Res> {
  _$AudioSiloMetaWorkDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaWorkDto _self;
  final $Res Function(AudioSiloMetaWorkDto) _then;

/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? characters = null,Object? recaps = null,Object? recapSummary = freezed,Object? communityDescription = freezed,Object? attribution = freezed,Object? generated = freezed,Object? generatedDescription = freezed,}) {
  return _then(AudioSiloMetaWorkDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloCharacterDto>,recaps: null == recaps ? _self.recaps : recaps // ignore: cast_nullable_to_non_nullable
as List<AudioSiloRecapDto>,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as AudioSiloSummaryDto?,communityDescription: freezed == communityDescription ? _self.communityDescription : communityDescription // ignore: cast_nullable_to_non_nullable
as AudioSiloDescriptionDto?,attribution: freezed == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as AudioSiloAttributionDto?,generated: freezed == generated ? _self.generated : generated // ignore: cast_nullable_to_non_nullable
as AudioSiloGeneratedDto?,generatedDescription: freezed == generatedDescription ? _self.generatedDescription : generatedDescription // ignore: cast_nullable_to_non_nullable
as AudioSiloDescriptionDto?,
  ));
}
/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloSummaryDtoCopyWith<$Res>? get recapSummary {
    if (_self.recapSummary == null) {
    return null;
  }

  return $AudioSiloSummaryDtoCopyWith<$Res>(_self.recapSummary!, (value) {
    return _then(_self.copyWith(recapSummary: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloDescriptionDtoCopyWith<$Res>? get communityDescription {
    if (_self.communityDescription == null) {
    return null;
  }

  return $AudioSiloDescriptionDtoCopyWith<$Res>(_self.communityDescription!, (value) {
    return _then(_self.copyWith(communityDescription: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAttributionDtoCopyWith<$Res>? get attribution {
    if (_self.attribution == null) {
    return null;
  }

  return $AudioSiloAttributionDtoCopyWith<$Res>(_self.attribution!, (value) {
    return _then(_self.copyWith(attribution: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloGeneratedDtoCopyWith<$Res>? get generated {
    if (_self.generated == null) {
    return null;
  }

  return $AudioSiloGeneratedDtoCopyWith<$Res>(_self.generated!, (value) {
    return _then(_self.copyWith(generated: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloDescriptionDtoCopyWith<$Res>? get generatedDescription {
    if (_self.generatedDescription == null) {
    return null;
  }

  return $AudioSiloDescriptionDtoCopyWith<$Res>(_self.generatedDescription!, (value) {
    return _then(_self.copyWith(generatedDescription: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloMetaWorkDto].
extension AudioSiloMetaWorkDtoPatterns on AudioSiloMetaWorkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaWorkDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaWorkDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString)  String? coverUrl,  List<AudioSiloCharacterDto> characters,  List<AudioSiloRecapDto> recaps, @JsonKey(name: 'recap_summary')  AudioSiloSummaryDto? recapSummary, @JsonKey(name: 'community_description')  AudioSiloDescriptionDto? communityDescription,  AudioSiloAttributionDto? attribution,  AudioSiloGeneratedDto? generated, @JsonKey(name: 'generated_description')  AudioSiloDescriptionDto? generatedDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.coverUrl,_that.characters,_that.recaps,_that.recapSummary,_that.communityDescription,_that.attribution,_that.generated,_that.generatedDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString)  String? coverUrl,  List<AudioSiloCharacterDto> characters,  List<AudioSiloRecapDto> recaps, @JsonKey(name: 'recap_summary')  AudioSiloSummaryDto? recapSummary, @JsonKey(name: 'community_description')  AudioSiloDescriptionDto? communityDescription,  AudioSiloAttributionDto? attribution,  AudioSiloGeneratedDto? generated, @JsonKey(name: 'generated_description')  AudioSiloDescriptionDto? generatedDescription)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDto():
return $default(_that.id,_that.title,_that.description,_that.coverUrl,_that.characters,_that.recaps,_that.recapSummary,_that.communityDescription,_that.attribution,_that.generated,_that.generatedDescription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? description, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString)  String? coverUrl,  List<AudioSiloCharacterDto> characters,  List<AudioSiloRecapDto> recaps, @JsonKey(name: 'recap_summary')  AudioSiloSummaryDto? recapSummary, @JsonKey(name: 'community_description')  AudioSiloDescriptionDto? communityDescription,  AudioSiloAttributionDto? attribution,  AudioSiloGeneratedDto? generated, @JsonKey(name: 'generated_description')  AudioSiloDescriptionDto? generatedDescription)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaWorkDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.coverUrl,_that.characters,_that.recaps,_that.recapSummary,_that.communityDescription,_that.attribution,_that.generated,_that.generatedDescription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaWorkDto implements AudioSiloMetaWorkDto {
  const _AudioSiloMetaWorkDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.description, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) this.coverUrl,  List<AudioSiloCharacterDto> characters = const <AudioSiloCharacterDto>[],  List<AudioSiloRecapDto> recaps = const <AudioSiloRecapDto>[], @JsonKey(name: 'recap_summary') this.recapSummary, @JsonKey(name: 'community_description') this.communityDescription, this.attribution, this.generated, @JsonKey(name: 'generated_description') this.generatedDescription}): _characters = characters,_recaps = recaps;
  factory _AudioSiloMetaWorkDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaWorkDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;
@override@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) final  String? coverUrl;
 final  List<AudioSiloCharacterDto> _characters;
@override@JsonKey() List<AudioSiloCharacterDto> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

 final  List<AudioSiloRecapDto> _recaps;
@override@JsonKey() List<AudioSiloRecapDto> get recaps {
  if (_recaps is EqualUnmodifiableListView) return _recaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recaps);
}

@override@JsonKey(name: 'recap_summary') final  AudioSiloSummaryDto? recapSummary;
@override@JsonKey(name: 'community_description') final  AudioSiloDescriptionDto? communityDescription;
@override final  AudioSiloAttributionDto? attribution;
@override final  AudioSiloGeneratedDto? generated;
@override@JsonKey(name: 'generated_description') final  AudioSiloDescriptionDto? generatedDescription;

/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaWorkDtoCopyWith<_AudioSiloMetaWorkDto> get copyWith => __$AudioSiloMetaWorkDtoCopyWithImpl<_AudioSiloMetaWorkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaWorkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaWorkDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&const DeepCollectionEquality().equals(other.characters, _characters)&&const DeepCollectionEquality().equals(other.recaps, _recaps)&&(identical(other.recapSummary, recapSummary) || other.recapSummary == recapSummary)&&(identical(other.communityDescription, communityDescription) || other.communityDescription == communityDescription)&&(identical(other.attribution, attribution) || other.attribution == attribution)&&(identical(other.generated, generated) || other.generated == generated)&&(identical(other.generatedDescription, generatedDescription) || other.generatedDescription == generatedDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,coverUrl,const DeepCollectionEquality().hash(_characters),const DeepCollectionEquality().hash(_recaps),recapSummary,communityDescription,attribution,generated,generatedDescription);
}

@override
String toString() {
    return 'AudioSiloMetaWorkDto(id: $id, title: $title, description: $description, coverUrl: $coverUrl, characters: $characters, recaps: $recaps, recapSummary: $recapSummary, communityDescription: $communityDescription, attribution: $attribution, generated: $generated, generatedDescription: $generatedDescription)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaWorkDtoCopyWith<$Res> implements $AudioSiloMetaWorkDtoCopyWith<$Res> {
  factory _$AudioSiloMetaWorkDtoCopyWith(_AudioSiloMetaWorkDto value, $Res Function(_AudioSiloMetaWorkDto) _then) = __$AudioSiloMetaWorkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? description,@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? coverUrl, List<AudioSiloCharacterDto> characters, List<AudioSiloRecapDto> recaps,@JsonKey(name: 'recap_summary') AudioSiloSummaryDto? recapSummary,@JsonKey(name: 'community_description') AudioSiloDescriptionDto? communityDescription, AudioSiloAttributionDto? attribution, AudioSiloGeneratedDto? generated,@JsonKey(name: 'generated_description') AudioSiloDescriptionDto? generatedDescription
});


@override $AudioSiloSummaryDtoCopyWith<$Res>? get recapSummary;@override $AudioSiloDescriptionDtoCopyWith<$Res>? get communityDescription;@override $AudioSiloAttributionDtoCopyWith<$Res>? get attribution;@override $AudioSiloGeneratedDtoCopyWith<$Res>? get generated;@override $AudioSiloDescriptionDtoCopyWith<$Res>? get generatedDescription;

}
/// @nodoc
class __$AudioSiloMetaWorkDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaWorkDtoCopyWith<$Res> {
  __$AudioSiloMetaWorkDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaWorkDto _self;
  final $Res Function(_AudioSiloMetaWorkDto) _then;

/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? characters = null,Object? recaps = null,Object? recapSummary = freezed,Object? communityDescription = freezed,Object? attribution = freezed,Object? generated = freezed,Object? generatedDescription = freezed,}) {
  return _then(_AudioSiloMetaWorkDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<AudioSiloCharacterDto>,recaps: null == recaps ? _self._recaps : recaps // ignore: cast_nullable_to_non_nullable
as List<AudioSiloRecapDto>,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as AudioSiloSummaryDto?,communityDescription: freezed == communityDescription ? _self.communityDescription : communityDescription // ignore: cast_nullable_to_non_nullable
as AudioSiloDescriptionDto?,attribution: freezed == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as AudioSiloAttributionDto?,generated: freezed == generated ? _self.generated : generated // ignore: cast_nullable_to_non_nullable
as AudioSiloGeneratedDto?,generatedDescription: freezed == generatedDescription ? _self.generatedDescription : generatedDescription // ignore: cast_nullable_to_non_nullable
as AudioSiloDescriptionDto?,
  ));
}

/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloSummaryDtoCopyWith<$Res>? get recapSummary {
    if (_self.recapSummary == null) {
    return null;
  }

  return $AudioSiloSummaryDtoCopyWith<$Res>(_self.recapSummary!, (value) {
    return _then(_self.copyWith(recapSummary: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloDescriptionDtoCopyWith<$Res>? get communityDescription {
    if (_self.communityDescription == null) {
    return null;
  }

  return $AudioSiloDescriptionDtoCopyWith<$Res>(_self.communityDescription!, (value) {
    return _then(_self.copyWith(communityDescription: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloAttributionDtoCopyWith<$Res>? get attribution {
    if (_self.attribution == null) {
    return null;
  }

  return $AudioSiloAttributionDtoCopyWith<$Res>(_self.attribution!, (value) {
    return _then(_self.copyWith(attribution: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloGeneratedDtoCopyWith<$Res>? get generated {
    if (_self.generated == null) {
    return null;
  }

  return $AudioSiloGeneratedDtoCopyWith<$Res>(_self.generated!, (value) {
    return _then(_self.copyWith(generated: value));
  });
}/// Create a copy of AudioSiloMetaWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloDescriptionDtoCopyWith<$Res>? get generatedDescription {
    if (_self.generatedDescription == null) {
    return null;
  }

  return $AudioSiloDescriptionDtoCopyWith<$Res>(_self.generatedDescription!, (value) {
    return _then(_self.copyWith(generatedDescription: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloCharacterDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonStringListFromDynamic) List<String> get aliases;@JsonKey(fromJson: jsonNonEmptyString) String? get role; AudioSiloPositionDto? get reveal;@JsonKey(fromJson: jsonNonEmptyString) String? get description;
/// Create a copy of AudioSiloCharacterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCharacterDtoCopyWith<AudioSiloCharacterDto> get copyWith => _$AudioSiloCharacterDtoCopyWithImpl<AudioSiloCharacterDto>(this as AudioSiloCharacterDto, _$identity);

  /// Serializes this AudioSiloCharacterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCharacterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCharacterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.aliases, _this.aliases)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.reveal, _this.reveal) || other.reveal == _this.reveal)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCharacterDto;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.aliases),_this.role,_this.reveal,_this.description);
}

@override
String toString() {
  final _this = this as AudioSiloCharacterDto;
  return 'AudioSiloCharacterDto(id: ${_this.id}, name: ${_this.name}, aliases: ${_this.aliases}, role: ${_this.role}, reveal: ${_this.reveal}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCharacterDtoCopyWith<$Res>  {
  factory $AudioSiloCharacterDtoCopyWith(AudioSiloCharacterDto value, $Res Function(AudioSiloCharacterDto) _then) = _$AudioSiloCharacterDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonStringListFromDynamic) List<String> aliases,@JsonKey(fromJson: jsonNonEmptyString) String? role, AudioSiloPositionDto? reveal,@JsonKey(fromJson: jsonNonEmptyString) String? description
});


$AudioSiloPositionDtoCopyWith<$Res>? get reveal;

}
/// @nodoc
class _$AudioSiloCharacterDtoCopyWithImpl<$Res>
    implements $AudioSiloCharacterDtoCopyWith<$Res> {
  _$AudioSiloCharacterDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCharacterDto _self;
  final $Res Function(AudioSiloCharacterDto) _then;

/// Create a copy of AudioSiloCharacterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? aliases = null,Object? role = freezed,Object? reveal = freezed,Object? description = freezed,}) {
  return _then(AudioSiloCharacterDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,aliases: null == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,reveal: freezed == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as AudioSiloPositionDto?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPositionDtoCopyWith<$Res>? get reveal {
    if (_self.reveal == null) {
    return null;
  }

  return $AudioSiloPositionDtoCopyWith<$Res>(_self.reveal!, (value) {
    return _then(_self.copyWith(reveal: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloCharacterDto].
extension AudioSiloCharacterDtoPatterns on AudioSiloCharacterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCharacterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCharacterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCharacterDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCharacterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCharacterDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCharacterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> aliases, @JsonKey(fromJson: jsonNonEmptyString)  String? role,  AudioSiloPositionDto? reveal, @JsonKey(fromJson: jsonNonEmptyString)  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.reveal,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> aliases, @JsonKey(fromJson: jsonNonEmptyString)  String? role,  AudioSiloPositionDto? reveal, @JsonKey(fromJson: jsonNonEmptyString)  String? description)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCharacterDto():
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.reveal,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> aliases, @JsonKey(fromJson: jsonNonEmptyString)  String? role,  AudioSiloPositionDto? reveal, @JsonKey(fromJson: jsonNonEmptyString)  String? description)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.reveal,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCharacterDto implements AudioSiloCharacterDto {
  const _AudioSiloCharacterDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonStringListFromDynamic)  List<String> aliases = const <String>[], @JsonKey(fromJson: jsonNonEmptyString) this.role, this.reveal, @JsonKey(fromJson: jsonNonEmptyString) this.description}): _aliases = aliases;
  factory _AudioSiloCharacterDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCharacterDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
 final  List<String> _aliases;
@override@JsonKey(fromJson: jsonStringListFromDynamic) List<String> get aliases {
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aliases);
}

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? role;
@override final  AudioSiloPositionDto? reveal;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;

/// Create a copy of AudioSiloCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCharacterDtoCopyWith<_AudioSiloCharacterDto> get copyWith => __$AudioSiloCharacterDtoCopyWithImpl<_AudioSiloCharacterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCharacterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCharacterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.aliases, _aliases)&&(identical(other.role, role) || other.role == role)&&(identical(other.reveal, reveal) || other.reveal == reveal)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_aliases),role,reveal,description);
}

@override
String toString() {
    return 'AudioSiloCharacterDto(id: $id, name: $name, aliases: $aliases, role: $role, reveal: $reveal, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCharacterDtoCopyWith<$Res> implements $AudioSiloCharacterDtoCopyWith<$Res> {
  factory _$AudioSiloCharacterDtoCopyWith(_AudioSiloCharacterDto value, $Res Function(_AudioSiloCharacterDto) _then) = __$AudioSiloCharacterDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonStringListFromDynamic) List<String> aliases,@JsonKey(fromJson: jsonNonEmptyString) String? role, AudioSiloPositionDto? reveal,@JsonKey(fromJson: jsonNonEmptyString) String? description
});


@override $AudioSiloPositionDtoCopyWith<$Res>? get reveal;

}
/// @nodoc
class __$AudioSiloCharacterDtoCopyWithImpl<$Res>
    implements _$AudioSiloCharacterDtoCopyWith<$Res> {
  __$AudioSiloCharacterDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCharacterDto _self;
  final $Res Function(_AudioSiloCharacterDto) _then;

/// Create a copy of AudioSiloCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? aliases = null,Object? role = freezed,Object? reveal = freezed,Object? description = freezed,}) {
  return _then(_AudioSiloCharacterDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,aliases: null == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,reveal: freezed == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as AudioSiloPositionDto?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloCharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPositionDtoCopyWith<$Res>? get reveal {
    if (_self.reveal == null) {
    return null;
  }

  return $AudioSiloPositionDtoCopyWith<$Res>(_self.reveal!, (value) {
    return _then(_self.copyWith(reveal: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloPositionDto {

@JsonKey(fromJson: jsonIntFromDynamic) int? get chapter;
/// Create a copy of AudioSiloPositionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloPositionDtoCopyWith<AudioSiloPositionDto> get copyWith => _$AudioSiloPositionDtoCopyWithImpl<AudioSiloPositionDto>(this as AudioSiloPositionDto, _$identity);

  /// Serializes this AudioSiloPositionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloPositionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloPositionDto&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloPositionDto;
  return Object.hash(runtimeType,_this.chapter);
}

@override
String toString() {
  final _this = this as AudioSiloPositionDto;
  return 'AudioSiloPositionDto(chapter: ${_this.chapter})';
}


}

/// @nodoc
abstract mixin class $AudioSiloPositionDtoCopyWith<$Res>  {
  factory $AudioSiloPositionDtoCopyWith(AudioSiloPositionDto value, $Res Function(AudioSiloPositionDto) _then) = _$AudioSiloPositionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? chapter
});




}
/// @nodoc
class _$AudioSiloPositionDtoCopyWithImpl<$Res>
    implements $AudioSiloPositionDtoCopyWith<$Res> {
  _$AudioSiloPositionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloPositionDto _self;
  final $Res Function(AudioSiloPositionDto) _then;

/// Create a copy of AudioSiloPositionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = freezed,}) {
  return _then(AudioSiloPositionDto(
chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloPositionDto].
extension AudioSiloPositionDtoPatterns on AudioSiloPositionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloPositionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloPositionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloPositionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPositionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloPositionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloPositionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? chapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloPositionDto() when $default != null:
return $default(_that.chapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? chapter)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPositionDto():
return $default(_that.chapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonIntFromDynamic)  int? chapter)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloPositionDto() when $default != null:
return $default(_that.chapter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloPositionDto implements AudioSiloPositionDto {
  const _AudioSiloPositionDto({@JsonKey(fromJson: jsonIntFromDynamic) this.chapter});
  factory _AudioSiloPositionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPositionDtoFromJson(json);

@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? chapter;

/// Create a copy of AudioSiloPositionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloPositionDtoCopyWith<_AudioSiloPositionDto> get copyWith => __$AudioSiloPositionDtoCopyWithImpl<_AudioSiloPositionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloPositionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloPositionDto&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter);
}

@override
String toString() {
    return 'AudioSiloPositionDto(chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloPositionDtoCopyWith<$Res> implements $AudioSiloPositionDtoCopyWith<$Res> {
  factory _$AudioSiloPositionDtoCopyWith(_AudioSiloPositionDto value, $Res Function(_AudioSiloPositionDto) _then) = __$AudioSiloPositionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonIntFromDynamic) int? chapter
});




}
/// @nodoc
class __$AudioSiloPositionDtoCopyWithImpl<$Res>
    implements _$AudioSiloPositionDtoCopyWith<$Res> {
  __$AudioSiloPositionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloPositionDto _self;
  final $Res Function(_AudioSiloPositionDto) _then;

/// Create a copy of AudioSiloPositionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = freezed,}) {
  return _then(_AudioSiloPositionDto(
chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloRecapDto {

 AudioSiloPositionDto? get through;@JsonKey(fromJson: jsonNonEmptyString) String? get scope;@JsonKey(fromJson: jsonNonEmptyString) String? get text;
/// Create a copy of AudioSiloRecapDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloRecapDtoCopyWith<AudioSiloRecapDto> get copyWith => _$AudioSiloRecapDtoCopyWithImpl<AudioSiloRecapDto>(this as AudioSiloRecapDto, _$identity);

  /// Serializes this AudioSiloRecapDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloRecapDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloRecapDto&&(identical(other.through, _this.through) || other.through == _this.through)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloRecapDto;
  return Object.hash(runtimeType,_this.through,_this.scope,_this.text);
}

@override
String toString() {
  final _this = this as AudioSiloRecapDto;
  return 'AudioSiloRecapDto(through: ${_this.through}, scope: ${_this.scope}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $AudioSiloRecapDtoCopyWith<$Res>  {
  factory $AudioSiloRecapDtoCopyWith(AudioSiloRecapDto value, $Res Function(AudioSiloRecapDto) _then) = _$AudioSiloRecapDtoCopyWithImpl;
@useResult
$Res call({
 AudioSiloPositionDto? through,@JsonKey(fromJson: jsonNonEmptyString) String? scope,@JsonKey(fromJson: jsonNonEmptyString) String? text
});


$AudioSiloPositionDtoCopyWith<$Res>? get through;

}
/// @nodoc
class _$AudioSiloRecapDtoCopyWithImpl<$Res>
    implements $AudioSiloRecapDtoCopyWith<$Res> {
  _$AudioSiloRecapDtoCopyWithImpl(this._self, this._then);

  final AudioSiloRecapDto _self;
  final $Res Function(AudioSiloRecapDto) _then;

/// Create a copy of AudioSiloRecapDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? through = freezed,Object? scope = freezed,Object? text = freezed,}) {
  return _then(AudioSiloRecapDto(
through: freezed == through ? _self.through : through // ignore: cast_nullable_to_non_nullable
as AudioSiloPositionDto?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AudioSiloRecapDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPositionDtoCopyWith<$Res>? get through {
    if (_self.through == null) {
    return null;
  }

  return $AudioSiloPositionDtoCopyWith<$Res>(_self.through!, (value) {
    return _then(_self.copyWith(through: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloRecapDto].
extension AudioSiloRecapDtoPatterns on AudioSiloRecapDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloRecapDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloRecapDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloRecapDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRecapDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloRecapDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloRecapDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AudioSiloPositionDto? through, @JsonKey(fromJson: jsonNonEmptyString)  String? scope, @JsonKey(fromJson: jsonNonEmptyString)  String? text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloRecapDto() when $default != null:
return $default(_that.through,_that.scope,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AudioSiloPositionDto? through, @JsonKey(fromJson: jsonNonEmptyString)  String? scope, @JsonKey(fromJson: jsonNonEmptyString)  String? text)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRecapDto():
return $default(_that.through,_that.scope,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AudioSiloPositionDto? through, @JsonKey(fromJson: jsonNonEmptyString)  String? scope, @JsonKey(fromJson: jsonNonEmptyString)  String? text)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloRecapDto() when $default != null:
return $default(_that.through,_that.scope,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloRecapDto implements AudioSiloRecapDto {
  const _AudioSiloRecapDto({this.through, @JsonKey(fromJson: jsonNonEmptyString) this.scope, @JsonKey(fromJson: jsonNonEmptyString) this.text});
  factory _AudioSiloRecapDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRecapDtoFromJson(json);

@override final  AudioSiloPositionDto? through;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? scope;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? text;

/// Create a copy of AudioSiloRecapDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloRecapDtoCopyWith<_AudioSiloRecapDto> get copyWith => __$AudioSiloRecapDtoCopyWithImpl<_AudioSiloRecapDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloRecapDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloRecapDto&&(identical(other.through, through) || other.through == through)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,through,scope,text);
}

@override
String toString() {
    return 'AudioSiloRecapDto(through: $through, scope: $scope, text: $text)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloRecapDtoCopyWith<$Res> implements $AudioSiloRecapDtoCopyWith<$Res> {
  factory _$AudioSiloRecapDtoCopyWith(_AudioSiloRecapDto value, $Res Function(_AudioSiloRecapDto) _then) = __$AudioSiloRecapDtoCopyWithImpl;
@override @useResult
$Res call({
 AudioSiloPositionDto? through,@JsonKey(fromJson: jsonNonEmptyString) String? scope,@JsonKey(fromJson: jsonNonEmptyString) String? text
});


@override $AudioSiloPositionDtoCopyWith<$Res>? get through;

}
/// @nodoc
class __$AudioSiloRecapDtoCopyWithImpl<$Res>
    implements _$AudioSiloRecapDtoCopyWith<$Res> {
  __$AudioSiloRecapDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloRecapDto _self;
  final $Res Function(_AudioSiloRecapDto) _then;

/// Create a copy of AudioSiloRecapDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? through = freezed,Object? scope = freezed,Object? text = freezed,}) {
  return _then(_AudioSiloRecapDto(
through: freezed == through ? _self.through : through // ignore: cast_nullable_to_non_nullable
as AudioSiloPositionDto?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AudioSiloRecapDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloPositionDtoCopyWith<$Res>? get through {
    if (_self.through == null) {
    return null;
  }

  return $AudioSiloPositionDtoCopyWith<$Res>(_self.through!, (value) {
    return _then(_self.copyWith(through: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloSummaryDto {

@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString) String? get inShort;@JsonKey(fromJson: jsonNonEmptyString) String? get ending;
/// Create a copy of AudioSiloSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSummaryDtoCopyWith<AudioSiloSummaryDto> get copyWith => _$AudioSiloSummaryDtoCopyWithImpl<AudioSiloSummaryDto>(this as AudioSiloSummaryDto, _$identity);

  /// Serializes this AudioSiloSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSummaryDto&&(identical(other.inShort, _this.inShort) || other.inShort == _this.inShort)&&(identical(other.ending, _this.ending) || other.ending == _this.ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSummaryDto;
  return Object.hash(runtimeType,_this.inShort,_this.ending);
}

@override
String toString() {
  final _this = this as AudioSiloSummaryDto;
  return 'AudioSiloSummaryDto(inShort: ${_this.inShort}, ending: ${_this.ending})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSummaryDtoCopyWith<$Res>  {
  factory $AudioSiloSummaryDtoCopyWith(AudioSiloSummaryDto value, $Res Function(AudioSiloSummaryDto) _then) = _$AudioSiloSummaryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString) String? inShort,@JsonKey(fromJson: jsonNonEmptyString) String? ending
});




}
/// @nodoc
class _$AudioSiloSummaryDtoCopyWithImpl<$Res>
    implements $AudioSiloSummaryDtoCopyWith<$Res> {
  _$AudioSiloSummaryDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSummaryDto _self;
  final $Res Function(AudioSiloSummaryDto) _then;

/// Create a copy of AudioSiloSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inShort = freezed,Object? ending = freezed,}) {
  return _then(AudioSiloSummaryDto(
inShort: freezed == inShort ? _self.inShort : inShort // ignore: cast_nullable_to_non_nullable
as String?,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloSummaryDto].
extension AudioSiloSummaryDtoPatterns on AudioSiloSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString)  String? inShort, @JsonKey(fromJson: jsonNonEmptyString)  String? ending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSummaryDto() when $default != null:
return $default(_that.inShort,_that.ending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString)  String? inShort, @JsonKey(fromJson: jsonNonEmptyString)  String? ending)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSummaryDto():
return $default(_that.inShort,_that.ending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString)  String? inShort, @JsonKey(fromJson: jsonNonEmptyString)  String? ending)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSummaryDto() when $default != null:
return $default(_that.inShort,_that.ending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSummaryDto implements AudioSiloSummaryDto {
  const _AudioSiloSummaryDto({@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString) this.inShort, @JsonKey(fromJson: jsonNonEmptyString) this.ending});
  factory _AudioSiloSummaryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSummaryDtoFromJson(json);

@override@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString) final  String? inShort;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? ending;

/// Create a copy of AudioSiloSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSummaryDtoCopyWith<_AudioSiloSummaryDto> get copyWith => __$AudioSiloSummaryDtoCopyWithImpl<_AudioSiloSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSummaryDto&&(identical(other.inShort, inShort) || other.inShort == inShort)&&(identical(other.ending, ending) || other.ending == ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inShort,ending);
}

@override
String toString() {
    return 'AudioSiloSummaryDto(inShort: $inShort, ending: $ending)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSummaryDtoCopyWith<$Res> implements $AudioSiloSummaryDtoCopyWith<$Res> {
  factory _$AudioSiloSummaryDtoCopyWith(_AudioSiloSummaryDto value, $Res Function(_AudioSiloSummaryDto) _then) = __$AudioSiloSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'in_short', fromJson: jsonNonEmptyString) String? inShort,@JsonKey(fromJson: jsonNonEmptyString) String? ending
});




}
/// @nodoc
class __$AudioSiloSummaryDtoCopyWithImpl<$Res>
    implements _$AudioSiloSummaryDtoCopyWith<$Res> {
  __$AudioSiloSummaryDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSummaryDto _self;
  final $Res Function(_AudioSiloSummaryDto) _then;

/// Create a copy of AudioSiloSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inShort = freezed,Object? ending = freezed,}) {
  return _then(_AudioSiloSummaryDto(
inShort: freezed == inShort ? _self.inShort : inShort // ignore: cast_nullable_to_non_nullable
as String?,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloDescriptionDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get text;@JsonKey(fromJson: jsonNonEmptyString) String? get license;
/// Create a copy of AudioSiloDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloDescriptionDtoCopyWith<AudioSiloDescriptionDto> get copyWith => _$AudioSiloDescriptionDtoCopyWithImpl<AudioSiloDescriptionDto>(this as AudioSiloDescriptionDto, _$identity);

  /// Serializes this AudioSiloDescriptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloDescriptionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloDescriptionDto&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.license, _this.license) || other.license == _this.license));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloDescriptionDto;
  return Object.hash(runtimeType,_this.text,_this.license);
}

@override
String toString() {
  final _this = this as AudioSiloDescriptionDto;
  return 'AudioSiloDescriptionDto(text: ${_this.text}, license: ${_this.license})';
}


}

/// @nodoc
abstract mixin class $AudioSiloDescriptionDtoCopyWith<$Res>  {
  factory $AudioSiloDescriptionDtoCopyWith(AudioSiloDescriptionDto value, $Res Function(AudioSiloDescriptionDto) _then) = _$AudioSiloDescriptionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? text,@JsonKey(fromJson: jsonNonEmptyString) String? license
});




}
/// @nodoc
class _$AudioSiloDescriptionDtoCopyWithImpl<$Res>
    implements $AudioSiloDescriptionDtoCopyWith<$Res> {
  _$AudioSiloDescriptionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloDescriptionDto _self;
  final $Res Function(AudioSiloDescriptionDto) _then;

/// Create a copy of AudioSiloDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = freezed,Object? license = freezed,}) {
  return _then(AudioSiloDescriptionDto(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloDescriptionDto].
extension AudioSiloDescriptionDtoPatterns on AudioSiloDescriptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloDescriptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloDescriptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloDescriptionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDescriptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloDescriptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloDescriptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? text, @JsonKey(fromJson: jsonNonEmptyString)  String? license)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloDescriptionDto() when $default != null:
return $default(_that.text,_that.license);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? text, @JsonKey(fromJson: jsonNonEmptyString)  String? license)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDescriptionDto():
return $default(_that.text,_that.license);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? text, @JsonKey(fromJson: jsonNonEmptyString)  String? license)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloDescriptionDto() when $default != null:
return $default(_that.text,_that.license);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloDescriptionDto implements AudioSiloDescriptionDto {
  const _AudioSiloDescriptionDto({@JsonKey(fromJson: jsonNonEmptyString) this.text, @JsonKey(fromJson: jsonNonEmptyString) this.license});
  factory _AudioSiloDescriptionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloDescriptionDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? text;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? license;

/// Create a copy of AudioSiloDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloDescriptionDtoCopyWith<_AudioSiloDescriptionDto> get copyWith => __$AudioSiloDescriptionDtoCopyWithImpl<_AudioSiloDescriptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloDescriptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloDescriptionDto&&(identical(other.text, text) || other.text == text)&&(identical(other.license, license) || other.license == license));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,license);
}

@override
String toString() {
    return 'AudioSiloDescriptionDto(text: $text, license: $license)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloDescriptionDtoCopyWith<$Res> implements $AudioSiloDescriptionDtoCopyWith<$Res> {
  factory _$AudioSiloDescriptionDtoCopyWith(_AudioSiloDescriptionDto value, $Res Function(_AudioSiloDescriptionDto) _then) = __$AudioSiloDescriptionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? text,@JsonKey(fromJson: jsonNonEmptyString) String? license
});




}
/// @nodoc
class __$AudioSiloDescriptionDtoCopyWithImpl<$Res>
    implements _$AudioSiloDescriptionDtoCopyWith<$Res> {
  __$AudioSiloDescriptionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloDescriptionDto _self;
  final $Res Function(_AudioSiloDescriptionDto) _then;

/// Create a copy of AudioSiloDescriptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = freezed,Object? license = freezed,}) {
  return _then(_AudioSiloDescriptionDto(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloAttributionDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get credit;@JsonKey(fromJson: jsonNonEmptyString) String? get license;@JsonKey(name: 'license_url', fromJson: jsonNonEmptyString) String? get licenseUrl;@JsonKey(name: 'source_url', fromJson: jsonNonEmptyString) String? get sourceUrl;
/// Create a copy of AudioSiloAttributionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloAttributionDtoCopyWith<AudioSiloAttributionDto> get copyWith => _$AudioSiloAttributionDtoCopyWithImpl<AudioSiloAttributionDto>(this as AudioSiloAttributionDto, _$identity);

  /// Serializes this AudioSiloAttributionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloAttributionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloAttributionDto&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.license, _this.license) || other.license == _this.license)&&(identical(other.licenseUrl, _this.licenseUrl) || other.licenseUrl == _this.licenseUrl)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloAttributionDto;
  return Object.hash(runtimeType,_this.credit,_this.license,_this.licenseUrl,_this.sourceUrl);
}

@override
String toString() {
  final _this = this as AudioSiloAttributionDto;
  return 'AudioSiloAttributionDto(credit: ${_this.credit}, license: ${_this.license}, licenseUrl: ${_this.licenseUrl}, sourceUrl: ${_this.sourceUrl})';
}


}

/// @nodoc
abstract mixin class $AudioSiloAttributionDtoCopyWith<$Res>  {
  factory $AudioSiloAttributionDtoCopyWith(AudioSiloAttributionDto value, $Res Function(AudioSiloAttributionDto) _then) = _$AudioSiloAttributionDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? credit,@JsonKey(fromJson: jsonNonEmptyString) String? license,@JsonKey(name: 'license_url', fromJson: jsonNonEmptyString) String? licenseUrl,@JsonKey(name: 'source_url', fromJson: jsonNonEmptyString) String? sourceUrl
});




}
/// @nodoc
class _$AudioSiloAttributionDtoCopyWithImpl<$Res>
    implements $AudioSiloAttributionDtoCopyWith<$Res> {
  _$AudioSiloAttributionDtoCopyWithImpl(this._self, this._then);

  final AudioSiloAttributionDto _self;
  final $Res Function(AudioSiloAttributionDto) _then;

/// Create a copy of AudioSiloAttributionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? credit = freezed,Object? license = freezed,Object? licenseUrl = freezed,Object? sourceUrl = freezed,}) {
  return _then(AudioSiloAttributionDto(
credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String?,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String?,licenseUrl: freezed == licenseUrl ? _self.licenseUrl : licenseUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloAttributionDto].
extension AudioSiloAttributionDtoPatterns on AudioSiloAttributionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloAttributionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloAttributionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloAttributionDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAttributionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloAttributionDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloAttributionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? credit, @JsonKey(fromJson: jsonNonEmptyString)  String? license, @JsonKey(name: 'license_url', fromJson: jsonNonEmptyString)  String? licenseUrl, @JsonKey(name: 'source_url', fromJson: jsonNonEmptyString)  String? sourceUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloAttributionDto() when $default != null:
return $default(_that.credit,_that.license,_that.licenseUrl,_that.sourceUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? credit, @JsonKey(fromJson: jsonNonEmptyString)  String? license, @JsonKey(name: 'license_url', fromJson: jsonNonEmptyString)  String? licenseUrl, @JsonKey(name: 'source_url', fromJson: jsonNonEmptyString)  String? sourceUrl)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAttributionDto():
return $default(_that.credit,_that.license,_that.licenseUrl,_that.sourceUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? credit, @JsonKey(fromJson: jsonNonEmptyString)  String? license, @JsonKey(name: 'license_url', fromJson: jsonNonEmptyString)  String? licenseUrl, @JsonKey(name: 'source_url', fromJson: jsonNonEmptyString)  String? sourceUrl)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloAttributionDto() when $default != null:
return $default(_that.credit,_that.license,_that.licenseUrl,_that.sourceUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloAttributionDto implements AudioSiloAttributionDto {
  const _AudioSiloAttributionDto({@JsonKey(fromJson: jsonNonEmptyString) this.credit, @JsonKey(fromJson: jsonNonEmptyString) this.license, @JsonKey(name: 'license_url', fromJson: jsonNonEmptyString) this.licenseUrl, @JsonKey(name: 'source_url', fromJson: jsonNonEmptyString) this.sourceUrl});
  factory _AudioSiloAttributionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloAttributionDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? credit;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? license;
@override@JsonKey(name: 'license_url', fromJson: jsonNonEmptyString) final  String? licenseUrl;
@override@JsonKey(name: 'source_url', fromJson: jsonNonEmptyString) final  String? sourceUrl;

/// Create a copy of AudioSiloAttributionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloAttributionDtoCopyWith<_AudioSiloAttributionDto> get copyWith => __$AudioSiloAttributionDtoCopyWithImpl<_AudioSiloAttributionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloAttributionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloAttributionDto&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.license, license) || other.license == license)&&(identical(other.licenseUrl, licenseUrl) || other.licenseUrl == licenseUrl)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,credit,license,licenseUrl,sourceUrl);
}

@override
String toString() {
    return 'AudioSiloAttributionDto(credit: $credit, license: $license, licenseUrl: $licenseUrl, sourceUrl: $sourceUrl)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloAttributionDtoCopyWith<$Res> implements $AudioSiloAttributionDtoCopyWith<$Res> {
  factory _$AudioSiloAttributionDtoCopyWith(_AudioSiloAttributionDto value, $Res Function(_AudioSiloAttributionDto) _then) = __$AudioSiloAttributionDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? credit,@JsonKey(fromJson: jsonNonEmptyString) String? license,@JsonKey(name: 'license_url', fromJson: jsonNonEmptyString) String? licenseUrl,@JsonKey(name: 'source_url', fromJson: jsonNonEmptyString) String? sourceUrl
});




}
/// @nodoc
class __$AudioSiloAttributionDtoCopyWithImpl<$Res>
    implements _$AudioSiloAttributionDtoCopyWith<$Res> {
  __$AudioSiloAttributionDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloAttributionDto _self;
  final $Res Function(_AudioSiloAttributionDto) _then;

/// Create a copy of AudioSiloAttributionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? credit = freezed,Object? license = freezed,Object? licenseUrl = freezed,Object? sourceUrl = freezed,}) {
  return _then(_AudioSiloAttributionDto(
credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String?,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String?,licenseUrl: freezed == licenseUrl ? _self.licenseUrl : licenseUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloGeneratedDto {

@JsonKey(fromJson: jsonBoolFromDynamic) bool? get characters;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get recaps;@JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic) bool? get recapSummary;@JsonKey(fromJson: jsonBoolFromDynamic) bool? get description;
/// Create a copy of AudioSiloGeneratedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloGeneratedDtoCopyWith<AudioSiloGeneratedDto> get copyWith => _$AudioSiloGeneratedDtoCopyWithImpl<AudioSiloGeneratedDto>(this as AudioSiloGeneratedDto, _$identity);

  /// Serializes this AudioSiloGeneratedDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloGeneratedDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloGeneratedDto&&(identical(other.characters, _this.characters) || other.characters == _this.characters)&&(identical(other.recaps, _this.recaps) || other.recaps == _this.recaps)&&(identical(other.recapSummary, _this.recapSummary) || other.recapSummary == _this.recapSummary)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloGeneratedDto;
  return Object.hash(runtimeType,_this.characters,_this.recaps,_this.recapSummary,_this.description);
}

@override
String toString() {
  final _this = this as AudioSiloGeneratedDto;
  return 'AudioSiloGeneratedDto(characters: ${_this.characters}, recaps: ${_this.recaps}, recapSummary: ${_this.recapSummary}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $AudioSiloGeneratedDtoCopyWith<$Res>  {
  factory $AudioSiloGeneratedDtoCopyWith(AudioSiloGeneratedDto value, $Res Function(AudioSiloGeneratedDto) _then) = _$AudioSiloGeneratedDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? characters,@JsonKey(fromJson: jsonBoolFromDynamic) bool? recaps,@JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic) bool? recapSummary,@JsonKey(fromJson: jsonBoolFromDynamic) bool? description
});




}
/// @nodoc
class _$AudioSiloGeneratedDtoCopyWithImpl<$Res>
    implements $AudioSiloGeneratedDtoCopyWith<$Res> {
  _$AudioSiloGeneratedDtoCopyWithImpl(this._self, this._then);

  final AudioSiloGeneratedDto _self;
  final $Res Function(AudioSiloGeneratedDto) _then;

/// Create a copy of AudioSiloGeneratedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characters = freezed,Object? recaps = freezed,Object? recapSummary = freezed,Object? description = freezed,}) {
  return _then(AudioSiloGeneratedDto(
characters: freezed == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as bool?,recaps: freezed == recaps ? _self.recaps : recaps // ignore: cast_nullable_to_non_nullable
as bool?,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as bool?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloGeneratedDto].
extension AudioSiloGeneratedDtoPatterns on AudioSiloGeneratedDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloGeneratedDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloGeneratedDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloGeneratedDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloGeneratedDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloGeneratedDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloGeneratedDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? characters, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? recaps, @JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic)  bool? recapSummary, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloGeneratedDto() when $default != null:
return $default(_that.characters,_that.recaps,_that.recapSummary,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? characters, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? recaps, @JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic)  bool? recapSummary, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? description)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloGeneratedDto():
return $default(_that.characters,_that.recaps,_that.recapSummary,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? characters, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? recaps, @JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic)  bool? recapSummary, @JsonKey(fromJson: jsonBoolFromDynamic)  bool? description)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloGeneratedDto() when $default != null:
return $default(_that.characters,_that.recaps,_that.recapSummary,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloGeneratedDto implements AudioSiloGeneratedDto {
  const _AudioSiloGeneratedDto({@JsonKey(fromJson: jsonBoolFromDynamic) this.characters, @JsonKey(fromJson: jsonBoolFromDynamic) this.recaps, @JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic) this.recapSummary, @JsonKey(fromJson: jsonBoolFromDynamic) this.description});
  factory _AudioSiloGeneratedDto.fromJson(Map<String, dynamic> json) => _$AudioSiloGeneratedDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? characters;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? recaps;
@override@JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic) final  bool? recapSummary;
@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? description;

/// Create a copy of AudioSiloGeneratedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloGeneratedDtoCopyWith<_AudioSiloGeneratedDto> get copyWith => __$AudioSiloGeneratedDtoCopyWithImpl<_AudioSiloGeneratedDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloGeneratedDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloGeneratedDto&&(identical(other.characters, characters) || other.characters == characters)&&(identical(other.recaps, recaps) || other.recaps == recaps)&&(identical(other.recapSummary, recapSummary) || other.recapSummary == recapSummary)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,characters,recaps,recapSummary,description);
}

@override
String toString() {
    return 'AudioSiloGeneratedDto(characters: $characters, recaps: $recaps, recapSummary: $recapSummary, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloGeneratedDtoCopyWith<$Res> implements $AudioSiloGeneratedDtoCopyWith<$Res> {
  factory _$AudioSiloGeneratedDtoCopyWith(_AudioSiloGeneratedDto value, $Res Function(_AudioSiloGeneratedDto) _then) = __$AudioSiloGeneratedDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? characters,@JsonKey(fromJson: jsonBoolFromDynamic) bool? recaps,@JsonKey(name: 'recap_summary', fromJson: jsonBoolFromDynamic) bool? recapSummary,@JsonKey(fromJson: jsonBoolFromDynamic) bool? description
});




}
/// @nodoc
class __$AudioSiloGeneratedDtoCopyWithImpl<$Res>
    implements _$AudioSiloGeneratedDtoCopyWith<$Res> {
  __$AudioSiloGeneratedDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloGeneratedDto _self;
  final $Res Function(_AudioSiloGeneratedDto) _then;

/// Create a copy of AudioSiloGeneratedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characters = freezed,Object? recaps = freezed,Object? recapSummary = freezed,Object? description = freezed,}) {
  return _then(_AudioSiloGeneratedDto(
characters: freezed == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as bool?,recaps: freezed == recaps ? _self.recaps : recaps // ignore: cast_nullable_to_non_nullable
as bool?,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as bool?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloMetaSeriesDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get position; List<AudioSiloSeriesWorkDto> get works;
/// Create a copy of AudioSiloMetaSeriesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloMetaSeriesDtoCopyWith<AudioSiloMetaSeriesDto> get copyWith => _$AudioSiloMetaSeriesDtoCopyWithImpl<AudioSiloMetaSeriesDto>(this as AudioSiloMetaSeriesDto, _$identity);

  /// Serializes this AudioSiloMetaSeriesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloMetaSeriesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloMetaSeriesDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.position, _this.position) || other.position == _this.position)&&const DeepCollectionEquality().equals(other.works, _this.works));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloMetaSeriesDto;
  return Object.hash(runtimeType,_this.name,_this.position,const DeepCollectionEquality().hash(_this.works));
}

@override
String toString() {
  final _this = this as AudioSiloMetaSeriesDto;
  return 'AudioSiloMetaSeriesDto(name: ${_this.name}, position: ${_this.position}, works: ${_this.works})';
}


}

/// @nodoc
abstract mixin class $AudioSiloMetaSeriesDtoCopyWith<$Res>  {
  factory $AudioSiloMetaSeriesDtoCopyWith(AudioSiloMetaSeriesDto value, $Res Function(AudioSiloMetaSeriesDto) _then) = _$AudioSiloMetaSeriesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? position, List<AudioSiloSeriesWorkDto> works
});




}
/// @nodoc
class _$AudioSiloMetaSeriesDtoCopyWithImpl<$Res>
    implements $AudioSiloMetaSeriesDtoCopyWith<$Res> {
  _$AudioSiloMetaSeriesDtoCopyWithImpl(this._self, this._then);

  final AudioSiloMetaSeriesDto _self;
  final $Res Function(AudioSiloMetaSeriesDto) _then;

/// Create a copy of AudioSiloMetaSeriesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? position = freezed,Object? works = null,}) {
  return _then(AudioSiloMetaSeriesDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,works: null == works ? _self.works : works // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesWorkDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloMetaSeriesDto].
extension AudioSiloMetaSeriesDtoPatterns on AudioSiloMetaSeriesDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloMetaSeriesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloMetaSeriesDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloMetaSeriesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? position,  List<AudioSiloSeriesWorkDto> works)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesDto() when $default != null:
return $default(_that.name,_that.position,_that.works);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? position,  List<AudioSiloSeriesWorkDto> works)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesDto():
return $default(_that.name,_that.position,_that.works);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? position,  List<AudioSiloSeriesWorkDto> works)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloMetaSeriesDto() when $default != null:
return $default(_that.name,_that.position,_that.works);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloMetaSeriesDto implements AudioSiloMetaSeriesDto {
  const _AudioSiloMetaSeriesDto({@JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.position,  List<AudioSiloSeriesWorkDto> works = const <AudioSiloSeriesWorkDto>[]}): _works = works;
  factory _AudioSiloMetaSeriesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMetaSeriesDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? position;
 final  List<AudioSiloSeriesWorkDto> _works;
@override@JsonKey() List<AudioSiloSeriesWorkDto> get works {
  if (_works is EqualUnmodifiableListView) return _works;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_works);
}


/// Create a copy of AudioSiloMetaSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloMetaSeriesDtoCopyWith<_AudioSiloMetaSeriesDto> get copyWith => __$AudioSiloMetaSeriesDtoCopyWithImpl<_AudioSiloMetaSeriesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloMetaSeriesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloMetaSeriesDto&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position)&&const DeepCollectionEquality().equals(other.works, _works));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,position,const DeepCollectionEquality().hash(_works));
}

@override
String toString() {
    return 'AudioSiloMetaSeriesDto(name: $name, position: $position, works: $works)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloMetaSeriesDtoCopyWith<$Res> implements $AudioSiloMetaSeriesDtoCopyWith<$Res> {
  factory _$AudioSiloMetaSeriesDtoCopyWith(_AudioSiloMetaSeriesDto value, $Res Function(_AudioSiloMetaSeriesDto) _then) = __$AudioSiloMetaSeriesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? position, List<AudioSiloSeriesWorkDto> works
});




}
/// @nodoc
class __$AudioSiloMetaSeriesDtoCopyWithImpl<$Res>
    implements _$AudioSiloMetaSeriesDtoCopyWith<$Res> {
  __$AudioSiloMetaSeriesDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloMetaSeriesDto _self;
  final $Res Function(_AudioSiloMetaSeriesDto) _then;

/// Create a copy of AudioSiloMetaSeriesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? position = freezed,Object? works = null,}) {
  return _then(_AudioSiloMetaSeriesDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,works: null == works ? _self._works : works // ignore: cast_nullable_to_non_nullable
as List<AudioSiloSeriesWorkDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloSeriesWorkDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get id;@JsonKey(fromJson: jsonNonEmptyString) String? get title;@JsonKey(fromJson: jsonNonEmptyString) String? get position; List<AudioSiloWorkAuthorDto> get authors;@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? get coverUrl;@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? get webUrl; AudioSiloLocalDto? get local;@JsonKey(name: 'local_others') List<AudioSiloLocalDto> get localOthers;
/// Create a copy of AudioSiloSeriesWorkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloSeriesWorkDtoCopyWith<AudioSiloSeriesWorkDto> get copyWith => _$AudioSiloSeriesWorkDtoCopyWithImpl<AudioSiloSeriesWorkDto>(this as AudioSiloSeriesWorkDto, _$identity);

  /// Serializes this AudioSiloSeriesWorkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloSeriesWorkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloSeriesWorkDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.position, _this.position) || other.position == _this.position)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.webUrl, _this.webUrl) || other.webUrl == _this.webUrl)&&(identical(other.local, _this.local) || other.local == _this.local)&&const DeepCollectionEquality().equals(other.localOthers, _this.localOthers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloSeriesWorkDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.position,const DeepCollectionEquality().hash(_this.authors),_this.coverUrl,_this.webUrl,_this.local,const DeepCollectionEquality().hash(_this.localOthers));
}

@override
String toString() {
  final _this = this as AudioSiloSeriesWorkDto;
  return 'AudioSiloSeriesWorkDto(id: ${_this.id}, title: ${_this.title}, position: ${_this.position}, authors: ${_this.authors}, coverUrl: ${_this.coverUrl}, webUrl: ${_this.webUrl}, local: ${_this.local}, localOthers: ${_this.localOthers})';
}


}

/// @nodoc
abstract mixin class $AudioSiloSeriesWorkDtoCopyWith<$Res>  {
  factory $AudioSiloSeriesWorkDtoCopyWith(AudioSiloSeriesWorkDto value, $Res Function(AudioSiloSeriesWorkDto) _then) = _$AudioSiloSeriesWorkDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? position, List<AudioSiloWorkAuthorDto> authors,@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? coverUrl,@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? webUrl, AudioSiloLocalDto? local,@JsonKey(name: 'local_others') List<AudioSiloLocalDto> localOthers
});


$AudioSiloLocalDtoCopyWith<$Res>? get local;

}
/// @nodoc
class _$AudioSiloSeriesWorkDtoCopyWithImpl<$Res>
    implements $AudioSiloSeriesWorkDtoCopyWith<$Res> {
  _$AudioSiloSeriesWorkDtoCopyWithImpl(this._self, this._then);

  final AudioSiloSeriesWorkDto _self;
  final $Res Function(AudioSiloSeriesWorkDto) _then;

/// Create a copy of AudioSiloSeriesWorkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? position = freezed,Object? authors = null,Object? coverUrl = freezed,Object? webUrl = freezed,Object? local = freezed,Object? localOthers = null,}) {
  return _then(AudioSiloSeriesWorkDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloWorkAuthorDto>,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,local: freezed == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as AudioSiloLocalDto?,localOthers: null == localOthers ? _self.localOthers : localOthers // ignore: cast_nullable_to_non_nullable
as List<AudioSiloLocalDto>,
  ));
}
/// Create a copy of AudioSiloSeriesWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloLocalDtoCopyWith<$Res>? get local {
    if (_self.local == null) {
    return null;
  }

  return $AudioSiloLocalDtoCopyWith<$Res>(_self.local!, (value) {
    return _then(_self.copyWith(local: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloSeriesWorkDto].
extension AudioSiloSeriesWorkDtoPatterns on AudioSiloSeriesWorkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloSeriesWorkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloSeriesWorkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloSeriesWorkDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesWorkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloSeriesWorkDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloSeriesWorkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? position,  List<AudioSiloWorkAuthorDto> authors, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString)  String? coverUrl, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString)  String? webUrl,  AudioSiloLocalDto? local, @JsonKey(name: 'local_others')  List<AudioSiloLocalDto> localOthers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloSeriesWorkDto() when $default != null:
return $default(_that.id,_that.title,_that.position,_that.authors,_that.coverUrl,_that.webUrl,_that.local,_that.localOthers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? position,  List<AudioSiloWorkAuthorDto> authors, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString)  String? coverUrl, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString)  String? webUrl,  AudioSiloLocalDto? local, @JsonKey(name: 'local_others')  List<AudioSiloLocalDto> localOthers)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesWorkDto():
return $default(_that.id,_that.title,_that.position,_that.authors,_that.coverUrl,_that.webUrl,_that.local,_that.localOthers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? id, @JsonKey(fromJson: jsonNonEmptyString)  String? title, @JsonKey(fromJson: jsonNonEmptyString)  String? position,  List<AudioSiloWorkAuthorDto> authors, @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString)  String? coverUrl, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString)  String? webUrl,  AudioSiloLocalDto? local, @JsonKey(name: 'local_others')  List<AudioSiloLocalDto> localOthers)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloSeriesWorkDto() when $default != null:
return $default(_that.id,_that.title,_that.position,_that.authors,_that.coverUrl,_that.webUrl,_that.local,_that.localOthers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloSeriesWorkDto implements AudioSiloSeriesWorkDto {
  const _AudioSiloSeriesWorkDto({@JsonKey(fromJson: jsonNonEmptyString) this.id, @JsonKey(fromJson: jsonNonEmptyString) this.title, @JsonKey(fromJson: jsonNonEmptyString) this.position,  List<AudioSiloWorkAuthorDto> authors = const <AudioSiloWorkAuthorDto>[], @JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) this.coverUrl, @JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) this.webUrl, this.local, @JsonKey(name: 'local_others')  List<AudioSiloLocalDto> localOthers = const <AudioSiloLocalDto>[]}): _authors = authors,_localOthers = localOthers;
  factory _AudioSiloSeriesWorkDto.fromJson(Map<String, dynamic> json) => _$AudioSiloSeriesWorkDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? id;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? title;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? position;
 final  List<AudioSiloWorkAuthorDto> _authors;
@override@JsonKey() List<AudioSiloWorkAuthorDto> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

@override@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) final  String? coverUrl;
@override@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) final  String? webUrl;
@override final  AudioSiloLocalDto? local;
 final  List<AudioSiloLocalDto> _localOthers;
@override@JsonKey(name: 'local_others') List<AudioSiloLocalDto> get localOthers {
  if (_localOthers is EqualUnmodifiableListView) return _localOthers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_localOthers);
}


/// Create a copy of AudioSiloSeriesWorkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloSeriesWorkDtoCopyWith<_AudioSiloSeriesWorkDto> get copyWith => __$AudioSiloSeriesWorkDtoCopyWithImpl<_AudioSiloSeriesWorkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloSeriesWorkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloSeriesWorkDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.position, position) || other.position == position)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.webUrl, webUrl) || other.webUrl == webUrl)&&(identical(other.local, local) || other.local == local)&&const DeepCollectionEquality().equals(other.localOthers, _localOthers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,position,const DeepCollectionEquality().hash(_authors),coverUrl,webUrl,local,const DeepCollectionEquality().hash(_localOthers));
}

@override
String toString() {
    return 'AudioSiloSeriesWorkDto(id: $id, title: $title, position: $position, authors: $authors, coverUrl: $coverUrl, webUrl: $webUrl, local: $local, localOthers: $localOthers)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloSeriesWorkDtoCopyWith<$Res> implements $AudioSiloSeriesWorkDtoCopyWith<$Res> {
  factory _$AudioSiloSeriesWorkDtoCopyWith(_AudioSiloSeriesWorkDto value, $Res Function(_AudioSiloSeriesWorkDto) _then) = __$AudioSiloSeriesWorkDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? id,@JsonKey(fromJson: jsonNonEmptyString) String? title,@JsonKey(fromJson: jsonNonEmptyString) String? position, List<AudioSiloWorkAuthorDto> authors,@JsonKey(name: 'cover_url', fromJson: jsonNonEmptyString) String? coverUrl,@JsonKey(name: 'web_url', fromJson: jsonNonEmptyString) String? webUrl, AudioSiloLocalDto? local,@JsonKey(name: 'local_others') List<AudioSiloLocalDto> localOthers
});


@override $AudioSiloLocalDtoCopyWith<$Res>? get local;

}
/// @nodoc
class __$AudioSiloSeriesWorkDtoCopyWithImpl<$Res>
    implements _$AudioSiloSeriesWorkDtoCopyWith<$Res> {
  __$AudioSiloSeriesWorkDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloSeriesWorkDto _self;
  final $Res Function(_AudioSiloSeriesWorkDto) _then;

/// Create a copy of AudioSiloSeriesWorkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? position = freezed,Object? authors = null,Object? coverUrl = freezed,Object? webUrl = freezed,Object? local = freezed,Object? localOthers = null,}) {
  return _then(_AudioSiloSeriesWorkDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<AudioSiloWorkAuthorDto>,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,local: freezed == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as AudioSiloLocalDto?,localOthers: null == localOthers ? _self._localOthers : localOthers // ignore: cast_nullable_to_non_nullable
as List<AudioSiloLocalDto>,
  ));
}

/// Create a copy of AudioSiloSeriesWorkDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloLocalDtoCopyWith<$Res>? get local {
    if (_self.local == null) {
    return null;
  }

  return $AudioSiloLocalDtoCopyWith<$Res>(_self.local!, (value) {
    return _then(_self.copyWith(local: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloWorkAuthorDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get name;
/// Create a copy of AudioSiloWorkAuthorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloWorkAuthorDtoCopyWith<AudioSiloWorkAuthorDto> get copyWith => _$AudioSiloWorkAuthorDtoCopyWithImpl<AudioSiloWorkAuthorDto>(this as AudioSiloWorkAuthorDto, _$identity);

  /// Serializes this AudioSiloWorkAuthorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloWorkAuthorDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloWorkAuthorDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloWorkAuthorDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as AudioSiloWorkAuthorDto;
  return 'AudioSiloWorkAuthorDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AudioSiloWorkAuthorDtoCopyWith<$Res>  {
  factory $AudioSiloWorkAuthorDtoCopyWith(AudioSiloWorkAuthorDto value, $Res Function(AudioSiloWorkAuthorDto) _then) = _$AudioSiloWorkAuthorDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name
});




}
/// @nodoc
class _$AudioSiloWorkAuthorDtoCopyWithImpl<$Res>
    implements $AudioSiloWorkAuthorDtoCopyWith<$Res> {
  _$AudioSiloWorkAuthorDtoCopyWithImpl(this._self, this._then);

  final AudioSiloWorkAuthorDto _self;
  final $Res Function(AudioSiloWorkAuthorDto) _then;

/// Create a copy of AudioSiloWorkAuthorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,}) {
  return _then(AudioSiloWorkAuthorDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloWorkAuthorDto].
extension AudioSiloWorkAuthorDtoPatterns on AudioSiloWorkAuthorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloWorkAuthorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloWorkAuthorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloWorkAuthorDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloWorkAuthorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloWorkAuthorDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloWorkAuthorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloWorkAuthorDto() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloWorkAuthorDto():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? name)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloWorkAuthorDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloWorkAuthorDto implements AudioSiloWorkAuthorDto {
  const _AudioSiloWorkAuthorDto({@JsonKey(fromJson: jsonNonEmptyString) this.name});
  factory _AudioSiloWorkAuthorDto.fromJson(Map<String, dynamic> json) => _$AudioSiloWorkAuthorDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;

/// Create a copy of AudioSiloWorkAuthorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloWorkAuthorDtoCopyWith<_AudioSiloWorkAuthorDto> get copyWith => __$AudioSiloWorkAuthorDtoCopyWithImpl<_AudioSiloWorkAuthorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloWorkAuthorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloWorkAuthorDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'AudioSiloWorkAuthorDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloWorkAuthorDtoCopyWith<$Res> implements $AudioSiloWorkAuthorDtoCopyWith<$Res> {
  factory _$AudioSiloWorkAuthorDtoCopyWith(_AudioSiloWorkAuthorDto value, $Res Function(_AudioSiloWorkAuthorDto) _then) = __$AudioSiloWorkAuthorDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? name
});




}
/// @nodoc
class __$AudioSiloWorkAuthorDtoCopyWithImpl<$Res>
    implements _$AudioSiloWorkAuthorDtoCopyWith<$Res> {
  __$AudioSiloWorkAuthorDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloWorkAuthorDto _self;
  final $Res Function(_AudioSiloWorkAuthorDto) _then;

/// Create a copy of AudioSiloWorkAuthorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,}) {
  return _then(_AudioSiloWorkAuthorDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloLocalDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get path;
/// Create a copy of AudioSiloLocalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloLocalDtoCopyWith<AudioSiloLocalDto> get copyWith => _$AudioSiloLocalDtoCopyWithImpl<AudioSiloLocalDto>(this as AudioSiloLocalDto, _$identity);

  /// Serializes this AudioSiloLocalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloLocalDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloLocalDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.path, _this.path) || other.path == _this.path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloLocalDto;
  return Object.hash(runtimeType,_this.libraryId,_this.path);
}

@override
String toString() {
  final _this = this as AudioSiloLocalDto;
  return 'AudioSiloLocalDto(libraryId: ${_this.libraryId}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $AudioSiloLocalDtoCopyWith<$Res>  {
  factory $AudioSiloLocalDtoCopyWith(AudioSiloLocalDto value, $Res Function(AudioSiloLocalDto) _then) = _$AudioSiloLocalDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path
});




}
/// @nodoc
class _$AudioSiloLocalDtoCopyWithImpl<$Res>
    implements $AudioSiloLocalDtoCopyWith<$Res> {
  _$AudioSiloLocalDtoCopyWithImpl(this._self, this._then);

  final AudioSiloLocalDto _self;
  final $Res Function(AudioSiloLocalDto) _then;

/// Create a copy of AudioSiloLocalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? path = freezed,}) {
  return _then(AudioSiloLocalDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloLocalDto].
extension AudioSiloLocalDtoPatterns on AudioSiloLocalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloLocalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloLocalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloLocalDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLocalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloLocalDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloLocalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloLocalDto() when $default != null:
return $default(_that.libraryId,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLocalDto():
return $default(_that.libraryId,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? path)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloLocalDto() when $default != null:
return $default(_that.libraryId,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloLocalDto implements AudioSiloLocalDto {
  const _AudioSiloLocalDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.path});
  factory _AudioSiloLocalDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLocalDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;

/// Create a copy of AudioSiloLocalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloLocalDtoCopyWith<_AudioSiloLocalDto> get copyWith => __$AudioSiloLocalDtoCopyWithImpl<_AudioSiloLocalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloLocalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloLocalDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,path);
}

@override
String toString() {
    return 'AudioSiloLocalDto(libraryId: $libraryId, path: $path)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloLocalDtoCopyWith<$Res> implements $AudioSiloLocalDtoCopyWith<$Res> {
  factory _$AudioSiloLocalDtoCopyWith(_AudioSiloLocalDto value, $Res Function(_AudioSiloLocalDto) _then) = __$AudioSiloLocalDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? path
});




}
/// @nodoc
class __$AudioSiloLocalDtoCopyWithImpl<$Res>
    implements _$AudioSiloLocalDtoCopyWith<$Res> {
  __$AudioSiloLocalDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloLocalDto _self;
  final $Res Function(_AudioSiloLocalDto) _then;

/// Create a copy of AudioSiloLocalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? path = freezed,}) {
  return _then(_AudioSiloLocalDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
