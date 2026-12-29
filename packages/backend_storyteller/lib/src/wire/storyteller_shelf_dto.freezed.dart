// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storyteller_shelf_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StorytellerShelfRuleDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get type; List<StorytellerShelfRuleDto> get children;@JsonKey(fromJson: jsonNonEmptyString) String? get field;@JsonKey(fromJson: jsonNonEmptyString) String? get operator; Object? get value; StorytellerShelfRuleDto? get child; String? get qualifier; String? get format;
/// Create a copy of StorytellerShelfRuleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerShelfRuleDtoCopyWith<StorytellerShelfRuleDto> get copyWith => _$StorytellerShelfRuleDtoCopyWithImpl<StorytellerShelfRuleDto>(this as StorytellerShelfRuleDto, _$identity);

  /// Serializes this StorytellerShelfRuleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerShelfRuleDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerShelfRuleDto&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.children, _this.children)&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.operator, _this.operator) || other.operator == _this.operator)&&const DeepCollectionEquality().equals(other.value, _this.value)&&(identical(other.child, _this.child) || other.child == _this.child)&&(identical(other.qualifier, _this.qualifier) || other.qualifier == _this.qualifier)&&(identical(other.format, _this.format) || other.format == _this.format));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerShelfRuleDto;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.children),_this.field,_this.operator,const DeepCollectionEquality().hash(_this.value),_this.child,_this.qualifier,_this.format);
}

@override
String toString() {
  final _this = this as StorytellerShelfRuleDto;
  return 'StorytellerShelfRuleDto(type: ${_this.type}, children: ${_this.children}, field: ${_this.field}, operator: ${_this.operator}, value: ${_this.value}, child: ${_this.child}, qualifier: ${_this.qualifier}, format: ${_this.format})';
}


}

/// @nodoc
abstract mixin class $StorytellerShelfRuleDtoCopyWith<$Res>  {
  factory $StorytellerShelfRuleDtoCopyWith(StorytellerShelfRuleDto value, $Res Function(StorytellerShelfRuleDto) _then) = _$StorytellerShelfRuleDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? type, List<StorytellerShelfRuleDto> children,@JsonKey(fromJson: jsonNonEmptyString) String? field,@JsonKey(fromJson: jsonNonEmptyString) String? operator, Object? value, StorytellerShelfRuleDto? child, String? qualifier, String? format
});


