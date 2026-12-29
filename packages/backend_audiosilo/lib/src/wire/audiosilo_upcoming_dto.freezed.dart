// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audiosilo_upcoming_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioSiloNextDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get source; AudioSiloLocalDto? get next; AudioSiloBookDto? get book; AudioSiloSeriesWorkDto? get work;
/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloNextDtoCopyWith<AudioSiloNextDto> get copyWith => _$AudioSiloNextDtoCopyWithImpl<AudioSiloNextDto>(this as AudioSiloNextDto, _$identity);

  /// Serializes this AudioSiloNextDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloNextDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloNextDto&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.next, _this.next) || other.next == _this.next)&&(identical(other.book, _this.book) || other.book == _this.book)&&(identical(other.work, _this.work) || other.work == _this.work));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloNextDto;
  return Object.hash(runtimeType,_this.source,_this.next,_this.book,_this.work);
}

@override
String toString() {
  final _this = this as AudioSiloNextDto;
  return 'AudioSiloNextDto(source: ${_this.source}, next: ${_this.next}, book: ${_this.book}, work: ${_this.work})';
}


}

/// @nodoc
abstract mixin class $AudioSiloNextDtoCopyWith<$Res>  {
  factory $AudioSiloNextDtoCopyWith(AudioSiloNextDto value, $Res Function(AudioSiloNextDto) _then) = _$AudioSiloNextDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? source, AudioSiloLocalDto? next, AudioSiloBookDto? book, AudioSiloSeriesWorkDto? work
});


$AudioSiloLocalDtoCopyWith<$Res>? get next;$AudioSiloBookDtoCopyWith<$Res>? get book;$AudioSiloSeriesWorkDtoCopyWith<$Res>? get work;

}
/// @nodoc
class _$AudioSiloNextDtoCopyWithImpl<$Res>
    implements $AudioSiloNextDtoCopyWith<$Res> {
  _$AudioSiloNextDtoCopyWithImpl(this._self, this._then);

  final AudioSiloNextDto _self;
  final $Res Function(AudioSiloNextDto) _then;

/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = freezed,Object? next = freezed,Object? book = freezed,Object? work = freezed,}) {
  return _then(AudioSiloNextDto(
source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as AudioSiloLocalDto?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloSeriesWorkDto?,
  ));
}
/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloLocalDtoCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $AudioSiloLocalDtoCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}/// Create a copy of AudioSiloNextDto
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
}/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloSeriesWorkDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloSeriesWorkDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloNextDto].
extension AudioSiloNextDtoPatterns on AudioSiloNextDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloNextDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloNextDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloNextDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNextDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloNextDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloNextDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? source,  AudioSiloLocalDto? next,  AudioSiloBookDto? book,  AudioSiloSeriesWorkDto? work)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloNextDto() when $default != null:
return $default(_that.source,_that.next,_that.book,_that.work);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? source,  AudioSiloLocalDto? next,  AudioSiloBookDto? book,  AudioSiloSeriesWorkDto? work)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNextDto():
return $default(_that.source,_that.next,_that.book,_that.work);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? source,  AudioSiloLocalDto? next,  AudioSiloBookDto? book,  AudioSiloSeriesWorkDto? work)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloNextDto() when $default != null:
return $default(_that.source,_that.next,_that.book,_that.work);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloNextDto implements AudioSiloNextDto {
  const _AudioSiloNextDto({@JsonKey(fromJson: jsonNonEmptyString) this.source, this.next, this.book, this.work});
  factory _AudioSiloNextDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNextDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? source;
@override final  AudioSiloLocalDto? next;
@override final  AudioSiloBookDto? book;
@override final  AudioSiloSeriesWorkDto? work;

/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloNextDtoCopyWith<_AudioSiloNextDto> get copyWith => __$AudioSiloNextDtoCopyWithImpl<_AudioSiloNextDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloNextDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloNextDto&&(identical(other.source, source) || other.source == source)&&(identical(other.next, next) || other.next == next)&&(identical(other.book, book) || other.book == book)&&(identical(other.work, work) || other.work == work));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,next,book,work);
}

