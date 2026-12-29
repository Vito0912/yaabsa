// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PersonReference {

 String? get id; String get name;
/// Create a copy of PersonReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonReferenceCopyWith<PersonReference> get copyWith => _$PersonReferenceCopyWithImpl<PersonReference>(this as PersonReference, _$identity);

  /// Serializes this PersonReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PersonReference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonReference&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonReference;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as PersonReference;
  return 'PersonReference(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $PersonReferenceCopyWith<$Res>  {
  factory $PersonReferenceCopyWith(PersonReference value, $Res Function(PersonReference) _then) = _$PersonReferenceCopyWithImpl;
@useResult
$Res call({
 String? id, String name
});




}
/// @nodoc
class _$PersonReferenceCopyWithImpl<$Res>
    implements $PersonReferenceCopyWith<$Res> {
  _$PersonReferenceCopyWithImpl(this._self, this._then);

  final PersonReference _self;
  final $Res Function(PersonReference) _then;

/// Create a copy of PersonReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,}) {
  return _then(PersonReference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonReference].
extension PersonReferencePatterns on PersonReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonReference value)  $default,){
final _that = this;
switch (_that) {
case _PersonReference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonReference value)?  $default,){
final _that = this;
switch (_that) {
case _PersonReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonReference() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String name)  $default,) {final _that = this;
switch (_that) {
case _PersonReference():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _PersonReference() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonReference implements PersonReference {
  const _PersonReference({this.id, required this.name});
  factory _PersonReference.fromJson(Map<String, dynamic> json) => _$PersonReferenceFromJson(json);

@override final  String? id;
@override final  String name;

/// Create a copy of PersonReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonReferenceCopyWith<_PersonReference> get copyWith => __$PersonReferenceCopyWithImpl<_PersonReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonReference&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'PersonReference(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PersonReferenceCopyWith<$Res> implements $PersonReferenceCopyWith<$Res> {
  factory _$PersonReferenceCopyWith(_PersonReference value, $Res Function(_PersonReference) _then) = __$PersonReferenceCopyWithImpl;
@override @useResult
$Res call({
 String? id, String name
});




}
/// @nodoc
class __$PersonReferenceCopyWithImpl<$Res>
    implements _$PersonReferenceCopyWith<$Res> {
  __$PersonReferenceCopyWithImpl(this._self, this._then);

  final _PersonReference _self;
  final $Res Function(_PersonReference) _then;

/// Create a copy of PersonReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,}) {
  return _then(_PersonReference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SeriesReference {

 String? get id; String get name; String? get sequence;
/// Create a copy of SeriesReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesReferenceCopyWith<SeriesReference> get copyWith => _$SeriesReferenceCopyWithImpl<SeriesReference>(this as SeriesReference, _$identity);

  /// Serializes this SeriesReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeriesReference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesReference&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeriesReference;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sequence);
}

@override
String toString() {
  final _this = this as SeriesReference;
  return 'SeriesReference(id: ${_this.id}, name: ${_this.name}, sequence: ${_this.sequence})';
}


}

/// @nodoc
abstract mixin class $SeriesReferenceCopyWith<$Res>  {
  factory $SeriesReferenceCopyWith(SeriesReference value, $Res Function(SeriesReference) _then) = _$SeriesReferenceCopyWithImpl;
@useResult
$Res call({
 String? id, String name, String? sequence
});




}
/// @nodoc
class _$SeriesReferenceCopyWithImpl<$Res>
    implements $SeriesReferenceCopyWith<$Res> {
  _$SeriesReferenceCopyWithImpl(this._self, this._then);

  final SeriesReference _self;
  final $Res Function(SeriesReference) _then;

/// Create a copy of SeriesReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? sequence = freezed,}) {
  return _then(SeriesReference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SeriesReference].
extension SeriesReferencePatterns on SeriesReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesReference value)  $default,){
final _that = this;
switch (_that) {
case _SeriesReference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesReference value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String name,  String? sequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeriesReference() when $default != null:
return $default(_that.id,_that.name,_that.sequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String name,  String? sequence)  $default,) {final _that = this;
switch (_that) {
case _SeriesReference():
return $default(_that.id,_that.name,_that.sequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String name,  String? sequence)?  $default,) {final _that = this;
switch (_that) {
case _SeriesReference() when $default != null:
return $default(_that.id,_that.name,_that.sequence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeriesReference implements SeriesReference {
  const _SeriesReference({this.id, required this.name, this.sequence});
  factory _SeriesReference.fromJson(Map<String, dynamic> json) => _$SeriesReferenceFromJson(json);

@override final  String? id;
@override final  String name;
@override final  String? sequence;

/// Create a copy of SeriesReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesReferenceCopyWith<_SeriesReference> get copyWith => __$SeriesReferenceCopyWithImpl<_SeriesReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesReference&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sequence);
}

@override
String toString() {
    return 'SeriesReference(id: $id, name: $name, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class _$SeriesReferenceCopyWith<$Res> implements $SeriesReferenceCopyWith<$Res> {
  factory _$SeriesReferenceCopyWith(_SeriesReference value, $Res Function(_SeriesReference) _then) = __$SeriesReferenceCopyWithImpl;
@override @useResult
$Res call({
 String? id, String name, String? sequence
});




}
/// @nodoc
class __$SeriesReferenceCopyWithImpl<$Res>
    implements _$SeriesReferenceCopyWith<$Res> {
  __$SeriesReferenceCopyWithImpl(this._self, this._then);

  final _SeriesReference _self;
  final $Res Function(_SeriesReference) _then;

/// Create a copy of SeriesReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? sequence = freezed,}) {
  return _then(_SeriesReference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sequence: freezed == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SeriesGroupSummary {

 String get id; String get name; int get itemCount; List<String> get itemIds; String? get sequenceRange;
/// Create a copy of SeriesGroupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeriesGroupSummaryCopyWith<SeriesGroupSummary> get copyWith => _$SeriesGroupSummaryCopyWithImpl<SeriesGroupSummary>(this as SeriesGroupSummary, _$identity);

  /// Serializes this SeriesGroupSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeriesGroupSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeriesGroupSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds)&&(identical(other.sequenceRange, _this.sequenceRange) || other.sequenceRange == _this.sequenceRange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeriesGroupSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.itemCount,const DeepCollectionEquality().hash(_this.itemIds),_this.sequenceRange);
}

@override
String toString() {
  final _this = this as SeriesGroupSummary;
  return 'SeriesGroupSummary(id: ${_this.id}, name: ${_this.name}, itemCount: ${_this.itemCount}, itemIds: ${_this.itemIds}, sequenceRange: ${_this.sequenceRange})';
}


}

/// @nodoc
abstract mixin class $SeriesGroupSummaryCopyWith<$Res>  {
  factory $SeriesGroupSummaryCopyWith(SeriesGroupSummary value, $Res Function(SeriesGroupSummary) _then) = _$SeriesGroupSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, int itemCount, List<String> itemIds, String? sequenceRange
});




}
/// @nodoc
class _$SeriesGroupSummaryCopyWithImpl<$Res>
    implements $SeriesGroupSummaryCopyWith<$Res> {
  _$SeriesGroupSummaryCopyWithImpl(this._self, this._then);

  final SeriesGroupSummary _self;
  final $Res Function(SeriesGroupSummary) _then;

/// Create a copy of SeriesGroupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? itemCount = null,Object? itemIds = null,Object? sequenceRange = freezed,}) {
  return _then(SeriesGroupSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,sequenceRange: freezed == sequenceRange ? _self.sequenceRange : sequenceRange // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SeriesGroupSummary].
extension SeriesGroupSummaryPatterns on SeriesGroupSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeriesGroupSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeriesGroupSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeriesGroupSummary value)  $default,){
final _that = this;
switch (_that) {
case _SeriesGroupSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeriesGroupSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SeriesGroupSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int itemCount,  List<String> itemIds,  String? sequenceRange)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeriesGroupSummary() when $default != null:
return $default(_that.id,_that.name,_that.itemCount,_that.itemIds,_that.sequenceRange);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int itemCount,  List<String> itemIds,  String? sequenceRange)  $default,) {final _that = this;
switch (_that) {
case _SeriesGroupSummary():
return $default(_that.id,_that.name,_that.itemCount,_that.itemIds,_that.sequenceRange);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int itemCount,  List<String> itemIds,  String? sequenceRange)?  $default,) {final _that = this;
switch (_that) {
case _SeriesGroupSummary() when $default != null:
return $default(_that.id,_that.name,_that.itemCount,_that.itemIds,_that.sequenceRange);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeriesGroupSummary implements SeriesGroupSummary {
  const _SeriesGroupSummary({required this.id, required this.name, this.itemCount = 0,  List<String> itemIds = const <String>[], this.sequenceRange}): _itemIds = itemIds;
  factory _SeriesGroupSummary.fromJson(Map<String, dynamic> json) => _$SeriesGroupSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  int itemCount;
 final  List<String> _itemIds;
@override@JsonKey() List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}

@override final  String? sequenceRange;

/// Create a copy of SeriesGroupSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeriesGroupSummaryCopyWith<_SeriesGroupSummary> get copyWith => __$SeriesGroupSummaryCopyWithImpl<_SeriesGroupSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeriesGroupSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesGroupSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&const DeepCollectionEquality().equals(other.itemIds, _itemIds)&&(identical(other.sequenceRange, sequenceRange) || other.sequenceRange == sequenceRange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,itemCount,const DeepCollectionEquality().hash(_itemIds),sequenceRange);
}

@override
String toString() {
    return 'SeriesGroupSummary(id: $id, name: $name, itemCount: $itemCount, itemIds: $itemIds, sequenceRange: $sequenceRange)';
}


}

/// @nodoc
abstract mixin class _$SeriesGroupSummaryCopyWith<$Res> implements $SeriesGroupSummaryCopyWith<$Res> {
  factory _$SeriesGroupSummaryCopyWith(_SeriesGroupSummary value, $Res Function(_SeriesGroupSummary) _then) = __$SeriesGroupSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int itemCount, List<String> itemIds, String? sequenceRange
});




}
/// @nodoc
class __$SeriesGroupSummaryCopyWithImpl<$Res>
    implements _$SeriesGroupSummaryCopyWith<$Res> {
  __$SeriesGroupSummaryCopyWithImpl(this._self, this._then);

  final _SeriesGroupSummary _self;
  final $Res Function(_SeriesGroupSummary) _then;

/// Create a copy of SeriesGroupSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? itemCount = null,Object? itemIds = null,Object? sequenceRange = freezed,}) {
  return _then(_SeriesGroupSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,sequenceRange: freezed == sequenceRange ? _self.sequenceRange : sequenceRange // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MediaItem {

 String get id; String get libraryId; String get backendType; MediaKind get kind; Set<MediaFacet> get facets; String get title; String? get subtitle; List<PersonReference> get creators; List<PersonReference> get narrators; List<SeriesReference> get series; SeriesGroupSummary? get seriesGroup; String? get description; String? get language; String? get publisher; String? get publishedYear; List<String> get genres; List<String> get tags; double? get durationSeconds; int? get sizeBytes; int? get addedAtEpochMs; int? get updatedAtEpochMs; int? get fileCreatedAtEpochMs; int? get fileModifiedAtEpochMs; ItemAvailabilityStatus get availability; String? get availabilityMessage; String? get coverVersion; CoverAsset? get cover; String? get workId; bool? get isAbridged; bool get hasGeneratedCompanion; String? get readAlongState; AudioFacetDetails? get audio; EbookFacetDetails? get ebook; PodcastFacetDetails? get podcast; MusicFacetDetails? get music; VideoFacetDetails? get video;
/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaItemCopyWith<MediaItem> get copyWith => _$MediaItemCopyWithImpl<MediaItem>(this as MediaItem, _$identity);

  /// Serializes this MediaItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MediaItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.libraryId, _this.libraryId) || other.libraryId == _this.libraryId)&&(identical(other.backendType, _this.backendType) || other.backendType == _this.backendType)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.facets, _this.facets)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&const DeepCollectionEquality().equals(other.creators, _this.creators)&&const DeepCollectionEquality().equals(other.narrators, _this.narrators)&&const DeepCollectionEquality().equals(other.series, _this.series)&&(identical(other.seriesGroup, _this.seriesGroup) || other.seriesGroup == _this.seriesGroup)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.publishedYear, _this.publishedYear) || other.publishedYear == _this.publishedYear)&&const DeepCollectionEquality().equals(other.genres, _this.genres)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.addedAtEpochMs, _this.addedAtEpochMs) || other.addedAtEpochMs == _this.addedAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs)&&(identical(other.fileCreatedAtEpochMs, _this.fileCreatedAtEpochMs) || other.fileCreatedAtEpochMs == _this.fileCreatedAtEpochMs)&&(identical(other.fileModifiedAtEpochMs, _this.fileModifiedAtEpochMs) || other.fileModifiedAtEpochMs == _this.fileModifiedAtEpochMs)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.availabilityMessage, _this.availabilityMessage) || other.availabilityMessage == _this.availabilityMessage)&&(identical(other.coverVersion, _this.coverVersion) || other.coverVersion == _this.coverVersion)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.workId, _this.workId) || other.workId == _this.workId)&&(identical(other.isAbridged, _this.isAbridged) || other.isAbridged == _this.isAbridged)&&(identical(other.hasGeneratedCompanion, _this.hasGeneratedCompanion) || other.hasGeneratedCompanion == _this.hasGeneratedCompanion)&&(identical(other.readAlongState, _this.readAlongState) || other.readAlongState == _this.readAlongState)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.ebook, _this.ebook) || other.ebook == _this.ebook)&&(identical(other.podcast, _this.podcast) || other.podcast == _this.podcast)&&(identical(other.music, _this.music) || other.music == _this.music)&&(identical(other.video, _this.video) || other.video == _this.video));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MediaItem;
  return Object.hashAll([runtimeType,_this.id,_this.libraryId,_this.backendType,_this.kind,const DeepCollectionEquality().hash(_this.facets),_this.title,_this.subtitle,const DeepCollectionEquality().hash(_this.creators),const DeepCollectionEquality().hash(_this.narrators),const DeepCollectionEquality().hash(_this.series),_this.seriesGroup,_this.description,_this.language,_this.publisher,_this.publishedYear,const DeepCollectionEquality().hash(_this.genres),const DeepCollectionEquality().hash(_this.tags),_this.durationSeconds,_this.sizeBytes,_this.addedAtEpochMs,_this.updatedAtEpochMs,_this.fileCreatedAtEpochMs,_this.fileModifiedAtEpochMs,_this.availability,_this.availabilityMessage,_this.coverVersion,_this.cover,_this.workId,_this.isAbridged,_this.hasGeneratedCompanion,_this.readAlongState,_this.audio,_this.ebook,_this.podcast,_this.music,_this.video]);
}

@override
String toString() {
  final _this = this as MediaItem;
  return 'MediaItem(id: ${_this.id}, libraryId: ${_this.libraryId}, backendType: ${_this.backendType}, kind: ${_this.kind}, facets: ${_this.facets}, title: ${_this.title}, subtitle: ${_this.subtitle}, creators: ${_this.creators}, narrators: ${_this.narrators}, series: ${_this.series}, seriesGroup: ${_this.seriesGroup}, description: ${_this.description}, language: ${_this.language}, publisher: ${_this.publisher}, publishedYear: ${_this.publishedYear}, genres: ${_this.genres}, tags: ${_this.tags}, durationSeconds: ${_this.durationSeconds}, sizeBytes: ${_this.sizeBytes}, addedAtEpochMs: ${_this.addedAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs}, fileCreatedAtEpochMs: ${_this.fileCreatedAtEpochMs}, fileModifiedAtEpochMs: ${_this.fileModifiedAtEpochMs}, availability: ${_this.availability}, availabilityMessage: ${_this.availabilityMessage}, coverVersion: ${_this.coverVersion}, cover: ${_this.cover}, workId: ${_this.workId}, isAbridged: ${_this.isAbridged}, hasGeneratedCompanion: ${_this.hasGeneratedCompanion}, readAlongState: ${_this.readAlongState}, audio: ${_this.audio}, ebook: ${_this.ebook}, podcast: ${_this.podcast}, music: ${_this.music}, video: ${_this.video})';
}


}

/// @nodoc
abstract mixin class $MediaItemCopyWith<$Res>  {
  factory $MediaItemCopyWith(MediaItem value, $Res Function(MediaItem) _then) = _$MediaItemCopyWithImpl;
@useResult
$Res call({
 String id, String libraryId, String backendType, MediaKind kind, Set<MediaFacet> facets, String title, String? subtitle, List<PersonReference> creators, List<PersonReference> narrators, List<SeriesReference> series, SeriesGroupSummary? seriesGroup, String? description, String? language, String? publisher, String? publishedYear, List<String> genres, List<String> tags, double? durationSeconds, int? sizeBytes, int? addedAtEpochMs, int? updatedAtEpochMs, int? fileCreatedAtEpochMs, int? fileModifiedAtEpochMs, ItemAvailabilityStatus availability, String? availabilityMessage, String? coverVersion, CoverAsset? cover, String? workId, bool? isAbridged, bool hasGeneratedCompanion, String? readAlongState, AudioFacetDetails? audio, EbookFacetDetails? ebook, PodcastFacetDetails? podcast, MusicFacetDetails? music, VideoFacetDetails? video
});


$SeriesGroupSummaryCopyWith<$Res>? get seriesGroup;$CoverAssetCopyWith<$Res>? get cover;$AudioFacetDetailsCopyWith<$Res>? get audio;$EbookFacetDetailsCopyWith<$Res>? get ebook;$PodcastFacetDetailsCopyWith<$Res>? get podcast;$MusicFacetDetailsCopyWith<$Res>? get music;$VideoFacetDetailsCopyWith<$Res>? get video;

}
/// @nodoc
class _$MediaItemCopyWithImpl<$Res>
    implements $MediaItemCopyWith<$Res> {
  _$MediaItemCopyWithImpl(this._self, this._then);

  final MediaItem _self;
  final $Res Function(MediaItem) _then;

/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? libraryId = null,Object? backendType = null,Object? kind = null,Object? facets = null,Object? title = null,Object? subtitle = freezed,Object? creators = null,Object? narrators = null,Object? series = null,Object? seriesGroup = freezed,Object? description = freezed,Object? language = freezed,Object? publisher = freezed,Object? publishedYear = freezed,Object? genres = null,Object? tags = null,Object? durationSeconds = freezed,Object? sizeBytes = freezed,Object? addedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? fileCreatedAtEpochMs = freezed,Object? fileModifiedAtEpochMs = freezed,Object? availability = null,Object? availabilityMessage = freezed,Object? coverVersion = freezed,Object? cover = freezed,Object? workId = freezed,Object? isAbridged = freezed,Object? hasGeneratedCompanion = null,Object? readAlongState = freezed,Object? audio = freezed,Object? ebook = freezed,Object? podcast = freezed,Object? music = freezed,Object? video = freezed,}) {
  return _then(MediaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,facets: null == facets ? _self.facets : facets // ignore: cast_nullable_to_non_nullable
as Set<MediaFacet>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,creators: null == creators ? _self.creators : creators // ignore: cast_nullable_to_non_nullable
as List<PersonReference>,narrators: null == narrators ? _self.narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<PersonReference>,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesReference>,seriesGroup: freezed == seriesGroup ? _self.seriesGroup : seriesGroup // ignore: cast_nullable_to_non_nullable
as SeriesGroupSummary?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,addedAtEpochMs: freezed == addedAtEpochMs ? _self.addedAtEpochMs : addedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,fileCreatedAtEpochMs: freezed == fileCreatedAtEpochMs ? _self.fileCreatedAtEpochMs : fileCreatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,fileModifiedAtEpochMs: freezed == fileModifiedAtEpochMs ? _self.fileModifiedAtEpochMs : fileModifiedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as ItemAvailabilityStatus,availabilityMessage: freezed == availabilityMessage ? _self.availabilityMessage : availabilityMessage // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,workId: freezed == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String?,isAbridged: freezed == isAbridged ? _self.isAbridged : isAbridged // ignore: cast_nullable_to_non_nullable
as bool?,hasGeneratedCompanion: null == hasGeneratedCompanion ? _self.hasGeneratedCompanion : hasGeneratedCompanion // ignore: cast_nullable_to_non_nullable
as bool,readAlongState: freezed == readAlongState ? _self.readAlongState : readAlongState // ignore: cast_nullable_to_non_nullable
as String?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as AudioFacetDetails?,ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as EbookFacetDetails?,podcast: freezed == podcast ? _self.podcast : podcast // ignore: cast_nullable_to_non_nullable
as PodcastFacetDetails?,music: freezed == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as MusicFacetDetails?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoFacetDetails?,
  ));
}
/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesGroupSummaryCopyWith<$Res>? get seriesGroup {
    if (_self.seriesGroup == null) {
    return null;
  }

  return $SeriesGroupSummaryCopyWith<$Res>(_self.seriesGroup!, (value) {
    return _then(_self.copyWith(seriesGroup: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioFacetDetailsCopyWith<$Res>? get audio {
    if (_self.audio == null) {
    return null;
  }

  return $AudioFacetDetailsCopyWith<$Res>(_self.audio!, (value) {
    return _then(_self.copyWith(audio: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EbookFacetDetailsCopyWith<$Res>? get ebook {
    if (_self.ebook == null) {
    return null;
  }

  return $EbookFacetDetailsCopyWith<$Res>(_self.ebook!, (value) {
    return _then(_self.copyWith(ebook: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PodcastFacetDetailsCopyWith<$Res>? get podcast {
    if (_self.podcast == null) {
    return null;
  }

  return $PodcastFacetDetailsCopyWith<$Res>(_self.podcast!, (value) {
    return _then(_self.copyWith(podcast: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MusicFacetDetailsCopyWith<$Res>? get music {
    if (_self.music == null) {
    return null;
  }

  return $MusicFacetDetailsCopyWith<$Res>(_self.music!, (value) {
    return _then(_self.copyWith(music: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoFacetDetailsCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoFacetDetailsCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}


/// Adds pattern-matching-related methods to [MediaItem].
extension MediaItemPatterns on MediaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaItem value)  $default,){
final _that = this;
switch (_that) {
case _MediaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaItem value)?  $default,){
final _that = this;
switch (_that) {
case _MediaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String libraryId,  String backendType,  MediaKind kind,  Set<MediaFacet> facets,  String title,  String? subtitle,  List<PersonReference> creators,  List<PersonReference> narrators,  List<SeriesReference> series,  SeriesGroupSummary? seriesGroup,  String? description,  String? language,  String? publisher,  String? publishedYear,  List<String> genres,  List<String> tags,  double? durationSeconds,  int? sizeBytes,  int? addedAtEpochMs,  int? updatedAtEpochMs,  int? fileCreatedAtEpochMs,  int? fileModifiedAtEpochMs,  ItemAvailabilityStatus availability,  String? availabilityMessage,  String? coverVersion,  CoverAsset? cover,  String? workId,  bool? isAbridged,  bool hasGeneratedCompanion,  String? readAlongState,  AudioFacetDetails? audio,  EbookFacetDetails? ebook,  PodcastFacetDetails? podcast,  MusicFacetDetails? music,  VideoFacetDetails? video)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaItem() when $default != null:
return $default(_that.id,_that.libraryId,_that.backendType,_that.kind,_that.facets,_that.title,_that.subtitle,_that.creators,_that.narrators,_that.series,_that.seriesGroup,_that.description,_that.language,_that.publisher,_that.publishedYear,_that.genres,_that.tags,_that.durationSeconds,_that.sizeBytes,_that.addedAtEpochMs,_that.updatedAtEpochMs,_that.fileCreatedAtEpochMs,_that.fileModifiedAtEpochMs,_that.availability,_that.availabilityMessage,_that.coverVersion,_that.cover,_that.workId,_that.isAbridged,_that.hasGeneratedCompanion,_that.readAlongState,_that.audio,_that.ebook,_that.podcast,_that.music,_that.video);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String libraryId,  String backendType,  MediaKind kind,  Set<MediaFacet> facets,  String title,  String? subtitle,  List<PersonReference> creators,  List<PersonReference> narrators,  List<SeriesReference> series,  SeriesGroupSummary? seriesGroup,  String? description,  String? language,  String? publisher,  String? publishedYear,  List<String> genres,  List<String> tags,  double? durationSeconds,  int? sizeBytes,  int? addedAtEpochMs,  int? updatedAtEpochMs,  int? fileCreatedAtEpochMs,  int? fileModifiedAtEpochMs,  ItemAvailabilityStatus availability,  String? availabilityMessage,  String? coverVersion,  CoverAsset? cover,  String? workId,  bool? isAbridged,  bool hasGeneratedCompanion,  String? readAlongState,  AudioFacetDetails? audio,  EbookFacetDetails? ebook,  PodcastFacetDetails? podcast,  MusicFacetDetails? music,  VideoFacetDetails? video)  $default,) {final _that = this;
switch (_that) {
case _MediaItem():
return $default(_that.id,_that.libraryId,_that.backendType,_that.kind,_that.facets,_that.title,_that.subtitle,_that.creators,_that.narrators,_that.series,_that.seriesGroup,_that.description,_that.language,_that.publisher,_that.publishedYear,_that.genres,_that.tags,_that.durationSeconds,_that.sizeBytes,_that.addedAtEpochMs,_that.updatedAtEpochMs,_that.fileCreatedAtEpochMs,_that.fileModifiedAtEpochMs,_that.availability,_that.availabilityMessage,_that.coverVersion,_that.cover,_that.workId,_that.isAbridged,_that.hasGeneratedCompanion,_that.readAlongState,_that.audio,_that.ebook,_that.podcast,_that.music,_that.video);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String libraryId,  String backendType,  MediaKind kind,  Set<MediaFacet> facets,  String title,  String? subtitle,  List<PersonReference> creators,  List<PersonReference> narrators,  List<SeriesReference> series,  SeriesGroupSummary? seriesGroup,  String? description,  String? language,  String? publisher,  String? publishedYear,  List<String> genres,  List<String> tags,  double? durationSeconds,  int? sizeBytes,  int? addedAtEpochMs,  int? updatedAtEpochMs,  int? fileCreatedAtEpochMs,  int? fileModifiedAtEpochMs,  ItemAvailabilityStatus availability,  String? availabilityMessage,  String? coverVersion,  CoverAsset? cover,  String? workId,  bool? isAbridged,  bool hasGeneratedCompanion,  String? readAlongState,  AudioFacetDetails? audio,  EbookFacetDetails? ebook,  PodcastFacetDetails? podcast,  MusicFacetDetails? music,  VideoFacetDetails? video)?  $default,) {final _that = this;
switch (_that) {
case _MediaItem() when $default != null:
return $default(_that.id,_that.libraryId,_that.backendType,_that.kind,_that.facets,_that.title,_that.subtitle,_that.creators,_that.narrators,_that.series,_that.seriesGroup,_that.description,_that.language,_that.publisher,_that.publishedYear,_that.genres,_that.tags,_that.durationSeconds,_that.sizeBytes,_that.addedAtEpochMs,_that.updatedAtEpochMs,_that.fileCreatedAtEpochMs,_that.fileModifiedAtEpochMs,_that.availability,_that.availabilityMessage,_that.coverVersion,_that.cover,_that.workId,_that.isAbridged,_that.hasGeneratedCompanion,_that.readAlongState,_that.audio,_that.ebook,_that.podcast,_that.music,_that.video);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MediaItem extends MediaItem {
  const _MediaItem({required this.id, required this.libraryId, required this.backendType, required this.kind,  Set<MediaFacet> facets = const <MediaFacet>{}, required this.title, this.subtitle,  List<PersonReference> creators = const <PersonReference>[],  List<PersonReference> narrators = const <PersonReference>[],  List<SeriesReference> series = const <SeriesReference>[], this.seriesGroup, this.description, this.language, this.publisher, this.publishedYear,  List<String> genres = const <String>[],  List<String> tags = const <String>[], this.durationSeconds, this.sizeBytes, this.addedAtEpochMs, this.updatedAtEpochMs, this.fileCreatedAtEpochMs, this.fileModifiedAtEpochMs, this.availability = ItemAvailabilityStatus.available, this.availabilityMessage, this.coverVersion, this.cover, this.workId, this.isAbridged, this.hasGeneratedCompanion = false, this.readAlongState, this.audio, this.ebook, this.podcast, this.music, this.video}): _facets = facets,_creators = creators,_narrators = narrators,_series = series,_genres = genres,_tags = tags,super._();
  factory _MediaItem.fromJson(Map<String, dynamic> json) => _$MediaItemFromJson(json);

@override final  String id;
@override final  String libraryId;
@override final  String backendType;
@override final  MediaKind kind;
 final  Set<MediaFacet> _facets;
@override@JsonKey() Set<MediaFacet> get facets {
  if (_facets is EqualUnmodifiableSetView) return _facets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_facets);
}

@override final  String title;
@override final  String? subtitle;
 final  List<PersonReference> _creators;
@override@JsonKey() List<PersonReference> get creators {
  if (_creators is EqualUnmodifiableListView) return _creators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_creators);
}

 final  List<PersonReference> _narrators;
@override@JsonKey() List<PersonReference> get narrators {
  if (_narrators is EqualUnmodifiableListView) return _narrators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_narrators);
}

 final  List<SeriesReference> _series;
@override@JsonKey() List<SeriesReference> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}

@override final  SeriesGroupSummary? seriesGroup;
@override final  String? description;
@override final  String? language;
@override final  String? publisher;
@override final  String? publishedYear;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  double? durationSeconds;
@override final  int? sizeBytes;
@override final  int? addedAtEpochMs;
@override final  int? updatedAtEpochMs;
@override final  int? fileCreatedAtEpochMs;
@override final  int? fileModifiedAtEpochMs;
@override@JsonKey() final  ItemAvailabilityStatus availability;
@override final  String? availabilityMessage;
@override final  String? coverVersion;
@override final  CoverAsset? cover;
@override final  String? workId;
@override final  bool? isAbridged;
@override@JsonKey() final  bool hasGeneratedCompanion;
@override final  String? readAlongState;
@override final  AudioFacetDetails? audio;
@override final  EbookFacetDetails? ebook;
@override final  PodcastFacetDetails? podcast;
@override final  MusicFacetDetails? music;
@override final  VideoFacetDetails? video;

/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaItemCopyWith<_MediaItem> get copyWith => __$MediaItemCopyWithImpl<_MediaItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MediaItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.backendType, backendType) || other.backendType == backendType)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.facets, _facets)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.creators, _creators)&&const DeepCollectionEquality().equals(other.narrators, _narrators)&&const DeepCollectionEquality().equals(other.series, _series)&&(identical(other.seriesGroup, seriesGroup) || other.seriesGroup == seriesGroup)&&(identical(other.description, description) || other.description == description)&&(identical(other.language, language) || other.language == language)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.publishedYear, publishedYear) || other.publishedYear == publishedYear)&&const DeepCollectionEquality().equals(other.genres, _genres)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.addedAtEpochMs, addedAtEpochMs) || other.addedAtEpochMs == addedAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs)&&(identical(other.fileCreatedAtEpochMs, fileCreatedAtEpochMs) || other.fileCreatedAtEpochMs == fileCreatedAtEpochMs)&&(identical(other.fileModifiedAtEpochMs, fileModifiedAtEpochMs) || other.fileModifiedAtEpochMs == fileModifiedAtEpochMs)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.availabilityMessage, availabilityMessage) || other.availabilityMessage == availabilityMessage)&&(identical(other.coverVersion, coverVersion) || other.coverVersion == coverVersion)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.isAbridged, isAbridged) || other.isAbridged == isAbridged)&&(identical(other.hasGeneratedCompanion, hasGeneratedCompanion) || other.hasGeneratedCompanion == hasGeneratedCompanion)&&(identical(other.readAlongState, readAlongState) || other.readAlongState == readAlongState)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.ebook, ebook) || other.ebook == ebook)&&(identical(other.podcast, podcast) || other.podcast == podcast)&&(identical(other.music, music) || other.music == music)&&(identical(other.video, video) || other.video == video));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,libraryId,backendType,kind,const DeepCollectionEquality().hash(_facets),title,subtitle,const DeepCollectionEquality().hash(_creators),const DeepCollectionEquality().hash(_narrators),const DeepCollectionEquality().hash(_series),seriesGroup,description,language,publisher,publishedYear,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_tags),durationSeconds,sizeBytes,addedAtEpochMs,updatedAtEpochMs,fileCreatedAtEpochMs,fileModifiedAtEpochMs,availability,availabilityMessage,coverVersion,cover,workId,isAbridged,hasGeneratedCompanion,readAlongState,audio,ebook,podcast,music,video]);
}

@override
String toString() {
    return 'MediaItem(id: $id, libraryId: $libraryId, backendType: $backendType, kind: $kind, facets: $facets, title: $title, subtitle: $subtitle, creators: $creators, narrators: $narrators, series: $series, seriesGroup: $seriesGroup, description: $description, language: $language, publisher: $publisher, publishedYear: $publishedYear, genres: $genres, tags: $tags, durationSeconds: $durationSeconds, sizeBytes: $sizeBytes, addedAtEpochMs: $addedAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs, fileCreatedAtEpochMs: $fileCreatedAtEpochMs, fileModifiedAtEpochMs: $fileModifiedAtEpochMs, availability: $availability, availabilityMessage: $availabilityMessage, coverVersion: $coverVersion, cover: $cover, workId: $workId, isAbridged: $isAbridged, hasGeneratedCompanion: $hasGeneratedCompanion, readAlongState: $readAlongState, audio: $audio, ebook: $ebook, podcast: $podcast, music: $music, video: $video)';
}


}

/// @nodoc
abstract mixin class _$MediaItemCopyWith<$Res> implements $MediaItemCopyWith<$Res> {
  factory _$MediaItemCopyWith(_MediaItem value, $Res Function(_MediaItem) _then) = __$MediaItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String libraryId, String backendType, MediaKind kind, Set<MediaFacet> facets, String title, String? subtitle, List<PersonReference> creators, List<PersonReference> narrators, List<SeriesReference> series, SeriesGroupSummary? seriesGroup, String? description, String? language, String? publisher, String? publishedYear, List<String> genres, List<String> tags, double? durationSeconds, int? sizeBytes, int? addedAtEpochMs, int? updatedAtEpochMs, int? fileCreatedAtEpochMs, int? fileModifiedAtEpochMs, ItemAvailabilityStatus availability, String? availabilityMessage, String? coverVersion, CoverAsset? cover, String? workId, bool? isAbridged, bool hasGeneratedCompanion, String? readAlongState, AudioFacetDetails? audio, EbookFacetDetails? ebook, PodcastFacetDetails? podcast, MusicFacetDetails? music, VideoFacetDetails? video
});


