// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_companion_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkCharacter {

 String get id; String get name; List<String> get aliases; String? get role; int? get revealChapter; String? get description;
/// Create a copy of WorkCharacter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkCharacterCopyWith<WorkCharacter> get copyWith => _$WorkCharacterCopyWithImpl<WorkCharacter>(this as WorkCharacter, _$identity);

  /// Serializes this WorkCharacter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkCharacter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkCharacter&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.aliases, _this.aliases)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.revealChapter, _this.revealChapter) || other.revealChapter == _this.revealChapter)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkCharacter;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.aliases),_this.role,_this.revealChapter,_this.description);
}

@override
String toString() {
  final _this = this as WorkCharacter;
  return 'WorkCharacter(id: ${_this.id}, name: ${_this.name}, aliases: ${_this.aliases}, role: ${_this.role}, revealChapter: ${_this.revealChapter}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $WorkCharacterCopyWith<$Res>  {
  factory $WorkCharacterCopyWith(WorkCharacter value, $Res Function(WorkCharacter) _then) = _$WorkCharacterCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> aliases, String? role, int? revealChapter, String? description
});




}
/// @nodoc
class _$WorkCharacterCopyWithImpl<$Res>
    implements $WorkCharacterCopyWith<$Res> {
  _$WorkCharacterCopyWithImpl(this._self, this._then);

  final WorkCharacter _self;
  final $Res Function(WorkCharacter) _then;

/// Create a copy of WorkCharacter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? role = freezed,Object? revealChapter = freezed,Object? description = freezed,}) {
  return _then(WorkCharacter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,revealChapter: freezed == revealChapter ? _self.revealChapter : revealChapter // ignore: cast_nullable_to_non_nullable
as int?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkCharacter].
extension WorkCharacterPatterns on WorkCharacter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkCharacter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkCharacter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkCharacter value)  $default,){
final _that = this;
switch (_that) {
case _WorkCharacter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkCharacter value)?  $default,){
final _that = this;
switch (_that) {
case _WorkCharacter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> aliases,  String? role,  int? revealChapter,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkCharacter() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.revealChapter,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> aliases,  String? role,  int? revealChapter,  String? description)  $default,) {final _that = this;
switch (_that) {
case _WorkCharacter():
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.revealChapter,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> aliases,  String? role,  int? revealChapter,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _WorkCharacter() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.role,_that.revealChapter,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkCharacter implements WorkCharacter {
  const _WorkCharacter({required this.id, required this.name,  List<String> aliases = const <String>[], this.role, this.revealChapter, this.description}): _aliases = aliases;
  factory _WorkCharacter.fromJson(Map<String, dynamic> json) => _$WorkCharacterFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _aliases;
@override@JsonKey() List<String> get aliases {
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aliases);
}

@override final  String? role;
@override final  int? revealChapter;
@override final  String? description;

/// Create a copy of WorkCharacter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkCharacterCopyWith<_WorkCharacter> get copyWith => __$WorkCharacterCopyWithImpl<_WorkCharacter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkCharacterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkCharacter&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.aliases, _aliases)&&(identical(other.role, role) || other.role == role)&&(identical(other.revealChapter, revealChapter) || other.revealChapter == revealChapter)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_aliases),role,revealChapter,description);
}

@override
String toString() {
    return 'WorkCharacter(id: $id, name: $name, aliases: $aliases, role: $role, revealChapter: $revealChapter, description: $description)';
}


}