@override
String toString() {
    return 'AudioSiloNextDto(source: $source, next: $next, book: $book, work: $work)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloNextDtoCopyWith<$Res> implements $AudioSiloNextDtoCopyWith<$Res> {
  factory _$AudioSiloNextDtoCopyWith(_AudioSiloNextDto value, $Res Function(_AudioSiloNextDto) _then) = __$AudioSiloNextDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? source, AudioSiloLocalDto? next, AudioSiloBookDto? book, AudioSiloSeriesWorkDto? work
});


@override $AudioSiloLocalDtoCopyWith<$Res>? get next;@override $AudioSiloBookDtoCopyWith<$Res>? get book;@override $AudioSiloSeriesWorkDtoCopyWith<$Res>? get work;

}
/// @nodoc
class __$AudioSiloNextDtoCopyWithImpl<$Res>
    implements _$AudioSiloNextDtoCopyWith<$Res> {
  __$AudioSiloNextDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloNextDto _self;
  final $Res Function(_AudioSiloNextDto) _then;

/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = freezed,Object? next = freezed,Object? book = freezed,Object? work = freezed,}) {
  return _then(_AudioSiloNextDto(
source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as AudioSiloLocalDto?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as AudioSiloBookDto?,work: freezed == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloSeriesWorkDto?,
  ));
}

/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloLocalDtoCopyWith<$Res>? get next {
    if (_self.next == null) {
    return null;
  }

  return $AudioSiloLocalDtoCopyWith<$Res>(_self.next!, (value) {
    return _then(_self.copyWith(next: value));
  });
}/// Create a copy of AudioSiloNextDto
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
}/// Create a copy of AudioSiloNextDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloSeriesWorkDtoCopyWith<$Res>? get work {
    if (_self.work == null) {
    return null;
  }

  return $AudioSiloSeriesWorkDtoCopyWith<$Res>(_self.work!, (value) {
    return _then(_self.copyWith(work: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloUpcomingDto {

 List<AudioSiloUpcomingItemDto> get items;
/// Create a copy of AudioSiloUpcomingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloUpcomingDtoCopyWith<AudioSiloUpcomingDto> get copyWith => _$AudioSiloUpcomingDtoCopyWithImpl<AudioSiloUpcomingDto>(this as AudioSiloUpcomingDto, _$identity);

  /// Serializes this AudioSiloUpcomingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloUpcomingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloUpcomingDto&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloUpcomingDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as AudioSiloUpcomingDto;
  return 'AudioSiloUpcomingDto(items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $AudioSiloUpcomingDtoCopyWith<$Res>  {
  factory $AudioSiloUpcomingDtoCopyWith(AudioSiloUpcomingDto value, $Res Function(AudioSiloUpcomingDto) _then) = _$AudioSiloUpcomingDtoCopyWithImpl;
@useResult
$Res call({
 List<AudioSiloUpcomingItemDto> items
});




}
/// @nodoc
class _$AudioSiloUpcomingDtoCopyWithImpl<$Res>
    implements $AudioSiloUpcomingDtoCopyWith<$Res> {
  _$AudioSiloUpcomingDtoCopyWithImpl(this._self, this._then);

  final AudioSiloUpcomingDto _self;
  final $Res Function(AudioSiloUpcomingDto) _then;

/// Create a copy of AudioSiloUpcomingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(AudioSiloUpcomingDto(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AudioSiloUpcomingItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloUpcomingDto].
extension AudioSiloUpcomingDtoPatterns on AudioSiloUpcomingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloUpcomingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloUpcomingDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloUpcomingDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AudioSiloUpcomingItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingDto() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AudioSiloUpcomingItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingDto():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AudioSiloUpcomingItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingDto() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloUpcomingDto implements AudioSiloUpcomingDto {
  const _AudioSiloUpcomingDto({ List<AudioSiloUpcomingItemDto> items = const <AudioSiloUpcomingItemDto>[]}): _items = items;
  factory _AudioSiloUpcomingDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpcomingDtoFromJson(json);

 final  List<AudioSiloUpcomingItemDto> _items;
@override@JsonKey() List<AudioSiloUpcomingItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of AudioSiloUpcomingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloUpcomingDtoCopyWith<_AudioSiloUpcomingDto> get copyWith => __$AudioSiloUpcomingDtoCopyWithImpl<_AudioSiloUpcomingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloUpcomingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloUpcomingDto&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'AudioSiloUpcomingDto(items: $items)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloUpcomingDtoCopyWith<$Res> implements $AudioSiloUpcomingDtoCopyWith<$Res> {
  factory _$AudioSiloUpcomingDtoCopyWith(_AudioSiloUpcomingDto value, $Res Function(_AudioSiloUpcomingDto) _then) = __$AudioSiloUpcomingDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AudioSiloUpcomingItemDto> items
});




}
/// @nodoc
class __$AudioSiloUpcomingDtoCopyWithImpl<$Res>
    implements _$AudioSiloUpcomingDtoCopyWith<$Res> {
  __$AudioSiloUpcomingDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloUpcomingDto _self;
  final $Res Function(_AudioSiloUpcomingDto) _then;

/// Create a copy of AudioSiloUpcomingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_AudioSiloUpcomingDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AudioSiloUpcomingItemDto>,
  ));
}


}