@override $SeriesGroupSummaryCopyWith<$Res>? get seriesGroup;@override $CoverAssetCopyWith<$Res>? get cover;@override $AudioFacetDetailsCopyWith<$Res>? get audio;@override $EbookFacetDetailsCopyWith<$Res>? get ebook;@override $PodcastFacetDetailsCopyWith<$Res>? get podcast;@override $MusicFacetDetailsCopyWith<$Res>? get music;@override $VideoFacetDetailsCopyWith<$Res>? get video;

}
/// @nodoc
class __$MediaItemCopyWithImpl<$Res>
    implements _$MediaItemCopyWith<$Res> {
  __$MediaItemCopyWithImpl(this._self, this._then);

  final _MediaItem _self;
  final $Res Function(_MediaItem) _then;

/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? libraryId = null,Object? backendType = null,Object? kind = null,Object? facets = null,Object? title = null,Object? subtitle = freezed,Object? creators = null,Object? narrators = null,Object? series = null,Object? seriesGroup = freezed,Object? description = freezed,Object? language = freezed,Object? publisher = freezed,Object? publishedYear = freezed,Object? genres = null,Object? tags = null,Object? durationSeconds = freezed,Object? sizeBytes = freezed,Object? addedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? fileCreatedAtEpochMs = freezed,Object? fileModifiedAtEpochMs = freezed,Object? availability = null,Object? availabilityMessage = freezed,Object? coverVersion = freezed,Object? cover = freezed,Object? workId = freezed,Object? isAbridged = freezed,Object? hasGeneratedCompanion = null,Object? readAlongState = freezed,Object? audio = freezed,Object? ebook = freezed,Object? podcast = freezed,Object? music = freezed,Object? video = freezed,}) {
  return _then(_MediaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,backendType: null == backendType ? _self.backendType : backendType // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,facets: null == facets ? _self._facets : facets // ignore: cast_nullable_to_non_nullable
as Set<MediaFacet>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,creators: null == creators ? _self._creators : creators // ignore: cast_nullable_to_non_nullable
as List<PersonReference>,narrators: null == narrators ? _self._narrators : narrators // ignore: cast_nullable_to_non_nullable
as List<PersonReference>,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<SeriesReference>,seriesGroup: freezed == seriesGroup ? _self.seriesGroup : seriesGroup // ignore: cast_nullable_to_non_nullable
as SeriesGroupSummary?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedYear: freezed == publishedYear ? _self.publishedYear : publishedYear // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,addedAtEpochMs: freezed == addedAtEpochMs ? _self.addedAtEpochMs : addedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,fileCreatedAtEpochMs: freezed == fileCreatedAtEpochMs ? _self.fileCreatedAtEpochMs : fileCreatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,fileModifiedAtEpochMs: freezed == fileModifiedAtEpochMs ? _self.fileModifiedAtEpochMs : fileModifiedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as ItemAvailabilityStatus,availabilityMessage: freezed == availabilityMessage ? _self.availabilityMessage : availabilityMessage // ignore: cast_nullable_to_non_nullable
as String?,coverVersion: freezed == coverVersion ? _self.coverVersion : coverVersion // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,workId: freezed == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String?,isAbridged: freezed == isAbridged ? _self.isAbridged : isAbridged // ignore: cast_nullable_to_non_nullable
as bool?,hasGeneratedCompanion: null == hasGeneratedCompanion ? _self.hasGeneratedCompanion : hasGeneratedCompanion // ignore: cast_nullable_to_non_nullable
as bool,readAlongState: freezed == readAlongState ? _self.readAlongState : readAlongState // ignore: cast_nullable_to_non_nullable
as String?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as AudioFacetDetails?,ebook: freezed == ebook ? _self.ebook : ebook // ignore: cast_nullable_to_non_nullable
as EbookFacetDetails?,podcast: freezed == podcast ? _self.podcast : podcast // ignore: cast_nullable_to_non_nullable
as PodcastFacetDetails?,music: freezed == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as MusicFacetDetails?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoFacetDetails?,
  ));
}

