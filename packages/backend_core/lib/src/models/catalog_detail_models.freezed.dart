// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_detail_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogSeriesGroup {

 String get id; String get name; List<MediaItem> get items;
/// Create a copy of CatalogSeriesGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogSeriesGroupCopyWith<CatalogSeriesGroup> get copyWith => _$CatalogSeriesGroupCopyWithImpl<CatalogSeriesGroup>(this as CatalogSeriesGroup, _$identity);

  /// Serializes this CatalogSeriesGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogSeriesGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogSeriesGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogSeriesGroup;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as CatalogSeriesGroup;
  return 'CatalogSeriesGroup(id: ${_this.id}, name: ${_this.name}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $CatalogSeriesGroupCopyWith<$Res>  {
  factory $CatalogSeriesGroupCopyWith(CatalogSeriesGroup value, $Res Function(CatalogSeriesGroup) _then) = _$CatalogSeriesGroupCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<MediaItem> items
});




}
/// @nodoc
class _$CatalogSeriesGroupCopyWithImpl<$Res>
    implements $CatalogSeriesGroupCopyWith<$Res> {
  _$CatalogSeriesGroupCopyWithImpl(this._self, this._then);

  final CatalogSeriesGroup _self;
  final $Res Function(CatalogSeriesGroup) _then;

/// Create a copy of CatalogSeriesGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? items = null,}) {
  return _then(CatalogSeriesGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogSeriesGroup].
extension CatalogSeriesGroupPatterns on CatalogSeriesGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogSeriesGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogSeriesGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogSeriesGroup value)  $default,){
final _that = this;
switch (_that) {
case _CatalogSeriesGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogSeriesGroup value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogSeriesGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<MediaItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogSeriesGroup() when $default != null:
return $default(_that.id,_that.name,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<MediaItem> items)  $default,) {final _that = this;
switch (_that) {
case _CatalogSeriesGroup():
return $default(_that.id,_that.name,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<MediaItem> items)?  $default,) {final _that = this;
switch (_that) {
case _CatalogSeriesGroup() when $default != null:
return $default(_that.id,_that.name,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogSeriesGroup implements CatalogSeriesGroup {
  const _CatalogSeriesGroup({required this.id, required this.name,  List<MediaItem> items = const <MediaItem>[]}): _items = items;
  factory _CatalogSeriesGroup.fromJson(Map<String, dynamic> json) => _$CatalogSeriesGroupFromJson(json);

@override final  String id;
@override final  String name;
 final  List<MediaItem> _items;
@override@JsonKey() List<MediaItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of CatalogSeriesGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogSeriesGroupCopyWith<_CatalogSeriesGroup> get copyWith => __$CatalogSeriesGroupCopyWithImpl<_CatalogSeriesGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogSeriesGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogSeriesGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'CatalogSeriesGroup(id: $id, name: $name, items: $items)';
}


}

/// @nodoc
abstract mixin class _$CatalogSeriesGroupCopyWith<$Res> implements $CatalogSeriesGroupCopyWith<$Res> {
  factory _$CatalogSeriesGroupCopyWith(_CatalogSeriesGroup value, $Res Function(_CatalogSeriesGroup) _then) = __$CatalogSeriesGroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<MediaItem> items
});




}
/// @nodoc
class __$CatalogSeriesGroupCopyWithImpl<$Res>
    implements _$CatalogSeriesGroupCopyWith<$Res> {
  __$CatalogSeriesGroupCopyWithImpl(this._self, this._then);

  final _CatalogSeriesGroup _self;
  final $Res Function(_CatalogSeriesGroup) _then;

/// Create a copy of CatalogSeriesGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? items = null,}) {
  return _then(_CatalogSeriesGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,
  ));
}


}


/// @nodoc
mixin _$CatalogEntityDetail {

 CatalogEntitySummary get summary; List<MediaItem> get items; List<CatalogSeriesGroup> get seriesGroups;
/// Create a copy of CatalogEntityDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogEntityDetailCopyWith<CatalogEntityDetail> get copyWith => _$CatalogEntityDetailCopyWithImpl<CatalogEntityDetail>(this as CatalogEntityDetail, _$identity);

  /// Serializes this CatalogEntityDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogEntityDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogEntityDetail&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.seriesGroups, _this.seriesGroups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogEntityDetail;
  return Object.hash(runtimeType,_this.summary,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.seriesGroups));
}

@override
String toString() {
  final _this = this as CatalogEntityDetail;
  return 'CatalogEntityDetail(summary: ${_this.summary}, items: ${_this.items}, seriesGroups: ${_this.seriesGroups})';
}


}

