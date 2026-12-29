// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListeningStatItem {

 String get itemId; String get title; String? get author; double get timeListeningSeconds;
/// Create a copy of ListeningStatItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningStatItemCopyWith<ListeningStatItem> get copyWith => _$ListeningStatItemCopyWithImpl<ListeningStatItem>(this as ListeningStatItem, _$identity);

  /// Serializes this ListeningStatItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningStatItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningStatItem&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.timeListeningSeconds, _this.timeListeningSeconds) || other.timeListeningSeconds == _this.timeListeningSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningStatItem;
  return Object.hash(runtimeType,_this.itemId,_this.title,_this.author,_this.timeListeningSeconds);
}

@override
String toString() {
  final _this = this as ListeningStatItem;
  return 'ListeningStatItem(itemId: ${_this.itemId}, title: ${_this.title}, author: ${_this.author}, timeListeningSeconds: ${_this.timeListeningSeconds})';
}


}

/// @nodoc
abstract mixin class $ListeningStatItemCopyWith<$Res>  {
  factory $ListeningStatItemCopyWith(ListeningStatItem value, $Res Function(ListeningStatItem) _then) = _$ListeningStatItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String title, String? author, double timeListeningSeconds
});




}
/// @nodoc
class _$ListeningStatItemCopyWithImpl<$Res>
    implements $ListeningStatItemCopyWith<$Res> {
  _$ListeningStatItemCopyWithImpl(this._self, this._then);

  final ListeningStatItem _self;
  final $Res Function(ListeningStatItem) _then;

/// Create a copy of ListeningStatItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? title = null,Object? author = freezed,Object? timeListeningSeconds = null,}) {
  return _then(ListeningStatItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,timeListeningSeconds: null == timeListeningSeconds ? _self.timeListeningSeconds : timeListeningSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningStatItem].
extension ListeningStatItemPatterns on ListeningStatItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningStatItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningStatItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningStatItem value)  $default,){
final _that = this;
switch (_that) {
case _ListeningStatItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningStatItem value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningStatItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String title,  String? author,  double timeListeningSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningStatItem() when $default != null:
return $default(_that.itemId,_that.title,_that.author,_that.timeListeningSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String title,  String? author,  double timeListeningSeconds)  $default,) {final _that = this;
switch (_that) {
case _ListeningStatItem():
return $default(_that.itemId,_that.title,_that.author,_that.timeListeningSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String title,  String? author,  double timeListeningSeconds)?  $default,) {final _that = this;
switch (_that) {
case _ListeningStatItem() when $default != null:
return $default(_that.itemId,_that.title,_that.author,_that.timeListeningSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningStatItem implements ListeningStatItem {
  const _ListeningStatItem({required this.itemId, this.title = '', this.author, this.timeListeningSeconds = 0});
  factory _ListeningStatItem.fromJson(Map<String, dynamic> json) => _$ListeningStatItemFromJson(json);

@override final  String itemId;
@override@JsonKey() final  String title;
@override final  String? author;
@override@JsonKey() final  double timeListeningSeconds;

/// Create a copy of ListeningStatItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningStatItemCopyWith<_ListeningStatItem> get copyWith => __$ListeningStatItemCopyWithImpl<_ListeningStatItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningStatItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningStatItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.timeListeningSeconds, timeListeningSeconds) || other.timeListeningSeconds == timeListeningSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,title,author,timeListeningSeconds);
}

@override
String toString() {
    return 'ListeningStatItem(itemId: $itemId, title: $title, author: $author, timeListeningSeconds: $timeListeningSeconds)';
}


}

/// @nodoc
abstract mixin class _$ListeningStatItemCopyWith<$Res> implements $ListeningStatItemCopyWith<$Res> {
  factory _$ListeningStatItemCopyWith(_ListeningStatItem value, $Res Function(_ListeningStatItem) _then) = __$ListeningStatItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String title, String? author, double timeListeningSeconds
});




}
/// @nodoc
class __$ListeningStatItemCopyWithImpl<$Res>
    implements _$ListeningStatItemCopyWith<$Res> {
  __$ListeningStatItemCopyWithImpl(this._self, this._then);

  final _ListeningStatItem _self;
  final $Res Function(_ListeningStatItem) _then;

/// Create a copy of ListeningStatItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? title = null,Object? author = freezed,Object? timeListeningSeconds = null,}) {
  return _then(_ListeningStatItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,timeListeningSeconds: null == timeListeningSeconds ? _self.timeListeningSeconds : timeListeningSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ListeningStatsSummary {

 double get totalTimeSeconds; double get todaySeconds; int get itemsFinishedCount; Map<String, double> get dailySeconds; Map<String, double> get weekdaySeconds; Map<String, ListeningStatItem> get topItems;
/// Create a copy of ListeningStatsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningStatsSummaryCopyWith<ListeningStatsSummary> get copyWith => _$ListeningStatsSummaryCopyWithImpl<ListeningStatsSummary>(this as ListeningStatsSummary, _$identity);

  /// Serializes this ListeningStatsSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningStatsSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningStatsSummary&&(identical(other.totalTimeSeconds, _this.totalTimeSeconds) || other.totalTimeSeconds == _this.totalTimeSeconds)&&(identical(other.todaySeconds, _this.todaySeconds) || other.todaySeconds == _this.todaySeconds)&&(identical(other.itemsFinishedCount, _this.itemsFinishedCount) || other.itemsFinishedCount == _this.itemsFinishedCount)&&const DeepCollectionEquality().equals(other.dailySeconds, _this.dailySeconds)&&const DeepCollectionEquality().equals(other.weekdaySeconds, _this.weekdaySeconds)&&const DeepCollectionEquality().equals(other.topItems, _this.topItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningStatsSummary;
  return Object.hash(runtimeType,_this.totalTimeSeconds,_this.todaySeconds,_this.itemsFinishedCount,const DeepCollectionEquality().hash(_this.dailySeconds),const DeepCollectionEquality().hash(_this.weekdaySeconds),const DeepCollectionEquality().hash(_this.topItems));
}

@override
String toString() {
  final _this = this as ListeningStatsSummary;
  return 'ListeningStatsSummary(totalTimeSeconds: ${_this.totalTimeSeconds}, todaySeconds: ${_this.todaySeconds}, itemsFinishedCount: ${_this.itemsFinishedCount}, dailySeconds: ${_this.dailySeconds}, weekdaySeconds: ${_this.weekdaySeconds}, topItems: ${_this.topItems})';
}


}

/// @nodoc
abstract mixin class $ListeningStatsSummaryCopyWith<$Res>  {
  factory $ListeningStatsSummaryCopyWith(ListeningStatsSummary value, $Res Function(ListeningStatsSummary) _then) = _$ListeningStatsSummaryCopyWithImpl;
@useResult
$Res call({
 double totalTimeSeconds, double todaySeconds, int itemsFinishedCount, Map<String, double> dailySeconds, Map<String, double> weekdaySeconds, Map<String, ListeningStatItem> topItems
});




}
/// @nodoc
class _$ListeningStatsSummaryCopyWithImpl<$Res>
    implements $ListeningStatsSummaryCopyWith<$Res> {
  _$ListeningStatsSummaryCopyWithImpl(this._self, this._then);

  final ListeningStatsSummary _self;
  final $Res Function(ListeningStatsSummary) _then;

/// Create a copy of ListeningStatsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTimeSeconds = null,Object? todaySeconds = null,Object? itemsFinishedCount = null,Object? dailySeconds = null,Object? weekdaySeconds = null,Object? topItems = null,}) {
  return _then(ListeningStatsSummary(
totalTimeSeconds: null == totalTimeSeconds ? _self.totalTimeSeconds : totalTimeSeconds // ignore: cast_nullable_to_non_nullable
as double,todaySeconds: null == todaySeconds ? _self.todaySeconds : todaySeconds // ignore: cast_nullable_to_non_nullable
as double,itemsFinishedCount: null == itemsFinishedCount ? _self.itemsFinishedCount : itemsFinishedCount // ignore: cast_nullable_to_non_nullable
as int,dailySeconds: null == dailySeconds ? _self.dailySeconds : dailySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,weekdaySeconds: null == weekdaySeconds ? _self.weekdaySeconds : weekdaySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,topItems: null == topItems ? _self.topItems : topItems // ignore: cast_nullable_to_non_nullable
as Map<String, ListeningStatItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningStatsSummary].
extension ListeningStatsSummaryPatterns on ListeningStatsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningStatsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningStatsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningStatsSummary value)  $default,){
final _that = this;
switch (_that) {
case _ListeningStatsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningStatsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningStatsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double totalTimeSeconds,  double todaySeconds,  int itemsFinishedCount,  Map<String, double> dailySeconds,  Map<String, double> weekdaySeconds,  Map<String, ListeningStatItem> topItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningStatsSummary() when $default != null:
return $default(_that.totalTimeSeconds,_that.todaySeconds,_that.itemsFinishedCount,_that.dailySeconds,_that.weekdaySeconds,_that.topItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double totalTimeSeconds,  double todaySeconds,  int itemsFinishedCount,  Map<String, double> dailySeconds,  Map<String, double> weekdaySeconds,  Map<String, ListeningStatItem> topItems)  $default,) {final _that = this;
switch (_that) {
case _ListeningStatsSummary():
return $default(_that.totalTimeSeconds,_that.todaySeconds,_that.itemsFinishedCount,_that.dailySeconds,_that.weekdaySeconds,_that.topItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double totalTimeSeconds,  double todaySeconds,  int itemsFinishedCount,  Map<String, double> dailySeconds,  Map<String, double> weekdaySeconds,  Map<String, ListeningStatItem> topItems)?  $default,) {final _that = this;
switch (_that) {
case _ListeningStatsSummary() when $default != null:
return $default(_that.totalTimeSeconds,_that.todaySeconds,_that.itemsFinishedCount,_that.dailySeconds,_that.weekdaySeconds,_that.topItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningStatsSummary implements ListeningStatsSummary {
  const _ListeningStatsSummary({this.totalTimeSeconds = 0, this.todaySeconds = 0, this.itemsFinishedCount = 0,  Map<String, double> dailySeconds = const <String, double>{},  Map<String, double> weekdaySeconds = const <String, double>{},  Map<String, ListeningStatItem> topItems = const <String, ListeningStatItem>{}}): _dailySeconds = dailySeconds,_weekdaySeconds = weekdaySeconds,_topItems = topItems;
  factory _ListeningStatsSummary.fromJson(Map<String, dynamic> json) => _$ListeningStatsSummaryFromJson(json);

@override@JsonKey() final  double totalTimeSeconds;
@override@JsonKey() final  double todaySeconds;
@override@JsonKey() final  int itemsFinishedCount;
 final  Map<String, double> _dailySeconds;
@override@JsonKey() Map<String, double> get dailySeconds {
  if (_dailySeconds is EqualUnmodifiableMapView) return _dailySeconds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dailySeconds);
}

 final  Map<String, double> _weekdaySeconds;
@override@JsonKey() Map<String, double> get weekdaySeconds {
  if (_weekdaySeconds is EqualUnmodifiableMapView) return _weekdaySeconds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_weekdaySeconds);
}

 final  Map<String, ListeningStatItem> _topItems;
@override@JsonKey() Map<String, ListeningStatItem> get topItems {
  if (_topItems is EqualUnmodifiableMapView) return _topItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_topItems);
}


/// Create a copy of ListeningStatsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningStatsSummaryCopyWith<_ListeningStatsSummary> get copyWith => __$ListeningStatsSummaryCopyWithImpl<_ListeningStatsSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningStatsSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningStatsSummary&&(identical(other.totalTimeSeconds, totalTimeSeconds) || other.totalTimeSeconds == totalTimeSeconds)&&(identical(other.todaySeconds, todaySeconds) || other.todaySeconds == todaySeconds)&&(identical(other.itemsFinishedCount, itemsFinishedCount) || other.itemsFinishedCount == itemsFinishedCount)&&const DeepCollectionEquality().equals(other.dailySeconds, _dailySeconds)&&const DeepCollectionEquality().equals(other.weekdaySeconds, _weekdaySeconds)&&const DeepCollectionEquality().equals(other.topItems, _topItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalTimeSeconds,todaySeconds,itemsFinishedCount,const DeepCollectionEquality().hash(_dailySeconds),const DeepCollectionEquality().hash(_weekdaySeconds),const DeepCollectionEquality().hash(_topItems));
}

@override
String toString() {
    return 'ListeningStatsSummary(totalTimeSeconds: $totalTimeSeconds, todaySeconds: $todaySeconds, itemsFinishedCount: $itemsFinishedCount, dailySeconds: $dailySeconds, weekdaySeconds: $weekdaySeconds, topItems: $topItems)';
}


}

/// @nodoc
abstract mixin class _$ListeningStatsSummaryCopyWith<$Res> implements $ListeningStatsSummaryCopyWith<$Res> {
  factory _$ListeningStatsSummaryCopyWith(_ListeningStatsSummary value, $Res Function(_ListeningStatsSummary) _then) = __$ListeningStatsSummaryCopyWithImpl;
@override @useResult
$Res call({
 double totalTimeSeconds, double todaySeconds, int itemsFinishedCount, Map<String, double> dailySeconds, Map<String, double> weekdaySeconds, Map<String, ListeningStatItem> topItems
});




}
/// @nodoc
class __$ListeningStatsSummaryCopyWithImpl<$Res>
    implements _$ListeningStatsSummaryCopyWith<$Res> {
  __$ListeningStatsSummaryCopyWithImpl(this._self, this._then);

  final _ListeningStatsSummary _self;
  final $Res Function(_ListeningStatsSummary) _then;

/// Create a copy of ListeningStatsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTimeSeconds = null,Object? todaySeconds = null,Object? itemsFinishedCount = null,Object? dailySeconds = null,Object? weekdaySeconds = null,Object? topItems = null,}) {
  return _then(_ListeningStatsSummary(
totalTimeSeconds: null == totalTimeSeconds ? _self.totalTimeSeconds : totalTimeSeconds // ignore: cast_nullable_to_non_nullable
as double,todaySeconds: null == todaySeconds ? _self.todaySeconds : todaySeconds // ignore: cast_nullable_to_non_nullable
as double,itemsFinishedCount: null == itemsFinishedCount ? _self.itemsFinishedCount : itemsFinishedCount // ignore: cast_nullable_to_non_nullable
as int,dailySeconds: null == dailySeconds ? _self._dailySeconds : dailySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,weekdaySeconds: null == weekdaySeconds ? _self._weekdaySeconds : weekdaySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,topItems: null == topItems ? _self._topItems : topItems // ignore: cast_nullable_to_non_nullable
as Map<String, ListeningStatItem>,
  ));
}


}


/// @nodoc
mixin _$ListeningSessionRecord {

 String get id; String get itemId; String? get episodeId; String get title; String? get author; double get startPositionSeconds; double get endPositionSeconds; double get durationSeconds; double get timeListeningSeconds; int? get startedAtEpochMs; int? get endedAtEpochMs; int? get updatedAtEpochMs; String? get deviceName; String? get playMethod; bool get isEditable;
/// Create a copy of ListeningSessionRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningSessionRecordCopyWith<ListeningSessionRecord> get copyWith => _$ListeningSessionRecordCopyWithImpl<ListeningSessionRecord>(this as ListeningSessionRecord, _$identity);

  /// Serializes this ListeningSessionRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningSessionRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningSessionRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.episodeId, _this.episodeId) || other.episodeId == _this.episodeId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.startPositionSeconds, _this.startPositionSeconds) || other.startPositionSeconds == _this.startPositionSeconds)&&(identical(other.endPositionSeconds, _this.endPositionSeconds) || other.endPositionSeconds == _this.endPositionSeconds)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.timeListeningSeconds, _this.timeListeningSeconds) || other.timeListeningSeconds == _this.timeListeningSeconds)&&(identical(other.startedAtEpochMs, _this.startedAtEpochMs) || other.startedAtEpochMs == _this.startedAtEpochMs)&&(identical(other.endedAtEpochMs, _this.endedAtEpochMs) || other.endedAtEpochMs == _this.endedAtEpochMs)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs)&&(identical(other.deviceName, _this.deviceName) || other.deviceName == _this.deviceName)&&(identical(other.playMethod, _this.playMethod) || other.playMethod == _this.playMethod)&&(identical(other.isEditable, _this.isEditable) || other.isEditable == _this.isEditable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningSessionRecord;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.episodeId,_this.title,_this.author,_this.startPositionSeconds,_this.endPositionSeconds,_this.durationSeconds,_this.timeListeningSeconds,_this.startedAtEpochMs,_this.endedAtEpochMs,_this.updatedAtEpochMs,_this.deviceName,_this.playMethod,_this.isEditable);
}

@override
String toString() {
  final _this = this as ListeningSessionRecord;
  return 'ListeningSessionRecord(id: ${_this.id}, itemId: ${_this.itemId}, episodeId: ${_this.episodeId}, title: ${_this.title}, author: ${_this.author}, startPositionSeconds: ${_this.startPositionSeconds}, endPositionSeconds: ${_this.endPositionSeconds}, durationSeconds: ${_this.durationSeconds}, timeListeningSeconds: ${_this.timeListeningSeconds}, startedAtEpochMs: ${_this.startedAtEpochMs}, endedAtEpochMs: ${_this.endedAtEpochMs}, updatedAtEpochMs: ${_this.updatedAtEpochMs}, deviceName: ${_this.deviceName}, playMethod: ${_this.playMethod}, isEditable: ${_this.isEditable})';
}


}

/// @nodoc
abstract mixin class $ListeningSessionRecordCopyWith<$Res>  {
  factory $ListeningSessionRecordCopyWith(ListeningSessionRecord value, $Res Function(ListeningSessionRecord) _then) = _$ListeningSessionRecordCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String? episodeId, String title, String? author, double startPositionSeconds, double endPositionSeconds, double durationSeconds, double timeListeningSeconds, int? startedAtEpochMs, int? endedAtEpochMs, int? updatedAtEpochMs, String? deviceName, String? playMethod, bool isEditable
});




}
/// @nodoc
class _$ListeningSessionRecordCopyWithImpl<$Res>
    implements $ListeningSessionRecordCopyWith<$Res> {
  _$ListeningSessionRecordCopyWithImpl(this._self, this._then);

  final ListeningSessionRecord _self;
  final $Res Function(ListeningSessionRecord) _then;

/// Create a copy of ListeningSessionRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? episodeId = freezed,Object? title = null,Object? author = freezed,Object? startPositionSeconds = null,Object? endPositionSeconds = null,Object? durationSeconds = null,Object? timeListeningSeconds = null,Object? startedAtEpochMs = freezed,Object? endedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? deviceName = freezed,Object? playMethod = freezed,Object? isEditable = null,}) {
  return _then(ListeningSessionRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,startPositionSeconds: null == startPositionSeconds ? _self.startPositionSeconds : startPositionSeconds // ignore: cast_nullable_to_non_nullable
as double,endPositionSeconds: null == endPositionSeconds ? _self.endPositionSeconds : endPositionSeconds // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,timeListeningSeconds: null == timeListeningSeconds ? _self.timeListeningSeconds : timeListeningSeconds // ignore: cast_nullable_to_non_nullable
as double,startedAtEpochMs: freezed == startedAtEpochMs ? _self.startedAtEpochMs : startedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,endedAtEpochMs: freezed == endedAtEpochMs ? _self.endedAtEpochMs : endedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,playMethod: freezed == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as String?,isEditable: null == isEditable ? _self.isEditable : isEditable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningSessionRecord].
extension ListeningSessionRecordPatterns on ListeningSessionRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningSessionRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningSessionRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningSessionRecord value)  $default,){
final _that = this;
switch (_that) {
case _ListeningSessionRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningSessionRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningSessionRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String? episodeId,  String title,  String? author,  double startPositionSeconds,  double endPositionSeconds,  double durationSeconds,  double timeListeningSeconds,  int? startedAtEpochMs,  int? endedAtEpochMs,  int? updatedAtEpochMs,  String? deviceName,  String? playMethod,  bool isEditable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningSessionRecord() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.title,_that.author,_that.startPositionSeconds,_that.endPositionSeconds,_that.durationSeconds,_that.timeListeningSeconds,_that.startedAtEpochMs,_that.endedAtEpochMs,_that.updatedAtEpochMs,_that.deviceName,_that.playMethod,_that.isEditable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String? episodeId,  String title,  String? author,  double startPositionSeconds,  double endPositionSeconds,  double durationSeconds,  double timeListeningSeconds,  int? startedAtEpochMs,  int? endedAtEpochMs,  int? updatedAtEpochMs,  String? deviceName,  String? playMethod,  bool isEditable)  $default,) {final _that = this;
switch (_that) {
case _ListeningSessionRecord():
return $default(_that.id,_that.itemId,_that.episodeId,_that.title,_that.author,_that.startPositionSeconds,_that.endPositionSeconds,_that.durationSeconds,_that.timeListeningSeconds,_that.startedAtEpochMs,_that.endedAtEpochMs,_that.updatedAtEpochMs,_that.deviceName,_that.playMethod,_that.isEditable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String? episodeId,  String title,  String? author,  double startPositionSeconds,  double endPositionSeconds,  double durationSeconds,  double timeListeningSeconds,  int? startedAtEpochMs,  int? endedAtEpochMs,  int? updatedAtEpochMs,  String? deviceName,  String? playMethod,  bool isEditable)?  $default,) {final _that = this;
switch (_that) {
case _ListeningSessionRecord() when $default != null:
return $default(_that.id,_that.itemId,_that.episodeId,_that.title,_that.author,_that.startPositionSeconds,_that.endPositionSeconds,_that.durationSeconds,_that.timeListeningSeconds,_that.startedAtEpochMs,_that.endedAtEpochMs,_that.updatedAtEpochMs,_that.deviceName,_that.playMethod,_that.isEditable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningSessionRecord implements ListeningSessionRecord {
  const _ListeningSessionRecord({required this.id, required this.itemId, this.episodeId, this.title = '', this.author, this.startPositionSeconds = 0, this.endPositionSeconds = 0, this.durationSeconds = 0, this.timeListeningSeconds = 0, this.startedAtEpochMs, this.endedAtEpochMs, this.updatedAtEpochMs, this.deviceName, this.playMethod, this.isEditable = false});
  factory _ListeningSessionRecord.fromJson(Map<String, dynamic> json) => _$ListeningSessionRecordFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String? episodeId;
@override@JsonKey() final  String title;
@override final  String? author;
@override@JsonKey() final  double startPositionSeconds;
@override@JsonKey() final  double endPositionSeconds;
@override@JsonKey() final  double durationSeconds;
@override@JsonKey() final  double timeListeningSeconds;
@override final  int? startedAtEpochMs;
@override final  int? endedAtEpochMs;
@override final  int? updatedAtEpochMs;
@override final  String? deviceName;
@override final  String? playMethod;
@override@JsonKey() final  bool isEditable;

/// Create a copy of ListeningSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningSessionRecordCopyWith<_ListeningSessionRecord> get copyWith => __$ListeningSessionRecordCopyWithImpl<_ListeningSessionRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningSessionRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningSessionRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.startPositionSeconds, startPositionSeconds) || other.startPositionSeconds == startPositionSeconds)&&(identical(other.endPositionSeconds, endPositionSeconds) || other.endPositionSeconds == endPositionSeconds)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.timeListeningSeconds, timeListeningSeconds) || other.timeListeningSeconds == timeListeningSeconds)&&(identical(other.startedAtEpochMs, startedAtEpochMs) || other.startedAtEpochMs == startedAtEpochMs)&&(identical(other.endedAtEpochMs, endedAtEpochMs) || other.endedAtEpochMs == endedAtEpochMs)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.playMethod, playMethod) || other.playMethod == playMethod)&&(identical(other.isEditable, isEditable) || other.isEditable == isEditable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,episodeId,title,author,startPositionSeconds,endPositionSeconds,durationSeconds,timeListeningSeconds,startedAtEpochMs,endedAtEpochMs,updatedAtEpochMs,deviceName,playMethod,isEditable);
}

@override
String toString() {
    return 'ListeningSessionRecord(id: $id, itemId: $itemId, episodeId: $episodeId, title: $title, author: $author, startPositionSeconds: $startPositionSeconds, endPositionSeconds: $endPositionSeconds, durationSeconds: $durationSeconds, timeListeningSeconds: $timeListeningSeconds, startedAtEpochMs: $startedAtEpochMs, endedAtEpochMs: $endedAtEpochMs, updatedAtEpochMs: $updatedAtEpochMs, deviceName: $deviceName, playMethod: $playMethod, isEditable: $isEditable)';
}


}

/// @nodoc
abstract mixin class _$ListeningSessionRecordCopyWith<$Res> implements $ListeningSessionRecordCopyWith<$Res> {
  factory _$ListeningSessionRecordCopyWith(_ListeningSessionRecord value, $Res Function(_ListeningSessionRecord) _then) = __$ListeningSessionRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String? episodeId, String title, String? author, double startPositionSeconds, double endPositionSeconds, double durationSeconds, double timeListeningSeconds, int? startedAtEpochMs, int? endedAtEpochMs, int? updatedAtEpochMs, String? deviceName, String? playMethod, bool isEditable
});




}
/// @nodoc
class __$ListeningSessionRecordCopyWithImpl<$Res>
    implements _$ListeningSessionRecordCopyWith<$Res> {
  __$ListeningSessionRecordCopyWithImpl(this._self, this._then);

  final _ListeningSessionRecord _self;
  final $Res Function(_ListeningSessionRecord) _then;

/// Create a copy of ListeningSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? episodeId = freezed,Object? title = null,Object? author = freezed,Object? startPositionSeconds = null,Object? endPositionSeconds = null,Object? durationSeconds = null,Object? timeListeningSeconds = null,Object? startedAtEpochMs = freezed,Object? endedAtEpochMs = freezed,Object? updatedAtEpochMs = freezed,Object? deviceName = freezed,Object? playMethod = freezed,Object? isEditable = null,}) {
  return _then(_ListeningSessionRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,episodeId: freezed == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,startPositionSeconds: null == startPositionSeconds ? _self.startPositionSeconds : startPositionSeconds // ignore: cast_nullable_to_non_nullable
as double,endPositionSeconds: null == endPositionSeconds ? _self.endPositionSeconds : endPositionSeconds // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double,timeListeningSeconds: null == timeListeningSeconds ? _self.timeListeningSeconds : timeListeningSeconds // ignore: cast_nullable_to_non_nullable
as double,startedAtEpochMs: freezed == startedAtEpochMs ? _self.startedAtEpochMs : startedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,endedAtEpochMs: freezed == endedAtEpochMs ? _self.endedAtEpochMs : endedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,playMethod: freezed == playMethod ? _self.playMethod : playMethod // ignore: cast_nullable_to_non_nullable
as String?,isEditable: null == isEditable ? _self.isEditable : isEditable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$YearInReviewSummary {

 int get year; double get totalTimeSeconds; int get booksFinished; List<ListeningStatItem> get topItems; Map<String, double> get topAuthors; Map<String, double> get dailySeconds; Map<String, double> get weekdaySeconds;
/// Create a copy of YearInReviewSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YearInReviewSummaryCopyWith<YearInReviewSummary> get copyWith => _$YearInReviewSummaryCopyWithImpl<YearInReviewSummary>(this as YearInReviewSummary, _$identity);

  /// Serializes this YearInReviewSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as YearInReviewSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YearInReviewSummary&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.totalTimeSeconds, _this.totalTimeSeconds) || other.totalTimeSeconds == _this.totalTimeSeconds)&&(identical(other.booksFinished, _this.booksFinished) || other.booksFinished == _this.booksFinished)&&const DeepCollectionEquality().equals(other.topItems, _this.topItems)&&const DeepCollectionEquality().equals(other.topAuthors, _this.topAuthors)&&const DeepCollectionEquality().equals(other.dailySeconds, _this.dailySeconds)&&const DeepCollectionEquality().equals(other.weekdaySeconds, _this.weekdaySeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as YearInReviewSummary;
  return Object.hash(runtimeType,_this.year,_this.totalTimeSeconds,_this.booksFinished,const DeepCollectionEquality().hash(_this.topItems),const DeepCollectionEquality().hash(_this.topAuthors),const DeepCollectionEquality().hash(_this.dailySeconds),const DeepCollectionEquality().hash(_this.weekdaySeconds));
}

@override
String toString() {
  final _this = this as YearInReviewSummary;
  return 'YearInReviewSummary(year: ${_this.year}, totalTimeSeconds: ${_this.totalTimeSeconds}, booksFinished: ${_this.booksFinished}, topItems: ${_this.topItems}, topAuthors: ${_this.topAuthors}, dailySeconds: ${_this.dailySeconds}, weekdaySeconds: ${_this.weekdaySeconds})';
}


}

/// @nodoc
abstract mixin class $YearInReviewSummaryCopyWith<$Res>  {
  factory $YearInReviewSummaryCopyWith(YearInReviewSummary value, $Res Function(YearInReviewSummary) _then) = _$YearInReviewSummaryCopyWithImpl;
@useResult
$Res call({
 int year, double totalTimeSeconds, int booksFinished, List<ListeningStatItem> topItems, Map<String, double> topAuthors, Map<String, double> dailySeconds, Map<String, double> weekdaySeconds
});




}
/// @nodoc
class _$YearInReviewSummaryCopyWithImpl<$Res>
    implements $YearInReviewSummaryCopyWith<$Res> {
  _$YearInReviewSummaryCopyWithImpl(this._self, this._then);

  final YearInReviewSummary _self;
  final $Res Function(YearInReviewSummary) _then;

/// Create a copy of YearInReviewSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? totalTimeSeconds = null,Object? booksFinished = null,Object? topItems = null,Object? topAuthors = null,Object? dailySeconds = null,Object? weekdaySeconds = null,}) {
  return _then(YearInReviewSummary(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,totalTimeSeconds: null == totalTimeSeconds ? _self.totalTimeSeconds : totalTimeSeconds // ignore: cast_nullable_to_non_nullable
as double,booksFinished: null == booksFinished ? _self.booksFinished : booksFinished // ignore: cast_nullable_to_non_nullable
as int,topItems: null == topItems ? _self.topItems : topItems // ignore: cast_nullable_to_non_nullable
as List<ListeningStatItem>,topAuthors: null == topAuthors ? _self.topAuthors : topAuthors // ignore: cast_nullable_to_non_nullable
as Map<String, double>,dailySeconds: null == dailySeconds ? _self.dailySeconds : dailySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,weekdaySeconds: null == weekdaySeconds ? _self.weekdaySeconds : weekdaySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [YearInReviewSummary].
extension YearInReviewSummaryPatterns on YearInReviewSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YearInReviewSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YearInReviewSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YearInReviewSummary value)  $default,){
final _that = this;
switch (_that) {
case _YearInReviewSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YearInReviewSummary value)?  $default,){
final _that = this;
switch (_that) {
case _YearInReviewSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  double totalTimeSeconds,  int booksFinished,  List<ListeningStatItem> topItems,  Map<String, double> topAuthors,  Map<String, double> dailySeconds,  Map<String, double> weekdaySeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YearInReviewSummary() when $default != null:
return $default(_that.year,_that.totalTimeSeconds,_that.booksFinished,_that.topItems,_that.topAuthors,_that.dailySeconds,_that.weekdaySeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  double totalTimeSeconds,  int booksFinished,  List<ListeningStatItem> topItems,  Map<String, double> topAuthors,  Map<String, double> dailySeconds,  Map<String, double> weekdaySeconds)  $default,) {final _that = this;
switch (_that) {
case _YearInReviewSummary():
return $default(_that.year,_that.totalTimeSeconds,_that.booksFinished,_that.topItems,_that.topAuthors,_that.dailySeconds,_that.weekdaySeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  double totalTimeSeconds,  int booksFinished,  List<ListeningStatItem> topItems,  Map<String, double> topAuthors,  Map<String, double> dailySeconds,  Map<String, double> weekdaySeconds)?  $default,) {final _that = this;
switch (_that) {
case _YearInReviewSummary() when $default != null:
return $default(_that.year,_that.totalTimeSeconds,_that.booksFinished,_that.topItems,_that.topAuthors,_that.dailySeconds,_that.weekdaySeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _YearInReviewSummary implements YearInReviewSummary {
  const _YearInReviewSummary({required this.year, this.totalTimeSeconds = 0, this.booksFinished = 0,  List<ListeningStatItem> topItems = const <ListeningStatItem>[],  Map<String, double> topAuthors = const <String, double>{},  Map<String, double> dailySeconds = const <String, double>{},  Map<String, double> weekdaySeconds = const <String, double>{}}): _topItems = topItems,_topAuthors = topAuthors,_dailySeconds = dailySeconds,_weekdaySeconds = weekdaySeconds;
  factory _YearInReviewSummary.fromJson(Map<String, dynamic> json) => _$YearInReviewSummaryFromJson(json);

@override final  int year;
@override@JsonKey() final  double totalTimeSeconds;
@override@JsonKey() final  int booksFinished;
 final  List<ListeningStatItem> _topItems;
@override@JsonKey() List<ListeningStatItem> get topItems {
  if (_topItems is EqualUnmodifiableListView) return _topItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topItems);
}

 final  Map<String, double> _topAuthors;
@override@JsonKey() Map<String, double> get topAuthors {
  if (_topAuthors is EqualUnmodifiableMapView) return _topAuthors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_topAuthors);
}

 final  Map<String, double> _dailySeconds;
@override@JsonKey() Map<String, double> get dailySeconds {
  if (_dailySeconds is EqualUnmodifiableMapView) return _dailySeconds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dailySeconds);
}

 final  Map<String, double> _weekdaySeconds;
@override@JsonKey() Map<String, double> get weekdaySeconds {
  if (_weekdaySeconds is EqualUnmodifiableMapView) return _weekdaySeconds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_weekdaySeconds);
}


/// Create a copy of YearInReviewSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YearInReviewSummaryCopyWith<_YearInReviewSummary> get copyWith => __$YearInReviewSummaryCopyWithImpl<_YearInReviewSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$YearInReviewSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _YearInReviewSummary&&(identical(other.year, year) || other.year == year)&&(identical(other.totalTimeSeconds, totalTimeSeconds) || other.totalTimeSeconds == totalTimeSeconds)&&(identical(other.booksFinished, booksFinished) || other.booksFinished == booksFinished)&&const DeepCollectionEquality().equals(other.topItems, _topItems)&&const DeepCollectionEquality().equals(other.topAuthors, _topAuthors)&&const DeepCollectionEquality().equals(other.dailySeconds, _dailySeconds)&&const DeepCollectionEquality().equals(other.weekdaySeconds, _weekdaySeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,totalTimeSeconds,booksFinished,const DeepCollectionEquality().hash(_topItems),const DeepCollectionEquality().hash(_topAuthors),const DeepCollectionEquality().hash(_dailySeconds),const DeepCollectionEquality().hash(_weekdaySeconds));
}

@override
String toString() {
    return 'YearInReviewSummary(year: $year, totalTimeSeconds: $totalTimeSeconds, booksFinished: $booksFinished, topItems: $topItems, topAuthors: $topAuthors, dailySeconds: $dailySeconds, weekdaySeconds: $weekdaySeconds)';
}


}

/// @nodoc
abstract mixin class _$YearInReviewSummaryCopyWith<$Res> implements $YearInReviewSummaryCopyWith<$Res> {
  factory _$YearInReviewSummaryCopyWith(_YearInReviewSummary value, $Res Function(_YearInReviewSummary) _then) = __$YearInReviewSummaryCopyWithImpl;
@override @useResult
$Res call({
 int year, double totalTimeSeconds, int booksFinished, List<ListeningStatItem> topItems, Map<String, double> topAuthors, Map<String, double> dailySeconds, Map<String, double> weekdaySeconds
});




}
/// @nodoc
class __$YearInReviewSummaryCopyWithImpl<$Res>
    implements _$YearInReviewSummaryCopyWith<$Res> {
  __$YearInReviewSummaryCopyWithImpl(this._self, this._then);

  final _YearInReviewSummary _self;
  final $Res Function(_YearInReviewSummary) _then;

/// Create a copy of YearInReviewSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? totalTimeSeconds = null,Object? booksFinished = null,Object? topItems = null,Object? topAuthors = null,Object? dailySeconds = null,Object? weekdaySeconds = null,}) {
  return _then(_YearInReviewSummary(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,totalTimeSeconds: null == totalTimeSeconds ? _self.totalTimeSeconds : totalTimeSeconds // ignore: cast_nullable_to_non_nullable
as double,booksFinished: null == booksFinished ? _self.booksFinished : booksFinished // ignore: cast_nullable_to_non_nullable
as int,topItems: null == topItems ? _self._topItems : topItems // ignore: cast_nullable_to_non_nullable
as List<ListeningStatItem>,topAuthors: null == topAuthors ? _self._topAuthors : topAuthors // ignore: cast_nullable_to_non_nullable
as Map<String, double>,dailySeconds: null == dailySeconds ? _self._dailySeconds : dailySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,weekdaySeconds: null == weekdaySeconds ? _self._weekdaySeconds : weekdaySeconds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}


/// @nodoc
mixin _$ListeningGoalStatus {

 int get year; int? get targetBooksPerYear; int get finishedCount; int? get updatedAtEpochMs;
/// Create a copy of ListeningGoalStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningGoalStatusCopyWith<ListeningGoalStatus> get copyWith => _$ListeningGoalStatusCopyWithImpl<ListeningGoalStatus>(this as ListeningGoalStatus, _$identity);

  /// Serializes this ListeningGoalStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningGoalStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningGoalStatus&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.targetBooksPerYear, _this.targetBooksPerYear) || other.targetBooksPerYear == _this.targetBooksPerYear)&&(identical(other.finishedCount, _this.finishedCount) || other.finishedCount == _this.finishedCount)&&(identical(other.updatedAtEpochMs, _this.updatedAtEpochMs) || other.updatedAtEpochMs == _this.updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningGoalStatus;
  return Object.hash(runtimeType,_this.year,_this.targetBooksPerYear,_this.finishedCount,_this.updatedAtEpochMs);
}

@override
String toString() {
  final _this = this as ListeningGoalStatus;
  return 'ListeningGoalStatus(year: ${_this.year}, targetBooksPerYear: ${_this.targetBooksPerYear}, finishedCount: ${_this.finishedCount}, updatedAtEpochMs: ${_this.updatedAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $ListeningGoalStatusCopyWith<$Res>  {
  factory $ListeningGoalStatusCopyWith(ListeningGoalStatus value, $Res Function(ListeningGoalStatus) _then) = _$ListeningGoalStatusCopyWithImpl;
@useResult
$Res call({
 int year, int? targetBooksPerYear, int finishedCount, int? updatedAtEpochMs
});




}
/// @nodoc
class _$ListeningGoalStatusCopyWithImpl<$Res>
    implements $ListeningGoalStatusCopyWith<$Res> {
  _$ListeningGoalStatusCopyWithImpl(this._self, this._then);

  final ListeningGoalStatus _self;
  final $Res Function(ListeningGoalStatus) _then;

/// Create a copy of ListeningGoalStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? targetBooksPerYear = freezed,Object? finishedCount = null,Object? updatedAtEpochMs = freezed,}) {
  return _then(ListeningGoalStatus(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,targetBooksPerYear: freezed == targetBooksPerYear ? _self.targetBooksPerYear : targetBooksPerYear // ignore: cast_nullable_to_non_nullable
as int?,finishedCount: null == finishedCount ? _self.finishedCount : finishedCount // ignore: cast_nullable_to_non_nullable
as int,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningGoalStatus].
extension ListeningGoalStatusPatterns on ListeningGoalStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningGoalStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningGoalStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningGoalStatus value)  $default,){
final _that = this;
switch (_that) {
case _ListeningGoalStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningGoalStatus value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningGoalStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int? targetBooksPerYear,  int finishedCount,  int? updatedAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningGoalStatus() when $default != null:
return $default(_that.year,_that.targetBooksPerYear,_that.finishedCount,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int? targetBooksPerYear,  int finishedCount,  int? updatedAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _ListeningGoalStatus():
return $default(_that.year,_that.targetBooksPerYear,_that.finishedCount,_that.updatedAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int? targetBooksPerYear,  int finishedCount,  int? updatedAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _ListeningGoalStatus() when $default != null:
return $default(_that.year,_that.targetBooksPerYear,_that.finishedCount,_that.updatedAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningGoalStatus implements ListeningGoalStatus {
  const _ListeningGoalStatus({required this.year, this.targetBooksPerYear, this.finishedCount = 0, this.updatedAtEpochMs});
  factory _ListeningGoalStatus.fromJson(Map<String, dynamic> json) => _$ListeningGoalStatusFromJson(json);

@override final  int year;
@override final  int? targetBooksPerYear;
@override@JsonKey() final  int finishedCount;
@override final  int? updatedAtEpochMs;

/// Create a copy of ListeningGoalStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningGoalStatusCopyWith<_ListeningGoalStatus> get copyWith => __$ListeningGoalStatusCopyWithImpl<_ListeningGoalStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningGoalStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningGoalStatus&&(identical(other.year, year) || other.year == year)&&(identical(other.targetBooksPerYear, targetBooksPerYear) || other.targetBooksPerYear == targetBooksPerYear)&&(identical(other.finishedCount, finishedCount) || other.finishedCount == finishedCount)&&(identical(other.updatedAtEpochMs, updatedAtEpochMs) || other.updatedAtEpochMs == updatedAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,targetBooksPerYear,finishedCount,updatedAtEpochMs);
}

@override
String toString() {
    return 'ListeningGoalStatus(year: $year, targetBooksPerYear: $targetBooksPerYear, finishedCount: $finishedCount, updatedAtEpochMs: $updatedAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$ListeningGoalStatusCopyWith<$Res> implements $ListeningGoalStatusCopyWith<$Res> {
  factory _$ListeningGoalStatusCopyWith(_ListeningGoalStatus value, $Res Function(_ListeningGoalStatus) _then) = __$ListeningGoalStatusCopyWithImpl;
@override @useResult
$Res call({
 int year, int? targetBooksPerYear, int finishedCount, int? updatedAtEpochMs
});




}
/// @nodoc
class __$ListeningGoalStatusCopyWithImpl<$Res>
    implements _$ListeningGoalStatusCopyWith<$Res> {
  __$ListeningGoalStatusCopyWithImpl(this._self, this._then);

  final _ListeningGoalStatus _self;
  final $Res Function(_ListeningGoalStatus) _then;

/// Create a copy of ListeningGoalStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? targetBooksPerYear = freezed,Object? finishedCount = null,Object? updatedAtEpochMs = freezed,}) {
  return _then(_ListeningGoalStatus(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,targetBooksPerYear: freezed == targetBooksPerYear ? _self.targetBooksPerYear : targetBooksPerYear // ignore: cast_nullable_to_non_nullable
as int?,finishedCount: null == finishedCount ? _self.finishedCount : finishedCount // ignore: cast_nullable_to_non_nullable
as int,updatedAtEpochMs: freezed == updatedAtEpochMs ? _self.updatedAtEpochMs : updatedAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$DailyListeningDay {

 String get date; double get listenedSeconds;
/// Create a copy of DailyListeningDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyListeningDayCopyWith<DailyListeningDay> get copyWith => _$DailyListeningDayCopyWithImpl<DailyListeningDay>(this as DailyListeningDay, _$identity);

  /// Serializes this DailyListeningDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyListeningDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyListeningDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.listenedSeconds, _this.listenedSeconds) || other.listenedSeconds == _this.listenedSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyListeningDay;
  return Object.hash(runtimeType,_this.date,_this.listenedSeconds);
}

@override
String toString() {
  final _this = this as DailyListeningDay;
  return 'DailyListeningDay(date: ${_this.date}, listenedSeconds: ${_this.listenedSeconds})';
}


}

/// @nodoc
abstract mixin class $DailyListeningDayCopyWith<$Res>  {
  factory $DailyListeningDayCopyWith(DailyListeningDay value, $Res Function(DailyListeningDay) _then) = _$DailyListeningDayCopyWithImpl;
@useResult
$Res call({
 String date, double listenedSeconds
});




}
/// @nodoc
class _$DailyListeningDayCopyWithImpl<$Res>
    implements $DailyListeningDayCopyWith<$Res> {
  _$DailyListeningDayCopyWithImpl(this._self, this._then);

  final DailyListeningDay _self;
  final $Res Function(DailyListeningDay) _then;

/// Create a copy of DailyListeningDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? listenedSeconds = null,}) {
  return _then(DailyListeningDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,listenedSeconds: null == listenedSeconds ? _self.listenedSeconds : listenedSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyListeningDay].
extension DailyListeningDayPatterns on DailyListeningDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyListeningDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyListeningDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyListeningDay value)  $default,){
final _that = this;
switch (_that) {
case _DailyListeningDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyListeningDay value)?  $default,){
final _that = this;
switch (_that) {
case _DailyListeningDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  double listenedSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyListeningDay() when $default != null:
return $default(_that.date,_that.listenedSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  double listenedSeconds)  $default,) {final _that = this;
switch (_that) {
case _DailyListeningDay():
return $default(_that.date,_that.listenedSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  double listenedSeconds)?  $default,) {final _that = this;
switch (_that) {
case _DailyListeningDay() when $default != null:
return $default(_that.date,_that.listenedSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyListeningDay implements DailyListeningDay {
  const _DailyListeningDay({required this.date, this.listenedSeconds = 0});
  factory _DailyListeningDay.fromJson(Map<String, dynamic> json) => _$DailyListeningDayFromJson(json);

@override final  String date;
@override@JsonKey() final  double listenedSeconds;

/// Create a copy of DailyListeningDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyListeningDayCopyWith<_DailyListeningDay> get copyWith => __$DailyListeningDayCopyWithImpl<_DailyListeningDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyListeningDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyListeningDay&&(identical(other.date, date) || other.date == date)&&(identical(other.listenedSeconds, listenedSeconds) || other.listenedSeconds == listenedSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,listenedSeconds);
}

@override
String toString() {
    return 'DailyListeningDay(date: $date, listenedSeconds: $listenedSeconds)';
}


}

/// @nodoc
abstract mixin class _$DailyListeningDayCopyWith<$Res> implements $DailyListeningDayCopyWith<$Res> {
  factory _$DailyListeningDayCopyWith(_DailyListeningDay value, $Res Function(_DailyListeningDay) _then) = __$DailyListeningDayCopyWithImpl;
@override @useResult
$Res call({
 String date, double listenedSeconds
});




}
/// @nodoc
class __$DailyListeningDayCopyWithImpl<$Res>
    implements _$DailyListeningDayCopyWith<$Res> {
  __$DailyListeningDayCopyWithImpl(this._self, this._then);

  final _DailyListeningDay _self;
  final $Res Function(_DailyListeningDay) _then;

/// Create a copy of DailyListeningDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? listenedSeconds = null,}) {
  return _then(_DailyListeningDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,listenedSeconds: null == listenedSeconds ? _self.listenedSeconds : listenedSeconds // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$DailyListeningRange {

 String get range; String get fromDate; String get toDate; String? get timezone; int? get utcOffsetSeconds; List<DailyListeningDay> get days;
/// Create a copy of DailyListeningRange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyListeningRangeCopyWith<DailyListeningRange> get copyWith => _$DailyListeningRangeCopyWithImpl<DailyListeningRange>(this as DailyListeningRange, _$identity);

  /// Serializes this DailyListeningRange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyListeningRange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyListeningRange&&(identical(other.range, _this.range) || other.range == _this.range)&&(identical(other.fromDate, _this.fromDate) || other.fromDate == _this.fromDate)&&(identical(other.toDate, _this.toDate) || other.toDate == _this.toDate)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.utcOffsetSeconds, _this.utcOffsetSeconds) || other.utcOffsetSeconds == _this.utcOffsetSeconds)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyListeningRange;
  return Object.hash(runtimeType,_this.range,_this.fromDate,_this.toDate,_this.timezone,_this.utcOffsetSeconds,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as DailyListeningRange;
  return 'DailyListeningRange(range: ${_this.range}, fromDate: ${_this.fromDate}, toDate: ${_this.toDate}, timezone: ${_this.timezone}, utcOffsetSeconds: ${_this.utcOffsetSeconds}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $DailyListeningRangeCopyWith<$Res>  {
  factory $DailyListeningRangeCopyWith(DailyListeningRange value, $Res Function(DailyListeningRange) _then) = _$DailyListeningRangeCopyWithImpl;
@useResult
$Res call({
 String range, String fromDate, String toDate, String? timezone, int? utcOffsetSeconds, List<DailyListeningDay> days
});




}
/// @nodoc
class _$DailyListeningRangeCopyWithImpl<$Res>
    implements $DailyListeningRangeCopyWith<$Res> {
  _$DailyListeningRangeCopyWithImpl(this._self, this._then);

  final DailyListeningRange _self;
  final $Res Function(DailyListeningRange) _then;

/// Create a copy of DailyListeningRange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? range = null,Object? fromDate = null,Object? toDate = null,Object? timezone = freezed,Object? utcOffsetSeconds = freezed,Object? days = null,}) {
  return _then(DailyListeningRange(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as String,fromDate: null == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as String,toDate: null == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as String,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,utcOffsetSeconds: freezed == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DailyListeningDay>,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyListeningRange].
extension DailyListeningRangePatterns on DailyListeningRange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyListeningRange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyListeningRange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyListeningRange value)  $default,){
final _that = this;
switch (_that) {
case _DailyListeningRange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyListeningRange value)?  $default,){
final _that = this;
switch (_that) {
case _DailyListeningRange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String range,  String fromDate,  String toDate,  String? timezone,  int? utcOffsetSeconds,  List<DailyListeningDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyListeningRange() when $default != null:
return $default(_that.range,_that.fromDate,_that.toDate,_that.timezone,_that.utcOffsetSeconds,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String range,  String fromDate,  String toDate,  String? timezone,  int? utcOffsetSeconds,  List<DailyListeningDay> days)  $default,) {final _that = this;
switch (_that) {
case _DailyListeningRange():
return $default(_that.range,_that.fromDate,_that.toDate,_that.timezone,_that.utcOffsetSeconds,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String range,  String fromDate,  String toDate,  String? timezone,  int? utcOffsetSeconds,  List<DailyListeningDay> days)?  $default,) {final _that = this;
switch (_that) {
case _DailyListeningRange() when $default != null:
return $default(_that.range,_that.fromDate,_that.toDate,_that.timezone,_that.utcOffsetSeconds,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyListeningRange implements DailyListeningRange {
  const _DailyListeningRange({required this.range, required this.fromDate, required this.toDate, this.timezone, this.utcOffsetSeconds,  List<DailyListeningDay> days = const <DailyListeningDay>[]}): _days = days;
  factory _DailyListeningRange.fromJson(Map<String, dynamic> json) => _$DailyListeningRangeFromJson(json);

@override final  String range;
@override final  String fromDate;
@override final  String toDate;
@override final  String? timezone;
@override final  int? utcOffsetSeconds;
 final  List<DailyListeningDay> _days;
@override@JsonKey() List<DailyListeningDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of DailyListeningRange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyListeningRangeCopyWith<_DailyListeningRange> get copyWith => __$DailyListeningRangeCopyWithImpl<_DailyListeningRange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyListeningRangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyListeningRange&&(identical(other.range, range) || other.range == range)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.utcOffsetSeconds, utcOffsetSeconds) || other.utcOffsetSeconds == utcOffsetSeconds)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,range,fromDate,toDate,timezone,utcOffsetSeconds,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'DailyListeningRange(range: $range, fromDate: $fromDate, toDate: $toDate, timezone: $timezone, utcOffsetSeconds: $utcOffsetSeconds, days: $days)';
}


}

/// @nodoc
abstract mixin class _$DailyListeningRangeCopyWith<$Res> implements $DailyListeningRangeCopyWith<$Res> {
  factory _$DailyListeningRangeCopyWith(_DailyListeningRange value, $Res Function(_DailyListeningRange) _then) = __$DailyListeningRangeCopyWithImpl;
@override @useResult
$Res call({
 String range, String fromDate, String toDate, String? timezone, int? utcOffsetSeconds, List<DailyListeningDay> days
});




}
/// @nodoc
class __$DailyListeningRangeCopyWithImpl<$Res>
    implements _$DailyListeningRangeCopyWith<$Res> {
  __$DailyListeningRangeCopyWithImpl(this._self, this._then);

  final _DailyListeningRange _self;
  final $Res Function(_DailyListeningRange) _then;

/// Create a copy of DailyListeningRange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = null,Object? fromDate = null,Object? toDate = null,Object? timezone = freezed,Object? utcOffsetSeconds = freezed,Object? days = null,}) {
  return _then(_DailyListeningRange(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as String,fromDate: null == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as String,toDate: null == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as String,timezone: freezed == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String?,utcOffsetSeconds: freezed == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int?,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DailyListeningDay>,
  ));
}


}

// dart format on