/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeriesGroupSummaryCopyWith<$Res>? get seriesGroup {
    if (_self.seriesGroup == null) {
    return null;
  }

  return $SeriesGroupSummaryCopyWith<$Res>(_self.seriesGroup!, (value) {
    return _then(_self.copyWith(seriesGroup: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverAssetCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverAssetCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudioFacetDetailsCopyWith<$Res>? get audio {
    if (_self.audio == null) {
    return null;
  }

  return $AudioFacetDetailsCopyWith<$Res>(_self.audio!, (value) {
    return _then(_self.copyWith(audio: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EbookFacetDetailsCopyWith<$Res>? get ebook {
    if (_self.ebook == null) {
    return null;
  }

  return $EbookFacetDetailsCopyWith<$Res>(_self.ebook!, (value) {
    return _then(_self.copyWith(ebook: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PodcastFacetDetailsCopyWith<$Res>? get podcast {
    if (_self.podcast == null) {
    return null;
  }

  return $PodcastFacetDetailsCopyWith<$Res>(_self.podcast!, (value) {
    return _then(_self.copyWith(podcast: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MusicFacetDetailsCopyWith<$Res>? get music {
    if (_self.music == null) {
    return null;
  }

  return $MusicFacetDetailsCopyWith<$Res>(_self.music!, (value) {
    return _then(_self.copyWith(music: value));
  });
}/// Create a copy of MediaItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoFacetDetailsCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoFacetDetailsCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}


/// @nodoc
mixin _$AudioFacetDetails {

 double get durationSeconds; int get trackCount; List<MediaTrack> get tracks; List<MediaChapter> get chapters; String? get codec;
/// Create a copy of AudioFacetDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioFacetDetailsCopyWith<AudioFacetDetails> get copyWith => _$AudioFacetDetailsCopyWithImpl<AudioFacetDetails>(this as AudioFacetDetails, _$identity);

  /// Serializes this AudioFacetDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioFacetDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioFacetDetails&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.trackCount, _this.trackCount) || other.trackCount == _this.trackCount)&&const DeepCollectionEquality().equals(other.tracks, _this.tracks)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&(identical(other.codec, _this.codec) || other.codec == _this.codec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioFacetDetails;
  return Object.hash(runtimeType,_this.durationSeconds,_this.trackCount,const DeepCollectionEquality().hash(_this.tracks),const DeepCollectionEquality().hash(_this.chapters),_this.codec);
}

@override
String toString() {
  final _this = this as AudioFacetDetails;
  return 'AudioFacetDetails(durationSeconds: ${_this.durationSeconds}, trackCount: ${_this.trackCount}, tracks: ${_this.tracks}, chapters: ${_this.chapters}, codec: ${_this.codec})';
}


}

/// @nodoc
abstract mixin class $AudioFacetDetailsCopyWith<$Res>  {
  factory $AudioFacetDetailsCopyWith(AudioFacetDetails value, $Res Function(AudioFacetDetails) _then) = _$AudioFacetDetailsCopyWithImpl;
@useResult
$Res call({
 double durationSeconds, int trackCount, List<MediaTrack> tracks, List<MediaChapter> chapters, String? codec
});




}
/// @nodoc
class _$AudioFacetDetailsCopyWithImpl<$Res>
    implements $AudioFacetDetailsCopyWith<$Res> {
  _$AudioFacetDetailsCopyWithImpl(this._self, this._then);

  final AudioFacetDetails _self;
  final $Res Function(AudioFacetDetails) _then;

/// Create a copy of AudioFacetDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? durationSeconds = null,Object? trackCount = null,Object? tracks = null,Object? chapters = null,Object? codec = freezed,}) {
  return _then(AudioFacetDetails(
durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,trackCount: null == trackCount ? _self.trackCount : trackCount // ignore: cast_nullable_to_non_nullable
as int,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<MediaTrack>,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<MediaChapter>,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioFacetDetails].
extension AudioFacetDetailsPatterns on AudioFacetDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioFacetDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioFacetDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioFacetDetails value)  $default,){
final _that = this;
switch (_that) {
case _AudioFacetDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioFacetDetails value)?  $default,){
final _that = this;
switch (_that) {
case _AudioFacetDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double durationSeconds,  int trackCount,  List<MediaTrack> tracks,  List<MediaChapter> chapters,  String? codec)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioFacetDetails() when $default != null:
return $default(_that.durationSeconds,_that.trackCount,_that.tracks,_that.chapters,_that.codec);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double durationSeconds,  int trackCount,  List<MediaTrack> tracks,  List<MediaChapter> chapters,  String? codec)  $default,) {final _that = this;
switch (_that) {
case _AudioFacetDetails():
return $default(_that.durationSeconds,_that.trackCount,_that.tracks,_that.chapters,_that.codec);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double durationSeconds,  int trackCount,  List<MediaTrack> tracks,  List<MediaChapter> chapters,  String? codec)?  $default,) {final _that = this;
switch (_that) {
case _AudioFacetDetails() when $default != null:
return $default(_that.durationSeconds,_that.trackCount,_that.tracks,_that.chapters,_that.codec);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioFacetDetails implements AudioFacetDetails {
  const _AudioFacetDetails({required this.durationSeconds, this.trackCount = 0,  List<MediaTrack> tracks = const <MediaTrack>[],  List<MediaChapter> chapters = const <MediaChapter>[], this.codec}): _tracks = tracks,_chapters = chapters;
  factory _AudioFacetDetails.fromJson(Map<String, dynamic> json) => _$AudioFacetDetailsFromJson(json);

@override final  double durationSeconds;
@override@JsonKey() final  int trackCount;
 final  List<MediaTrack> _tracks;
@override@JsonKey() List<MediaTrack> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  List<MediaChapter> _chapters;
@override@JsonKey() List<MediaChapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override final  String? codec;

/// Create a copy of AudioFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioFacetDetailsCopyWith<_AudioFacetDetails> get copyWith => __$AudioFacetDetailsCopyWithImpl<_AudioFacetDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioFacetDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioFacetDetails&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.trackCount, trackCount) || other.trackCount == trackCount)&&const DeepCollectionEquality().equals(other.tracks, _tracks)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&(identical(other.codec, codec) || other.codec == codec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,durationSeconds,trackCount,const DeepCollectionEquality().hash(_tracks),const DeepCollectionEquality().hash(_chapters),codec);
}

@override
String toString() {
    return 'AudioFacetDetails(durationSeconds: $durationSeconds, trackCount: $trackCount, tracks: $tracks, chapters: $chapters, codec: $codec)';
}


}

/// @nodoc
abstract mixin class _$AudioFacetDetailsCopyWith<$Res> implements $AudioFacetDetailsCopyWith<$Res> {
  factory _$AudioFacetDetailsCopyWith(_AudioFacetDetails value, $Res Function(_AudioFacetDetails) _then) = __$AudioFacetDetailsCopyWithImpl;
@override @useResult
$Res call({
 double durationSeconds, int trackCount, List<MediaTrack> tracks, List<MediaChapter> chapters, String? codec
});




}
/// @nodoc
class __$AudioFacetDetailsCopyWithImpl<$Res>
    implements _$AudioFacetDetailsCopyWith<$Res> {
  __$AudioFacetDetailsCopyWithImpl(this._self, this._then);

  final _AudioFacetDetails _self;
  final $Res Function(_AudioFacetDetails) _then;

/// Create a copy of AudioFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? durationSeconds = null,Object? trackCount = null,Object? tracks = null,Object? chapters = null,Object? codec = freezed,}) {
  return _then(_AudioFacetDetails(
durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,trackCount: null == trackCount ? _self.trackCount : trackCount // ignore: cast_nullable_to_non_nullable
as int,tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<MediaTrack>,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<MediaChapter>,codec: freezed == codec ? _self.codec : codec // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EbookFacetDetails {

 String get format; String? get fileId; int? get sizeBytes;
/// Create a copy of EbookFacetDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EbookFacetDetailsCopyWith<EbookFacetDetails> get copyWith => _$EbookFacetDetailsCopyWithImpl<EbookFacetDetails>(this as EbookFacetDetails, _$identity);

  /// Serializes this EbookFacetDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EbookFacetDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EbookFacetDetails&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.fileId, _this.fileId) || other.fileId == _this.fileId)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EbookFacetDetails;
  return Object.hash(runtimeType,_this.format,_this.fileId,_this.sizeBytes);
}

@override
String toString() {
  final _this = this as EbookFacetDetails;
  return 'EbookFacetDetails(format: ${_this.format}, fileId: ${_this.fileId}, sizeBytes: ${_this.sizeBytes})';
}


}

/// @nodoc
abstract mixin class $EbookFacetDetailsCopyWith<$Res>  {
  factory $EbookFacetDetailsCopyWith(EbookFacetDetails value, $Res Function(EbookFacetDetails) _then) = _$EbookFacetDetailsCopyWithImpl;
@useResult
$Res call({
 String format, String? fileId, int? sizeBytes
});




}
/// @nodoc
class _$EbookFacetDetailsCopyWithImpl<$Res>
    implements $EbookFacetDetailsCopyWith<$Res> {
  _$EbookFacetDetailsCopyWithImpl(this._self, this._then);

  final EbookFacetDetails _self;
  final $Res Function(EbookFacetDetails) _then;

/// Create a copy of EbookFacetDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? format = null,Object? fileId = freezed,Object? sizeBytes = freezed,}) {
  return _then(EbookFacetDetails(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EbookFacetDetails].
extension EbookFacetDetailsPatterns on EbookFacetDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EbookFacetDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EbookFacetDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EbookFacetDetails value)  $default,){
final _that = this;
switch (_that) {
case _EbookFacetDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EbookFacetDetails value)?  $default,){
final _that = this;
switch (_that) {
case _EbookFacetDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String format,  String? fileId,  int? sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EbookFacetDetails() when $default != null:
return $default(_that.format,_that.fileId,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String format,  String? fileId,  int? sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _EbookFacetDetails():
return $default(_that.format,_that.fileId,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String format,  String? fileId,  int? sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _EbookFacetDetails() when $default != null:
return $default(_that.format,_that.fileId,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EbookFacetDetails implements EbookFacetDetails {
  const _EbookFacetDetails({required this.format, this.fileId, this.sizeBytes});
  factory _EbookFacetDetails.fromJson(Map<String, dynamic> json) => _$EbookFacetDetailsFromJson(json);

@override final  String format;
@override final  String? fileId;
@override final  int? sizeBytes;

/// Create a copy of EbookFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EbookFacetDetailsCopyWith<_EbookFacetDetails> get copyWith => __$EbookFacetDetailsCopyWithImpl<_EbookFacetDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EbookFacetDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EbookFacetDetails&&(identical(other.format, format) || other.format == format)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,format,fileId,sizeBytes);
}

@override
String toString() {
    return 'EbookFacetDetails(format: $format, fileId: $fileId, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$EbookFacetDetailsCopyWith<$Res> implements $EbookFacetDetailsCopyWith<$Res> {
  factory _$EbookFacetDetailsCopyWith(_EbookFacetDetails value, $Res Function(_EbookFacetDetails) _then) = __$EbookFacetDetailsCopyWithImpl;
@override @useResult
$Res call({
 String format, String? fileId, int? sizeBytes
});




}
/// @nodoc
class __$EbookFacetDetailsCopyWithImpl<$Res>
    implements _$EbookFacetDetailsCopyWith<$Res> {
  __$EbookFacetDetailsCopyWithImpl(this._self, this._then);

  final _EbookFacetDetails _self;
  final $Res Function(_EbookFacetDetails) _then;

/// Create a copy of EbookFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? format = null,Object? fileId = freezed,Object? sizeBytes = freezed,}) {
  return _then(_EbookFacetDetails(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,fileId: freezed == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$PodcastFacetDetails {

 int get episodeCount; String? get feedUrl; List<PodcastEpisodeItem> get episodes;
/// Create a copy of PodcastFacetDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastFacetDetailsCopyWith<PodcastFacetDetails> get copyWith => _$PodcastFacetDetailsCopyWithImpl<PodcastFacetDetails>(this as PodcastFacetDetails, _$identity);

  /// Serializes this PodcastFacetDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PodcastFacetDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastFacetDetails&&(identical(other.episodeCount, _this.episodeCount) || other.episodeCount == _this.episodeCount)&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl)&&const DeepCollectionEquality().equals(other.episodes, _this.episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PodcastFacetDetails;
  return Object.hash(runtimeType,_this.episodeCount,_this.feedUrl,const DeepCollectionEquality().hash(_this.episodes));
}

@override
String toString() {
  final _this = this as PodcastFacetDetails;
  return 'PodcastFacetDetails(episodeCount: ${_this.episodeCount}, feedUrl: ${_this.feedUrl}, episodes: ${_this.episodes})';
}


}

/// @nodoc
abstract mixin class $PodcastFacetDetailsCopyWith<$Res>  {
  factory $PodcastFacetDetailsCopyWith(PodcastFacetDetails value, $Res Function(PodcastFacetDetails) _then) = _$PodcastFacetDetailsCopyWithImpl;
@useResult
$Res call({
 int episodeCount, String? feedUrl, List<PodcastEpisodeItem> episodes
});




}
/// @nodoc
class _$PodcastFacetDetailsCopyWithImpl<$Res>
    implements $PodcastFacetDetailsCopyWith<$Res> {
  _$PodcastFacetDetailsCopyWithImpl(this._self, this._then);

  final PodcastFacetDetails _self;
  final $Res Function(PodcastFacetDetails) _then;

/// Create a copy of PodcastFacetDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeCount = null,Object? feedUrl = freezed,Object? episodes = null,}) {
  return _then(PodcastFacetDetails(
episodeCount: null == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisodeItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastFacetDetails].
extension PodcastFacetDetailsPatterns on PodcastFacetDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastFacetDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastFacetDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastFacetDetails value)  $default,){
final _that = this;
switch (_that) {
case _PodcastFacetDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastFacetDetails value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastFacetDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int episodeCount,  String? feedUrl,  List<PodcastEpisodeItem> episodes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastFacetDetails() when $default != null:
return $default(_that.episodeCount,_that.feedUrl,_that.episodes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int episodeCount,  String? feedUrl,  List<PodcastEpisodeItem> episodes)  $default,) {final _that = this;
switch (_that) {
case _PodcastFacetDetails():
return $default(_that.episodeCount,_that.feedUrl,_that.episodes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int episodeCount,  String? feedUrl,  List<PodcastEpisodeItem> episodes)?  $default,) {final _that = this;
switch (_that) {
case _PodcastFacetDetails() when $default != null:
return $default(_that.episodeCount,_that.feedUrl,_that.episodes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastFacetDetails implements PodcastFacetDetails {
  const _PodcastFacetDetails({this.episodeCount = 0, this.feedUrl,  List<PodcastEpisodeItem> episodes = const <PodcastEpisodeItem>[]}): _episodes = episodes;
  factory _PodcastFacetDetails.fromJson(Map<String, dynamic> json) => _$PodcastFacetDetailsFromJson(json);

@override@JsonKey() final  int episodeCount;
@override final  String? feedUrl;
 final  List<PodcastEpisodeItem> _episodes;
@override@JsonKey() List<PodcastEpisodeItem> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}


/// Create a copy of PodcastFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastFacetDetailsCopyWith<_PodcastFacetDetails> get copyWith => __$PodcastFacetDetailsCopyWithImpl<_PodcastFacetDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastFacetDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastFacetDetails&&(identical(other.episodeCount, episodeCount) || other.episodeCount == episodeCount)&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl)&&const DeepCollectionEquality().equals(other.episodes, _episodes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,episodeCount,feedUrl,const DeepCollectionEquality().hash(_episodes));
}

@override
String toString() {
    return 'PodcastFacetDetails(episodeCount: $episodeCount, feedUrl: $feedUrl, episodes: $episodes)';
}


}

/// @nodoc
abstract mixin class _$PodcastFacetDetailsCopyWith<$Res> implements $PodcastFacetDetailsCopyWith<$Res> {
  factory _$PodcastFacetDetailsCopyWith(_PodcastFacetDetails value, $Res Function(_PodcastFacetDetails) _then) = __$PodcastFacetDetailsCopyWithImpl;
@override @useResult
$Res call({
 int episodeCount, String? feedUrl, List<PodcastEpisodeItem> episodes
});




}
/// @nodoc
class __$PodcastFacetDetailsCopyWithImpl<$Res>
    implements _$PodcastFacetDetailsCopyWith<$Res> {
  __$PodcastFacetDetailsCopyWithImpl(this._self, this._then);

  final _PodcastFacetDetails _self;
  final $Res Function(_PodcastFacetDetails) _then;

/// Create a copy of PodcastFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeCount = null,Object? feedUrl = freezed,Object? episodes = null,}) {
  return _then(_PodcastFacetDetails(
episodeCount: null == episodeCount ? _self.episodeCount : episodeCount // ignore: cast_nullable_to_non_nullable
as int,feedUrl: freezed == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as String?,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisodeItem>,
  ));
}


}


/// @nodoc
mixin _$PodcastEpisodeItem {

 String get id; String get itemId; String get title; String? get subtitle; String? get description; double? get durationSeconds; int? get publishedAtEpochMs; String? get season; String? get episodeNumber;
/// Create a copy of PodcastEpisodeItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastEpisodeItemCopyWith<PodcastEpisodeItem> get copyWith => _$PodcastEpisodeItemCopyWithImpl<PodcastEpisodeItem>(this as PodcastEpisodeItem, _$identity);

  /// Serializes this PodcastEpisodeItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PodcastEpisodeItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastEpisodeItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.publishedAtEpochMs, _this.publishedAtEpochMs) || other.publishedAtEpochMs == _this.publishedAtEpochMs)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.episodeNumber, _this.episodeNumber) || other.episodeNumber == _this.episodeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PodcastEpisodeItem;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.title,_this.subtitle,_this.description,_this.durationSeconds,_this.publishedAtEpochMs,_this.season,_this.episodeNumber);
}

@override
String toString() {
  final _this = this as PodcastEpisodeItem;
  return 'PodcastEpisodeItem(id: ${_this.id}, itemId: ${_this.itemId}, title: ${_this.title}, subtitle: ${_this.subtitle}, description: ${_this.description}, durationSeconds: ${_this.durationSeconds}, publishedAtEpochMs: ${_this.publishedAtEpochMs}, season: ${_this.season}, episodeNumber: ${_this.episodeNumber})';
}


}

/// @nodoc
abstract mixin class $PodcastEpisodeItemCopyWith<$Res>  {
  factory $PodcastEpisodeItemCopyWith(PodcastEpisodeItem value, $Res Function(PodcastEpisodeItem) _then) = _$PodcastEpisodeItemCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String title, String? subtitle, String? description, double? durationSeconds, int? publishedAtEpochMs, String? season, String? episodeNumber
});




}
/// @nodoc
class _$PodcastEpisodeItemCopyWithImpl<$Res>
    implements $PodcastEpisodeItemCopyWith<$Res> {
  _$PodcastEpisodeItemCopyWithImpl(this._self, this._then);

  final PodcastEpisodeItem _self;
  final $Res Function(PodcastEpisodeItem) _then;

/// Create a copy of PodcastEpisodeItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? title = null,Object? subtitle = freezed,Object? description = freezed,Object? durationSeconds = freezed,Object? publishedAtEpochMs = freezed,Object? season = freezed,Object? episodeNumber = freezed,}) {
  return _then(PodcastEpisodeItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,publishedAtEpochMs: freezed == publishedAtEpochMs ? _self.publishedAtEpochMs : publishedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastEpisodeItem].
extension PodcastEpisodeItemPatterns on PodcastEpisodeItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastEpisodeItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastEpisodeItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastEpisodeItem value)  $default,){
final _that = this;
switch (_that) {
case _PodcastEpisodeItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastEpisodeItem value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastEpisodeItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String title,  String? subtitle,  String? description,  double? durationSeconds,  int? publishedAtEpochMs,  String? season,  String? episodeNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastEpisodeItem() when $default != null:
return $default(_that.id,_that.itemId,_that.title,_that.subtitle,_that.description,_that.durationSeconds,_that.publishedAtEpochMs,_that.season,_that.episodeNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String title,  String? subtitle,  String? description,  double? durationSeconds,  int? publishedAtEpochMs,  String? season,  String? episodeNumber)  $default,) {final _that = this;
switch (_that) {
case _PodcastEpisodeItem():
return $default(_that.id,_that.itemId,_that.title,_that.subtitle,_that.description,_that.durationSeconds,_that.publishedAtEpochMs,_that.season,_that.episodeNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String title,  String? subtitle,  String? description,  double? durationSeconds,  int? publishedAtEpochMs,  String? season,  String? episodeNumber)?  $default,) {final _that = this;
switch (_that) {
case _PodcastEpisodeItem() when $default != null:
return $default(_that.id,_that.itemId,_that.title,_that.subtitle,_that.description,_that.durationSeconds,_that.publishedAtEpochMs,_that.season,_that.episodeNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastEpisodeItem implements PodcastEpisodeItem {
  const _PodcastEpisodeItem({required this.id, required this.itemId, required this.title, this.subtitle, this.description, this.durationSeconds, this.publishedAtEpochMs, this.season, this.episodeNumber});
  factory _PodcastEpisodeItem.fromJson(Map<String, dynamic> json) => _$PodcastEpisodeItemFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String title;
@override final  String? subtitle;
@override final  String? description;
@override final  double? durationSeconds;
@override final  int? publishedAtEpochMs;
@override final  String? season;
@override final  String? episodeNumber;

/// Create a copy of PodcastEpisodeItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastEpisodeItemCopyWith<_PodcastEpisodeItem> get copyWith => __$PodcastEpisodeItemCopyWithImpl<_PodcastEpisodeItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastEpisodeItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastEpisodeItem&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.publishedAtEpochMs, publishedAtEpochMs) || other.publishedAtEpochMs == publishedAtEpochMs)&&(identical(other.season, season) || other.season == season)&&(identical(other.episodeNumber, episodeNumber) || other.episodeNumber == episodeNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,title,subtitle,description,durationSeconds,publishedAtEpochMs,season,episodeNumber);
}

@override
String toString() {
    return 'PodcastEpisodeItem(id: $id, itemId: $itemId, title: $title, subtitle: $subtitle, description: $description, durationSeconds: $durationSeconds, publishedAtEpochMs: $publishedAtEpochMs, season: $season, episodeNumber: $episodeNumber)';
}


}

/// @nodoc
abstract mixin class _$PodcastEpisodeItemCopyWith<$Res> implements $PodcastEpisodeItemCopyWith<$Res> {
  factory _$PodcastEpisodeItemCopyWith(_PodcastEpisodeItem value, $Res Function(_PodcastEpisodeItem) _then) = __$PodcastEpisodeItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String title, String? subtitle, String? description, double? durationSeconds, int? publishedAtEpochMs, String? season, String? episodeNumber
});




}
/// @nodoc
class __$PodcastEpisodeItemCopyWithImpl<$Res>
    implements _$PodcastEpisodeItemCopyWith<$Res> {
  __$PodcastEpisodeItemCopyWithImpl(this._self, this._then);

  final _PodcastEpisodeItem _self;
  final $Res Function(_PodcastEpisodeItem) _then;

/// Create a copy of PodcastEpisodeItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? title = null,Object? subtitle = freezed,Object? description = freezed,Object? durationSeconds = freezed,Object? publishedAtEpochMs = freezed,Object? season = freezed,Object? episodeNumber = freezed,}) {
  return _then(_PodcastEpisodeItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,publishedAtEpochMs: freezed == publishedAtEpochMs ? _self.publishedAtEpochMs : publishedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,episodeNumber: freezed == episodeNumber ? _self.episodeNumber : episodeNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MusicFacetDetails {

 String? get albumName; int? get trackNumber; int? get discNumber; List<MediaTrack> get tracks;
/// Create a copy of MusicFacetDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MusicFacetDetailsCopyWith<MusicFacetDetails> get copyWith => _$MusicFacetDetailsCopyWithImpl<MusicFacetDetails>(this as MusicFacetDetails, _$identity);

  /// Serializes this MusicFacetDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MusicFacetDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicFacetDetails&&(identical(other.albumName, _this.albumName) || other.albumName == _this.albumName)&&(identical(other.trackNumber, _this.trackNumber) || other.trackNumber == _this.trackNumber)&&(identical(other.discNumber, _this.discNumber) || other.discNumber == _this.discNumber)&&const DeepCollectionEquality().equals(other.tracks, _this.tracks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MusicFacetDetails;
  return Object.hash(runtimeType,_this.albumName,_this.trackNumber,_this.discNumber,const DeepCollectionEquality().hash(_this.tracks));
}

@override
String toString() {
  final _this = this as MusicFacetDetails;
  return 'MusicFacetDetails(albumName: ${_this.albumName}, trackNumber: ${_this.trackNumber}, discNumber: ${_this.discNumber}, tracks: ${_this.tracks})';
}


}

/// @nodoc
abstract mixin class $MusicFacetDetailsCopyWith<$Res>  {
  factory $MusicFacetDetailsCopyWith(MusicFacetDetails value, $Res Function(MusicFacetDetails) _then) = _$MusicFacetDetailsCopyWithImpl;
@useResult
$Res call({
 String? albumName, int? trackNumber, int? discNumber, List<MediaTrack> tracks
});




}
/// @nodoc
class _$MusicFacetDetailsCopyWithImpl<$Res>
    implements $MusicFacetDetailsCopyWith<$Res> {
  _$MusicFacetDetailsCopyWithImpl(this._self, this._then);

  final MusicFacetDetails _self;
  final $Res Function(MusicFacetDetails) _then;

/// Create a copy of MusicFacetDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? albumName = freezed,Object? trackNumber = freezed,Object? discNumber = freezed,Object? tracks = null,}) {
  return _then(MusicFacetDetails(
albumName: freezed == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String?,trackNumber: freezed == trackNumber ? _self.trackNumber : trackNumber // ignore: cast_nullable_to_non_nullable
as int?,discNumber: freezed == discNumber ? _self.discNumber : discNumber // ignore: cast_nullable_to_non_nullable
as int?,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<MediaTrack>,
  ));
}

}


/// Adds pattern-matching-related methods to [MusicFacetDetails].
extension MusicFacetDetailsPatterns on MusicFacetDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MusicFacetDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MusicFacetDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MusicFacetDetails value)  $default,){
final _that = this;
switch (_that) {
case _MusicFacetDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MusicFacetDetails value)?  $default,){
final _that = this;
switch (_that) {
case _MusicFacetDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? albumName,  int? trackNumber,  int? discNumber,  List<MediaTrack> tracks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MusicFacetDetails() when $default != null:
return $default(_that.albumName,_that.trackNumber,_that.discNumber,_that.tracks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? albumName,  int? trackNumber,  int? discNumber,  List<MediaTrack> tracks)  $default,) {final _that = this;
switch (_that) {
case _MusicFacetDetails():
return $default(_that.albumName,_that.trackNumber,_that.discNumber,_that.tracks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? albumName,  int? trackNumber,  int? discNumber,  List<MediaTrack> tracks)?  $default,) {final _that = this;
switch (_that) {
case _MusicFacetDetails() when $default != null:
return $default(_that.albumName,_that.trackNumber,_that.discNumber,_that.tracks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MusicFacetDetails implements MusicFacetDetails {
  const _MusicFacetDetails({this.albumName, this.trackNumber, this.discNumber,  List<MediaTrack> tracks = const <MediaTrack>[]}): _tracks = tracks;
  factory _MusicFacetDetails.fromJson(Map<String, dynamic> json) => _$MusicFacetDetailsFromJson(json);

@override final  String? albumName;
@override final  int? trackNumber;
@override final  int? discNumber;
 final  List<MediaTrack> _tracks;
@override@JsonKey() List<MediaTrack> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}


/// Create a copy of MusicFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MusicFacetDetailsCopyWith<_MusicFacetDetails> get copyWith => __$MusicFacetDetailsCopyWithImpl<_MusicFacetDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MusicFacetDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MusicFacetDetails&&(identical(other.albumName, albumName) || other.albumName == albumName)&&(identical(other.trackNumber, trackNumber) || other.trackNumber == trackNumber)&&(identical(other.discNumber, discNumber) || other.discNumber == discNumber)&&const DeepCollectionEquality().equals(other.tracks, _tracks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,albumName,trackNumber,discNumber,const DeepCollectionEquality().hash(_tracks));
}

@override
String toString() {
    return 'MusicFacetDetails(albumName: $albumName, trackNumber: $trackNumber, discNumber: $discNumber, tracks: $tracks)';
}


}

/// @nodoc
abstract mixin class _$MusicFacetDetailsCopyWith<$Res> implements $MusicFacetDetailsCopyWith<$Res> {
  factory _$MusicFacetDetailsCopyWith(_MusicFacetDetails value, $Res Function(_MusicFacetDetails) _then) = __$MusicFacetDetailsCopyWithImpl;
@override @useResult
$Res call({
 String? albumName, int? trackNumber, int? discNumber, List<MediaTrack> tracks
});




}
/// @nodoc
class __$MusicFacetDetailsCopyWithImpl<$Res>
    implements _$MusicFacetDetailsCopyWith<$Res> {
  __$MusicFacetDetailsCopyWithImpl(this._self, this._then);

  final _MusicFacetDetails _self;
  final $Res Function(_MusicFacetDetails) _then;

/// Create a copy of MusicFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? albumName = freezed,Object? trackNumber = freezed,Object? discNumber = freezed,Object? tracks = null,}) {
  return _then(_MusicFacetDetails(
albumName: freezed == albumName ? _self.albumName : albumName // ignore: cast_nullable_to_non_nullable
as String?,trackNumber: freezed == trackNumber ? _self.trackNumber : trackNumber // ignore: cast_nullable_to_non_nullable
as int?,discNumber: freezed == discNumber ? _self.discNumber : discNumber // ignore: cast_nullable_to_non_nullable
as int?,tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<MediaTrack>,
  ));
}


}


/// @nodoc
mixin _$VideoFacetDetails {

 double? get durationSeconds; int? get width; int? get height; String? get containerFormat;
/// Create a copy of VideoFacetDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoFacetDetailsCopyWith<VideoFacetDetails> get copyWith => _$VideoFacetDetailsCopyWithImpl<VideoFacetDetails>(this as VideoFacetDetails, _$identity);

  /// Serializes this VideoFacetDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoFacetDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoFacetDetails&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.containerFormat, _this.containerFormat) || other.containerFormat == _this.containerFormat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoFacetDetails;
  return Object.hash(runtimeType,_this.durationSeconds,_this.width,_this.height,_this.containerFormat);
}

@override
String toString() {
  final _this = this as VideoFacetDetails;
  return 'VideoFacetDetails(durationSeconds: ${_this.durationSeconds}, width: ${_this.width}, height: ${_this.height}, containerFormat: ${_this.containerFormat})';
}


}

/// @nodoc
abstract mixin class $VideoFacetDetailsCopyWith<$Res>  {
  factory $VideoFacetDetailsCopyWith(VideoFacetDetails value, $Res Function(VideoFacetDetails) _then) = _$VideoFacetDetailsCopyWithImpl;
@useResult
$Res call({
 double? durationSeconds, int? width, int? height, String? containerFormat
});




}
/// @nodoc
class _$VideoFacetDetailsCopyWithImpl<$Res>
    implements $VideoFacetDetailsCopyWith<$Res> {
  _$VideoFacetDetailsCopyWithImpl(this._self, this._then);

  final VideoFacetDetails _self;
  final $Res Function(VideoFacetDetails) _then;

/// Create a copy of VideoFacetDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? durationSeconds = freezed,Object? width = freezed,Object? height = freezed,Object? containerFormat = freezed,}) {
  return _then(VideoFacetDetails(
durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,containerFormat: freezed == containerFormat ? _self.containerFormat : containerFormat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoFacetDetails].
extension VideoFacetDetailsPatterns on VideoFacetDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoFacetDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoFacetDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoFacetDetails value)  $default,){
final _that = this;
switch (_that) {
case _VideoFacetDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoFacetDetails value)?  $default,){
final _that = this;
switch (_that) {
case _VideoFacetDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? durationSeconds,  int? width,  int? height,  String? containerFormat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoFacetDetails() when $default != null:
return $default(_that.durationSeconds,_that.width,_that.height,_that.containerFormat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? durationSeconds,  int? width,  int? height,  String? containerFormat)  $default,) {final _that = this;
switch (_that) {
case _VideoFacetDetails():
return $default(_that.durationSeconds,_that.width,_that.height,_that.containerFormat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? durationSeconds,  int? width,  int? height,  String? containerFormat)?  $default,) {final _that = this;
switch (_that) {
case _VideoFacetDetails() when $default != null:
return $default(_that.durationSeconds,_that.width,_that.height,_that.containerFormat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoFacetDetails implements VideoFacetDetails {
  const _VideoFacetDetails({this.durationSeconds, this.width, this.height, this.containerFormat});
  factory _VideoFacetDetails.fromJson(Map<String, dynamic> json) => _$VideoFacetDetailsFromJson(json);

@override final  double? durationSeconds;
@override final  int? width;
@override final  int? height;
@override final  String? containerFormat;

/// Create a copy of VideoFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoFacetDetailsCopyWith<_VideoFacetDetails> get copyWith => __$VideoFacetDetailsCopyWithImpl<_VideoFacetDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoFacetDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoFacetDetails&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.containerFormat, containerFormat) || other.containerFormat == containerFormat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,durationSeconds,width,height,containerFormat);
}

@override
String toString() {
    return 'VideoFacetDetails(durationSeconds: $durationSeconds, width: $width, height: $height, containerFormat: $containerFormat)';
}


}

/// @nodoc
abstract mixin class _$VideoFacetDetailsCopyWith<$Res> implements $VideoFacetDetailsCopyWith<$Res> {
  factory _$VideoFacetDetailsCopyWith(_VideoFacetDetails value, $Res Function(_VideoFacetDetails) _then) = __$VideoFacetDetailsCopyWithImpl;
@override @useResult
$Res call({
 double? durationSeconds, int? width, int? height, String? containerFormat
});




}
/// @nodoc
class __$VideoFacetDetailsCopyWithImpl<$Res>
    implements _$VideoFacetDetailsCopyWith<$Res> {
  __$VideoFacetDetailsCopyWithImpl(this._self, this._then);

  final _VideoFacetDetails _self;
  final $Res Function(_VideoFacetDetails) _then;

/// Create a copy of VideoFacetDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? durationSeconds = freezed,Object? width = freezed,Object? height = freezed,Object? containerFormat = freezed,}) {
  return _then(_VideoFacetDetails(
durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,containerFormat: freezed == containerFormat ? _self.containerFormat : containerFormat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