/// @nodoc
mixin _$AudioSiloUpcomingItemDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get kind;@JsonKey(name: 'release_date', fromJson: jsonNonEmptyString) String? get releaseDate; AudioSiloSeriesWorkDto get work; AudioSiloMetaSeriesDto? get series; AudioSiloUpcomingLocalDto? get local;
/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloUpcomingItemDtoCopyWith<AudioSiloUpcomingItemDto> get copyWith => _$AudioSiloUpcomingItemDtoCopyWithImpl<AudioSiloUpcomingItemDto>(this as AudioSiloUpcomingItemDto, _$identity);

  /// Serializes this AudioSiloUpcomingItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloUpcomingItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloUpcomingItemDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.work, _this.work) || other.work == _this.work)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.local, _this.local) || other.local == _this.local));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloUpcomingItemDto;
  return Object.hash(runtimeType,_this.kind,_this.releaseDate,_this.work,_this.series,_this.local);
}

@override
String toString() {
  final _this = this as AudioSiloUpcomingItemDto;
  return 'AudioSiloUpcomingItemDto(kind: ${_this.kind}, releaseDate: ${_this.releaseDate}, work: ${_this.work}, series: ${_this.series}, local: ${_this.local})';
}


}

/// @nodoc
abstract mixin class $AudioSiloUpcomingItemDtoCopyWith<$Res>  {
  factory $AudioSiloUpcomingItemDtoCopyWith(AudioSiloUpcomingItemDto value, $Res Function(AudioSiloUpcomingItemDto) _then) = _$AudioSiloUpcomingItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? kind,@JsonKey(name: 'release_date', fromJson: jsonNonEmptyString) String? releaseDate, AudioSiloSeriesWorkDto work, AudioSiloMetaSeriesDto? series, AudioSiloUpcomingLocalDto? local
});


$AudioSiloSeriesWorkDtoCopyWith<$Res> get work;$AudioSiloMetaSeriesDtoCopyWith<$Res>? get series;$AudioSiloUpcomingLocalDtoCopyWith<$Res>? get local;

}
/// @nodoc
class _$AudioSiloUpcomingItemDtoCopyWithImpl<$Res>
    implements $AudioSiloUpcomingItemDtoCopyWith<$Res> {
  _$AudioSiloUpcomingItemDtoCopyWithImpl(this._self, this._then);

  final AudioSiloUpcomingItemDto _self;
  final $Res Function(AudioSiloUpcomingItemDto) _then;

/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = freezed,Object? releaseDate = freezed,Object? work = null,Object? series = freezed,Object? local = freezed,}) {
  return _then(AudioSiloUpcomingItemDto(
kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,work: null == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloSeriesWorkDto,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaSeriesDto?,local: freezed == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as AudioSiloUpcomingLocalDto?,
  ));
}
/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloSeriesWorkDtoCopyWith<$Res> get work {
  
  return $AudioSiloSeriesWorkDtoCopyWith<$Res>(_self.work, (value) {
    return _then(_self.copyWith(work: value));
  });
}/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaSeriesDtoCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $AudioSiloMetaSeriesDtoCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloUpcomingLocalDtoCopyWith<$Res>? get local {
    if (_self.local == null) {
    return null;
  }

  return $AudioSiloUpcomingLocalDtoCopyWith<$Res>(_self.local!, (value) {
    return _then(_self.copyWith(local: value));
  });
}
}