$StorytellerShelfRuleDtoCopyWith<$Res>? get child;

}
/// @nodoc
class _$StorytellerShelfRuleDtoCopyWithImpl<$Res>
    implements $StorytellerShelfRuleDtoCopyWith<$Res> {
  _$StorytellerShelfRuleDtoCopyWithImpl(this._self, this._then);

  final StorytellerShelfRuleDto _self;
  final $Res Function(StorytellerShelfRuleDto) _then;

/// Create a copy of StorytellerShelfRuleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? children = null,Object? field = freezed,Object? operator = freezed,Object? value = freezed,Object? child = freezed,Object? qualifier = freezed,Object? format = freezed,}) {
  return _then(StorytellerShelfRuleDto(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<StorytellerShelfRuleDto>,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,operator: freezed == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value ,child: freezed == child ? _self.child : child // ignore: cast_nullable_to_non_nullable
as StorytellerShelfRuleDto?,qualifier: freezed == qualifier ? _self.qualifier : qualifier // ignore: cast_nullable_to_non_nullable
as String?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of StorytellerShelfRuleDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerShelfRuleDtoCopyWith<$Res>? get child {
    if (_self.child == null) {
    return null;
  }

  return $StorytellerShelfRuleDtoCopyWith<$Res>(_self.child!, (value) {
    return _then(_self.copyWith(child: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerShelfRuleDto].
extension StorytellerShelfRuleDtoPatterns on StorytellerShelfRuleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerShelfRuleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerShelfRuleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerShelfRuleDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerShelfRuleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerShelfRuleDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerShelfRuleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? type,  List<StorytellerShelfRuleDto> children, @JsonKey(fromJson: jsonNonEmptyString)  String? field, @JsonKey(fromJson: jsonNonEmptyString)  String? operator,  Object? value,  StorytellerShelfRuleDto? child,  String? qualifier,  String? format)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerShelfRuleDto() when $default != null:
return $default(_that.type,_that.children,_that.field,_that.operator,_that.value,_that.child,_that.qualifier,_that.format);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? type,  List<StorytellerShelfRuleDto> children, @JsonKey(fromJson: jsonNonEmptyString)  String? field, @JsonKey(fromJson: jsonNonEmptyString)  String? operator,  Object? value,  StorytellerShelfRuleDto? child,  String? qualifier,  String? format)  $default,) {final _that = this;
switch (_that) {
case _StorytellerShelfRuleDto():
return $default(_that.type,_that.children,_that.field,_that.operator,_that.value,_that.child,_that.qualifier,_that.format);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? type,  List<StorytellerShelfRuleDto> children, @JsonKey(fromJson: jsonNonEmptyString)  String? field, @JsonKey(fromJson: jsonNonEmptyString)  String? operator,  Object? value,  StorytellerShelfRuleDto? child,  String? qualifier,  String? format)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerShelfRuleDto() when $default != null:
return $default(_that.type,_that.children,_that.field,_that.operator,_that.value,_that.child,_that.qualifier,_that.format);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerShelfRuleDto implements StorytellerShelfRuleDto {
  const _StorytellerShelfRuleDto({@JsonKey(fromJson: jsonNonEmptyString) this.type,  List<StorytellerShelfRuleDto> children = const <StorytellerShelfRuleDto>[], @JsonKey(fromJson: jsonNonEmptyString) this.field, @JsonKey(fromJson: jsonNonEmptyString) this.operator, this.value, this.child, this.qualifier, this.format}): _children = children;
  factory _StorytellerShelfRuleDto.fromJson(Map<String, dynamic> json) => _$StorytellerShelfRuleDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? type;
 final  List<StorytellerShelfRuleDto> _children;
@override@JsonKey() List<StorytellerShelfRuleDto> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? field;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? operator;
@override final  Object? value;
@override final  StorytellerShelfRuleDto? child;
@override final  String? qualifier;
@override final  String? format;

/// Create a copy of StorytellerShelfRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerShelfRuleDtoCopyWith<_StorytellerShelfRuleDto> get copyWith => __$StorytellerShelfRuleDtoCopyWithImpl<_StorytellerShelfRuleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerShelfRuleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerShelfRuleDto&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.children, _children)&&(identical(other.field, field) || other.field == field)&&(identical(other.operator, operator) || other.operator == operator)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.child, child) || other.child == child)&&(identical(other.qualifier, qualifier) || other.qualifier == qualifier)&&(identical(other.format, format) || other.format == format));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_children),field,operator,const DeepCollectionEquality().hash(value),child,qualifier,format);
}

@override
String toString() {
    return 'StorytellerShelfRuleDto(type: $type, children: $children, field: $field, operator: $operator, value: $value, child: $child, qualifier: $qualifier, format: $format)';
}


}

/// @nodoc
abstract mixin class _$StorytellerShelfRuleDtoCopyWith<$Res> implements $StorytellerShelfRuleDtoCopyWith<$Res> {
  factory _$StorytellerShelfRuleDtoCopyWith(_StorytellerShelfRuleDto value, $Res Function(_StorytellerShelfRuleDto) _then) = __$StorytellerShelfRuleDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? type, List<StorytellerShelfRuleDto> children,@JsonKey(fromJson: jsonNonEmptyString) String? field,@JsonKey(fromJson: jsonNonEmptyString) String? operator, Object? value, StorytellerShelfRuleDto? child, String? qualifier, String? format
});


@override $StorytellerShelfRuleDtoCopyWith<$Res>? get child;

}
/// @nodoc
class __$StorytellerShelfRuleDtoCopyWithImpl<$Res>
    implements _$StorytellerShelfRuleDtoCopyWith<$Res> {
  __$StorytellerShelfRuleDtoCopyWithImpl(this._self, this._then);

  final _StorytellerShelfRuleDto _self;
  final $Res Function(_StorytellerShelfRuleDto) _then;

/// Create a copy of StorytellerShelfRuleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? children = null,Object? field = freezed,Object? operator = freezed,Object? value = freezed,Object? child = freezed,Object? qualifier = freezed,Object? format = freezed,}) {
  return _then(_StorytellerShelfRuleDto(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<StorytellerShelfRuleDto>,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,operator: freezed == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value ,child: freezed == child ? _self.child : child // ignore: cast_nullable_to_non_nullable
as StorytellerShelfRuleDto?,qualifier: freezed == qualifier ? _self.qualifier : qualifier // ignore: cast_nullable_to_non_nullable
as String?,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StorytellerShelfRuleDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerShelfRuleDtoCopyWith<$Res>? get child {
    if (_self.child == null) {
    return null;
  }

  return $StorytellerShelfRuleDtoCopyWith<$Res>(_self.child!, (value) {
    return _then(_self.copyWith(child: value));
  });
}
}


/// @nodoc
mixin _$StorytellerShelfDto {

@JsonKey(fromJson: jsonNonEmptyString) String? get uuid;@JsonKey(fromJson: jsonNonEmptyString) String? get name;@JsonKey(fromJson: jsonNonEmptyString) String? get description; StorytellerShelfRuleDto? get filter; List<StorytellerShelfBookDto> get books;@JsonKey(fromJson: jsonNonEmptyString) String? get orderBy;@JsonKey(fromJson: jsonNonEmptyString) String? get orderDirection;@JsonKey(fromJson: jsonIntFromDynamic) int? get limitCount;@JsonKey(fromJson: jsonNonEmptyString) String? get icon;@JsonKey(fromJson: jsonNonEmptyString) String? get color;
/// Create a copy of StorytellerShelfDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerShelfDtoCopyWith<StorytellerShelfDto> get copyWith => _$StorytellerShelfDtoCopyWithImpl<StorytellerShelfDto>(this as StorytellerShelfDto, _$identity);

  /// Serializes this StorytellerShelfDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerShelfDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerShelfDto&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&const DeepCollectionEquality().equals(other.books, _this.books)&&(identical(other.orderBy, _this.orderBy) || other.orderBy == _this.orderBy)&&(identical(other.orderDirection, _this.orderDirection) || other.orderDirection == _this.orderDirection)&&(identical(other.limitCount, _this.limitCount) || other.limitCount == _this.limitCount)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerShelfDto;
  return Object.hash(runtimeType,_this.uuid,_this.name,_this.description,_this.filter,const DeepCollectionEquality().hash(_this.books),_this.orderBy,_this.orderDirection,_this.limitCount,_this.icon,_this.color);
}

@override
String toString() {
  final _this = this as StorytellerShelfDto;
  return 'StorytellerShelfDto(uuid: ${_this.uuid}, name: ${_this.name}, description: ${_this.description}, filter: ${_this.filter}, books: ${_this.books}, orderBy: ${_this.orderBy}, orderDirection: ${_this.orderDirection}, limitCount: ${_this.limitCount}, icon: ${_this.icon}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $StorytellerShelfDtoCopyWith<$Res>  {
  factory $StorytellerShelfDtoCopyWith(StorytellerShelfDto value, $Res Function(StorytellerShelfDto) _then) = _$StorytellerShelfDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? description, StorytellerShelfRuleDto? filter, List<StorytellerShelfBookDto> books,@JsonKey(fromJson: jsonNonEmptyString) String? orderBy,@JsonKey(fromJson: jsonNonEmptyString) String? orderDirection,@JsonKey(fromJson: jsonIntFromDynamic) int? limitCount,@JsonKey(fromJson: jsonNonEmptyString) String? icon,@JsonKey(fromJson: jsonNonEmptyString) String? color
});


$StorytellerShelfRuleDtoCopyWith<$Res>? get filter;

}
/// @nodoc
class _$StorytellerShelfDtoCopyWithImpl<$Res>
    implements $StorytellerShelfDtoCopyWith<$Res> {
  _$StorytellerShelfDtoCopyWithImpl(this._self, this._then);

  final StorytellerShelfDto _self;
  final $Res Function(StorytellerShelfDto) _then;

/// Create a copy of StorytellerShelfDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = freezed,Object? name = freezed,Object? description = freezed,Object? filter = freezed,Object? books = null,Object? orderBy = freezed,Object? orderDirection = freezed,Object? limitCount = freezed,Object? icon = freezed,Object? color = freezed,}) {
  return _then(StorytellerShelfDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as StorytellerShelfRuleDto?,books: null == books ? _self.books : books // ignore: cast_nullable_to_non_nullable
as List<StorytellerShelfBookDto>,orderBy: freezed == orderBy ? _self.orderBy : orderBy // ignore: cast_nullable_to_non_nullable
as String?,orderDirection: freezed == orderDirection ? _self.orderDirection : orderDirection // ignore: cast_nullable_to_non_nullable
as String?,limitCount: freezed == limitCount ? _self.limitCount : limitCount // ignore: cast_nullable_to_non_nullable
as int?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of StorytellerShelfDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerShelfRuleDtoCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $StorytellerShelfRuleDtoCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [StorytellerShelfDto].
extension StorytellerShelfDtoPatterns on StorytellerShelfDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerShelfDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerShelfDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerShelfDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerShelfDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerShelfDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerShelfDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? description,  StorytellerShelfRuleDto? filter,  List<StorytellerShelfBookDto> books, @JsonKey(fromJson: jsonNonEmptyString)  String? orderBy, @JsonKey(fromJson: jsonNonEmptyString)  String? orderDirection, @JsonKey(fromJson: jsonIntFromDynamic)  int? limitCount, @JsonKey(fromJson: jsonNonEmptyString)  String? icon, @JsonKey(fromJson: jsonNonEmptyString)  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerShelfDto() when $default != null:
return $default(_that.uuid,_that.name,_that.description,_that.filter,_that.books,_that.orderBy,_that.orderDirection,_that.limitCount,_that.icon,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? description,  StorytellerShelfRuleDto? filter,  List<StorytellerShelfBookDto> books, @JsonKey(fromJson: jsonNonEmptyString)  String? orderBy, @JsonKey(fromJson: jsonNonEmptyString)  String? orderDirection, @JsonKey(fromJson: jsonIntFromDynamic)  int? limitCount, @JsonKey(fromJson: jsonNonEmptyString)  String? icon, @JsonKey(fromJson: jsonNonEmptyString)  String? color)  $default,) {final _that = this;
switch (_that) {
case _StorytellerShelfDto():
return $default(_that.uuid,_that.name,_that.description,_that.filter,_that.books,_that.orderBy,_that.orderDirection,_that.limitCount,_that.icon,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: jsonNonEmptyString)  String? uuid, @JsonKey(fromJson: jsonNonEmptyString)  String? name, @JsonKey(fromJson: jsonNonEmptyString)  String? description,  StorytellerShelfRuleDto? filter,  List<StorytellerShelfBookDto> books, @JsonKey(fromJson: jsonNonEmptyString)  String? orderBy, @JsonKey(fromJson: jsonNonEmptyString)  String? orderDirection, @JsonKey(fromJson: jsonIntFromDynamic)  int? limitCount, @JsonKey(fromJson: jsonNonEmptyString)  String? icon, @JsonKey(fromJson: jsonNonEmptyString)  String? color)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerShelfDto() when $default != null:
return $default(_that.uuid,_that.name,_that.description,_that.filter,_that.books,_that.orderBy,_that.orderDirection,_that.limitCount,_that.icon,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerShelfDto implements StorytellerShelfDto {
  const _StorytellerShelfDto({@JsonKey(fromJson: jsonNonEmptyString) this.uuid, @JsonKey(fromJson: jsonNonEmptyString) this.name, @JsonKey(fromJson: jsonNonEmptyString) this.description, this.filter,  List<StorytellerShelfBookDto> books = const <StorytellerShelfBookDto>[], @JsonKey(fromJson: jsonNonEmptyString) this.orderBy, @JsonKey(fromJson: jsonNonEmptyString) this.orderDirection, @JsonKey(fromJson: jsonIntFromDynamic) this.limitCount, @JsonKey(fromJson: jsonNonEmptyString) this.icon, @JsonKey(fromJson: jsonNonEmptyString) this.color}): _books = books;
  factory _StorytellerShelfDto.fromJson(Map<String, dynamic> json) => _$StorytellerShelfDtoFromJson(json);

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? uuid;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? name;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? description;
@override final  StorytellerShelfRuleDto? filter;
 final  List<StorytellerShelfBookDto> _books;
@override@JsonKey() List<StorytellerShelfBookDto> get books {
  if (_books is EqualUnmodifiableListView) return _books;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_books);
}

@override@JsonKey(fromJson: jsonNonEmptyString) final  String? orderBy;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? orderDirection;
@override@JsonKey(fromJson: jsonIntFromDynamic) final  int? limitCount;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? icon;
@override@JsonKey(fromJson: jsonNonEmptyString) final  String? color;

/// Create a copy of StorytellerShelfDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerShelfDtoCopyWith<_StorytellerShelfDto> get copyWith => __$StorytellerShelfDtoCopyWithImpl<_StorytellerShelfDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerShelfDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerShelfDto&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.books, _books)&&(identical(other.orderBy, orderBy) || other.orderBy == orderBy)&&(identical(other.orderDirection, orderDirection) || other.orderDirection == orderDirection)&&(identical(other.limitCount, limitCount) || other.limitCount == limitCount)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uuid,name,description,filter,const DeepCollectionEquality().hash(_books),orderBy,orderDirection,limitCount,icon,color);
}

@override
String toString() {
    return 'StorytellerShelfDto(uuid: $uuid, name: $name, description: $description, filter: $filter, books: $books, orderBy: $orderBy, orderDirection: $orderDirection, limitCount: $limitCount, icon: $icon, color: $color)';
}


}

/// @nodoc
abstract mixin class _$StorytellerShelfDtoCopyWith<$Res> implements $StorytellerShelfDtoCopyWith<$Res> {
  factory _$StorytellerShelfDtoCopyWith(_StorytellerShelfDto value, $Res Function(_StorytellerShelfDto) _then) = __$StorytellerShelfDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: jsonNonEmptyString) String? uuid,@JsonKey(fromJson: jsonNonEmptyString) String? name,@JsonKey(fromJson: jsonNonEmptyString) String? description, StorytellerShelfRuleDto? filter, List<StorytellerShelfBookDto> books,@JsonKey(fromJson: jsonNonEmptyString) String? orderBy,@JsonKey(fromJson: jsonNonEmptyString) String? orderDirection,@JsonKey(fromJson: jsonIntFromDynamic) int? limitCount,@JsonKey(fromJson: jsonNonEmptyString) String? icon,@JsonKey(fromJson: jsonNonEmptyString) String? color
});


@override $StorytellerShelfRuleDtoCopyWith<$Res>? get filter;

}
/// @nodoc
class __$StorytellerShelfDtoCopyWithImpl<$Res>
    implements _$StorytellerShelfDtoCopyWith<$Res> {
  __$StorytellerShelfDtoCopyWithImpl(this._self, this._then);

  final _StorytellerShelfDto _self;
  final $Res Function(_StorytellerShelfDto) _then;

/// Create a copy of StorytellerShelfDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = freezed,Object? name = freezed,Object? description = freezed,Object? filter = freezed,Object? books = null,Object? orderBy = freezed,Object? orderDirection = freezed,Object? limitCount = freezed,Object? icon = freezed,Object? color = freezed,}) {
  return _then(_StorytellerShelfDto(
uuid: freezed == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as StorytellerShelfRuleDto?,books: null == books ? _self._books : books // ignore: cast_nullable_to_non_nullable
as List<StorytellerShelfBookDto>,orderBy: freezed == orderBy ? _self.orderBy : orderBy // ignore: cast_nullable_to_non_nullable
as String?,orderDirection: freezed == orderDirection ? _self.orderDirection : orderDirection // ignore: cast_nullable_to_non_nullable
as String?,limitCount: freezed == limitCount ? _self.limitCount : limitCount // ignore: cast_nullable_to_non_nullable
as int?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StorytellerShelfDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorytellerShelfRuleDtoCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $StorytellerShelfRuleDtoCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// @nodoc
mixin _$StorytellerFacetDto {

 String get key; String get name; int get bookCount;
/// Create a copy of StorytellerFacetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerFacetDtoCopyWith<StorytellerFacetDto> get copyWith => _$StorytellerFacetDtoCopyWithImpl<StorytellerFacetDto>(this as StorytellerFacetDto, _$identity);

  /// Serializes this StorytellerFacetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerFacetDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerFacetDto&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.bookCount, _this.bookCount) || other.bookCount == _this.bookCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerFacetDto;
  return Object.hash(runtimeType,_this.key,_this.name,_this.bookCount);
}

@override
String toString() {
  final _this = this as StorytellerFacetDto;
  return 'StorytellerFacetDto(key: ${_this.key}, name: ${_this.name}, bookCount: ${_this.bookCount})';
}


}

/// @nodoc
abstract mixin class $StorytellerFacetDtoCopyWith<$Res>  {
  factory $StorytellerFacetDtoCopyWith(StorytellerFacetDto value, $Res Function(StorytellerFacetDto) _then) = _$StorytellerFacetDtoCopyWithImpl;
@useResult
$Res call({
 String key, String name, int bookCount
});




}
/// @nodoc
class _$StorytellerFacetDtoCopyWithImpl<$Res>
    implements $StorytellerFacetDtoCopyWith<$Res> {
  _$StorytellerFacetDtoCopyWithImpl(this._self, this._then);

  final StorytellerFacetDto _self;
  final $Res Function(StorytellerFacetDto) _then;

/// Create a copy of StorytellerFacetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,Object? bookCount = null,}) {
  return _then(StorytellerFacetDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerFacetDto].
extension StorytellerFacetDtoPatterns on StorytellerFacetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerFacetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerFacetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerFacetDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerFacetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerFacetDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerFacetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name,  int bookCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerFacetDto() when $default != null:
return $default(_that.key,_that.name,_that.bookCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name,  int bookCount)  $default,) {final _that = this;
switch (_that) {
case _StorytellerFacetDto():
return $default(_that.key,_that.name,_that.bookCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name,  int bookCount)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerFacetDto() when $default != null:
return $default(_that.key,_that.name,_that.bookCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerFacetDto implements StorytellerFacetDto {
  const _StorytellerFacetDto({required this.key, required this.name, required this.bookCount});
  factory _StorytellerFacetDto.fromJson(Map<String, dynamic> json) => _$StorytellerFacetDtoFromJson(json);

@override final  String key;
@override final  String name;
@override final  int bookCount;

/// Create a copy of StorytellerFacetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerFacetDtoCopyWith<_StorytellerFacetDto> get copyWith => __$StorytellerFacetDtoCopyWithImpl<_StorytellerFacetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerFacetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerFacetDto&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.bookCount, bookCount) || other.bookCount == bookCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,name,bookCount);
}

@override
String toString() {
    return 'StorytellerFacetDto(key: $key, name: $name, bookCount: $bookCount)';
}


}

/// @nodoc
abstract mixin class _$StorytellerFacetDtoCopyWith<$Res> implements $StorytellerFacetDtoCopyWith<$Res> {
  factory _$StorytellerFacetDtoCopyWith(_StorytellerFacetDto value, $Res Function(_StorytellerFacetDto) _then) = __$StorytellerFacetDtoCopyWithImpl;
@override @useResult
$Res call({
 String key, String name, int bookCount
});




}
/// @nodoc
class __$StorytellerFacetDtoCopyWithImpl<$Res>
    implements _$StorytellerFacetDtoCopyWith<$Res> {
  __$StorytellerFacetDtoCopyWithImpl(this._self, this._then);

  final _StorytellerFacetDto _self;
  final $Res Function(_StorytellerFacetDto) _then;

/// Create a copy of StorytellerFacetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,Object? bookCount = null,}) {
  return _then(_StorytellerFacetDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bookCount: null == bookCount ? _self.bookCount : bookCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StorytellerShelfBookDto {

 String get bookUuid;
/// Create a copy of StorytellerShelfBookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerShelfBookDtoCopyWith<StorytellerShelfBookDto> get copyWith => _$StorytellerShelfBookDtoCopyWithImpl<StorytellerShelfBookDto>(this as StorytellerShelfBookDto, _$identity);

  /// Serializes this StorytellerShelfBookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerShelfBookDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerShelfBookDto&&(identical(other.bookUuid, _this.bookUuid) || other.bookUuid == _this.bookUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerShelfBookDto;
  return Object.hash(runtimeType,_this.bookUuid);
}

@override
String toString() {
  final _this = this as StorytellerShelfBookDto;
  return 'StorytellerShelfBookDto(bookUuid: ${_this.bookUuid})';
}


}

/// @nodoc
abstract mixin class $StorytellerShelfBookDtoCopyWith<$Res>  {
  factory $StorytellerShelfBookDtoCopyWith(StorytellerShelfBookDto value, $Res Function(StorytellerShelfBookDto) _then) = _$StorytellerShelfBookDtoCopyWithImpl;
@useResult
$Res call({
 String bookUuid
});




}
/// @nodoc
class _$StorytellerShelfBookDtoCopyWithImpl<$Res>
    implements $StorytellerShelfBookDtoCopyWith<$Res> {
  _$StorytellerShelfBookDtoCopyWithImpl(this._self, this._then);

  final StorytellerShelfBookDto _self;
  final $Res Function(StorytellerShelfBookDto) _then;

/// Create a copy of StorytellerShelfBookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookUuid = null,}) {
  return _then(StorytellerShelfBookDto(
bookUuid: null == bookUuid ? _self.bookUuid : bookUuid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerShelfBookDto].
extension StorytellerShelfBookDtoPatterns on StorytellerShelfBookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerShelfBookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerShelfBookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerShelfBookDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerShelfBookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerShelfBookDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerShelfBookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookUuid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerShelfBookDto() when $default != null:
return $default(_that.bookUuid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookUuid)  $default,) {final _that = this;
switch (_that) {
case _StorytellerShelfBookDto():
return $default(_that.bookUuid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookUuid)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerShelfBookDto() when $default != null:
return $default(_that.bookUuid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerShelfBookDto implements StorytellerShelfBookDto {
  const _StorytellerShelfBookDto({required this.bookUuid});
  factory _StorytellerShelfBookDto.fromJson(Map<String, dynamic> json) => _$StorytellerShelfBookDtoFromJson(json);

@override final  String bookUuid;

/// Create a copy of StorytellerShelfBookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerShelfBookDtoCopyWith<_StorytellerShelfBookDto> get copyWith => __$StorytellerShelfBookDtoCopyWithImpl<_StorytellerShelfBookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerShelfBookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerShelfBookDto&&(identical(other.bookUuid, bookUuid) || other.bookUuid == bookUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bookUuid);
}

@override
String toString() {
    return 'StorytellerShelfBookDto(bookUuid: $bookUuid)';
}


}

/// @nodoc
abstract mixin class _$StorytellerShelfBookDtoCopyWith<$Res> implements $StorytellerShelfBookDtoCopyWith<$Res> {
  factory _$StorytellerShelfBookDtoCopyWith(_StorytellerShelfBookDto value, $Res Function(_StorytellerShelfBookDto) _then) = __$StorytellerShelfBookDtoCopyWithImpl;
@override @useResult
$Res call({
 String bookUuid
});




}
/// @nodoc
class __$StorytellerShelfBookDtoCopyWithImpl<$Res>
    implements _$StorytellerShelfBookDtoCopyWith<$Res> {
  __$StorytellerShelfBookDtoCopyWithImpl(this._self, this._then);

  final _StorytellerShelfBookDto _self;
  final $Res Function(_StorytellerShelfBookDto) _then;

/// Create a copy of StorytellerShelfBookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookUuid = null,}) {
  return _then(_StorytellerShelfBookDto(
bookUuid: null == bookUuid ? _self.bookUuid : bookUuid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StorytellerHomeSectionDto {

 String get kind; bool get enabled; String? get shelfUuid; String? get name;
/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerHomeSectionDtoCopyWith<StorytellerHomeSectionDto> get copyWith => _$StorytellerHomeSectionDtoCopyWithImpl<StorytellerHomeSectionDto>(this as StorytellerHomeSectionDto, _$identity);

  /// Serializes this StorytellerHomeSectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerHomeSectionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerHomeSectionDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.shelfUuid, _this.shelfUuid) || other.shelfUuid == _this.shelfUuid)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerHomeSectionDto;
  return Object.hash(runtimeType,_this.kind,_this.enabled,_this.shelfUuid,_this.name);
}

@override
String toString() {
  final _this = this as StorytellerHomeSectionDto;
  return 'StorytellerHomeSectionDto(kind: ${_this.kind}, enabled: ${_this.enabled}, shelfUuid: ${_this.shelfUuid}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $StorytellerHomeSectionDtoCopyWith<$Res>  {
  factory $StorytellerHomeSectionDtoCopyWith(StorytellerHomeSectionDto value, $Res Function(StorytellerHomeSectionDto) _then) = _$StorytellerHomeSectionDtoCopyWithImpl;
@useResult
$Res call({
 String kind, bool enabled, String? shelfUuid, String? name
});




}
/// @nodoc
class _$StorytellerHomeSectionDtoCopyWithImpl<$Res>
    implements $StorytellerHomeSectionDtoCopyWith<$Res> {
  _$StorytellerHomeSectionDtoCopyWithImpl(this._self, this._then);

  final StorytellerHomeSectionDto _self;
  final $Res Function(StorytellerHomeSectionDto) _then;

/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? enabled = null,Object? shelfUuid = freezed,Object? name = freezed,}) {
  return _then(StorytellerHomeSectionDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,shelfUuid: freezed == shelfUuid ? _self.shelfUuid : shelfUuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerHomeSectionDto].
extension StorytellerHomeSectionDtoPatterns on StorytellerHomeSectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerHomeSectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerHomeSectionDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerHomeSectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  bool enabled,  String? shelfUuid,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
return $default(_that.kind,_that.enabled,_that.shelfUuid,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  bool enabled,  String? shelfUuid,  String? name)  $default,) {final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto():
return $default(_that.kind,_that.enabled,_that.shelfUuid,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  bool enabled,  String? shelfUuid,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerHomeSectionDto() when $default != null:
return $default(_that.kind,_that.enabled,_that.shelfUuid,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerHomeSectionDto implements StorytellerHomeSectionDto {
  const _StorytellerHomeSectionDto({required this.kind, required this.enabled, this.shelfUuid, this.name});
  factory _StorytellerHomeSectionDto.fromJson(Map<String, dynamic> json) => _$StorytellerHomeSectionDtoFromJson(json);

@override final  String kind;
@override final  bool enabled;
@override final  String? shelfUuid;
@override final  String? name;

/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerHomeSectionDtoCopyWith<_StorytellerHomeSectionDto> get copyWith => __$StorytellerHomeSectionDtoCopyWithImpl<_StorytellerHomeSectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerHomeSectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerHomeSectionDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.shelfUuid, shelfUuid) || other.shelfUuid == shelfUuid)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,enabled,shelfUuid,name);
}

@override
String toString() {
    return 'StorytellerHomeSectionDto(kind: $kind, enabled: $enabled, shelfUuid: $shelfUuid, name: $name)';
}


}

/// @nodoc
abstract mixin class _$StorytellerHomeSectionDtoCopyWith<$Res> implements $StorytellerHomeSectionDtoCopyWith<$Res> {
  factory _$StorytellerHomeSectionDtoCopyWith(_StorytellerHomeSectionDto value, $Res Function(_StorytellerHomeSectionDto) _then) = __$StorytellerHomeSectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, bool enabled, String? shelfUuid, String? name
});




}
/// @nodoc
class __$StorytellerHomeSectionDtoCopyWithImpl<$Res>
    implements _$StorytellerHomeSectionDtoCopyWith<$Res> {
  __$StorytellerHomeSectionDtoCopyWithImpl(this._self, this._then);

  final _StorytellerHomeSectionDto _self;
  final $Res Function(_StorytellerHomeSectionDto) _then;

/// Create a copy of StorytellerHomeSectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? enabled = null,Object? shelfUuid = freezed,Object? name = freezed,}) {
  return _then(_StorytellerHomeSectionDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,shelfUuid: freezed == shelfUuid ? _self.shelfUuid : shelfUuid // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StorytellerCountDto {

 int get count;
/// Create a copy of StorytellerCountDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorytellerCountDtoCopyWith<StorytellerCountDto> get copyWith => _$StorytellerCountDtoCopyWithImpl<StorytellerCountDto>(this as StorytellerCountDto, _$identity);

  /// Serializes this StorytellerCountDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorytellerCountDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorytellerCountDto&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorytellerCountDto;
  return Object.hash(runtimeType,_this.count);
}

@override
String toString() {
  final _this = this as StorytellerCountDto;
  return 'StorytellerCountDto(count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $StorytellerCountDtoCopyWith<$Res>  {
  factory $StorytellerCountDtoCopyWith(StorytellerCountDto value, $Res Function(StorytellerCountDto) _then) = _$StorytellerCountDtoCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$StorytellerCountDtoCopyWithImpl<$Res>
    implements $StorytellerCountDtoCopyWith<$Res> {
  _$StorytellerCountDtoCopyWithImpl(this._self, this._then);

  final StorytellerCountDto _self;
  final $Res Function(StorytellerCountDto) _then;

/// Create a copy of StorytellerCountDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,}) {
  return _then(StorytellerCountDto(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StorytellerCountDto].
extension StorytellerCountDtoPatterns on StorytellerCountDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorytellerCountDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorytellerCountDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorytellerCountDto value)  $default,){
final _that = this;
switch (_that) {
case _StorytellerCountDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorytellerCountDto value)?  $default,){
final _that = this;
switch (_that) {
case _StorytellerCountDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorytellerCountDto() when $default != null:
return $default(_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count)  $default,) {final _that = this;
switch (_that) {
case _StorytellerCountDto():
return $default(_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count)?  $default,) {final _that = this;
switch (_that) {
case _StorytellerCountDto() when $default != null:
return $default(_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorytellerCountDto implements StorytellerCountDto {
  const _StorytellerCountDto({required this.count});
  factory _StorytellerCountDto.fromJson(Map<String, dynamic> json) => _$StorytellerCountDtoFromJson(json);

@override final  int count;

/// Create a copy of StorytellerCountDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorytellerCountDtoCopyWith<_StorytellerCountDto> get copyWith => __$StorytellerCountDtoCopyWithImpl<_StorytellerCountDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorytellerCountDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorytellerCountDto&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'StorytellerCountDto(count: $count)';
}


}

/// @nodoc
abstract mixin class _$StorytellerCountDtoCopyWith<$Res> implements $StorytellerCountDtoCopyWith<$Res> {
  factory _$StorytellerCountDtoCopyWith(_StorytellerCountDto value, $Res Function(_StorytellerCountDto) _then) = __$StorytellerCountDtoCopyWithImpl;
@override @useResult
$Res call({
 int count
});




}
/// @nodoc
class __$StorytellerCountDtoCopyWithImpl<$Res>
    implements _$StorytellerCountDtoCopyWith<$Res> {
  __$StorytellerCountDtoCopyWithImpl(this._self, this._then);

  final _StorytellerCountDto _self;
  final $Res Function(_StorytellerCountDto) _then;

/// Create a copy of StorytellerCountDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(_StorytellerCountDto(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