/// @nodoc
abstract mixin class $CatalogEntityDetailCopyWith<$Res>  {
  factory $CatalogEntityDetailCopyWith(CatalogEntityDetail value, $Res Function(CatalogEntityDetail) _then) = _$CatalogEntityDetailCopyWithImpl;
@useResult
$Res call({
 CatalogEntitySummary summary, List<MediaItem> items, List<CatalogSeriesGroup> seriesGroups
});


$CatalogEntitySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$CatalogEntityDetailCopyWithImpl<$Res>
    implements $CatalogEntityDetailCopyWith<$Res> {
  _$CatalogEntityDetailCopyWithImpl(this._self, this._then);

  final CatalogEntityDetail _self;
  final $Res Function(CatalogEntityDetail) _then;

/// Create a copy of CatalogEntityDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? items = null,Object? seriesGroups = null,}) {
  return _then(CatalogEntityDetail(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as CatalogEntitySummary,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,seriesGroups: null == seriesGroups ? _self.seriesGroups : seriesGroups // ignore: cast_nullable_to_non_nullable
as List<CatalogSeriesGroup>,
  ));
}
/// Create a copy of CatalogEntityDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogEntitySummaryCopyWith<$Res> get summary {
  
  return $CatalogEntitySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogEntityDetail].
extension CatalogEntityDetailPatterns on CatalogEntityDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogEntityDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogEntityDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogEntityDetail value)  $default,){
final _that = this;
switch (_that) {
case _CatalogEntityDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogEntityDetail value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogEntityDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CatalogEntitySummary summary,  List<MediaItem> items,  List<CatalogSeriesGroup> seriesGroups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogEntityDetail() when $default != null:
return $default(_that.summary,_that.items,_that.seriesGroups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CatalogEntitySummary summary,  List<MediaItem> items,  List<CatalogSeriesGroup> seriesGroups)  $default,) {final _that = this;
switch (_that) {
case _CatalogEntityDetail():
return $default(_that.summary,_that.items,_that.seriesGroups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CatalogEntitySummary summary,  List<MediaItem> items,  List<CatalogSeriesGroup> seriesGroups)?  $default,) {final _that = this;
switch (_that) {
case _CatalogEntityDetail() when $default != null:
return $default(_that.summary,_that.items,_that.seriesGroups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogEntityDetail implements CatalogEntityDetail {
  const _CatalogEntityDetail({required this.summary,  List<MediaItem> items = const <MediaItem>[],  List<CatalogSeriesGroup> seriesGroups = const <CatalogSeriesGroup>[]}): _items = items,_seriesGroups = seriesGroups;
  factory _CatalogEntityDetail.fromJson(Map<String, dynamic> json) => _$CatalogEntityDetailFromJson(json);

@override final  CatalogEntitySummary summary;
 final  List<MediaItem> _items;
@override@JsonKey() List<MediaItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<CatalogSeriesGroup> _seriesGroups;
@override@JsonKey() List<CatalogSeriesGroup> get seriesGroups {
  if (_seriesGroups is EqualUnmodifiableListView) return _seriesGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seriesGroups);
}


/// Create a copy of CatalogEntityDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogEntityDetailCopyWith<_CatalogEntityDetail> get copyWith => __$CatalogEntityDetailCopyWithImpl<_CatalogEntityDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogEntityDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEntityDetail&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.seriesGroups, _seriesGroups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_seriesGroups));
}

@override
String toString() {
    return 'CatalogEntityDetail(summary: $summary, items: $items, seriesGroups: $seriesGroups)';
}


}

/// @nodoc
abstract mixin class _$CatalogEntityDetailCopyWith<$Res> implements $CatalogEntityDetailCopyWith<$Res> {
  factory _$CatalogEntityDetailCopyWith(_CatalogEntityDetail value, $Res Function(_CatalogEntityDetail) _then) = __$CatalogEntityDetailCopyWithImpl;
@override @useResult
$Res call({
 CatalogEntitySummary summary, List<MediaItem> items, List<CatalogSeriesGroup> seriesGroups
});


@override $CatalogEntitySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class __$CatalogEntityDetailCopyWithImpl<$Res>
    implements _$CatalogEntityDetailCopyWith<$Res> {
  __$CatalogEntityDetailCopyWithImpl(this._self, this._then);

  final _CatalogEntityDetail _self;
  final $Res Function(_CatalogEntityDetail) _then;

/// Create a copy of CatalogEntityDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? items = null,Object? seriesGroups = null,}) {
  return _then(_CatalogEntityDetail(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as CatalogEntitySummary,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MediaItem>,seriesGroups: null == seriesGroups ? _self._seriesGroups : seriesGroups // ignore: cast_nullable_to_non_nullable
as List<CatalogSeriesGroup>,
  ));
}

/// Create a copy of CatalogEntityDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogEntitySummaryCopyWith<$Res> get summary {
  
  return $CatalogEntitySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