/// Adds pattern-matching-related methods to [AudioSiloUpcomingItemDto].
extension AudioSiloUpcomingItemDtoPatterns on AudioSiloUpcomingItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloUpcomingItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloUpcomingItemDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloUpcomingItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(name: 'release_date', fromJson: jsonNonEmptyString)  String? releaseDate,  AudioSiloSeriesWorkDto work,  AudioSiloMetaSeriesDto? series,  AudioSiloUpcomingLocalDto? local)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingItemDto() when $default != null:
return $default(_that.kind,_that.releaseDate,_that.work,_that.series,_that.local);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(name: 'release_date', fromJson: jsonNonEmptyString)  String? releaseDate,  AudioSiloSeriesWorkDto work,  AudioSiloMetaSeriesDto? series,  AudioSiloUpcomingLocalDto? local)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingItemDto():
return $default(_that.kind,_that.releaseDate,_that.work,_that.series,_that.local);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? kind, @JsonKey(name: 'release_date', fromJson: jsonNonEmptyString)  String? releaseDate,  AudioSiloSeriesWorkDto work,  AudioSiloMetaSeriesDto? series,  AudioSiloUpcomingLocalDto? local)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingItemDto() when $default != null:
return $default(_that.kind,_that.releaseDate,_that.work,_that.series,_that.local);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloUpcomingItemDto implements AudioSiloUpcomingItemDto {
  const _AudioSiloUpcomingItemDto({@JsonKey(fromJson: jsonNonEmptyString) this.kind, @JsonKey(name: 'release_date', fromJson: jsonNonEmptyString) this.releaseDate, required this.work, this.series, this.local});
  factory _AudioSiloUpcomingItemDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpcomingItemDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? kind;
@override@JsonKey(name: 'release_date', fromJson: jsonNonEmptyString) final  String? releaseDate;
@override final  AudioSiloSeriesWorkDto work;
@override final  AudioSiloMetaSeriesDto? series;
@override final  AudioSiloUpcomingLocalDto? local;

/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloUpcomingItemDtoCopyWith<_AudioSiloUpcomingItemDto> get copyWith => __$AudioSiloUpcomingItemDtoCopyWithImpl<_AudioSiloUpcomingItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloUpcomingItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloUpcomingItemDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.work, work) || other.work == work)&&(identical(other.series, series) || other.series == series)&&(identical(other.local, local) || other.local == local));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,releaseDate,work,series,local);
}

@override
String toString() {
    return 'AudioSiloUpcomingItemDto(kind: $kind, releaseDate: $releaseDate, work: $work, series: $series, local: $local)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloUpcomingItemDtoCopyWith<$Res> implements $AudioSiloUpcomingItemDtoCopyWith<$Res> {
  factory _$AudioSiloUpcomingItemDtoCopyWith(_AudioSiloUpcomingItemDto value, $Res Function(_AudioSiloUpcomingItemDto) _then) = __$AudioSiloUpcomingItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? kind,@JsonKey(name: 'release_date', fromJson: jsonNonEmptyString) String? releaseDate, AudioSiloSeriesWorkDto work, AudioSiloMetaSeriesDto? series, AudioSiloUpcomingLocalDto? local
});


@override $AudioSiloSeriesWorkDtoCopyWith<$Res> get work;@override $AudioSiloMetaSeriesDtoCopyWith<$Res>? get series;@override $AudioSiloUpcomingLocalDtoCopyWith<$Res>? get local;

}
/// @nodoc
class __$AudioSiloUpcomingItemDtoCopyWithImpl<$Res>
    implements _$AudioSiloUpcomingItemDtoCopyWith<$Res> {
  __$AudioSiloUpcomingItemDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloUpcomingItemDto _self;
  final $Res Function(_AudioSiloUpcomingItemDto) _then;

/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = freezed,Object? releaseDate = freezed,Object? work = null,Object? series = freezed,Object? local = freezed,}) {
  return _then(_AudioSiloUpcomingItemDto(
kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,work: null == work ? _self.work : work // ignore: cast_nullable_to_non_nullable
as AudioSiloSeriesWorkDto,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as AudioSiloMetaSeriesDto?,local: freezed == local ? _self.local : local // ignore: cast_nullable_to_non_nullable
as AudioSiloUpcomingLocalDto?,
  ));
}