/// @nodoc
abstract mixin class _$WorkCharacterCopyWith<$Res> implements $WorkCharacterCopyWith<$Res> {
  factory _$WorkCharacterCopyWith(_WorkCharacter value, $Res Function(_WorkCharacter) _then) = __$WorkCharacterCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> aliases, String? role, int? revealChapter, String? description
});




}
/// @nodoc
class __$WorkCharacterCopyWithImpl<$Res>
    implements _$WorkCharacterCopyWith<$Res> {
  __$WorkCharacterCopyWithImpl(this._self, this._then);

  final _WorkCharacter _self;
  final $Res Function(_WorkCharacter) _then;

/// Create a copy of WorkCharacter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? role = freezed,Object? revealChapter = freezed,Object? description = freezed,}) {
  return _then(_WorkCharacter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,revealChapter: freezed == revealChapter ? _self.revealChapter : revealChapter // ignore: cast_nullable_to_non_nullable
as int?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WorkRecap {

 String get text; int? get throughChapter; String? get scope;
/// Create a copy of WorkRecap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkRecapCopyWith<WorkRecap> get copyWith => _$WorkRecapCopyWithImpl<WorkRecap>(this as WorkRecap, _$identity);

  /// Serializes this WorkRecap to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkRecap;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkRecap&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.throughChapter, _this.throughChapter) || other.throughChapter == _this.throughChapter)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkRecap;
  return Object.hash(runtimeType,_this.text,_this.throughChapter,_this.scope);
}

@override
String toString() {
  final _this = this as WorkRecap;
  return 'WorkRecap(text: ${_this.text}, throughChapter: ${_this.throughChapter}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $WorkRecapCopyWith<$Res>  {
  factory $WorkRecapCopyWith(WorkRecap value, $Res Function(WorkRecap) _then) = _$WorkRecapCopyWithImpl;
@useResult
$Res call({
 String text, int? throughChapter, String? scope
});




}
/// @nodoc
class _$WorkRecapCopyWithImpl<$Res>
    implements $WorkRecapCopyWith<$Res> {
  _$WorkRecapCopyWithImpl(this._self, this._then);

  final WorkRecap _self;
  final $Res Function(WorkRecap) _then;

/// Create a copy of WorkRecap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? throughChapter = freezed,Object? scope = freezed,}) {
  return _then(WorkRecap(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,throughChapter: freezed == throughChapter ? _self.throughChapter : throughChapter // ignore: cast_nullable_to_non_nullable
as int?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkRecap].
extension WorkRecapPatterns on WorkRecap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkRecap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkRecap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkRecap value)  $default,){
final _that = this;
switch (_that) {
case _WorkRecap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkRecap value)?  $default,){
final _that = this;
switch (_that) {
case _WorkRecap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  int? throughChapter,  String? scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkRecap() when $default != null:
return $default(_that.text,_that.throughChapter,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  int? throughChapter,  String? scope)  $default,) {final _that = this;
switch (_that) {
case _WorkRecap():
return $default(_that.text,_that.throughChapter,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  int? throughChapter,  String? scope)?  $default,) {final _that = this;
switch (_that) {
case _WorkRecap() when $default != null:
return $default(_that.text,_that.throughChapter,_that.scope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkRecap implements WorkRecap {
  const _WorkRecap({required this.text, this.throughChapter, this.scope});
  factory _WorkRecap.fromJson(Map<String, dynamic> json) => _$WorkRecapFromJson(json);

@override final  String text;
@override final  int? throughChapter;
@override final  String? scope;

/// Create a copy of WorkRecap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkRecapCopyWith<_WorkRecap> get copyWith => __$WorkRecapCopyWithImpl<_WorkRecap>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkRecapToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkRecap&&(identical(other.text, text) || other.text == text)&&(identical(other.throughChapter, throughChapter) || other.throughChapter == throughChapter)&&(identical(other.scope, scope) || other.scope == scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,throughChapter,scope);
}

@override
String toString() {
    return 'WorkRecap(text: $text, throughChapter: $throughChapter, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$WorkRecapCopyWith<$Res> implements $WorkRecapCopyWith<$Res> {
  factory _$WorkRecapCopyWith(_WorkRecap value, $Res Function(_WorkRecap) _then) = __$WorkRecapCopyWithImpl;
@override @useResult
$Res call({
 String text, int? throughChapter, String? scope
});




}
/// @nodoc
class __$WorkRecapCopyWithImpl<$Res>
    implements _$WorkRecapCopyWith<$Res> {
  __$WorkRecapCopyWithImpl(this._self, this._then);

  final _WorkRecap _self;
  final $Res Function(_WorkRecap) _then;

/// Create a copy of WorkRecap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? throughChapter = freezed,Object? scope = freezed,}) {
  return _then(_WorkRecap(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,throughChapter: freezed == throughChapter ? _self.throughChapter : throughChapter // ignore: cast_nullable_to_non_nullable
as int?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WorkRecapSummary {

 String? get inShort; String? get ending;
/// Create a copy of WorkRecapSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkRecapSummaryCopyWith<WorkRecapSummary> get copyWith => _$WorkRecapSummaryCopyWithImpl<WorkRecapSummary>(this as WorkRecapSummary, _$identity);

  /// Serializes this WorkRecapSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkRecapSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkRecapSummary&&(identical(other.inShort, _this.inShort) || other.inShort == _this.inShort)&&(identical(other.ending, _this.ending) || other.ending == _this.ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkRecapSummary;
  return Object.hash(runtimeType,_this.inShort,_this.ending);
}

@override
String toString() {
  final _this = this as WorkRecapSummary;
  return 'WorkRecapSummary(inShort: ${_this.inShort}, ending: ${_this.ending})';
}


}

/// @nodoc
abstract mixin class $WorkRecapSummaryCopyWith<$Res>  {
  factory $WorkRecapSummaryCopyWith(WorkRecapSummary value, $Res Function(WorkRecapSummary) _then) = _$WorkRecapSummaryCopyWithImpl;
@useResult
$Res call({
 String? inShort, String? ending
});




}
/// @nodoc
class _$WorkRecapSummaryCopyWithImpl<$Res>
    implements $WorkRecapSummaryCopyWith<$Res> {
  _$WorkRecapSummaryCopyWithImpl(this._self, this._then);

  final WorkRecapSummary _self;
  final $Res Function(WorkRecapSummary) _then;

/// Create a copy of WorkRecapSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inShort = freezed,Object? ending = freezed,}) {
  return _then(WorkRecapSummary(
inShort: freezed == inShort ? _self.inShort : inShort // ignore: cast_nullable_to_non_nullable
as String?,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkRecapSummary].
extension WorkRecapSummaryPatterns on WorkRecapSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkRecapSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkRecapSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkRecapSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkRecapSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkRecapSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkRecapSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? inShort,  String? ending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkRecapSummary() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? inShort,  String? ending)  $default,) {final _that = this;
switch (_that) {
case _WorkRecapSummary():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? inShort,  String? ending)?  $default,) {final _that = this;
switch (_that) {
case _WorkRecapSummary() when $default != null:
return $default(_that.inShort,_that.ending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkRecapSummary implements WorkRecapSummary {
  const _WorkRecapSummary({this.inShort, this.ending});
  factory _WorkRecapSummary.fromJson(Map<String, dynamic> json) => _$WorkRecapSummaryFromJson(json);

@override final  String? inShort;
@override final  String? ending;

/// Create a copy of WorkRecapSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkRecapSummaryCopyWith<_WorkRecapSummary> get copyWith => __$WorkRecapSummaryCopyWithImpl<_WorkRecapSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkRecapSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkRecapSummary&&(identical(other.inShort, inShort) || other.inShort == inShort)&&(identical(other.ending, ending) || other.ending == ending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inShort,ending);
}

@override
String toString() {
    return 'WorkRecapSummary(inShort: $inShort, ending: $ending)';
}


}

/// @nodoc
abstract mixin class _$WorkRecapSummaryCopyWith<$Res> implements $WorkRecapSummaryCopyWith<$Res> {
  factory _$WorkRecapSummaryCopyWith(_WorkRecapSummary value, $Res Function(_WorkRecapSummary) _then) = __$WorkRecapSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? inShort, String? ending
});




}
/// @nodoc
class __$WorkRecapSummaryCopyWithImpl<$Res>
    implements _$WorkRecapSummaryCopyWith<$Res> {
  __$WorkRecapSummaryCopyWithImpl(this._self, this._then);

  final _WorkRecapSummary _self;
  final $Res Function(_WorkRecapSummary) _then;

/// Create a copy of WorkRecapSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inShort = freezed,Object? ending = freezed,}) {
  return _then(_WorkRecapSummary(
inShort: freezed == inShort ? _self.inShort : inShort // ignore: cast_nullable_to_non_nullable
as String?,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AlternateRecording {

 String get itemId; String get title; String? get narrator; double? get durationSeconds; CoverAsset? get cover; bool? get isAbridged;
/// Create a copy of AlternateRecording
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlternateRecordingCopyWith<AlternateRecording> get copyWith => _$AlternateRecordingCopyWithImpl<AlternateRecording>(this as AlternateRecording, _$identity);

  /// Serializes this AlternateRecording to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlternateRecording;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlternateRecording&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.narrator, _this.narrator) || other.narrator == _this.narrator)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.isAbridged, _this.isAbridged) || other.isAbridged == _this.isAbridged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlternateRecording;
  return Object.hash(runtimeType,_this.itemId,_this.title,_this.narrator,_this.durationSeconds,_this.cover,_this.isAbridged);
}

@override
String toString() {
  final _this = this as AlternateRecording;
  return 'AlternateRecording(itemId: ${_this.itemId}, title: ${_this.title}, narrator: ${_this.narrator}, durationSeconds: ${_this.durationSeconds}, cover: ${_this.cover}, isAbridged: ${_this.isAbridged})';
}


}

/// @nodoc
abstract mixin class $AlternateRecordingCopyWith<$Res>  {
  factory $AlternateRecordingCopyWith(AlternateRecording value, $Res Function(AlternateRecording) _then) = _$AlternateRecordingCopyWithImpl;
@useResult
$Res call({
 String itemId, String title, String? narrator, double? durationSeconds, CoverAsset? cover, bool? isAbridged
});


$CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class _$AlternateRecordingCopyWithImpl<$Res>
    implements $AlternateRecordingCopyWith<$Res> {
  _$AlternateRecordingCopyWithImpl(this._self, this._then);

  final AlternateRecording _self;
  final $Res Function(AlternateRecording) _then;

/// Create a copy of AlternateRecording
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? title = null,Object? narrator = freezed,Object? durationSeconds = freezed,Object? cover = freezed,Object? isAbridged = freezed,}) {
  return _then(AlternateRecording(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,isAbridged: freezed == isAbridged ? _self.isAbridged : isAbridged // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of AlternateRecording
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
}
}


/// Adds pattern-matching-related methods to [AlternateRecording].
extension AlternateRecordingPatterns on AlternateRecording {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlternateRecording value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlternateRecording() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlternateRecording value)  $default,){
final _that = this;
switch (_that) {
case _AlternateRecording():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlternateRecording value)?  $default,){
final _that = this;
switch (_that) {
case _AlternateRecording() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String title,  String? narrator,  double? durationSeconds,  CoverAsset? cover,  bool? isAbridged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlternateRecording() when $default != null:
return $default(_that.itemId,_that.title,_that.narrator,_that.durationSeconds,_that.cover,_that.isAbridged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String title,  String? narrator,  double? durationSeconds,  CoverAsset? cover,  bool? isAbridged)  $default,) {final _that = this;
switch (_that) {
case _AlternateRecording():
return $default(_that.itemId,_that.title,_that.narrator,_that.durationSeconds,_that.cover,_that.isAbridged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String title,  String? narrator,  double? durationSeconds,  CoverAsset? cover,  bool? isAbridged)?  $default,) {final _that = this;
switch (_that) {
case _AlternateRecording() when $default != null:
return $default(_that.itemId,_that.title,_that.narrator,_that.durationSeconds,_that.cover,_that.isAbridged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlternateRecording implements AlternateRecording {
  const _AlternateRecording({required this.itemId, required this.title, this.narrator, this.durationSeconds, this.cover, this.isAbridged});
  factory _AlternateRecording.fromJson(Map<String, dynamic> json) => _$AlternateRecordingFromJson(json);

@override final  String itemId;
@override final  String title;
@override final  String? narrator;
@override final  double? durationSeconds;
@override final  CoverAsset? cover;
@override final  bool? isAbridged;

/// Create a copy of AlternateRecording
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlternateRecordingCopyWith<_AlternateRecording> get copyWith => __$AlternateRecordingCopyWithImpl<_AlternateRecording>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlternateRecordingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlternateRecording&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.narrator, narrator) || other.narrator == narrator)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.isAbridged, isAbridged) || other.isAbridged == isAbridged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,title,narrator,durationSeconds,cover,isAbridged);
}

@override
String toString() {
    return 'AlternateRecording(itemId: $itemId, title: $title, narrator: $narrator, durationSeconds: $durationSeconds, cover: $cover, isAbridged: $isAbridged)';
}


}

/// @nodoc
abstract mixin class _$AlternateRecordingCopyWith<$Res> implements $AlternateRecordingCopyWith<$Res> {
  factory _$AlternateRecordingCopyWith(_AlternateRecording value, $Res Function(_AlternateRecording) _then) = __$AlternateRecordingCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String title, String? narrator, double? durationSeconds, CoverAsset? cover, bool? isAbridged
});


@override $CoverAssetCopyWith<$Res>? get cover;

}
/// @nodoc
class __$AlternateRecordingCopyWithImpl<$Res>
    implements _$AlternateRecordingCopyWith<$Res> {
  __$AlternateRecordingCopyWithImpl(this._self, this._then);

  final _AlternateRecording _self;
  final $Res Function(_AlternateRecording) _then;

/// Create a copy of AlternateRecording
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? title = null,Object? narrator = freezed,Object? durationSeconds = freezed,Object? cover = freezed,Object? isAbridged = freezed,}) {
  return _then(_AlternateRecording(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,narrator: freezed == narrator ? _self.narrator : narrator // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,isAbridged: freezed == isAbridged ? _self.isAbridged : isAbridged // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of AlternateRecording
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
}
}


/// @nodoc
mixin _$WorkCompanionMetadata {

 bool get matched; String? get workId; String? get title; String? get description; CoverAsset? get cover; String? get generatedDescription; String? get communityDescription; String? get communityDescriptionLicense; List<WorkCharacter> get characters; List<WorkRecap> get recaps; WorkRecapSummary? get recapSummary; List<WorkCompanionMetadata> get previousWorks; List<AlternateRecording> get alternateRecordings; String? get sourceUrl; String? get attributionCredit; String? get attributionLicense; String? get attributionLicenseUrl; bool get generatedCharacters; bool get generatedRecaps; bool get generatedRecapSummary;
/// Create a copy of WorkCompanionMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkCompanionMetadataCopyWith<WorkCompanionMetadata> get copyWith => _$WorkCompanionMetadataCopyWithImpl<WorkCompanionMetadata>(this as WorkCompanionMetadata, _$identity);

  /// Serializes this WorkCompanionMetadata to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkCompanionMetadata;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkCompanionMetadata&&(identical(other.matched, _this.matched) || other.matched == _this.matched)&&(identical(other.workId, _this.workId) || other.workId == _this.workId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.generatedDescription, _this.generatedDescription) || other.generatedDescription == _this.generatedDescription)&&(identical(other.communityDescription, _this.communityDescription) || other.communityDescription == _this.communityDescription)&&(identical(other.communityDescriptionLicense, _this.communityDescriptionLicense) || other.communityDescriptionLicense == _this.communityDescriptionLicense)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&const DeepCollectionEquality().equals(other.recaps, _this.recaps)&&(identical(other.recapSummary, _this.recapSummary) || other.recapSummary == _this.recapSummary)&&const DeepCollectionEquality().equals(other.previousWorks, _this.previousWorks)&&const DeepCollectionEquality().equals(other.alternateRecordings, _this.alternateRecordings)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.attributionCredit, _this.attributionCredit) || other.attributionCredit == _this.attributionCredit)&&(identical(other.attributionLicense, _this.attributionLicense) || other.attributionLicense == _this.attributionLicense)&&(identical(other.attributionLicenseUrl, _this.attributionLicenseUrl) || other.attributionLicenseUrl == _this.attributionLicenseUrl)&&(identical(other.generatedCharacters, _this.generatedCharacters) || other.generatedCharacters == _this.generatedCharacters)&&(identical(other.generatedRecaps, _this.generatedRecaps) || other.generatedRecaps == _this.generatedRecaps)&&(identical(other.generatedRecapSummary, _this.generatedRecapSummary) || other.generatedRecapSummary == _this.generatedRecapSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkCompanionMetadata;
  return Object.hashAll([runtimeType,_this.matched,_this.workId,_this.title,_this.description,_this.cover,_this.generatedDescription,_this.communityDescription,_this.communityDescriptionLicense,const DeepCollectionEquality().hash(_this.characters),const DeepCollectionEquality().hash(_this.recaps),_this.recapSummary,const DeepCollectionEquality().hash(_this.previousWorks),const DeepCollectionEquality().hash(_this.alternateRecordings),_this.sourceUrl,_this.attributionCredit,_this.attributionLicense,_this.attributionLicenseUrl,_this.generatedCharacters,_this.generatedRecaps,_this.generatedRecapSummary]);
}

@override
String toString() {
  final _this = this as WorkCompanionMetadata;
  return 'WorkCompanionMetadata(matched: ${_this.matched}, workId: ${_this.workId}, title: ${_this.title}, description: ${_this.description}, cover: ${_this.cover}, generatedDescription: ${_this.generatedDescription}, communityDescription: ${_this.communityDescription}, communityDescriptionLicense: ${_this.communityDescriptionLicense}, characters: ${_this.characters}, recaps: ${_this.recaps}, recapSummary: ${_this.recapSummary}, previousWorks: ${_this.previousWorks}, alternateRecordings: ${_this.alternateRecordings}, sourceUrl: ${_this.sourceUrl}, attributionCredit: ${_this.attributionCredit}, attributionLicense: ${_this.attributionLicense}, attributionLicenseUrl: ${_this.attributionLicenseUrl}, generatedCharacters: ${_this.generatedCharacters}, generatedRecaps: ${_this.generatedRecaps}, generatedRecapSummary: ${_this.generatedRecapSummary})';
}


}

/// @nodoc
abstract mixin class $WorkCompanionMetadataCopyWith<$Res>  {
  factory $WorkCompanionMetadataCopyWith(WorkCompanionMetadata value, $Res Function(WorkCompanionMetadata) _then) = _$WorkCompanionMetadataCopyWithImpl;
@useResult
$Res call({
 bool matched, String? workId, String? title, String? description, CoverAsset? cover, String? generatedDescription, String? communityDescription, String? communityDescriptionLicense, List<WorkCharacter> characters, List<WorkRecap> recaps, WorkRecapSummary? recapSummary, List<WorkCompanionMetadata> previousWorks, List<AlternateRecording> alternateRecordings, String? sourceUrl, String? attributionCredit, String? attributionLicense, String? attributionLicenseUrl, bool generatedCharacters, bool generatedRecaps, bool generatedRecapSummary
});


$CoverAssetCopyWith<$Res>? get cover;$WorkRecapSummaryCopyWith<$Res>? get recapSummary;

}
/// @nodoc
class _$WorkCompanionMetadataCopyWithImpl<$Res>
    implements $WorkCompanionMetadataCopyWith<$Res> {
  _$WorkCompanionMetadataCopyWithImpl(this._self, this._then);

  final WorkCompanionMetadata _self;
  final $Res Function(WorkCompanionMetadata) _then;

/// Create a copy of WorkCompanionMetadata
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? matched = null,Object? workId = freezed,Object? title = freezed,Object? description = freezed,Object? cover = freezed,Object? generatedDescription = freezed,Object? communityDescription = freezed,Object? communityDescriptionLicense = freezed,Object? characters = null,Object? recaps = null,Object? recapSummary = freezed,Object? previousWorks = null,Object? alternateRecordings = null,Object? sourceUrl = freezed,Object? attributionCredit = freezed,Object? attributionLicense = freezed,Object? attributionLicenseUrl = freezed,Object? generatedCharacters = null,Object? generatedRecaps = null,Object? generatedRecapSummary = null,}) {
  return _then(WorkCompanionMetadata(
matched: null == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool,workId: freezed == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,generatedDescription: freezed == generatedDescription ? _self.generatedDescription : generatedDescription // ignore: cast_nullable_to_non_nullable
as String?,communityDescription: freezed == communityDescription ? _self.communityDescription : communityDescription // ignore: cast_nullable_to_non_nullable
as String?,communityDescriptionLicense: freezed == communityDescriptionLicense ? _self.communityDescriptionLicense : communityDescriptionLicense // ignore: cast_nullable_to_non_nullable
as String?,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<WorkCharacter>,recaps: null == recaps ? _self.recaps : recaps // ignore: cast_nullable_to_non_nullable
as List<WorkRecap>,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as WorkRecapSummary?,previousWorks: null == previousWorks ? _self.previousWorks : previousWorks // ignore: cast_nullable_to_non_nullable
as List<WorkCompanionMetadata>,alternateRecordings: null == alternateRecordings ? _self.alternateRecordings : alternateRecordings // ignore: cast_nullable_to_non_nullable
as List<AlternateRecording>,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,attributionCredit: freezed == attributionCredit ? _self.attributionCredit : attributionCredit // ignore: cast_nullable_to_non_nullable
as String?,attributionLicense: freezed == attributionLicense ? _self.attributionLicense : attributionLicense // ignore: cast_nullable_to_non_nullable
as String?,attributionLicenseUrl: freezed == attributionLicenseUrl ? _self.attributionLicenseUrl : attributionLicenseUrl // ignore: cast_nullable_to_non_nullable
as String?,generatedCharacters: null == generatedCharacters ? _self.generatedCharacters : generatedCharacters // ignore: cast_nullable_to_non_nullable
as bool,generatedRecaps: null == generatedRecaps ? _self.generatedRecaps : generatedRecaps // ignore: cast_nullable_to_non_nullable
as bool,generatedRecapSummary: null == generatedRecapSummary ? _self.generatedRecapSummary : generatedRecapSummary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WorkCompanionMetadata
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
}/// Create a copy of WorkCompanionMetadata
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkRecapSummaryCopyWith<$Res>? get recapSummary {
    if (_self.recapSummary == null) {
    return null;
  }

  return $WorkRecapSummaryCopyWith<$Res>(_self.recapSummary!, (value) {
    return _then(_self.copyWith(recapSummary: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkCompanionMetadata].
extension WorkCompanionMetadataPatterns on WorkCompanionMetadata {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkCompanionMetadata value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkCompanionMetadata() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkCompanionMetadata value)  $default,){
final _that = this;
switch (_that) {
case _WorkCompanionMetadata():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkCompanionMetadata value)?  $default,){
final _that = this;
switch (_that) {
case _WorkCompanionMetadata() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool matched,  String? workId,  String? title,  String? description,  CoverAsset? cover,  String? generatedDescription,  String? communityDescription,  String? communityDescriptionLicense,  List<WorkCharacter> characters,  List<WorkRecap> recaps,  WorkRecapSummary? recapSummary,  List<WorkCompanionMetadata> previousWorks,  List<AlternateRecording> alternateRecordings,  String? sourceUrl,  String? attributionCredit,  String? attributionLicense,  String? attributionLicenseUrl,  bool generatedCharacters,  bool generatedRecaps,  bool generatedRecapSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkCompanionMetadata() when $default != null:
return $default(_that.matched,_that.workId,_that.title,_that.description,_that.cover,_that.generatedDescription,_that.communityDescription,_that.communityDescriptionLicense,_that.characters,_that.recaps,_that.recapSummary,_that.previousWorks,_that.alternateRecordings,_that.sourceUrl,_that.attributionCredit,_that.attributionLicense,_that.attributionLicenseUrl,_that.generatedCharacters,_that.generatedRecaps,_that.generatedRecapSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool matched,  String? workId,  String? title,  String? description,  CoverAsset? cover,  String? generatedDescription,  String? communityDescription,  String? communityDescriptionLicense,  List<WorkCharacter> characters,  List<WorkRecap> recaps,  WorkRecapSummary? recapSummary,  List<WorkCompanionMetadata> previousWorks,  List<AlternateRecording> alternateRecordings,  String? sourceUrl,  String? attributionCredit,  String? attributionLicense,  String? attributionLicenseUrl,  bool generatedCharacters,  bool generatedRecaps,  bool generatedRecapSummary)  $default,) {final _that = this;
switch (_that) {
case _WorkCompanionMetadata():
return $default(_that.matched,_that.workId,_that.title,_that.description,_that.cover,_that.generatedDescription,_that.communityDescription,_that.communityDescriptionLicense,_that.characters,_that.recaps,_that.recapSummary,_that.previousWorks,_that.alternateRecordings,_that.sourceUrl,_that.attributionCredit,_that.attributionLicense,_that.attributionLicenseUrl,_that.generatedCharacters,_that.generatedRecaps,_that.generatedRecapSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool matched,  String? workId,  String? title,  String? description,  CoverAsset? cover,  String? generatedDescription,  String? communityDescription,  String? communityDescriptionLicense,  List<WorkCharacter> characters,  List<WorkRecap> recaps,  WorkRecapSummary? recapSummary,  List<WorkCompanionMetadata> previousWorks,  List<AlternateRecording> alternateRecordings,  String? sourceUrl,  String? attributionCredit,  String? attributionLicense,  String? attributionLicenseUrl,  bool generatedCharacters,  bool generatedRecaps,  bool generatedRecapSummary)?  $default,) {final _that = this;
switch (_that) {
case _WorkCompanionMetadata() when $default != null:
return $default(_that.matched,_that.workId,_that.title,_that.description,_that.cover,_that.generatedDescription,_that.communityDescription,_that.communityDescriptionLicense,_that.characters,_that.recaps,_that.recapSummary,_that.previousWorks,_that.alternateRecordings,_that.sourceUrl,_that.attributionCredit,_that.attributionLicense,_that.attributionLicenseUrl,_that.generatedCharacters,_that.generatedRecaps,_that.generatedRecapSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkCompanionMetadata implements WorkCompanionMetadata {
  const _WorkCompanionMetadata({this.matched = false, this.workId, this.title, this.description, this.cover, this.generatedDescription, this.communityDescription, this.communityDescriptionLicense,  List<WorkCharacter> characters = const <WorkCharacter>[],  List<WorkRecap> recaps = const <WorkRecap>[], this.recapSummary,  List<WorkCompanionMetadata> previousWorks = const <WorkCompanionMetadata>[],  List<AlternateRecording> alternateRecordings = const <AlternateRecording>[], this.sourceUrl, this.attributionCredit, this.attributionLicense, this.attributionLicenseUrl, this.generatedCharacters = false, this.generatedRecaps = false, this.generatedRecapSummary = false}): _characters = characters,_recaps = recaps,_previousWorks = previousWorks,_alternateRecordings = alternateRecordings;
  factory _WorkCompanionMetadata.fromJson(Map<String, dynamic> json) => _$WorkCompanionMetadataFromJson(json);

@override@JsonKey() final  bool matched;
@override final  String? workId;
@override final  String? title;
@override final  String? description;
@override final  CoverAsset? cover;
@override final  String? generatedDescription;
@override final  String? communityDescription;
@override final  String? communityDescriptionLicense;
 final  List<WorkCharacter> _characters;
@override@JsonKey() List<WorkCharacter> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

 final  List<WorkRecap> _recaps;
@override@JsonKey() List<WorkRecap> get recaps {
  if (_recaps is EqualUnmodifiableListView) return _recaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recaps);
}

@override final  WorkRecapSummary? recapSummary;
 final  List<WorkCompanionMetadata> _previousWorks;
@override@JsonKey() List<WorkCompanionMetadata> get previousWorks {
  if (_previousWorks is EqualUnmodifiableListView) return _previousWorks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_previousWorks);
}

 final  List<AlternateRecording> _alternateRecordings;
@override@JsonKey() List<AlternateRecording> get alternateRecordings {
  if (_alternateRecordings is EqualUnmodifiableListView) return _alternateRecordings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alternateRecordings);
}

@override final  String? sourceUrl;
@override final  String? attributionCredit;
@override final  String? attributionLicense;
@override final  String? attributionLicenseUrl;
@override@JsonKey() final  bool generatedCharacters;
@override@JsonKey() final  bool generatedRecaps;
@override@JsonKey() final  bool generatedRecapSummary;

/// Create a copy of WorkCompanionMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkCompanionMetadataCopyWith<_WorkCompanionMetadata> get copyWith => __$WorkCompanionMetadataCopyWithImpl<_WorkCompanionMetadata>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkCompanionMetadataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkCompanionMetadata&&(identical(other.matched, matched) || other.matched == matched)&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.generatedDescription, generatedDescription) || other.generatedDescription == generatedDescription)&&(identical(other.communityDescription, communityDescription) || other.communityDescription == communityDescription)&&(identical(other.communityDescriptionLicense, communityDescriptionLicense) || other.communityDescriptionLicense == communityDescriptionLicense)&&const DeepCollectionEquality().equals(other.characters, _characters)&&const DeepCollectionEquality().equals(other.recaps, _recaps)&&(identical(other.recapSummary, recapSummary) || other.recapSummary == recapSummary)&&const DeepCollectionEquality().equals(other.previousWorks, _previousWorks)&&const DeepCollectionEquality().equals(other.alternateRecordings, _alternateRecordings)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.attributionCredit, attributionCredit) || other.attributionCredit == attributionCredit)&&(identical(other.attributionLicense, attributionLicense) || other.attributionLicense == attributionLicense)&&(identical(other.attributionLicenseUrl, attributionLicenseUrl) || other.attributionLicenseUrl == attributionLicenseUrl)&&(identical(other.generatedCharacters, generatedCharacters) || other.generatedCharacters == generatedCharacters)&&(identical(other.generatedRecaps, generatedRecaps) || other.generatedRecaps == generatedRecaps)&&(identical(other.generatedRecapSummary, generatedRecapSummary) || other.generatedRecapSummary == generatedRecapSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,matched,workId,title,description,cover,generatedDescription,communityDescription,communityDescriptionLicense,const DeepCollectionEquality().hash(_characters),const DeepCollectionEquality().hash(_recaps),recapSummary,const DeepCollectionEquality().hash(_previousWorks),const DeepCollectionEquality().hash(_alternateRecordings),sourceUrl,attributionCredit,attributionLicense,attributionLicenseUrl,generatedCharacters,generatedRecaps,generatedRecapSummary]);
}

@override
String toString() {
    return 'WorkCompanionMetadata(matched: $matched, workId: $workId, title: $title, description: $description, cover: $cover, generatedDescription: $generatedDescription, communityDescription: $communityDescription, communityDescriptionLicense: $communityDescriptionLicense, characters: $characters, recaps: $recaps, recapSummary: $recapSummary, previousWorks: $previousWorks, alternateRecordings: $alternateRecordings, sourceUrl: $sourceUrl, attributionCredit: $attributionCredit, attributionLicense: $attributionLicense, attributionLicenseUrl: $attributionLicenseUrl, generatedCharacters: $generatedCharacters, generatedRecaps: $generatedRecaps, generatedRecapSummary: $generatedRecapSummary)';
}


}

/// @nodoc
abstract mixin class _$WorkCompanionMetadataCopyWith<$Res> implements $WorkCompanionMetadataCopyWith<$Res> {
  factory _$WorkCompanionMetadataCopyWith(_WorkCompanionMetadata value, $Res Function(_WorkCompanionMetadata) _then) = __$WorkCompanionMetadataCopyWithImpl;
@override @useResult
$Res call({
 bool matched, String? workId, String? title, String? description, CoverAsset? cover, String? generatedDescription, String? communityDescription, String? communityDescriptionLicense, List<WorkCharacter> characters, List<WorkRecap> recaps, WorkRecapSummary? recapSummary, List<WorkCompanionMetadata> previousWorks, List<AlternateRecording> alternateRecordings, String? sourceUrl, String? attributionCredit, String? attributionLicense, String? attributionLicenseUrl, bool generatedCharacters, bool generatedRecaps, bool generatedRecapSummary
});


@override $CoverAssetCopyWith<$Res>? get cover;@override $WorkRecapSummaryCopyWith<$Res>? get recapSummary;

}
/// @nodoc
class __$WorkCompanionMetadataCopyWithImpl<$Res>
    implements _$WorkCompanionMetadataCopyWith<$Res> {
  __$WorkCompanionMetadataCopyWithImpl(this._self, this._then);

  final _WorkCompanionMetadata _self;
  final $Res Function(_WorkCompanionMetadata) _then;

/// Create a copy of WorkCompanionMetadata
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? matched = null,Object? workId = freezed,Object? title = freezed,Object? description = freezed,Object? cover = freezed,Object? generatedDescription = freezed,Object? communityDescription = freezed,Object? communityDescriptionLicense = freezed,Object? characters = null,Object? recaps = null,Object? recapSummary = freezed,Object? previousWorks = null,Object? alternateRecordings = null,Object? sourceUrl = freezed,Object? attributionCredit = freezed,Object? attributionLicense = freezed,Object? attributionLicenseUrl = freezed,Object? generatedCharacters = null,Object? generatedRecaps = null,Object? generatedRecapSummary = null,}) {
  return _then(_WorkCompanionMetadata(
matched: null == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool,workId: freezed == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverAsset?,generatedDescription: freezed == generatedDescription ? _self.generatedDescription : generatedDescription // ignore: cast_nullable_to_non_nullable
as String?,communityDescription: freezed == communityDescription ? _self.communityDescription : communityDescription // ignore: cast_nullable_to_non_nullable
as String?,communityDescriptionLicense: freezed == communityDescriptionLicense ? _self.communityDescriptionLicense : communityDescriptionLicense // ignore: cast_nullable_to_non_nullable
as String?,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<WorkCharacter>,recaps: null == recaps ? _self._recaps : recaps // ignore: cast_nullable_to_non_nullable
as List<WorkRecap>,recapSummary: freezed == recapSummary ? _self.recapSummary : recapSummary // ignore: cast_nullable_to_non_nullable
as WorkRecapSummary?,previousWorks: null == previousWorks ? _self._previousWorks : previousWorks // ignore: cast_nullable_to_non_nullable
as List<WorkCompanionMetadata>,alternateRecordings: null == alternateRecordings ? _self._alternateRecordings : alternateRecordings // ignore: cast_nullable_to_non_nullable
as List<AlternateRecording>,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,attributionCredit: freezed == attributionCredit ? _self.attributionCredit : attributionCredit // ignore: cast_nullable_to_non_nullable
as String?,attributionLicense: freezed == attributionLicense ? _self.attributionLicense : attributionLicense // ignore: cast_nullable_to_non_nullable
as String?,attributionLicenseUrl: freezed == attributionLicenseUrl ? _self.attributionLicenseUrl : attributionLicenseUrl // ignore: cast_nullable_to_non_nullable
as String?,generatedCharacters: null == generatedCharacters ? _self.generatedCharacters : generatedCharacters // ignore: cast_nullable_to_non_nullable
as bool,generatedRecaps: null == generatedRecaps ? _self.generatedRecaps : generatedRecaps // ignore: cast_nullable_to_non_nullable
as bool,generatedRecapSummary: null == generatedRecapSummary ? _self.generatedRecapSummary : generatedRecapSummary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WorkCompanionMetadata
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
}/// Create a copy of WorkCompanionMetadata
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkRecapSummaryCopyWith<$Res>? get recapSummary {
    if (_self.recapSummary == null) {
    return null;
  }

  return $WorkRecapSummaryCopyWith<$Res>(_self.recapSummary!, (value) {
    return _then(_self.copyWith(recapSummary: value));
  });
}
}

// dart format on
