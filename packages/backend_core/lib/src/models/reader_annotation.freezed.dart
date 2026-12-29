// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reader_annotation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReaderAnnotation {

 String get cfi; String? get text; String? get color; double? get opacity; double? get thickness; ReaderAnnotationType? get type;
/// Create a copy of ReaderAnnotation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderAnnotationCopyWith<ReaderAnnotation> get copyWith => _$ReaderAnnotationCopyWithImpl<ReaderAnnotation>(this as ReaderAnnotation, _$identity);

  /// Serializes this ReaderAnnotation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReaderAnnotation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderAnnotation&&(identical(other.cfi, _this.cfi) || other.cfi == _this.cfi)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.opacity, _this.opacity) || other.opacity == _this.opacity)&&(identical(other.thickness, _this.thickness) || other.thickness == _this.thickness)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReaderAnnotation;
  return Object.hash(runtimeType,_this.cfi,_this.text,_this.color,_this.opacity,_this.thickness,_this.type);
}

@override
String toString() {
  final _this = this as ReaderAnnotation;
  return 'ReaderAnnotation(cfi: ${_this.cfi}, text: ${_this.text}, color: ${_this.color}, opacity: ${_this.opacity}, thickness: ${_this.thickness}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $ReaderAnnotationCopyWith<$Res>  {
  factory $ReaderAnnotationCopyWith(ReaderAnnotation value, $Res Function(ReaderAnnotation) _then) = _$ReaderAnnotationCopyWithImpl;
@useResult
$Res call({
 String cfi, String? text, String? color, double? opacity, double? thickness, ReaderAnnotationType? type
});




}
/// @nodoc
class _$ReaderAnnotationCopyWithImpl<$Res>
    implements $ReaderAnnotationCopyWith<$Res> {
  _$ReaderAnnotationCopyWithImpl(this._self, this._then);

  final ReaderAnnotation _self;
  final $Res Function(ReaderAnnotation) _then;

/// Create a copy of ReaderAnnotation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cfi = null,Object? text = freezed,Object? color = freezed,Object? opacity = freezed,Object? thickness = freezed,Object? type = freezed,}) {
  return _then(ReaderAnnotation(
cfi: null == cfi ? _self.cfi : cfi // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,opacity: freezed == opacity ? _self.opacity : opacity // ignore: cast_nullable_to_non_nullable
as double?,thickness: freezed == thickness ? _self.thickness : thickness // ignore: cast_nullable_to_non_nullable
as double?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ReaderAnnotationType?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReaderAnnotation].
extension ReaderAnnotationPatterns on ReaderAnnotation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReaderAnnotation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReaderAnnotation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReaderAnnotation value)  $default,){
final _that = this;
switch (_that) {
case _ReaderAnnotation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReaderAnnotation value)?  $default,){
final _that = this;
switch (_that) {
case _ReaderAnnotation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cfi,  String? text,  String? color,  double? opacity,  double? thickness,  ReaderAnnotationType? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReaderAnnotation() when $default != null:
return $default(_that.cfi,_that.text,_that.color,_that.opacity,_that.thickness,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cfi,  String? text,  String? color,  double? opacity,  double? thickness,  ReaderAnnotationType? type)  $default,) {final _that = this;
switch (_that) {
case _ReaderAnnotation():
return $default(_that.cfi,_that.text,_that.color,_that.opacity,_that.thickness,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cfi,  String? text,  String? color,  double? opacity,  double? thickness,  ReaderAnnotationType? type)?  $default,) {final _that = this;
switch (_that) {
case _ReaderAnnotation() when $default != null:
return $default(_that.cfi,_that.text,_that.color,_that.opacity,_that.thickness,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReaderAnnotation implements ReaderAnnotation {
  const _ReaderAnnotation({required this.cfi, this.text, this.color, this.opacity, this.thickness, this.type});
  factory _ReaderAnnotation.fromJson(Map<String, dynamic> json) => _$ReaderAnnotationFromJson(json);

@override final  String cfi;
@override final  String? text;
@override final  String? color;
@override final  double? opacity;
@override final  double? thickness;
@override final  ReaderAnnotationType? type;

/// Create a copy of ReaderAnnotation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReaderAnnotationCopyWith<_ReaderAnnotation> get copyWith => __$ReaderAnnotationCopyWithImpl<_ReaderAnnotation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReaderAnnotationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReaderAnnotation&&(identical(other.cfi, cfi) || other.cfi == cfi)&&(identical(other.text, text) || other.text == text)&&(identical(other.color, color) || other.color == color)&&(identical(other.opacity, opacity) || other.opacity == opacity)&&(identical(other.thickness, thickness) || other.thickness == thickness)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cfi,text,color,opacity,thickness,type);
}

@override
String toString() {
    return 'ReaderAnnotation(cfi: $cfi, text: $text, color: $color, opacity: $opacity, thickness: $thickness, type: $type)';
}


}

/// @nodoc
abstract mixin class _$ReaderAnnotationCopyWith<$Res> implements $ReaderAnnotationCopyWith<$Res> {
  factory _$ReaderAnnotationCopyWith(_ReaderAnnotation value, $Res Function(_ReaderAnnotation) _then) = __$ReaderAnnotationCopyWithImpl;
@override @useResult
$Res call({
 String cfi, String? text, String? color, double? opacity, double? thickness, ReaderAnnotationType? type
});




}
/// @nodoc
class __$ReaderAnnotationCopyWithImpl<$Res>
    implements _$ReaderAnnotationCopyWith<$Res> {
  __$ReaderAnnotationCopyWithImpl(this._self, this._then);

  final _ReaderAnnotation _self;
  final $Res Function(_ReaderAnnotation) _then;

/// Create a copy of ReaderAnnotation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cfi = null,Object? text = freezed,Object? color = freezed,Object? opacity = freezed,Object? thickness = freezed,Object? type = freezed,}) {
  return _then(_ReaderAnnotation(
cfi: null == cfi ? _self.cfi : cfi // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,opacity: freezed == opacity ? _self.opacity : opacity // ignore: cast_nullable_to_non_nullable
as double?,thickness: freezed == thickness ? _self.thickness : thickness // ignore: cast_nullable_to_non_nullable
as double?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ReaderAnnotationType?,
  ));
}


}

// dart format on