/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloSeriesWorkDtoCopyWith<$Res> get work {
  
  return $AudioSiloSeriesWorkDtoCopyWith<$Res>(_self.work, (value) {
    return _then(_self.copyWith(work: value));
  });
}/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloMetaSeriesDtoCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $AudioSiloMetaSeriesDtoCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of AudioSiloUpcomingItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioSiloUpcomingLocalDtoCopyWith<$Res>? get local {
    if (_self.local == null) {
    return null;
  }

  return $AudioSiloUpcomingLocalDtoCopyWith<$Res>(_self.local!, (value) {
    return _then(_self.copyWith(local: value));
  });
}
}


/// @nodoc
mixin _$AudioSiloUpcomingLocalDto {

@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? get libraryId;@JsonKey(fromJson: jsonNonEmptyString) String? get series;
/// Create a copy of AudioSiloUpcomingLocalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloUpcomingLocalDtoCopyWith<AudioSiloUpcomingLocalDto> get copyWith => _$AudioSiloUpcomingLocalDtoCopyWithImpl<AudioSiloUpcomingLocalDto>(this as AudioSiloUpcomingLocalDto, _$identity);

  /// Serializes this AudioSiloUpcomingLocalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloUpcomingLocalDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloUpcomingLocalDto&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.series, _this.series) || other.series == _this.series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloUpcomingLocalDto;
  return Object.hash(runtimeType,_this.libraryId,_this.series);
}

@override
String toString() {
  final _this = this as AudioSiloUpcomingLocalDto;
  return 'AudioSiloUpcomingLocalDto(libraryId: ${_this.libraryId}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $AudioSiloUpcomingLocalDtoCopyWith<$Res>  {
  factory $AudioSiloUpcomingLocalDtoCopyWith(AudioSiloUpcomingLocalDto value, $Res Function(AudioSiloUpcomingLocalDto) _then) = _$AudioSiloUpcomingLocalDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? series
});




}
/// @nodoc
class _$AudioSiloUpcomingLocalDtoCopyWithImpl<$Res>
    implements $AudioSiloUpcomingLocalDtoCopyWith<$Res> {
  _$AudioSiloUpcomingLocalDtoCopyWithImpl(this._self, this._then);

  final AudioSiloUpcomingLocalDto _self;
  final $Res Function(AudioSiloUpcomingLocalDto) _then;

/// Create a copy of AudioSiloUpcomingLocalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? libraryId = freezed,Object? series = freezed,}) {
  return _then(AudioSiloUpcomingLocalDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloUpcomingLocalDto].
extension AudioSiloUpcomingLocalDtoPatterns on AudioSiloUpcomingLocalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloUpcomingLocalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingLocalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloUpcomingLocalDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingLocalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloUpcomingLocalDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloUpcomingLocalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingLocalDto() when $default != null:
return $default(_that.libraryId,_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? series)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingLocalDto():
return $default(_that.libraryId,_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic)  String? libraryId, @JsonKey(fromJson: jsonNonEmptyString)  String? series)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloUpcomingLocalDto() when $default != null:
return $default(_that.libraryId,_that.series);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloUpcomingLocalDto implements AudioSiloUpcomingLocalDto {
  const _AudioSiloUpcomingLocalDto({@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) this.libraryId, @JsonKey(fromJson: jsonNonEmptyString) this.series});
  factory _AudioSiloUpcomingLocalDto.fromJson(Map<String, dynamic> json) => _$AudioSiloUpcomingLocalDtoFromJson(json);

@override@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) final  String? libraryId;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? series;

/// Create a copy of AudioSiloUpcomingLocalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloUpcomingLocalDtoCopyWith<_AudioSiloUpcomingLocalDto> get copyWith => __$AudioSiloUpcomingLocalDtoCopyWithImpl<_AudioSiloUpcomingLocalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloUpcomingLocalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloUpcomingLocalDto&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.series, series) || other.series == series));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,libraryId,series);
}

