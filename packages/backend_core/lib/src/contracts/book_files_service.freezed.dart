// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_files_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookTranscodedFile {

 String get filename; int? get sizeBytes; String? get format; double? get durationSeconds; bool get present;
/// Create a copy of BookTranscodedFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookTranscodedFileCopyWith<BookTranscodedFile> get copyWith => _$BookTranscodedFileCopyWithImpl<BookTranscodedFile>(this as BookTranscodedFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookTranscodedFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookTranscodedFile&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.present, _this.present) || other.present == _this.present));
}


@override
int get hashCode {
  final _this = this as BookTranscodedFile;
  return Object.hash(runtimeType,_this.filename,_this.sizeBytes,_this.format,_this.durationSeconds,_this.present);
}

@override
String toString() {
  final _this = this as BookTranscodedFile;
  return 'BookTranscodedFile(filename: ${_this.filename}, sizeBytes: ${_this.sizeBytes}, format: ${_this.format}, durationSeconds: ${_this.durationSeconds}, present: ${_this.present})';
}


}

/// @nodoc
abstract mixin class $BookTranscodedFileCopyWith<$Res>  {
  factory $BookTranscodedFileCopyWith(BookTranscodedFile value, $Res Function(BookTranscodedFile) _then) = _$BookTranscodedFileCopyWithImpl;
@useResult
$Res call({
 String filename, int? sizeBytes, String? format, double? durationSeconds, bool present
});




}
/// @nodoc
class _$BookTranscodedFileCopyWithImpl<$Res>
    implements $BookTranscodedFileCopyWith<$Res> {
  _$BookTranscodedFileCopyWithImpl(this._self, this._then);

  final BookTranscodedFile _self;
  final $Res Function(BookTranscodedFile) _then;

/// Create a copy of BookTranscodedFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? sizeBytes = freezed,Object? format = freezed,Object? durationSeconds = freezed,Object? present = null,}) {
  return _then(BookTranscodedFile(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BookTranscodedFile].
extension BookTranscodedFilePatterns on BookTranscodedFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookTranscodedFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookTranscodedFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookTranscodedFile value)  $default,){
final _that = this;
switch (_that) {
case _BookTranscodedFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookTranscodedFile value)?  $default,){
final _that = this;
switch (_that) {
case _BookTranscodedFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filename,  int? sizeBytes,  String? format,  double? durationSeconds,  bool present)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookTranscodedFile() when $default != null:
return $default(_that.filename,_that.sizeBytes,_that.format,_that.durationSeconds,_that.present);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filename,  int? sizeBytes,  String? format,  double? durationSeconds,  bool present)  $default,) {final _that = this;
switch (_that) {
case _BookTranscodedFile():
return $default(_that.filename,_that.sizeBytes,_that.format,_that.durationSeconds,_that.present);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filename,  int? sizeBytes,  String? format,  double? durationSeconds,  bool present)?  $default,) {final _that = this;
switch (_that) {
case _BookTranscodedFile() when $default != null:
return $default(_that.filename,_that.sizeBytes,_that.format,_that.durationSeconds,_that.present);case _:
  return null;

}
}

}

/// @nodoc


class _BookTranscodedFile implements BookTranscodedFile {
  const _BookTranscodedFile({required this.filename, this.sizeBytes, this.format, this.durationSeconds, this.present = true});
  

@override final  String filename;
@override final  int? sizeBytes;
@override final  String? format;
@override final  double? durationSeconds;
@override@JsonKey() final  bool present;

/// Create a copy of BookTranscodedFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookTranscodedFileCopyWith<_BookTranscodedFile> get copyWith => __$BookTranscodedFileCopyWithImpl<_BookTranscodedFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookTranscodedFile&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.format, format) || other.format == format)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.present, present) || other.present == present));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filename,sizeBytes,format,durationSeconds,present);
}

@override
String toString() {
    return 'BookTranscodedFile(filename: $filename, sizeBytes: $sizeBytes, format: $format, durationSeconds: $durationSeconds, present: $present)';
}


}

/// @nodoc
abstract mixin class _$BookTranscodedFileCopyWith<$Res> implements $BookTranscodedFileCopyWith<$Res> {
  factory _$BookTranscodedFileCopyWith(_BookTranscodedFile value, $Res Function(_BookTranscodedFile) _then) = __$BookTranscodedFileCopyWithImpl;
@override @useResult
$Res call({
 String filename, int? sizeBytes, String? format, double? durationSeconds, bool present
});




}
/// @nodoc
class __$BookTranscodedFileCopyWithImpl<$Res>
    implements _$BookTranscodedFileCopyWith<$Res> {
  __$BookTranscodedFileCopyWithImpl(this._self, this._then);

  final _BookTranscodedFile _self;
  final $Res Function(_BookTranscodedFile) _then;

/// Create a copy of BookTranscodedFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? sizeBytes = freezed,Object? format = freezed,Object? durationSeconds = freezed,Object? present = null,}) {
  return _then(_BookTranscodedFile(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
