// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_security_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerAddresses {

 String? get homeUrl; String? get awayUrl;
/// Create a copy of ServerAddresses
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerAddressesCopyWith<ServerAddresses> get copyWith => _$ServerAddressesCopyWithImpl<ServerAddresses>(this as ServerAddresses, _$identity);

  /// Serializes this ServerAddresses to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerAddresses;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerAddresses&&(identical(other.homeUrl, _this.homeUrl) || other.homeUrl == _this.homeUrl)&&(identical(other.awayUrl, _this.awayUrl) || other.awayUrl == _this.awayUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerAddresses;
  return Object.hash(runtimeType,_this.homeUrl,_this.awayUrl);
}

@override
String toString() {
  final _this = this as ServerAddresses;
  return 'ServerAddresses(homeUrl: ${_this.homeUrl}, awayUrl: ${_this.awayUrl})';
}


}

/// @nodoc
abstract mixin class $ServerAddressesCopyWith<$Res>  {
  factory $ServerAddressesCopyWith(ServerAddresses value, $Res Function(ServerAddresses) _then) = _$ServerAddressesCopyWithImpl;
@useResult
$Res call({
 String? homeUrl, String? awayUrl
});




}
/// @nodoc
class _$ServerAddressesCopyWithImpl<$Res>
    implements $ServerAddressesCopyWith<$Res> {
  _$ServerAddressesCopyWithImpl(this._self, this._then);

  final ServerAddresses _self;
  final $Res Function(ServerAddresses) _then;

/// Create a copy of ServerAddresses
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? homeUrl = freezed,Object? awayUrl = freezed,}) {
  return _then(ServerAddresses(
homeUrl: freezed == homeUrl ? _self.homeUrl : homeUrl // ignore: cast_nullable_to_non_nullable
as String?,awayUrl: freezed == awayUrl ? _self.awayUrl : awayUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerAddresses].
extension ServerAddressesPatterns on ServerAddresses {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerAddresses value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerAddresses() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerAddresses value)  $default,){
final _that = this;
switch (_that) {
case _ServerAddresses():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerAddresses value)?  $default,){
final _that = this;
switch (_that) {
case _ServerAddresses() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? homeUrl,  String? awayUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerAddresses() when $default != null:
return $default(_that.homeUrl,_that.awayUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? homeUrl,  String? awayUrl)  $default,) {final _that = this;
switch (_that) {
case _ServerAddresses():
return $default(_that.homeUrl,_that.awayUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? homeUrl,  String? awayUrl)?  $default,) {final _that = this;
switch (_that) {
case _ServerAddresses() when $default != null:
return $default(_that.homeUrl,_that.awayUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerAddresses implements ServerAddresses {
  const _ServerAddresses({this.homeUrl, this.awayUrl});
  factory _ServerAddresses.fromJson(Map<String, dynamic> json) => _$ServerAddressesFromJson(json);

@override final  String? homeUrl;
@override final  String? awayUrl;

/// Create a copy of ServerAddresses
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerAddressesCopyWith<_ServerAddresses> get copyWith => __$ServerAddressesCopyWithImpl<_ServerAddresses>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerAddressesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerAddresses&&(identical(other.homeUrl, homeUrl) || other.homeUrl == homeUrl)&&(identical(other.awayUrl, awayUrl) || other.awayUrl == awayUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,homeUrl,awayUrl);
}

@override
String toString() {
    return 'ServerAddresses(homeUrl: $homeUrl, awayUrl: $awayUrl)';
}


}

/// @nodoc
abstract mixin class _$ServerAddressesCopyWith<$Res> implements $ServerAddressesCopyWith<$Res> {
  factory _$ServerAddressesCopyWith(_ServerAddresses value, $Res Function(_ServerAddresses) _then) = __$ServerAddressesCopyWithImpl;
@override @useResult
$Res call({
 String? homeUrl, String? awayUrl
});




}
/// @nodoc
class __$ServerAddressesCopyWithImpl<$Res>
    implements _$ServerAddressesCopyWith<$Res> {
  __$ServerAddressesCopyWithImpl(this._self, this._then);

  final _ServerAddresses _self;
  final $Res Function(_ServerAddresses) _then;

/// Create a copy of ServerAddresses
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? homeUrl = freezed,Object? awayUrl = freezed,}) {
  return _then(_ServerAddresses(
homeUrl: freezed == homeUrl ? _self.homeUrl : homeUrl // ignore: cast_nullable_to_non_nullable
as String?,awayUrl: freezed == awayUrl ? _self.awayUrl : awayUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PairingTicket {

 String get pairingToken; String? get deepLink; String? get baseUrl; String? get serverName; int? get expiresAtEpochMs; int? get usesRemaining; bool get isAdmin; ServerAddresses? get addresses;
/// Create a copy of PairingTicket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairingTicketCopyWith<PairingTicket> get copyWith => _$PairingTicketCopyWithImpl<PairingTicket>(this as PairingTicket, _$identity);

  /// Serializes this PairingTicket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PairingTicket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PairingTicket&&(identical(other.pairingToken, _this.pairingToken) || other.pairingToken == _this.pairingToken)&&(identical(other.deepLink, _this.deepLink) || other.deepLink == _this.deepLink)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.serverName, _this.serverName) || other.serverName == _this.serverName)&&(identical(other.expiresAtEpochMs, _this.expiresAtEpochMs) || other.expiresAtEpochMs == _this.expiresAtEpochMs)&&(identical(other.usesRemaining, _this.usesRemaining) || other.usesRemaining == _this.usesRemaining)&&(identical(other.isAdmin, _this.isAdmin) || other.isAdmin == _this.isAdmin)&&(identical(other.addresses, _this.addresses) || other.addresses == _this.addresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PairingTicket;
  return Object.hash(runtimeType,_this.pairingToken,_this.deepLink,_this.baseUrl,_this.serverName,_this.expiresAtEpochMs,_this.usesRemaining,_this.isAdmin,_this.addresses);
}

@override
String toString() {
  final _this = this as PairingTicket;
  return 'PairingTicket(pairingToken: ${_this.pairingToken}, deepLink: ${_this.deepLink}, baseUrl: ${_this.baseUrl}, serverName: ${_this.serverName}, expiresAtEpochMs: ${_this.expiresAtEpochMs}, usesRemaining: ${_this.usesRemaining}, isAdmin: ${_this.isAdmin}, addresses: ${_this.addresses})';
}


}

/// @nodoc
abstract mixin class $PairingTicketCopyWith<$Res>  {
  factory $PairingTicketCopyWith(PairingTicket value, $Res Function(PairingTicket) _then) = _$PairingTicketCopyWithImpl;
@useResult
$Res call({
 String pairingToken, String? deepLink, String? baseUrl, String? serverName, int? expiresAtEpochMs, int? usesRemaining, bool isAdmin, ServerAddresses? addresses
});


$ServerAddressesCopyWith<$Res>? get addresses;

}
/// @nodoc
class _$PairingTicketCopyWithImpl<$Res>
    implements $PairingTicketCopyWith<$Res> {
  _$PairingTicketCopyWithImpl(this._self, this._then);

  final PairingTicket _self;
  final $Res Function(PairingTicket) _then;

/// Create a copy of PairingTicket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pairingToken = null,Object? deepLink = freezed,Object? baseUrl = freezed,Object? serverName = freezed,Object? expiresAtEpochMs = freezed,Object? usesRemaining = freezed,Object? isAdmin = null,Object? addresses = freezed,}) {
  return _then(PairingTicket(
pairingToken: null == pairingToken ? _self.pairingToken : pairingToken // ignore: cast_nullable_to_non_nullable
as String,deepLink: freezed == deepLink ? _self.deepLink : deepLink // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,expiresAtEpochMs: freezed == expiresAtEpochMs ? _self.expiresAtEpochMs : expiresAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as ServerAddresses?,
  ));
}
/// Create a copy of PairingTicket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressesCopyWith<$Res>? get addresses {
    if (_self.addresses == null) {
    return null;
  }

  return $ServerAddressesCopyWith<$Res>(_self.addresses!, (value) {
    return _then(_self.copyWith(addresses: value));
  });
}
}


/// Adds pattern-matching-related methods to [PairingTicket].
extension PairingTicketPatterns on PairingTicket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PairingTicket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PairingTicket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PairingTicket value)  $default,){
final _that = this;
switch (_that) {
case _PairingTicket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PairingTicket value)?  $default,){
final _that = this;
switch (_that) {
case _PairingTicket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String pairingToken,  String? deepLink,  String? baseUrl,  String? serverName,  int? expiresAtEpochMs,  int? usesRemaining,  bool isAdmin,  ServerAddresses? addresses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PairingTicket() when $default != null:
return $default(_that.pairingToken,_that.deepLink,_that.baseUrl,_that.serverName,_that.expiresAtEpochMs,_that.usesRemaining,_that.isAdmin,_that.addresses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String pairingToken,  String? deepLink,  String? baseUrl,  String? serverName,  int? expiresAtEpochMs,  int? usesRemaining,  bool isAdmin,  ServerAddresses? addresses)  $default,) {final _that = this;
switch (_that) {
case _PairingTicket():
return $default(_that.pairingToken,_that.deepLink,_that.baseUrl,_that.serverName,_that.expiresAtEpochMs,_that.usesRemaining,_that.isAdmin,_that.addresses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String pairingToken,  String? deepLink,  String? baseUrl,  String? serverName,  int? expiresAtEpochMs,  int? usesRemaining,  bool isAdmin,  ServerAddresses? addresses)?  $default,) {final _that = this;
switch (_that) {
case _PairingTicket() when $default != null:
return $default(_that.pairingToken,_that.deepLink,_that.baseUrl,_that.serverName,_that.expiresAtEpochMs,_that.usesRemaining,_that.isAdmin,_that.addresses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PairingTicket implements PairingTicket {
  const _PairingTicket({required this.pairingToken, this.deepLink, this.baseUrl, this.serverName, this.expiresAtEpochMs, this.usesRemaining, this.isAdmin = false, this.addresses});
  factory _PairingTicket.fromJson(Map<String, dynamic> json) => _$PairingTicketFromJson(json);

@override final  String pairingToken;
@override final  String? deepLink;
@override final  String? baseUrl;
@override final  String? serverName;
@override final  int? expiresAtEpochMs;
@override final  int? usesRemaining;
@override@JsonKey() final  bool isAdmin;
@override final  ServerAddresses? addresses;

/// Create a copy of PairingTicket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PairingTicketCopyWith<_PairingTicket> get copyWith => __$PairingTicketCopyWithImpl<_PairingTicket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PairingTicketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PairingTicket&&(identical(other.pairingToken, pairingToken) || other.pairingToken == pairingToken)&&(identical(other.deepLink, deepLink) || other.deepLink == deepLink)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.serverName, serverName) || other.serverName == serverName)&&(identical(other.expiresAtEpochMs, expiresAtEpochMs) || other.expiresAtEpochMs == expiresAtEpochMs)&&(identical(other.usesRemaining, usesRemaining) || other.usesRemaining == usesRemaining)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin)&&(identical(other.addresses, addresses) || other.addresses == addresses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pairingToken,deepLink,baseUrl,serverName,expiresAtEpochMs,usesRemaining,isAdmin,addresses);
}

@override
String toString() {
    return 'PairingTicket(pairingToken: $pairingToken, deepLink: $deepLink, baseUrl: $baseUrl, serverName: $serverName, expiresAtEpochMs: $expiresAtEpochMs, usesRemaining: $usesRemaining, isAdmin: $isAdmin, addresses: $addresses)';
}


}

/// @nodoc
abstract mixin class _$PairingTicketCopyWith<$Res> implements $PairingTicketCopyWith<$Res> {
  factory _$PairingTicketCopyWith(_PairingTicket value, $Res Function(_PairingTicket) _then) = __$PairingTicketCopyWithImpl;
@override @useResult
$Res call({
 String pairingToken, String? deepLink, String? baseUrl, String? serverName, int? expiresAtEpochMs, int? usesRemaining, bool isAdmin, ServerAddresses? addresses
});


@override $ServerAddressesCopyWith<$Res>? get addresses;

}
/// @nodoc
class __$PairingTicketCopyWithImpl<$Res>
    implements _$PairingTicketCopyWith<$Res> {
  __$PairingTicketCopyWithImpl(this._self, this._then);

  final _PairingTicket _self;
  final $Res Function(_PairingTicket) _then;

/// Create a copy of PairingTicket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pairingToken = null,Object? deepLink = freezed,Object? baseUrl = freezed,Object? serverName = freezed,Object? expiresAtEpochMs = freezed,Object? usesRemaining = freezed,Object? isAdmin = null,Object? addresses = freezed,}) {
  return _then(_PairingTicket(
pairingToken: null == pairingToken ? _self.pairingToken : pairingToken // ignore: cast_nullable_to_non_nullable
as String,deepLink: freezed == deepLink ? _self.deepLink : deepLink // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,serverName: freezed == serverName ? _self.serverName : serverName // ignore: cast_nullable_to_non_nullable
as String?,expiresAtEpochMs: freezed == expiresAtEpochMs ? _self.expiresAtEpochMs : expiresAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,usesRemaining: freezed == usesRemaining ? _self.usesRemaining : usesRemaining // ignore: cast_nullable_to_non_nullable
as int?,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,addresses: freezed == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as ServerAddresses?,
  ));
}

/// Create a copy of PairingTicket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressesCopyWith<$Res>? get addresses {
    if (_self.addresses == null) {
    return null;
  }

  return $ServerAddressesCopyWith<$Res>(_self.addresses!, (value) {
    return _then(_self.copyWith(addresses: value));
  });
}
}


/// @nodoc
mixin _$ConnectedDeviceMemberSignIn {

 String get memberId; String get memberName;
/// Create a copy of ConnectedDeviceMemberSignIn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectedDeviceMemberSignInCopyWith<ConnectedDeviceMemberSignIn> get copyWith => _$ConnectedDeviceMemberSignInCopyWithImpl<ConnectedDeviceMemberSignIn>(this as ConnectedDeviceMemberSignIn, _$identity);

  /// Serializes this ConnectedDeviceMemberSignIn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConnectedDeviceMemberSignIn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectedDeviceMemberSignIn&&(identical(other.memberId, _this.memberId) || other.memberId == _this.memberId)&&(identical(other.memberName, _this.memberName) || other.memberName == _this.memberName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConnectedDeviceMemberSignIn;
  return Object.hash(runtimeType,_this.memberId,_this.memberName);
}

@override
String toString() {
  final _this = this as ConnectedDeviceMemberSignIn;
  return 'ConnectedDeviceMemberSignIn(memberId: ${_this.memberId}, memberName: ${_this.memberName})';
}


}

/// @nodoc
abstract mixin class $ConnectedDeviceMemberSignInCopyWith<$Res>  {
  factory $ConnectedDeviceMemberSignInCopyWith(ConnectedDeviceMemberSignIn value, $Res Function(ConnectedDeviceMemberSignIn) _then) = _$ConnectedDeviceMemberSignInCopyWithImpl;
@useResult
$Res call({
 String memberId, String memberName
});




}
/// @nodoc
class _$ConnectedDeviceMemberSignInCopyWithImpl<$Res>
    implements $ConnectedDeviceMemberSignInCopyWith<$Res> {
  _$ConnectedDeviceMemberSignInCopyWithImpl(this._self, this._then);

  final ConnectedDeviceMemberSignIn _self;
  final $Res Function(ConnectedDeviceMemberSignIn) _then;

/// Create a copy of ConnectedDeviceMemberSignIn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? memberName = null,}) {
  return _then(ConnectedDeviceMemberSignIn(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectedDeviceMemberSignIn].
extension ConnectedDeviceMemberSignInPatterns on ConnectedDeviceMemberSignIn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectedDeviceMemberSignIn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectedDeviceMemberSignIn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectedDeviceMemberSignIn value)  $default,){
final _that = this;
switch (_that) {
case _ConnectedDeviceMemberSignIn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectedDeviceMemberSignIn value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectedDeviceMemberSignIn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String memberName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectedDeviceMemberSignIn() when $default != null:
return $default(_that.memberId,_that.memberName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String memberName)  $default,) {final _that = this;
switch (_that) {
case _ConnectedDeviceMemberSignIn():
return $default(_that.memberId,_that.memberName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String memberName)?  $default,) {final _that = this;
switch (_that) {
case _ConnectedDeviceMemberSignIn() when $default != null:
return $default(_that.memberId,_that.memberName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConnectedDeviceMemberSignIn implements ConnectedDeviceMemberSignIn {
  const _ConnectedDeviceMemberSignIn({required this.memberId, required this.memberName});
  factory _ConnectedDeviceMemberSignIn.fromJson(Map<String, dynamic> json) => _$ConnectedDeviceMemberSignInFromJson(json);

@override final  String memberId;
@override final  String memberName;

/// Create a copy of ConnectedDeviceMemberSignIn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectedDeviceMemberSignInCopyWith<_ConnectedDeviceMemberSignIn> get copyWith => __$ConnectedDeviceMemberSignInCopyWithImpl<_ConnectedDeviceMemberSignIn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConnectedDeviceMemberSignInToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectedDeviceMemberSignIn&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberName, memberName) || other.memberName == memberName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,memberId,memberName);
}

@override
String toString() {
    return 'ConnectedDeviceMemberSignIn(memberId: $memberId, memberName: $memberName)';
}


}

/// @nodoc
abstract mixin class _$ConnectedDeviceMemberSignInCopyWith<$Res> implements $ConnectedDeviceMemberSignInCopyWith<$Res> {
  factory _$ConnectedDeviceMemberSignInCopyWith(_ConnectedDeviceMemberSignIn value, $Res Function(_ConnectedDeviceMemberSignIn) _then) = __$ConnectedDeviceMemberSignInCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String memberName
});




}
/// @nodoc
class __$ConnectedDeviceMemberSignInCopyWithImpl<$Res>
    implements _$ConnectedDeviceMemberSignInCopyWith<$Res> {
  __$ConnectedDeviceMemberSignInCopyWithImpl(this._self, this._then);

  final _ConnectedDeviceMemberSignIn _self;
  final $Res Function(_ConnectedDeviceMemberSignIn) _then;

/// Create a copy of ConnectedDeviceMemberSignIn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? memberName = null,}) {
  return _then(_ConnectedDeviceMemberSignIn(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ConnectedDevice {

 String get id; String get kind; String get name; String? get clientName; int? get createdAtEpochMs; int? get lastSeenEpochMs; String? get lastIp; bool get isCurrent; List<ConnectedDeviceMemberSignIn> get memberSignIns;
/// Create a copy of ConnectedDevice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectedDeviceCopyWith<ConnectedDevice> get copyWith => _$ConnectedDeviceCopyWithImpl<ConnectedDevice>(this as ConnectedDevice, _$identity);

  /// Serializes this ConnectedDevice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConnectedDevice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectedDevice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.clientName, _this.clientName) || other.clientName == _this.clientName)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.lastSeenEpochMs, _this.lastSeenEpochMs) || other.lastSeenEpochMs == _this.lastSeenEpochMs)&&(identical(other.lastIp, _this.lastIp) || other.lastIp == _this.lastIp)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&const DeepCollectionEquality().equals(other.memberSignIns, _this.memberSignIns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConnectedDevice;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.name,_this.clientName,_this.createdAtEpochMs,_this.lastSeenEpochMs,_this.lastIp,_this.isCurrent,const DeepCollectionEquality().hash(_this.memberSignIns));
}

@override
String toString() {
  final _this = this as ConnectedDevice;
  return 'ConnectedDevice(id: ${_this.id}, kind: ${_this.kind}, name: ${_this.name}, clientName: ${_this.clientName}, createdAtEpochMs: ${_this.createdAtEpochMs}, lastSeenEpochMs: ${_this.lastSeenEpochMs}, lastIp: ${_this.lastIp}, isCurrent: ${_this.isCurrent}, memberSignIns: ${_this.memberSignIns})';
}


}

/// @nodoc
abstract mixin class $ConnectedDeviceCopyWith<$Res>  {
  factory $ConnectedDeviceCopyWith(ConnectedDevice value, $Res Function(ConnectedDevice) _then) = _$ConnectedDeviceCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String name, String? clientName, int? createdAtEpochMs, int? lastSeenEpochMs, String? lastIp, bool isCurrent, List<ConnectedDeviceMemberSignIn> memberSignIns
});




}
/// @nodoc
class _$ConnectedDeviceCopyWithImpl<$Res>
    implements $ConnectedDeviceCopyWith<$Res> {
  _$ConnectedDeviceCopyWithImpl(this._self, this._then);

  final ConnectedDevice _self;
  final $Res Function(ConnectedDevice) _then;

/// Create a copy of ConnectedDevice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? name = null,Object? clientName = freezed,Object? createdAtEpochMs = freezed,Object? lastSeenEpochMs = freezed,Object? lastIp = freezed,Object? isCurrent = null,Object? memberSignIns = null,}) {
  return _then(ConnectedDevice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastSeenEpochMs: freezed == lastSeenEpochMs ? _self.lastSeenEpochMs : lastSeenEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastIp: freezed == lastIp ? _self.lastIp : lastIp // ignore: cast_nullable_to_non_nullable
as String?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,memberSignIns: null == memberSignIns ? _self.memberSignIns : memberSignIns // ignore: cast_nullable_to_non_nullable
as List<ConnectedDeviceMemberSignIn>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectedDevice].
extension ConnectedDevicePatterns on ConnectedDevice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectedDevice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectedDevice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectedDevice value)  $default,){
final _that = this;
switch (_that) {
case _ConnectedDevice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectedDevice value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectedDevice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String name,  String? clientName,  int? createdAtEpochMs,  int? lastSeenEpochMs,  String? lastIp,  bool isCurrent,  List<ConnectedDeviceMemberSignIn> memberSignIns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectedDevice() when $default != null:
return $default(_that.id,_that.kind,_that.name,_that.clientName,_that.createdAtEpochMs,_that.lastSeenEpochMs,_that.lastIp,_that.isCurrent,_that.memberSignIns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String name,  String? clientName,  int? createdAtEpochMs,  int? lastSeenEpochMs,  String? lastIp,  bool isCurrent,  List<ConnectedDeviceMemberSignIn> memberSignIns)  $default,) {final _that = this;
switch (_that) {
case _ConnectedDevice():
return $default(_that.id,_that.kind,_that.name,_that.clientName,_that.createdAtEpochMs,_that.lastSeenEpochMs,_that.lastIp,_that.isCurrent,_that.memberSignIns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String name,  String? clientName,  int? createdAtEpochMs,  int? lastSeenEpochMs,  String? lastIp,  bool isCurrent,  List<ConnectedDeviceMemberSignIn> memberSignIns)?  $default,) {final _that = this;
switch (_that) {
case _ConnectedDevice() when $default != null:
return $default(_that.id,_that.kind,_that.name,_that.clientName,_that.createdAtEpochMs,_that.lastSeenEpochMs,_that.lastIp,_that.isCurrent,_that.memberSignIns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConnectedDevice implements ConnectedDevice {
  const _ConnectedDevice({required this.id, required this.kind, required this.name, this.clientName, this.createdAtEpochMs, this.lastSeenEpochMs, this.lastIp, this.isCurrent = false,  List<ConnectedDeviceMemberSignIn> memberSignIns = const <ConnectedDeviceMemberSignIn>[]}): _memberSignIns = memberSignIns;
  factory _ConnectedDevice.fromJson(Map<String, dynamic> json) => _$ConnectedDeviceFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String name;
@override final  String? clientName;
@override final  int? createdAtEpochMs;
@override final  int? lastSeenEpochMs;
@override final  String? lastIp;
@override@JsonKey() final  bool isCurrent;
 final  List<ConnectedDeviceMemberSignIn> _memberSignIns;
@override@JsonKey() List<ConnectedDeviceMemberSignIn> get memberSignIns {
  if (_memberSignIns is EqualUnmodifiableListView) return _memberSignIns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberSignIns);
}


/// Create a copy of ConnectedDevice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectedDeviceCopyWith<_ConnectedDevice> get copyWith => __$ConnectedDeviceCopyWithImpl<_ConnectedDevice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConnectedDeviceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectedDevice&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.name, name) || other.name == name)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.lastSeenEpochMs, lastSeenEpochMs) || other.lastSeenEpochMs == lastSeenEpochMs)&&(identical(other.lastIp, lastIp) || other.lastIp == lastIp)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&const DeepCollectionEquality().equals(other.memberSignIns, _memberSignIns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,name,clientName,createdAtEpochMs,lastSeenEpochMs,lastIp,isCurrent,const DeepCollectionEquality().hash(_memberSignIns));
}

@override
String toString() {
    return 'ConnectedDevice(id: $id, kind: $kind, name: $name, clientName: $clientName, createdAtEpochMs: $createdAtEpochMs, lastSeenEpochMs: $lastSeenEpochMs, lastIp: $lastIp, isCurrent: $isCurrent, memberSignIns: $memberSignIns)';
}


}

/// @nodoc
abstract mixin class _$ConnectedDeviceCopyWith<$Res> implements $ConnectedDeviceCopyWith<$Res> {
  factory _$ConnectedDeviceCopyWith(_ConnectedDevice value, $Res Function(_ConnectedDevice) _then) = __$ConnectedDeviceCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String name, String? clientName, int? createdAtEpochMs, int? lastSeenEpochMs, String? lastIp, bool isCurrent, List<ConnectedDeviceMemberSignIn> memberSignIns
});




}
/// @nodoc
class __$ConnectedDeviceCopyWithImpl<$Res>
    implements _$ConnectedDeviceCopyWith<$Res> {
  __$ConnectedDeviceCopyWithImpl(this._self, this._then);

  final _ConnectedDevice _self;
  final $Res Function(_ConnectedDevice) _then;

/// Create a copy of ConnectedDevice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? name = null,Object? clientName = freezed,Object? createdAtEpochMs = freezed,Object? lastSeenEpochMs = freezed,Object? lastIp = freezed,Object? isCurrent = null,Object? memberSignIns = null,}) {
  return _then(_ConnectedDevice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastSeenEpochMs: freezed == lastSeenEpochMs ? _self.lastSeenEpochMs : lastSeenEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastIp: freezed == lastIp ? _self.lastIp : lastIp // ignore: cast_nullable_to_non_nullable
as String?,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,memberSignIns: null == memberSignIns ? _self._memberSignIns : memberSignIns // ignore: cast_nullable_to_non_nullable
as List<ConnectedDeviceMemberSignIn>,
  ));
}


}


/// @nodoc
mixin _$PersonalApiToken {

 String get id; String get label; String? get prefix; int? get createdAtEpochMs; int? get lastUsedEpochMs;
/// Create a copy of PersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalApiTokenCopyWith<PersonalApiToken> get copyWith => _$PersonalApiTokenCopyWithImpl<PersonalApiToken>(this as PersonalApiToken, _$identity);

  /// Serializes this PersonalApiToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PersonalApiToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalApiToken&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.prefix, _this.prefix) || other.prefix == _this.prefix)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.lastUsedEpochMs, _this.lastUsedEpochMs) || other.lastUsedEpochMs == _this.lastUsedEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PersonalApiToken;
  return Object.hash(runtimeType,_this.id,_this.label,_this.prefix,_this.createdAtEpochMs,_this.lastUsedEpochMs);
}

@override
String toString() {
  final _this = this as PersonalApiToken;
  return 'PersonalApiToken(id: ${_this.id}, label: ${_this.label}, prefix: ${_this.prefix}, createdAtEpochMs: ${_this.createdAtEpochMs}, lastUsedEpochMs: ${_this.lastUsedEpochMs})';
}


}

/// @nodoc
abstract mixin class $PersonalApiTokenCopyWith<$Res>  {
  factory $PersonalApiTokenCopyWith(PersonalApiToken value, $Res Function(PersonalApiToken) _then) = _$PersonalApiTokenCopyWithImpl;
@useResult
$Res call({
 String id, String label, String? prefix, int? createdAtEpochMs, int? lastUsedEpochMs
});




}
/// @nodoc
class _$PersonalApiTokenCopyWithImpl<$Res>
    implements $PersonalApiTokenCopyWith<$Res> {
  _$PersonalApiTokenCopyWithImpl(this._self, this._then);

  final PersonalApiToken _self;
  final $Res Function(PersonalApiToken) _then;

/// Create a copy of PersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? prefix = freezed,Object? createdAtEpochMs = freezed,Object? lastUsedEpochMs = freezed,}) {
  return _then(PersonalApiToken(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,prefix: freezed == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastUsedEpochMs: freezed == lastUsedEpochMs ? _self.lastUsedEpochMs : lastUsedEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalApiToken].
extension PersonalApiTokenPatterns on PersonalApiToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalApiToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalApiToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalApiToken value)  $default,){
final _that = this;
switch (_that) {
case _PersonalApiToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalApiToken value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalApiToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String? prefix,  int? createdAtEpochMs,  int? lastUsedEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalApiToken() when $default != null:
return $default(_that.id,_that.label,_that.prefix,_that.createdAtEpochMs,_that.lastUsedEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String? prefix,  int? createdAtEpochMs,  int? lastUsedEpochMs)  $default,) {final _that = this;
switch (_that) {
case _PersonalApiToken():
return $default(_that.id,_that.label,_that.prefix,_that.createdAtEpochMs,_that.lastUsedEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String? prefix,  int? createdAtEpochMs,  int? lastUsedEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _PersonalApiToken() when $default != null:
return $default(_that.id,_that.label,_that.prefix,_that.createdAtEpochMs,_that.lastUsedEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalApiToken implements PersonalApiToken {
  const _PersonalApiToken({required this.id, required this.label, this.prefix, this.createdAtEpochMs, this.lastUsedEpochMs});
  factory _PersonalApiToken.fromJson(Map<String, dynamic> json) => _$PersonalApiTokenFromJson(json);

@override final  String id;
@override final  String label;
@override final  String? prefix;
@override final  int? createdAtEpochMs;
@override final  int? lastUsedEpochMs;

/// Create a copy of PersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalApiTokenCopyWith<_PersonalApiToken> get copyWith => __$PersonalApiTokenCopyWithImpl<_PersonalApiToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalApiTokenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalApiToken&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.prefix, prefix) || other.prefix == prefix)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.lastUsedEpochMs, lastUsedEpochMs) || other.lastUsedEpochMs == lastUsedEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,prefix,createdAtEpochMs,lastUsedEpochMs);
}

@override
String toString() {
    return 'PersonalApiToken(id: $id, label: $label, prefix: $prefix, createdAtEpochMs: $createdAtEpochMs, lastUsedEpochMs: $lastUsedEpochMs)';
}


}

/// @nodoc
abstract mixin class _$PersonalApiTokenCopyWith<$Res> implements $PersonalApiTokenCopyWith<$Res> {
  factory _$PersonalApiTokenCopyWith(_PersonalApiToken value, $Res Function(_PersonalApiToken) _then) = __$PersonalApiTokenCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String? prefix, int? createdAtEpochMs, int? lastUsedEpochMs
});




}
/// @nodoc
class __$PersonalApiTokenCopyWithImpl<$Res>
    implements _$PersonalApiTokenCopyWith<$Res> {
  __$PersonalApiTokenCopyWithImpl(this._self, this._then);

  final _PersonalApiToken _self;
  final $Res Function(_PersonalApiToken) _then;

/// Create a copy of PersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? prefix = freezed,Object? createdAtEpochMs = freezed,Object? lastUsedEpochMs = freezed,}) {
  return _then(_PersonalApiToken(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,prefix: freezed == prefix ? _self.prefix : prefix // ignore: cast_nullable_to_non_nullable
as String?,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastUsedEpochMs: freezed == lastUsedEpochMs ? _self.lastUsedEpochMs : lastUsedEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CreatedPersonalApiToken {

 String get secret; PersonalApiToken get token;
/// Create a copy of CreatedPersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatedPersonalApiTokenCopyWith<CreatedPersonalApiToken> get copyWith => _$CreatedPersonalApiTokenCopyWithImpl<CreatedPersonalApiToken>(this as CreatedPersonalApiToken, _$identity);

  /// Serializes this CreatedPersonalApiToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatedPersonalApiToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatedPersonalApiToken&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.token, _this.token) || other.token == _this.token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatedPersonalApiToken;
  return Object.hash(runtimeType,_this.secret,_this.token);
}

@override
String toString() {
  final _this = this as CreatedPersonalApiToken;
  return 'CreatedPersonalApiToken(secret: ${_this.secret}, token: ${_this.token})';
}


}

/// @nodoc
abstract mixin class $CreatedPersonalApiTokenCopyWith<$Res>  {
  factory $CreatedPersonalApiTokenCopyWith(CreatedPersonalApiToken value, $Res Function(CreatedPersonalApiToken) _then) = _$CreatedPersonalApiTokenCopyWithImpl;
@useResult
$Res call({
 String secret, PersonalApiToken token
});


$PersonalApiTokenCopyWith<$Res> get token;

}
/// @nodoc
class _$CreatedPersonalApiTokenCopyWithImpl<$Res>
    implements $CreatedPersonalApiTokenCopyWith<$Res> {
  _$CreatedPersonalApiTokenCopyWithImpl(this._self, this._then);

  final CreatedPersonalApiToken _self;
  final $Res Function(CreatedPersonalApiToken) _then;

/// Create a copy of CreatedPersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? token = null,}) {
  return _then(CreatedPersonalApiToken(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as PersonalApiToken,
  ));
}
/// Create a copy of CreatedPersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalApiTokenCopyWith<$Res> get token {
  
  return $PersonalApiTokenCopyWith<$Res>(_self.token, (value) {
    return _then(_self.copyWith(token: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatedPersonalApiToken].
extension CreatedPersonalApiTokenPatterns on CreatedPersonalApiToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatedPersonalApiToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatedPersonalApiToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatedPersonalApiToken value)  $default,){
final _that = this;
switch (_that) {
case _CreatedPersonalApiToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatedPersonalApiToken value)?  $default,){
final _that = this;
switch (_that) {
case _CreatedPersonalApiToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret,  PersonalApiToken token)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatedPersonalApiToken() when $default != null:
return $default(_that.secret,_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret,  PersonalApiToken token)  $default,) {final _that = this;
switch (_that) {
case _CreatedPersonalApiToken():
return $default(_that.secret,_that.token);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret,  PersonalApiToken token)?  $default,) {final _that = this;
switch (_that) {
case _CreatedPersonalApiToken() when $default != null:
return $default(_that.secret,_that.token);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatedPersonalApiToken implements CreatedPersonalApiToken {
  const _CreatedPersonalApiToken({required this.secret, required this.token});
  factory _CreatedPersonalApiToken.fromJson(Map<String, dynamic> json) => _$CreatedPersonalApiTokenFromJson(json);

@override final  String secret;
@override final  PersonalApiToken token;

/// Create a copy of CreatedPersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedPersonalApiTokenCopyWith<_CreatedPersonalApiToken> get copyWith => __$CreatedPersonalApiTokenCopyWithImpl<_CreatedPersonalApiToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatedPersonalApiTokenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatedPersonalApiToken&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.token, token) || other.token == token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,secret,token);
}

@override
String toString() {
    return 'CreatedPersonalApiToken(secret: $secret, token: $token)';
}


}

/// @nodoc
abstract mixin class _$CreatedPersonalApiTokenCopyWith<$Res> implements $CreatedPersonalApiTokenCopyWith<$Res> {
  factory _$CreatedPersonalApiTokenCopyWith(_CreatedPersonalApiToken value, $Res Function(_CreatedPersonalApiToken) _then) = __$CreatedPersonalApiTokenCopyWithImpl;
@override @useResult
$Res call({
 String secret, PersonalApiToken token
});


@override $PersonalApiTokenCopyWith<$Res> get token;

}
/// @nodoc
class __$CreatedPersonalApiTokenCopyWithImpl<$Res>
    implements _$CreatedPersonalApiTokenCopyWith<$Res> {
  __$CreatedPersonalApiTokenCopyWithImpl(this._self, this._then);

  final _CreatedPersonalApiToken _self;
  final $Res Function(_CreatedPersonalApiToken) _then;

/// Create a copy of CreatedPersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? token = null,}) {
  return _then(_CreatedPersonalApiToken(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as PersonalApiToken,
  ));
}

/// Create a copy of CreatedPersonalApiToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalApiTokenCopyWith<$Res> get token {
  
  return $PersonalApiTokenCopyWith<$Res>(_self.token, (value) {
    return _then(_self.copyWith(token: value));
  });
}
}


/// @nodoc
mixin _$ReaderSyncToken {

 String get id; String get name; int? get createdAtEpochMs; int? get lastUsedEpochMs;
/// Create a copy of ReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderSyncTokenCopyWith<ReaderSyncToken> get copyWith => _$ReaderSyncTokenCopyWithImpl<ReaderSyncToken>(this as ReaderSyncToken, _$identity);

  /// Serializes this ReaderSyncToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReaderSyncToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderSyncToken&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAtEpochMs, _this.createdAtEpochMs) || other.createdAtEpochMs == _this.createdAtEpochMs)&&(identical(other.lastUsedEpochMs, _this.lastUsedEpochMs) || other.lastUsedEpochMs == _this.lastUsedEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReaderSyncToken;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAtEpochMs,_this.lastUsedEpochMs);
}

@override
String toString() {
  final _this = this as ReaderSyncToken;
  return 'ReaderSyncToken(id: ${_this.id}, name: ${_this.name}, createdAtEpochMs: ${_this.createdAtEpochMs}, lastUsedEpochMs: ${_this.lastUsedEpochMs})';
}


}

/// @nodoc
abstract mixin class $ReaderSyncTokenCopyWith<$Res>  {
  factory $ReaderSyncTokenCopyWith(ReaderSyncToken value, $Res Function(ReaderSyncToken) _then) = _$ReaderSyncTokenCopyWithImpl;
@useResult
$Res call({
 String id, String name, int? createdAtEpochMs, int? lastUsedEpochMs
});




}
/// @nodoc
class _$ReaderSyncTokenCopyWithImpl<$Res>
    implements $ReaderSyncTokenCopyWith<$Res> {
  _$ReaderSyncTokenCopyWithImpl(this._self, this._then);

  final ReaderSyncToken _self;
  final $Res Function(ReaderSyncToken) _then;

/// Create a copy of ReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAtEpochMs = freezed,Object? lastUsedEpochMs = freezed,}) {
  return _then(ReaderSyncToken(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastUsedEpochMs: freezed == lastUsedEpochMs ? _self.lastUsedEpochMs : lastUsedEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReaderSyncToken].
extension ReaderSyncTokenPatterns on ReaderSyncToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReaderSyncToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReaderSyncToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReaderSyncToken value)  $default,){
final _that = this;
switch (_that) {
case _ReaderSyncToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReaderSyncToken value)?  $default,){
final _that = this;
switch (_that) {
case _ReaderSyncToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int? createdAtEpochMs,  int? lastUsedEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReaderSyncToken() when $default != null:
return $default(_that.id,_that.name,_that.createdAtEpochMs,_that.lastUsedEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int? createdAtEpochMs,  int? lastUsedEpochMs)  $default,) {final _that = this;
switch (_that) {
case _ReaderSyncToken():
return $default(_that.id,_that.name,_that.createdAtEpochMs,_that.lastUsedEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int? createdAtEpochMs,  int? lastUsedEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _ReaderSyncToken() when $default != null:
return $default(_that.id,_that.name,_that.createdAtEpochMs,_that.lastUsedEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReaderSyncToken implements ReaderSyncToken {
  const _ReaderSyncToken({required this.id, required this.name, this.createdAtEpochMs, this.lastUsedEpochMs});
  factory _ReaderSyncToken.fromJson(Map<String, dynamic> json) => _$ReaderSyncTokenFromJson(json);

@override final  String id;
@override final  String name;
@override final  int? createdAtEpochMs;
@override final  int? lastUsedEpochMs;

/// Create a copy of ReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReaderSyncTokenCopyWith<_ReaderSyncToken> get copyWith => __$ReaderSyncTokenCopyWithImpl<_ReaderSyncToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReaderSyncTokenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReaderSyncToken&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAtEpochMs, createdAtEpochMs) || other.createdAtEpochMs == createdAtEpochMs)&&(identical(other.lastUsedEpochMs, lastUsedEpochMs) || other.lastUsedEpochMs == lastUsedEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAtEpochMs,lastUsedEpochMs);
}

@override
String toString() {
    return 'ReaderSyncToken(id: $id, name: $name, createdAtEpochMs: $createdAtEpochMs, lastUsedEpochMs: $lastUsedEpochMs)';
}


}

/// @nodoc
abstract mixin class _$ReaderSyncTokenCopyWith<$Res> implements $ReaderSyncTokenCopyWith<$Res> {
  factory _$ReaderSyncTokenCopyWith(_ReaderSyncToken value, $Res Function(_ReaderSyncToken) _then) = __$ReaderSyncTokenCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int? createdAtEpochMs, int? lastUsedEpochMs
});




}
/// @nodoc
class __$ReaderSyncTokenCopyWithImpl<$Res>
    implements _$ReaderSyncTokenCopyWith<$Res> {
  __$ReaderSyncTokenCopyWithImpl(this._self, this._then);

  final _ReaderSyncToken _self;
  final $Res Function(_ReaderSyncToken) _then;

/// Create a copy of ReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAtEpochMs = freezed,Object? lastUsedEpochMs = freezed,}) {
  return _then(_ReaderSyncToken(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAtEpochMs: freezed == createdAtEpochMs ? _self.createdAtEpochMs : createdAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,lastUsedEpochMs: freezed == lastUsedEpochMs ? _self.lastUsedEpochMs : lastUsedEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ReaderSyncTokensOverview {

 String get username; String? get syncPath; String? get opdsPath; List<ReaderSyncToken> get tokens;
/// Create a copy of ReaderSyncTokensOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderSyncTokensOverviewCopyWith<ReaderSyncTokensOverview> get copyWith => _$ReaderSyncTokensOverviewCopyWithImpl<ReaderSyncTokensOverview>(this as ReaderSyncTokensOverview, _$identity);

  /// Serializes this ReaderSyncTokensOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReaderSyncTokensOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderSyncTokensOverview&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.syncPath, _this.syncPath) || other.syncPath == _this.syncPath)&&(identical(other.opdsPath, _this.opdsPath) || other.opdsPath == _this.opdsPath)&&const DeepCollectionEquality().equals(other.tokens, _this.tokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReaderSyncTokensOverview;
  return Object.hash(runtimeType,_this.username,_this.syncPath,_this.opdsPath,const DeepCollectionEquality().hash(_this.tokens));
}

@override
String toString() {
  final _this = this as ReaderSyncTokensOverview;
  return 'ReaderSyncTokensOverview(username: ${_this.username}, syncPath: ${_this.syncPath}, opdsPath: ${_this.opdsPath}, tokens: ${_this.tokens})';
}


}

/// @nodoc
abstract mixin class $ReaderSyncTokensOverviewCopyWith<$Res>  {
  factory $ReaderSyncTokensOverviewCopyWith(ReaderSyncTokensOverview value, $Res Function(ReaderSyncTokensOverview) _then) = _$ReaderSyncTokensOverviewCopyWithImpl;
@useResult
$Res call({
 String username, String? syncPath, String? opdsPath, List<ReaderSyncToken> tokens
});




}
/// @nodoc
class _$ReaderSyncTokensOverviewCopyWithImpl<$Res>
    implements $ReaderSyncTokensOverviewCopyWith<$Res> {
  _$ReaderSyncTokensOverviewCopyWithImpl(this._self, this._then);

  final ReaderSyncTokensOverview _self;
  final $Res Function(ReaderSyncTokensOverview) _then;

/// Create a copy of ReaderSyncTokensOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? syncPath = freezed,Object? opdsPath = freezed,Object? tokens = null,}) {
  return _then(ReaderSyncTokensOverview(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,syncPath: freezed == syncPath ? _self.syncPath : syncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,tokens: null == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as List<ReaderSyncToken>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReaderSyncTokensOverview].
extension ReaderSyncTokensOverviewPatterns on ReaderSyncTokensOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReaderSyncTokensOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReaderSyncTokensOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReaderSyncTokensOverview value)  $default,){
final _that = this;
switch (_that) {
case _ReaderSyncTokensOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReaderSyncTokensOverview value)?  $default,){
final _that = this;
switch (_that) {
case _ReaderSyncTokensOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String? syncPath,  String? opdsPath,  List<ReaderSyncToken> tokens)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReaderSyncTokensOverview() when $default != null:
return $default(_that.username,_that.syncPath,_that.opdsPath,_that.tokens);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String? syncPath,  String? opdsPath,  List<ReaderSyncToken> tokens)  $default,) {final _that = this;
switch (_that) {
case _ReaderSyncTokensOverview():
return $default(_that.username,_that.syncPath,_that.opdsPath,_that.tokens);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String? syncPath,  String? opdsPath,  List<ReaderSyncToken> tokens)?  $default,) {final _that = this;
switch (_that) {
case _ReaderSyncTokensOverview() when $default != null:
return $default(_that.username,_that.syncPath,_that.opdsPath,_that.tokens);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReaderSyncTokensOverview implements ReaderSyncTokensOverview {
  const _ReaderSyncTokensOverview({required this.username, this.syncPath, this.opdsPath,  List<ReaderSyncToken> tokens = const <ReaderSyncToken>[]}): _tokens = tokens;
  factory _ReaderSyncTokensOverview.fromJson(Map<String, dynamic> json) => _$ReaderSyncTokensOverviewFromJson(json);

@override final  String username;
@override final  String? syncPath;
@override final  String? opdsPath;
 final  List<ReaderSyncToken> _tokens;
@override@JsonKey() List<ReaderSyncToken> get tokens {
  if (_tokens is EqualUnmodifiableListView) return _tokens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tokens);
}


/// Create a copy of ReaderSyncTokensOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReaderSyncTokensOverviewCopyWith<_ReaderSyncTokensOverview> get copyWith => __$ReaderSyncTokensOverviewCopyWithImpl<_ReaderSyncTokensOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReaderSyncTokensOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReaderSyncTokensOverview&&(identical(other.username, username) || other.username == username)&&(identical(other.syncPath, syncPath) || other.syncPath == syncPath)&&(identical(other.opdsPath, opdsPath) || other.opdsPath == opdsPath)&&const DeepCollectionEquality().equals(other.tokens, _tokens));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,username,syncPath,opdsPath,const DeepCollectionEquality().hash(_tokens));
}

@override
String toString() {
    return 'ReaderSyncTokensOverview(username: $username, syncPath: $syncPath, opdsPath: $opdsPath, tokens: $tokens)';
}


}

/// @nodoc
abstract mixin class _$ReaderSyncTokensOverviewCopyWith<$Res> implements $ReaderSyncTokensOverviewCopyWith<$Res> {
  factory _$ReaderSyncTokensOverviewCopyWith(_ReaderSyncTokensOverview value, $Res Function(_ReaderSyncTokensOverview) _then) = __$ReaderSyncTokensOverviewCopyWithImpl;
@override @useResult
$Res call({
 String username, String? syncPath, String? opdsPath, List<ReaderSyncToken> tokens
});




}
/// @nodoc
class __$ReaderSyncTokensOverviewCopyWithImpl<$Res>
    implements _$ReaderSyncTokensOverviewCopyWith<$Res> {
  __$ReaderSyncTokensOverviewCopyWithImpl(this._self, this._then);

  final _ReaderSyncTokensOverview _self;
  final $Res Function(_ReaderSyncTokensOverview) _then;

/// Create a copy of ReaderSyncTokensOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? syncPath = freezed,Object? opdsPath = freezed,Object? tokens = null,}) {
  return _then(_ReaderSyncTokensOverview(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,syncPath: freezed == syncPath ? _self.syncPath : syncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,tokens: null == tokens ? _self._tokens : tokens // ignore: cast_nullable_to_non_nullable
as List<ReaderSyncToken>,
  ));
}


}


/// @nodoc
mixin _$CreatedReaderSyncToken {

 String get secret; String get username; String? get syncPath; String? get opdsPath; ReaderSyncToken get token;
/// Create a copy of CreatedReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatedReaderSyncTokenCopyWith<CreatedReaderSyncToken> get copyWith => _$CreatedReaderSyncTokenCopyWithImpl<CreatedReaderSyncToken>(this as CreatedReaderSyncToken, _$identity);

  /// Serializes this CreatedReaderSyncToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatedReaderSyncToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatedReaderSyncToken&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.syncPath, _this.syncPath) || other.syncPath == _this.syncPath)&&(identical(other.opdsPath, _this.opdsPath) || other.opdsPath == _this.opdsPath)&&(identical(other.token, _this.token) || other.token == _this.token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatedReaderSyncToken;
  return Object.hash(runtimeType,_this.secret,_this.username,_this.syncPath,_this.opdsPath,_this.token);
}

@override
String toString() {
  final _this = this as CreatedReaderSyncToken;
  return 'CreatedReaderSyncToken(secret: ${_this.secret}, username: ${_this.username}, syncPath: ${_this.syncPath}, opdsPath: ${_this.opdsPath}, token: ${_this.token})';
}


}

/// @nodoc
abstract mixin class $CreatedReaderSyncTokenCopyWith<$Res>  {
  factory $CreatedReaderSyncTokenCopyWith(CreatedReaderSyncToken value, $Res Function(CreatedReaderSyncToken) _then) = _$CreatedReaderSyncTokenCopyWithImpl;
@useResult
$Res call({
 String secret, String username, String? syncPath, String? opdsPath, ReaderSyncToken token
});


$ReaderSyncTokenCopyWith<$Res> get token;

}
/// @nodoc
class _$CreatedReaderSyncTokenCopyWithImpl<$Res>
    implements $CreatedReaderSyncTokenCopyWith<$Res> {
  _$CreatedReaderSyncTokenCopyWithImpl(this._self, this._then);

  final CreatedReaderSyncToken _self;
  final $Res Function(CreatedReaderSyncToken) _then;

/// Create a copy of CreatedReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? username = null,Object? syncPath = freezed,Object? opdsPath = freezed,Object? token = null,}) {
  return _then(CreatedReaderSyncToken(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,syncPath: freezed == syncPath ? _self.syncPath : syncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as ReaderSyncToken,
  ));
}
/// Create a copy of CreatedReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReaderSyncTokenCopyWith<$Res> get token {
  
  return $ReaderSyncTokenCopyWith<$Res>(_self.token, (value) {
    return _then(_self.copyWith(token: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatedReaderSyncToken].
extension CreatedReaderSyncTokenPatterns on CreatedReaderSyncToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatedReaderSyncToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatedReaderSyncToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatedReaderSyncToken value)  $default,){
final _that = this;
switch (_that) {
case _CreatedReaderSyncToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatedReaderSyncToken value)?  $default,){
final _that = this;
switch (_that) {
case _CreatedReaderSyncToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret,  String username,  String? syncPath,  String? opdsPath,  ReaderSyncToken token)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatedReaderSyncToken() when $default != null:
return $default(_that.secret,_that.username,_that.syncPath,_that.opdsPath,_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret,  String username,  String? syncPath,  String? opdsPath,  ReaderSyncToken token)  $default,) {final _that = this;
switch (_that) {
case _CreatedReaderSyncToken():
return $default(_that.secret,_that.username,_that.syncPath,_that.opdsPath,_that.token);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret,  String username,  String? syncPath,  String? opdsPath,  ReaderSyncToken token)?  $default,) {final _that = this;
switch (_that) {
case _CreatedReaderSyncToken() when $default != null:
return $default(_that.secret,_that.username,_that.syncPath,_that.opdsPath,_that.token);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatedReaderSyncToken implements CreatedReaderSyncToken {
  const _CreatedReaderSyncToken({required this.secret, required this.username, this.syncPath, this.opdsPath, required this.token});
  factory _CreatedReaderSyncToken.fromJson(Map<String, dynamic> json) => _$CreatedReaderSyncTokenFromJson(json);

@override final  String secret;
@override final  String username;
@override final  String? syncPath;
@override final  String? opdsPath;
@override final  ReaderSyncToken token;

/// Create a copy of CreatedReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedReaderSyncTokenCopyWith<_CreatedReaderSyncToken> get copyWith => __$CreatedReaderSyncTokenCopyWithImpl<_CreatedReaderSyncToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatedReaderSyncTokenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatedReaderSyncToken&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.username, username) || other.username == username)&&(identical(other.syncPath, syncPath) || other.syncPath == syncPath)&&(identical(other.opdsPath, opdsPath) || other.opdsPath == opdsPath)&&(identical(other.token, token) || other.token == token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,secret,username,syncPath,opdsPath,token);
}

@override
String toString() {
    return 'CreatedReaderSyncToken(secret: $secret, username: $username, syncPath: $syncPath, opdsPath: $opdsPath, token: $token)';
}


}

/// @nodoc
abstract mixin class _$CreatedReaderSyncTokenCopyWith<$Res> implements $CreatedReaderSyncTokenCopyWith<$Res> {
  factory _$CreatedReaderSyncTokenCopyWith(_CreatedReaderSyncToken value, $Res Function(_CreatedReaderSyncToken) _then) = __$CreatedReaderSyncTokenCopyWithImpl;
@override @useResult
$Res call({
 String secret, String username, String? syncPath, String? opdsPath, ReaderSyncToken token
});


@override $ReaderSyncTokenCopyWith<$Res> get token;

}
/// @nodoc
class __$CreatedReaderSyncTokenCopyWithImpl<$Res>
    implements _$CreatedReaderSyncTokenCopyWith<$Res> {
  __$CreatedReaderSyncTokenCopyWithImpl(this._self, this._then);

  final _CreatedReaderSyncToken _self;
  final $Res Function(_CreatedReaderSyncToken) _then;

/// Create a copy of CreatedReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? username = null,Object? syncPath = freezed,Object? opdsPath = freezed,Object? token = null,}) {
  return _then(_CreatedReaderSyncToken(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,syncPath: freezed == syncPath ? _self.syncPath : syncPath // ignore: cast_nullable_to_non_nullable
as String?,opdsPath: freezed == opdsPath ? _self.opdsPath : opdsPath // ignore: cast_nullable_to_non_nullable
as String?,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as ReaderSyncToken,
  ));
}

/// Create a copy of CreatedReaderSyncToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReaderSyncTokenCopyWith<$Res> get token {
  
  return $ReaderSyncTokenCopyWith<$Res>(_self.token, (value) {
    return _then(_self.copyWith(token: value));
  });
}
}


/// @nodoc
mixin _$CastToken {

 String get token; int? get expiresAtEpochMs;
/// Create a copy of CastToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastTokenCopyWith<CastToken> get copyWith => _$CastTokenCopyWithImpl<CastToken>(this as CastToken, _$identity);

  /// Serializes this CastToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CastToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CastToken&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.expiresAtEpochMs, _this.expiresAtEpochMs) || other.expiresAtEpochMs == _this.expiresAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CastToken;
  return Object.hash(runtimeType,_this.token,_this.expiresAtEpochMs);
}

@override
String toString() {
  final _this = this as CastToken;
  return 'CastToken(token: ${_this.token}, expiresAtEpochMs: ${_this.expiresAtEpochMs})';
}


}

/// @nodoc
abstract mixin class $CastTokenCopyWith<$Res>  {
  factory $CastTokenCopyWith(CastToken value, $Res Function(CastToken) _then) = _$CastTokenCopyWithImpl;
@useResult
$Res call({
 String token, int? expiresAtEpochMs
});




}
/// @nodoc
class _$CastTokenCopyWithImpl<$Res>
    implements $CastTokenCopyWith<$Res> {
  _$CastTokenCopyWithImpl(this._self, this._then);

  final CastToken _self;
  final $Res Function(CastToken) _then;

/// Create a copy of CastToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? expiresAtEpochMs = freezed,}) {
  return _then(CastToken(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAtEpochMs: freezed == expiresAtEpochMs ? _self.expiresAtEpochMs : expiresAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CastToken].
extension CastTokenPatterns on CastToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CastToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CastToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CastToken value)  $default,){
final _that = this;
switch (_that) {
case _CastToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CastToken value)?  $default,){
final _that = this;
switch (_that) {
case _CastToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  int? expiresAtEpochMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CastToken() when $default != null:
return $default(_that.token,_that.expiresAtEpochMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  int? expiresAtEpochMs)  $default,) {final _that = this;
switch (_that) {
case _CastToken():
return $default(_that.token,_that.expiresAtEpochMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  int? expiresAtEpochMs)?  $default,) {final _that = this;
switch (_that) {
case _CastToken() when $default != null:
return $default(_that.token,_that.expiresAtEpochMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CastToken implements CastToken {
  const _CastToken({required this.token, this.expiresAtEpochMs});
  factory _CastToken.fromJson(Map<String, dynamic> json) => _$CastTokenFromJson(json);

@override final  String token;
@override final  int? expiresAtEpochMs;

/// Create a copy of CastToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CastTokenCopyWith<_CastToken> get copyWith => __$CastTokenCopyWithImpl<_CastToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CastTokenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CastToken&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresAtEpochMs, expiresAtEpochMs) || other.expiresAtEpochMs == expiresAtEpochMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,expiresAtEpochMs);
}

@override
String toString() {
    return 'CastToken(token: $token, expiresAtEpochMs: $expiresAtEpochMs)';
}


}

/// @nodoc
abstract mixin class _$CastTokenCopyWith<$Res> implements $CastTokenCopyWith<$Res> {
  factory _$CastTokenCopyWith(_CastToken value, $Res Function(_CastToken) _then) = __$CastTokenCopyWithImpl;
@override @useResult
$Res call({
 String token, int? expiresAtEpochMs
});




}
/// @nodoc
class __$CastTokenCopyWithImpl<$Res>
    implements _$CastTokenCopyWith<$Res> {
  __$CastTokenCopyWithImpl(this._self, this._then);

  final _CastToken _self;
  final $Res Function(_CastToken) _then;

/// Create a copy of CastToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? expiresAtEpochMs = freezed,}) {
  return _then(_CastToken(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAtEpochMs: freezed == expiresAtEpochMs ? _self.expiresAtEpochMs : expiresAtEpochMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$DeviceAuthorizationSession {

 String get deviceCode; String get userCode; String? get verificationUri; String? get verificationUriComplete; String? get qrCodeUri; int? get expiresInSeconds; int get intervalSeconds;
/// Create a copy of DeviceAuthorizationSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceAuthorizationSessionCopyWith<DeviceAuthorizationSession> get copyWith => _$DeviceAuthorizationSessionCopyWithImpl<DeviceAuthorizationSession>(this as DeviceAuthorizationSession, _$identity);

  /// Serializes this DeviceAuthorizationSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeviceAuthorizationSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceAuthorizationSession&&(identical(other.deviceCode, _this.deviceCode) || other.deviceCode == _this.deviceCode)&&(identical(other.userCode, _this.userCode) || other.userCode == _this.userCode)&&(identical(other.verificationUri, _this.verificationUri) || other.verificationUri == _this.verificationUri)&&(identical(other.verificationUriComplete, _this.verificationUriComplete) || other.verificationUriComplete == _this.verificationUriComplete)&&(identical(other.qrCodeUri, _this.qrCodeUri) || other.qrCodeUri == _this.qrCodeUri)&&(identical(other.expiresInSeconds, _this.expiresInSeconds) || other.expiresInSeconds == _this.expiresInSeconds)&&(identical(other.intervalSeconds, _this.intervalSeconds) || other.intervalSeconds == _this.intervalSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeviceAuthorizationSession;
  return Object.hash(runtimeType,_this.deviceCode,_this.userCode,_this.verificationUri,_this.verificationUriComplete,_this.qrCodeUri,_this.expiresInSeconds,_this.intervalSeconds);
}

@override
String toString() {
  final _this = this as DeviceAuthorizationSession;
  return 'DeviceAuthorizationSession(deviceCode: ${_this.deviceCode}, userCode: ${_this.userCode}, verificationUri: ${_this.verificationUri}, verificationUriComplete: ${_this.verificationUriComplete}, qrCodeUri: ${_this.qrCodeUri}, expiresInSeconds: ${_this.expiresInSeconds}, intervalSeconds: ${_this.intervalSeconds})';
}


}

/// @nodoc
abstract mixin class $DeviceAuthorizationSessionCopyWith<$Res>  {
  factory $DeviceAuthorizationSessionCopyWith(DeviceAuthorizationSession value, $Res Function(DeviceAuthorizationSession) _then) = _$DeviceAuthorizationSessionCopyWithImpl;
@useResult
$Res call({
 String deviceCode, String userCode, String? verificationUri, String? verificationUriComplete, String? qrCodeUri, int? expiresInSeconds, int intervalSeconds
});




}
/// @nodoc
class _$DeviceAuthorizationSessionCopyWithImpl<$Res>
    implements $DeviceAuthorizationSessionCopyWith<$Res> {
  _$DeviceAuthorizationSessionCopyWithImpl(this._self, this._then);

  final DeviceAuthorizationSession _self;
  final $Res Function(DeviceAuthorizationSession) _then;

/// Create a copy of DeviceAuthorizationSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceCode = null,Object? userCode = null,Object? verificationUri = freezed,Object? verificationUriComplete = freezed,Object? qrCodeUri = freezed,Object? expiresInSeconds = freezed,Object? intervalSeconds = null,}) {
  return _then(DeviceAuthorizationSession(
deviceCode: null == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String,userCode: null == userCode ? _self.userCode : userCode // ignore: cast_nullable_to_non_nullable
as String,verificationUri: freezed == verificationUri ? _self.verificationUri : verificationUri // ignore: cast_nullable_to_non_nullable
as String?,verificationUriComplete: freezed == verificationUriComplete ? _self.verificationUriComplete : verificationUriComplete // ignore: cast_nullable_to_non_nullable
as String?,qrCodeUri: freezed == qrCodeUri ? _self.qrCodeUri : qrCodeUri // ignore: cast_nullable_to_non_nullable
as String?,expiresInSeconds: freezed == expiresInSeconds ? _self.expiresInSeconds : expiresInSeconds // ignore: cast_nullable_to_non_nullable
as int?,intervalSeconds: null == intervalSeconds ? _self.intervalSeconds : intervalSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceAuthorizationSession].
extension DeviceAuthorizationSessionPatterns on DeviceAuthorizationSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceAuthorizationSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceAuthorizationSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceAuthorizationSession value)  $default,){
final _that = this;
switch (_that) {
case _DeviceAuthorizationSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceAuthorizationSession value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceAuthorizationSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deviceCode,  String userCode,  String? verificationUri,  String? verificationUriComplete,  String? qrCodeUri,  int? expiresInSeconds,  int intervalSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceAuthorizationSession() when $default != null:
return $default(_that.deviceCode,_that.userCode,_that.verificationUri,_that.verificationUriComplete,_that.qrCodeUri,_that.expiresInSeconds,_that.intervalSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deviceCode,  String userCode,  String? verificationUri,  String? verificationUriComplete,  String? qrCodeUri,  int? expiresInSeconds,  int intervalSeconds)  $default,) {final _that = this;
switch (_that) {
case _DeviceAuthorizationSession():
return $default(_that.deviceCode,_that.userCode,_that.verificationUri,_that.verificationUriComplete,_that.qrCodeUri,_that.expiresInSeconds,_that.intervalSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deviceCode,  String userCode,  String? verificationUri,  String? verificationUriComplete,  String? qrCodeUri,  int? expiresInSeconds,  int intervalSeconds)?  $default,) {final _that = this;
switch (_that) {
case _DeviceAuthorizationSession() when $default != null:
return $default(_that.deviceCode,_that.userCode,_that.verificationUri,_that.verificationUriComplete,_that.qrCodeUri,_that.expiresInSeconds,_that.intervalSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceAuthorizationSession implements DeviceAuthorizationSession {
  const _DeviceAuthorizationSession({required this.deviceCode, required this.userCode, this.verificationUri, this.verificationUriComplete, this.qrCodeUri, this.expiresInSeconds, this.intervalSeconds = 5});
  factory _DeviceAuthorizationSession.fromJson(Map<String, dynamic> json) => _$DeviceAuthorizationSessionFromJson(json);

@override final  String deviceCode;
@override final  String userCode;
@override final  String? verificationUri;
@override final  String? verificationUriComplete;
@override final  String? qrCodeUri;
@override final  int? expiresInSeconds;
@override@JsonKey() final  int intervalSeconds;

/// Create a copy of DeviceAuthorizationSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceAuthorizationSessionCopyWith<_DeviceAuthorizationSession> get copyWith => __$DeviceAuthorizationSessionCopyWithImpl<_DeviceAuthorizationSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceAuthorizationSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceAuthorizationSession&&(identical(other.deviceCode, deviceCode) || other.deviceCode == deviceCode)&&(identical(other.userCode, userCode) || other.userCode == userCode)&&(identical(other.verificationUri, verificationUri) || other.verificationUri == verificationUri)&&(identical(other.verificationUriComplete, verificationUriComplete) || other.verificationUriComplete == verificationUriComplete)&&(identical(other.qrCodeUri, qrCodeUri) || other.qrCodeUri == qrCodeUri)&&(identical(other.expiresInSeconds, expiresInSeconds) || other.expiresInSeconds == expiresInSeconds)&&(identical(other.intervalSeconds, intervalSeconds) || other.intervalSeconds == intervalSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceCode,userCode,verificationUri,verificationUriComplete,qrCodeUri,expiresInSeconds,intervalSeconds);
}

@override
String toString() {
    return 'DeviceAuthorizationSession(deviceCode: $deviceCode, userCode: $userCode, verificationUri: $verificationUri, verificationUriComplete: $verificationUriComplete, qrCodeUri: $qrCodeUri, expiresInSeconds: $expiresInSeconds, intervalSeconds: $intervalSeconds)';
}


}

/// @nodoc
abstract mixin class _$DeviceAuthorizationSessionCopyWith<$Res> implements $DeviceAuthorizationSessionCopyWith<$Res> {
  factory _$DeviceAuthorizationSessionCopyWith(_DeviceAuthorizationSession value, $Res Function(_DeviceAuthorizationSession) _then) = __$DeviceAuthorizationSessionCopyWithImpl;
@override @useResult
$Res call({
 String deviceCode, String userCode, String? verificationUri, String? verificationUriComplete, String? qrCodeUri, int? expiresInSeconds, int intervalSeconds
});




}
/// @nodoc
class __$DeviceAuthorizationSessionCopyWithImpl<$Res>
    implements _$DeviceAuthorizationSessionCopyWith<$Res> {
  __$DeviceAuthorizationSessionCopyWithImpl(this._self, this._then);

  final _DeviceAuthorizationSession _self;
  final $Res Function(_DeviceAuthorizationSession) _then;

/// Create a copy of DeviceAuthorizationSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceCode = null,Object? userCode = null,Object? verificationUri = freezed,Object? verificationUriComplete = freezed,Object? qrCodeUri = freezed,Object? expiresInSeconds = freezed,Object? intervalSeconds = null,}) {
  return _then(_DeviceAuthorizationSession(
deviceCode: null == deviceCode ? _self.deviceCode : deviceCode // ignore: cast_nullable_to_non_nullable
as String,userCode: null == userCode ? _self.userCode : userCode // ignore: cast_nullable_to_non_nullable
as String,verificationUri: freezed == verificationUri ? _self.verificationUri : verificationUri // ignore: cast_nullable_to_non_nullable
as String?,verificationUriComplete: freezed == verificationUriComplete ? _self.verificationUriComplete : verificationUriComplete // ignore: cast_nullable_to_non_nullable
as String?,qrCodeUri: freezed == qrCodeUri ? _self.qrCodeUri : qrCodeUri // ignore: cast_nullable_to_non_nullable
as String?,expiresInSeconds: freezed == expiresInSeconds ? _self.expiresInSeconds : expiresInSeconds // ignore: cast_nullable_to_non_nullable
as int?,intervalSeconds: null == intervalSeconds ? _self.intervalSeconds : intervalSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