@override
String toString() {
    return 'AudioSiloUpcomingLocalDto(libraryId: $libraryId, series: $series)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloUpcomingLocalDtoCopyWith<$Res> implements $AudioSiloUpcomingLocalDtoCopyWith<$Res> {
  factory _$AudioSiloUpcomingLocalDtoCopyWith(_AudioSiloUpcomingLocalDto value, $Res Function(_AudioSiloUpcomingLocalDto) _then) = __$AudioSiloUpcomingLocalDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,@JsonKey(fromJson: jsonNonEmptyString) String? series
});




}
/// @nodoc
class __$AudioSiloUpcomingLocalDtoCopyWithImpl<$Res>
    implements _$AudioSiloUpcomingLocalDtoCopyWith<$Res> {
  __$AudioSiloUpcomingLocalDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloUpcomingLocalDto _self;
  final $Res Function(_AudioSiloUpcomingLocalDto) _then;

/// Create a copy of AudioSiloUpcomingLocalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? libraryId = freezed,Object? series = freezed,}) {
  return _then(_AudioSiloUpcomingLocalDto(
libraryId: freezed == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloCalendarDto {

@JsonKey(fromJson: jsonBoolFromDynamic) bool? get active;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;
/// Create a copy of AudioSiloCalendarDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCalendarDtoCopyWith<AudioSiloCalendarDto> get copyWith => _$AudioSiloCalendarDtoCopyWithImpl<AudioSiloCalendarDto>(this as AudioSiloCalendarDto, _$identity);

  /// Serializes this AudioSiloCalendarDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCalendarDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCalendarDto&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCalendarDto;
  return Object.hash(runtimeType,_this.active,_this.createdAt);
}

@override
String toString() {
  final _this = this as AudioSiloCalendarDto;
  return 'AudioSiloCalendarDto(active: ${_this.active}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCalendarDtoCopyWith<$Res>  {
  factory $AudioSiloCalendarDtoCopyWith(AudioSiloCalendarDto value, $Res Function(AudioSiloCalendarDto) _then) = _$AudioSiloCalendarDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? active,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class _$AudioSiloCalendarDtoCopyWithImpl<$Res>
    implements $AudioSiloCalendarDtoCopyWith<$Res> {
  _$AudioSiloCalendarDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCalendarDto _self;
  final $Res Function(AudioSiloCalendarDto) _then;

/// Create a copy of AudioSiloCalendarDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = freezed,Object? createdAt = freezed,}) {
  return _then(AudioSiloCalendarDto(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloCalendarDto].
extension AudioSiloCalendarDtoPatterns on AudioSiloCalendarDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCalendarDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCalendarDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCalendarDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCalendarDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCalendarDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCalendarDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? active, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCalendarDto() when $default != null:
return $default(_that.active,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? active, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCalendarDto():
return $default(_that.active,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonBoolFromDynamic)  bool? active, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCalendarDto() when $default != null:
return $default(_that.active,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCalendarDto implements AudioSiloCalendarDto {
  const _AudioSiloCalendarDto({@JsonKey(fromJson: jsonBoolFromDynamic) this.active, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt});
  factory _AudioSiloCalendarDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCalendarDtoFromJson(json);

@override@JsonKey(fromJson: jsonBoolFromDynamic) final  bool? active;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;

/// Create a copy of AudioSiloCalendarDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCalendarDtoCopyWith<_AudioSiloCalendarDto> get copyWith => __$AudioSiloCalendarDtoCopyWithImpl<_AudioSiloCalendarDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCalendarDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCalendarDto&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,createdAt);
}

@override
String toString() {
    return 'AudioSiloCalendarDto(active: $active, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCalendarDtoCopyWith<$Res> implements $AudioSiloCalendarDtoCopyWith<$Res> {
  factory _$AudioSiloCalendarDtoCopyWith(_AudioSiloCalendarDto value, $Res Function(_AudioSiloCalendarDto) _then) = __$AudioSiloCalendarDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonBoolFromDynamic) bool? active,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class __$AudioSiloCalendarDtoCopyWithImpl<$Res>
    implements _$AudioSiloCalendarDtoCopyWith<$Res> {
  __$AudioSiloCalendarDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCalendarDto _self;
  final $Res Function(_AudioSiloCalendarDto) _then;

/// Create a copy of AudioSiloCalendarDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = freezed,Object? createdAt = freezed,}) {
  return _then(_AudioSiloCalendarDto(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AudioSiloCalendarTokenDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get path;@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? get createdAt;
/// Create a copy of AudioSiloCalendarTokenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSiloCalendarTokenDtoCopyWith<AudioSiloCalendarTokenDto> get copyWith => _$AudioSiloCalendarTokenDtoCopyWithImpl<AudioSiloCalendarTokenDto>(this as AudioSiloCalendarTokenDto, _$identity);

  /// Serializes this AudioSiloCalendarTokenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioSiloCalendarTokenDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSiloCalendarTokenDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioSiloCalendarTokenDto;
  return Object.hash(runtimeType,_this.path,_this.createdAt);
}

@override
String toString() {
  final _this = this as AudioSiloCalendarTokenDto;
  return 'AudioSiloCalendarTokenDto(path: ${_this.path}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AudioSiloCalendarTokenDtoCopyWith<$Res>  {
  factory $AudioSiloCalendarTokenDtoCopyWith(AudioSiloCalendarTokenDto value, $Res Function(AudioSiloCalendarTokenDto) _then) = _$AudioSiloCalendarTokenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class _$AudioSiloCalendarTokenDtoCopyWithImpl<$Res>
    implements $AudioSiloCalendarTokenDtoCopyWith<$Res> {
  _$AudioSiloCalendarTokenDtoCopyWithImpl(this._self, this._then);

  final AudioSiloCalendarTokenDto _self;
  final $Res Function(AudioSiloCalendarTokenDto) _then;

/// Create a copy of AudioSiloCalendarTokenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? createdAt = freezed,}) {
  return _then(AudioSiloCalendarTokenDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioSiloCalendarTokenDto].
extension AudioSiloCalendarTokenDtoPatterns on AudioSiloCalendarTokenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioSiloCalendarTokenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioSiloCalendarTokenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioSiloCalendarTokenDto value)  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCalendarTokenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioSiloCalendarTokenDto value)?  $default,){
final _that = this;
switch (_that) {
case _AudioSiloCalendarTokenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioSiloCalendarTokenDto() when $default != null:
return $default(_that.path,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCalendarTokenDto():
return $default(_that.path,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? path, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString)  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AudioSiloCalendarTokenDto() when $default != null:
return $default(_that.path,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioSiloCalendarTokenDto implements AudioSiloCalendarTokenDto {
  const _AudioSiloCalendarTokenDto({@JsonKey(fromJson: jsonNonEmptyString) this.path, @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) this.createdAt});
  factory _AudioSiloCalendarTokenDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCalendarTokenDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? path;
@override@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) final  String? createdAt;

/// Create a copy of AudioSiloCalendarTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioSiloCalendarTokenDtoCopyWith<_AudioSiloCalendarTokenDto> get copyWith => __$AudioSiloCalendarTokenDtoCopyWithImpl<_AudioSiloCalendarTokenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioSiloCalendarTokenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioSiloCalendarTokenDto&&(identical(other.path, path) || other.path == path)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,createdAt);
}

@override
String toString() {
    return 'AudioSiloCalendarTokenDto(path: $path, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AudioSiloCalendarTokenDtoCopyWith<$Res> implements $AudioSiloCalendarTokenDtoCopyWith<$Res> {
  factory _$AudioSiloCalendarTokenDtoCopyWith(_AudioSiloCalendarTokenDto value, $Res Function(_AudioSiloCalendarTokenDto) _then) = __$AudioSiloCalendarTokenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? path,@JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt
});




}
/// @nodoc
class __$AudioSiloCalendarTokenDtoCopyWithImpl<$Res>
    implements _$AudioSiloCalendarTokenDtoCopyWith<$Res> {
  __$AudioSiloCalendarTokenDtoCopyWithImpl(this._self, this._then);

  final _AudioSiloCalendarTokenDto _self;
  final $Res Function(_AudioSiloCalendarTokenDto) _then;

/// Create a copy of AudioSiloCalendarTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? createdAt = freezed,}) {
  return _then(_AudioSiloCalendarTokenDto(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
