// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WalletEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent()';
}


}

/// @nodoc
class $WalletEventCopyWith<$Res>  {
$WalletEventCopyWith(WalletEvent _, $Res Function(WalletEvent) __);
}


/// Adds pattern-matching-related methods to [WalletEvent].
extension WalletEventPatterns on WalletEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadWallet value)?  loadWallet,TResult Function( _TopUp value)?  topUp,TResult Function( _Withdraw value)?  withdraw,TResult Function( _SearchUsers value)?  searchUsers,TResult Function( _Transfer value)?  transfer,TResult Function( _ClearMessages value)?  clearMessages,TResult Function( _CheckHasPin value)?  checkHasPin,TResult Function( _CreatePin value)?  createPin,TResult Function( _VerifyPinAndWithdraw value)?  verifyPinAndWithdraw,TResult Function( _VerifyPinAndTransfer value)?  verifyPinAndTransfer,TResult Function( _VerifyPinAndContribute value)?  verifyPinAndContribute,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadWallet() when loadWallet != null:
return loadWallet(_that);case _TopUp() when topUp != null:
return topUp(_that);case _Withdraw() when withdraw != null:
return withdraw(_that);case _SearchUsers() when searchUsers != null:
return searchUsers(_that);case _Transfer() when transfer != null:
return transfer(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _CheckHasPin() when checkHasPin != null:
return checkHasPin(_that);case _CreatePin() when createPin != null:
return createPin(_that);case _VerifyPinAndWithdraw() when verifyPinAndWithdraw != null:
return verifyPinAndWithdraw(_that);case _VerifyPinAndTransfer() when verifyPinAndTransfer != null:
return verifyPinAndTransfer(_that);case _VerifyPinAndContribute() when verifyPinAndContribute != null:
return verifyPinAndContribute(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadWallet value)  loadWallet,required TResult Function( _TopUp value)  topUp,required TResult Function( _Withdraw value)  withdraw,required TResult Function( _SearchUsers value)  searchUsers,required TResult Function( _Transfer value)  transfer,required TResult Function( _ClearMessages value)  clearMessages,required TResult Function( _CheckHasPin value)  checkHasPin,required TResult Function( _CreatePin value)  createPin,required TResult Function( _VerifyPinAndWithdraw value)  verifyPinAndWithdraw,required TResult Function( _VerifyPinAndTransfer value)  verifyPinAndTransfer,required TResult Function( _VerifyPinAndContribute value)  verifyPinAndContribute,}){
final _that = this;
switch (_that) {
case _LoadWallet():
return loadWallet(_that);case _TopUp():
return topUp(_that);case _Withdraw():
return withdraw(_that);case _SearchUsers():
return searchUsers(_that);case _Transfer():
return transfer(_that);case _ClearMessages():
return clearMessages(_that);case _CheckHasPin():
return checkHasPin(_that);case _CreatePin():
return createPin(_that);case _VerifyPinAndWithdraw():
return verifyPinAndWithdraw(_that);case _VerifyPinAndTransfer():
return verifyPinAndTransfer(_that);case _VerifyPinAndContribute():
return verifyPinAndContribute(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadWallet value)?  loadWallet,TResult? Function( _TopUp value)?  topUp,TResult? Function( _Withdraw value)?  withdraw,TResult? Function( _SearchUsers value)?  searchUsers,TResult? Function( _Transfer value)?  transfer,TResult? Function( _ClearMessages value)?  clearMessages,TResult? Function( _CheckHasPin value)?  checkHasPin,TResult? Function( _CreatePin value)?  createPin,TResult? Function( _VerifyPinAndWithdraw value)?  verifyPinAndWithdraw,TResult? Function( _VerifyPinAndTransfer value)?  verifyPinAndTransfer,TResult? Function( _VerifyPinAndContribute value)?  verifyPinAndContribute,}){
final _that = this;
switch (_that) {
case _LoadWallet() when loadWallet != null:
return loadWallet(_that);case _TopUp() when topUp != null:
return topUp(_that);case _Withdraw() when withdraw != null:
return withdraw(_that);case _SearchUsers() when searchUsers != null:
return searchUsers(_that);case _Transfer() when transfer != null:
return transfer(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _CheckHasPin() when checkHasPin != null:
return checkHasPin(_that);case _CreatePin() when createPin != null:
return createPin(_that);case _VerifyPinAndWithdraw() when verifyPinAndWithdraw != null:
return verifyPinAndWithdraw(_that);case _VerifyPinAndTransfer() when verifyPinAndTransfer != null:
return verifyPinAndTransfer(_that);case _VerifyPinAndContribute() when verifyPinAndContribute != null:
return verifyPinAndContribute(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadWallet,TResult Function( BuildContext context,  double amount)?  topUp,TResult Function( HashMap<String, dynamic> data)?  withdraw,TResult Function( String query)?  searchUsers,TResult Function( HashMap<String, dynamic> data)?  transfer,TResult Function()?  clearMessages,TResult Function()?  checkHasPin,TResult Function( String pin)?  createPin,TResult Function( String pin,  HashMap<String, dynamic> withdrawalData)?  verifyPinAndWithdraw,TResult Function( String pin,  HashMap<String, dynamic> transferData)?  verifyPinAndTransfer,TResult Function( String pin,  String fundingId,  FundingType fundingType,  double amount,  VoidCallback onSuccess,   Function(String) onError)?  verifyPinAndContribute,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadWallet() when loadWallet != null:
return loadWallet();case _TopUp() when topUp != null:
return topUp(_that.context,_that.amount);case _Withdraw() when withdraw != null:
return withdraw(_that.data);case _SearchUsers() when searchUsers != null:
return searchUsers(_that.query);case _Transfer() when transfer != null:
return transfer(_that.data);case _ClearMessages() when clearMessages != null:
return clearMessages();case _CheckHasPin() when checkHasPin != null:
return checkHasPin();case _CreatePin() when createPin != null:
return createPin(_that.pin);case _VerifyPinAndWithdraw() when verifyPinAndWithdraw != null:
return verifyPinAndWithdraw(_that.pin,_that.withdrawalData);case _VerifyPinAndTransfer() when verifyPinAndTransfer != null:
return verifyPinAndTransfer(_that.pin,_that.transferData);case _VerifyPinAndContribute() when verifyPinAndContribute != null:
return verifyPinAndContribute(_that.pin,_that.fundingId,_that.fundingType,_that.amount,_that.onSuccess,_that.onError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadWallet,required TResult Function( BuildContext context,  double amount)  topUp,required TResult Function( HashMap<String, dynamic> data)  withdraw,required TResult Function( String query)  searchUsers,required TResult Function( HashMap<String, dynamic> data)  transfer,required TResult Function()  clearMessages,required TResult Function()  checkHasPin,required TResult Function( String pin)  createPin,required TResult Function( String pin,  HashMap<String, dynamic> withdrawalData)  verifyPinAndWithdraw,required TResult Function( String pin,  HashMap<String, dynamic> transferData)  verifyPinAndTransfer,required TResult Function( String pin,  String fundingId,  FundingType fundingType,  double amount,  VoidCallback onSuccess,   Function(String) onError)  verifyPinAndContribute,}) {final _that = this;
switch (_that) {
case _LoadWallet():
return loadWallet();case _TopUp():
return topUp(_that.context,_that.amount);case _Withdraw():
return withdraw(_that.data);case _SearchUsers():
return searchUsers(_that.query);case _Transfer():
return transfer(_that.data);case _ClearMessages():
return clearMessages();case _CheckHasPin():
return checkHasPin();case _CreatePin():
return createPin(_that.pin);case _VerifyPinAndWithdraw():
return verifyPinAndWithdraw(_that.pin,_that.withdrawalData);case _VerifyPinAndTransfer():
return verifyPinAndTransfer(_that.pin,_that.transferData);case _VerifyPinAndContribute():
return verifyPinAndContribute(_that.pin,_that.fundingId,_that.fundingType,_that.amount,_that.onSuccess,_that.onError);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadWallet,TResult? Function( BuildContext context,  double amount)?  topUp,TResult? Function( HashMap<String, dynamic> data)?  withdraw,TResult? Function( String query)?  searchUsers,TResult? Function( HashMap<String, dynamic> data)?  transfer,TResult? Function()?  clearMessages,TResult? Function()?  checkHasPin,TResult? Function( String pin)?  createPin,TResult? Function( String pin,  HashMap<String, dynamic> withdrawalData)?  verifyPinAndWithdraw,TResult? Function( String pin,  HashMap<String, dynamic> transferData)?  verifyPinAndTransfer,TResult? Function( String pin,  String fundingId,  FundingType fundingType,  double amount,  VoidCallback onSuccess,   Function(String) onError)?  verifyPinAndContribute,}) {final _that = this;
switch (_that) {
case _LoadWallet() when loadWallet != null:
return loadWallet();case _TopUp() when topUp != null:
return topUp(_that.context,_that.amount);case _Withdraw() when withdraw != null:
return withdraw(_that.data);case _SearchUsers() when searchUsers != null:
return searchUsers(_that.query);case _Transfer() when transfer != null:
return transfer(_that.data);case _ClearMessages() when clearMessages != null:
return clearMessages();case _CheckHasPin() when checkHasPin != null:
return checkHasPin();case _CreatePin() when createPin != null:
return createPin(_that.pin);case _VerifyPinAndWithdraw() when verifyPinAndWithdraw != null:
return verifyPinAndWithdraw(_that.pin,_that.withdrawalData);case _VerifyPinAndTransfer() when verifyPinAndTransfer != null:
return verifyPinAndTransfer(_that.pin,_that.transferData);case _VerifyPinAndContribute() when verifyPinAndContribute != null:
return verifyPinAndContribute(_that.pin,_that.fundingId,_that.fundingType,_that.amount,_that.onSuccess,_that.onError);case _:
  return null;

}
}

}

/// @nodoc


class _LoadWallet with DiagnosticableTreeMixin implements WalletEvent {
  const _LoadWallet();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.loadWallet'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadWallet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.loadWallet()';
}


}




/// @nodoc


class _TopUp with DiagnosticableTreeMixin implements WalletEvent {
  const _TopUp({required this.context, required this.amount});
  

 final  BuildContext context;
 final  double amount;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopUpCopyWith<_TopUp> get copyWith => __$TopUpCopyWithImpl<_TopUp>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.topUp'))
    ..add(DiagnosticsProperty('context', context))..add(DiagnosticsProperty('amount', amount));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopUp&&(identical(other.context, context) || other.context == context)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,context,amount);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.topUp(context: $context, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$TopUpCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$TopUpCopyWith(_TopUp value, $Res Function(_TopUp) _then) = __$TopUpCopyWithImpl;
@useResult
$Res call({
 BuildContext context, double amount
});




}
/// @nodoc
class __$TopUpCopyWithImpl<$Res>
    implements _$TopUpCopyWith<$Res> {
  __$TopUpCopyWithImpl(this._self, this._then);

  final _TopUp _self;
  final $Res Function(_TopUp) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? context = null,Object? amount = null,}) {
  return _then(_TopUp(
context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as BuildContext,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _Withdraw with DiagnosticableTreeMixin implements WalletEvent {
  const _Withdraw(this.data);
  

 final  HashMap<String, dynamic> data;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WithdrawCopyWith<_Withdraw> get copyWith => __$WithdrawCopyWithImpl<_Withdraw>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.withdraw'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Withdraw&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.withdraw(data: $data)';
}


}

/// @nodoc
abstract mixin class _$WithdrawCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$WithdrawCopyWith(_Withdraw value, $Res Function(_Withdraw) _then) = __$WithdrawCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$WithdrawCopyWithImpl<$Res>
    implements _$WithdrawCopyWith<$Res> {
  __$WithdrawCopyWithImpl(this._self, this._then);

  final _Withdraw _self;
  final $Res Function(_Withdraw) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Withdraw(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _SearchUsers with DiagnosticableTreeMixin implements WalletEvent {
  const _SearchUsers({required this.query});
  

 final  String query;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchUsersCopyWith<_SearchUsers> get copyWith => __$SearchUsersCopyWithImpl<_SearchUsers>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.searchUsers'))
    ..add(DiagnosticsProperty('query', query));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchUsers&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.searchUsers(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchUsersCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$SearchUsersCopyWith(_SearchUsers value, $Res Function(_SearchUsers) _then) = __$SearchUsersCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchUsersCopyWithImpl<$Res>
    implements _$SearchUsersCopyWith<$Res> {
  __$SearchUsersCopyWithImpl(this._self, this._then);

  final _SearchUsers _self;
  final $Res Function(_SearchUsers) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchUsers(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Transfer with DiagnosticableTreeMixin implements WalletEvent {
  const _Transfer(this.data);
  

 final  HashMap<String, dynamic> data;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransferCopyWith<_Transfer> get copyWith => __$TransferCopyWithImpl<_Transfer>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.transfer'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transfer&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.transfer(data: $data)';
}


}

/// @nodoc
abstract mixin class _$TransferCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$TransferCopyWith(_Transfer value, $Res Function(_Transfer) _then) = __$TransferCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$TransferCopyWithImpl<$Res>
    implements _$TransferCopyWith<$Res> {
  __$TransferCopyWithImpl(this._self, this._then);

  final _Transfer _self;
  final $Res Function(_Transfer) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Transfer(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _ClearMessages with DiagnosticableTreeMixin implements WalletEvent {
  const _ClearMessages();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.clearMessages'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.clearMessages()';
}


}




/// @nodoc


class _CheckHasPin with DiagnosticableTreeMixin implements WalletEvent {
  const _CheckHasPin();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.checkHasPin'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckHasPin);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.checkHasPin()';
}


}




/// @nodoc


class _CreatePin with DiagnosticableTreeMixin implements WalletEvent {
  const _CreatePin({required this.pin});
  

 final  String pin;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePinCopyWith<_CreatePin> get copyWith => __$CreatePinCopyWithImpl<_CreatePin>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.createPin'))
    ..add(DiagnosticsProperty('pin', pin));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePin&&(identical(other.pin, pin) || other.pin == pin));
}


@override
int get hashCode => Object.hash(runtimeType,pin);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.createPin(pin: $pin)';
}


}

/// @nodoc
abstract mixin class _$CreatePinCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$CreatePinCopyWith(_CreatePin value, $Res Function(_CreatePin) _then) = __$CreatePinCopyWithImpl;
@useResult
$Res call({
 String pin
});




}
/// @nodoc
class __$CreatePinCopyWithImpl<$Res>
    implements _$CreatePinCopyWith<$Res> {
  __$CreatePinCopyWithImpl(this._self, this._then);

  final _CreatePin _self;
  final $Res Function(_CreatePin) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,}) {
  return _then(_CreatePin(
pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _VerifyPinAndWithdraw with DiagnosticableTreeMixin implements WalletEvent {
  const _VerifyPinAndWithdraw({required this.pin, required this.withdrawalData});
  

 final  String pin;
 final  HashMap<String, dynamic> withdrawalData;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyPinAndWithdrawCopyWith<_VerifyPinAndWithdraw> get copyWith => __$VerifyPinAndWithdrawCopyWithImpl<_VerifyPinAndWithdraw>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.verifyPinAndWithdraw'))
    ..add(DiagnosticsProperty('pin', pin))..add(DiagnosticsProperty('withdrawalData', withdrawalData));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyPinAndWithdraw&&(identical(other.pin, pin) || other.pin == pin)&&const DeepCollectionEquality().equals(other.withdrawalData, withdrawalData));
}


@override
int get hashCode => Object.hash(runtimeType,pin,const DeepCollectionEquality().hash(withdrawalData));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.verifyPinAndWithdraw(pin: $pin, withdrawalData: $withdrawalData)';
}


}

/// @nodoc
abstract mixin class _$VerifyPinAndWithdrawCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$VerifyPinAndWithdrawCopyWith(_VerifyPinAndWithdraw value, $Res Function(_VerifyPinAndWithdraw) _then) = __$VerifyPinAndWithdrawCopyWithImpl;
@useResult
$Res call({
 String pin, HashMap<String, dynamic> withdrawalData
});




}
/// @nodoc
class __$VerifyPinAndWithdrawCopyWithImpl<$Res>
    implements _$VerifyPinAndWithdrawCopyWith<$Res> {
  __$VerifyPinAndWithdrawCopyWithImpl(this._self, this._then);

  final _VerifyPinAndWithdraw _self;
  final $Res Function(_VerifyPinAndWithdraw) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,Object? withdrawalData = null,}) {
  return _then(_VerifyPinAndWithdraw(
pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,withdrawalData: null == withdrawalData ? _self.withdrawalData : withdrawalData // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _VerifyPinAndTransfer with DiagnosticableTreeMixin implements WalletEvent {
  const _VerifyPinAndTransfer({required this.pin, required this.transferData});
  

 final  String pin;
 final  HashMap<String, dynamic> transferData;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyPinAndTransferCopyWith<_VerifyPinAndTransfer> get copyWith => __$VerifyPinAndTransferCopyWithImpl<_VerifyPinAndTransfer>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.verifyPinAndTransfer'))
    ..add(DiagnosticsProperty('pin', pin))..add(DiagnosticsProperty('transferData', transferData));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyPinAndTransfer&&(identical(other.pin, pin) || other.pin == pin)&&const DeepCollectionEquality().equals(other.transferData, transferData));
}


@override
int get hashCode => Object.hash(runtimeType,pin,const DeepCollectionEquality().hash(transferData));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.verifyPinAndTransfer(pin: $pin, transferData: $transferData)';
}


}

/// @nodoc
abstract mixin class _$VerifyPinAndTransferCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$VerifyPinAndTransferCopyWith(_VerifyPinAndTransfer value, $Res Function(_VerifyPinAndTransfer) _then) = __$VerifyPinAndTransferCopyWithImpl;
@useResult
$Res call({
 String pin, HashMap<String, dynamic> transferData
});




}
/// @nodoc
class __$VerifyPinAndTransferCopyWithImpl<$Res>
    implements _$VerifyPinAndTransferCopyWith<$Res> {
  __$VerifyPinAndTransferCopyWithImpl(this._self, this._then);

  final _VerifyPinAndTransfer _self;
  final $Res Function(_VerifyPinAndTransfer) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,Object? transferData = null,}) {
  return _then(_VerifyPinAndTransfer(
pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,transferData: null == transferData ? _self.transferData : transferData // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _VerifyPinAndContribute with DiagnosticableTreeMixin implements WalletEvent {
  const _VerifyPinAndContribute({required this.pin, required this.fundingId, required this.fundingType, required this.amount, required this.onSuccess, required this.onError});
  

 final  String pin;
 final  String fundingId;
 final  FundingType fundingType;
 final  double amount;
 final  VoidCallback onSuccess;
 final   Function(String) onError;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyPinAndContributeCopyWith<_VerifyPinAndContribute> get copyWith => __$VerifyPinAndContributeCopyWithImpl<_VerifyPinAndContribute>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletEvent.verifyPinAndContribute'))
    ..add(DiagnosticsProperty('pin', pin))..add(DiagnosticsProperty('fundingId', fundingId))..add(DiagnosticsProperty('fundingType', fundingType))..add(DiagnosticsProperty('amount', amount))..add(DiagnosticsProperty('onSuccess', onSuccess))..add(DiagnosticsProperty('onError', onError));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyPinAndContribute&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.fundingId, fundingId) || other.fundingId == fundingId)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onError, onError) || other.onError == onError));
}


@override
int get hashCode => Object.hash(runtimeType,pin,fundingId,fundingType,amount,onSuccess,onError);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletEvent.verifyPinAndContribute(pin: $pin, fundingId: $fundingId, fundingType: $fundingType, amount: $amount, onSuccess: $onSuccess, onError: $onError)';
}


}

/// @nodoc
abstract mixin class _$VerifyPinAndContributeCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory _$VerifyPinAndContributeCopyWith(_VerifyPinAndContribute value, $Res Function(_VerifyPinAndContribute) _then) = __$VerifyPinAndContributeCopyWithImpl;
@useResult
$Res call({
 String pin, String fundingId, FundingType fundingType, double amount, VoidCallback onSuccess,  Function(String) onError
});




}
/// @nodoc
class __$VerifyPinAndContributeCopyWithImpl<$Res>
    implements _$VerifyPinAndContributeCopyWith<$Res> {
  __$VerifyPinAndContributeCopyWithImpl(this._self, this._then);

  final _VerifyPinAndContribute _self;
  final $Res Function(_VerifyPinAndContribute) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,Object? fundingId = null,Object? fundingType = null,Object? amount = null,Object? onSuccess = null,Object? onError = null,}) {
  return _then(_VerifyPinAndContribute(
pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,fundingId: null == fundingId ? _self.fundingId : fundingId // ignore: cast_nullable_to_non_nullable
as String,fundingType: null == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as FundingType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback,onError: null == onError ? _self.onError : onError // ignore: cast_nullable_to_non_nullable
as  Function(String),
  ));
}


}

/// @nodoc
mixin _$WalletState implements DiagnosticableTreeMixin {

 WalletModel? get wallet; bool get isLoadingWallet; bool get isProcessingTransaction; List<Map<String, dynamic>> get searchedUsers; bool get isSearchingUsers; String? get errorMessage; String? get successMessage;// PIN-related state
 bool get isCheckingPin; bool get isCreatingPin; bool get isVerifyingPin; bool? get hasPin; bool get pinVerified;
/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletStateCopyWith<WalletState> get copyWith => _$WalletStateCopyWithImpl<WalletState>(this as WalletState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletState'))
    ..add(DiagnosticsProperty('wallet', wallet))..add(DiagnosticsProperty('isLoadingWallet', isLoadingWallet))..add(DiagnosticsProperty('isProcessingTransaction', isProcessingTransaction))..add(DiagnosticsProperty('searchedUsers', searchedUsers))..add(DiagnosticsProperty('isSearchingUsers', isSearchingUsers))..add(DiagnosticsProperty('errorMessage', errorMessage))..add(DiagnosticsProperty('successMessage', successMessage))..add(DiagnosticsProperty('isCheckingPin', isCheckingPin))..add(DiagnosticsProperty('isCreatingPin', isCreatingPin))..add(DiagnosticsProperty('isVerifyingPin', isVerifyingPin))..add(DiagnosticsProperty('hasPin', hasPin))..add(DiagnosticsProperty('pinVerified', pinVerified));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletState&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.isLoadingWallet, isLoadingWallet) || other.isLoadingWallet == isLoadingWallet)&&(identical(other.isProcessingTransaction, isProcessingTransaction) || other.isProcessingTransaction == isProcessingTransaction)&&const DeepCollectionEquality().equals(other.searchedUsers, searchedUsers)&&(identical(other.isSearchingUsers, isSearchingUsers) || other.isSearchingUsers == isSearchingUsers)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.isCheckingPin, isCheckingPin) || other.isCheckingPin == isCheckingPin)&&(identical(other.isCreatingPin, isCreatingPin) || other.isCreatingPin == isCreatingPin)&&(identical(other.isVerifyingPin, isVerifyingPin) || other.isVerifyingPin == isVerifyingPin)&&(identical(other.hasPin, hasPin) || other.hasPin == hasPin)&&(identical(other.pinVerified, pinVerified) || other.pinVerified == pinVerified));
}


@override
int get hashCode => Object.hash(runtimeType,wallet,isLoadingWallet,isProcessingTransaction,const DeepCollectionEquality().hash(searchedUsers),isSearchingUsers,errorMessage,successMessage,isCheckingPin,isCreatingPin,isVerifyingPin,hasPin,pinVerified);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletState(wallet: $wallet, isLoadingWallet: $isLoadingWallet, isProcessingTransaction: $isProcessingTransaction, searchedUsers: $searchedUsers, isSearchingUsers: $isSearchingUsers, errorMessage: $errorMessage, successMessage: $successMessage, isCheckingPin: $isCheckingPin, isCreatingPin: $isCreatingPin, isVerifyingPin: $isVerifyingPin, hasPin: $hasPin, pinVerified: $pinVerified)';
}


}

/// @nodoc
abstract mixin class $WalletStateCopyWith<$Res>  {
  factory $WalletStateCopyWith(WalletState value, $Res Function(WalletState) _then) = _$WalletStateCopyWithImpl;
@useResult
$Res call({
 WalletModel? wallet, bool isLoadingWallet, bool isProcessingTransaction, List<Map<String, dynamic>> searchedUsers, bool isSearchingUsers, String? errorMessage, String? successMessage, bool isCheckingPin, bool isCreatingPin, bool isVerifyingPin, bool? hasPin, bool pinVerified
});


$WalletModelCopyWith<$Res>? get wallet;

}
/// @nodoc
class _$WalletStateCopyWithImpl<$Res>
    implements $WalletStateCopyWith<$Res> {
  _$WalletStateCopyWithImpl(this._self, this._then);

  final WalletState _self;
  final $Res Function(WalletState) _then;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = freezed,Object? isLoadingWallet = null,Object? isProcessingTransaction = null,Object? searchedUsers = null,Object? isSearchingUsers = null,Object? errorMessage = freezed,Object? successMessage = freezed,Object? isCheckingPin = null,Object? isCreatingPin = null,Object? isVerifyingPin = null,Object? hasPin = freezed,Object? pinVerified = null,}) {
  return _then(_self.copyWith(
wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletModel?,isLoadingWallet: null == isLoadingWallet ? _self.isLoadingWallet : isLoadingWallet // ignore: cast_nullable_to_non_nullable
as bool,isProcessingTransaction: null == isProcessingTransaction ? _self.isProcessingTransaction : isProcessingTransaction // ignore: cast_nullable_to_non_nullable
as bool,searchedUsers: null == searchedUsers ? _self.searchedUsers : searchedUsers // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,isSearchingUsers: null == isSearchingUsers ? _self.isSearchingUsers : isSearchingUsers // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,isCheckingPin: null == isCheckingPin ? _self.isCheckingPin : isCheckingPin // ignore: cast_nullable_to_non_nullable
as bool,isCreatingPin: null == isCreatingPin ? _self.isCreatingPin : isCreatingPin // ignore: cast_nullable_to_non_nullable
as bool,isVerifyingPin: null == isVerifyingPin ? _self.isVerifyingPin : isVerifyingPin // ignore: cast_nullable_to_non_nullable
as bool,hasPin: freezed == hasPin ? _self.hasPin : hasPin // ignore: cast_nullable_to_non_nullable
as bool?,pinVerified: null == pinVerified ? _self.pinVerified : pinVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletModelCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $WalletModelCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}
}


/// Adds pattern-matching-related methods to [WalletState].
extension WalletStatePatterns on WalletState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletState value)  $default,){
final _that = this;
switch (_that) {
case _WalletState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletState value)?  $default,){
final _that = this;
switch (_that) {
case _WalletState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WalletModel? wallet,  bool isLoadingWallet,  bool isProcessingTransaction,  List<Map<String, dynamic>> searchedUsers,  bool isSearchingUsers,  String? errorMessage,  String? successMessage,  bool isCheckingPin,  bool isCreatingPin,  bool isVerifyingPin,  bool? hasPin,  bool pinVerified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletState() when $default != null:
return $default(_that.wallet,_that.isLoadingWallet,_that.isProcessingTransaction,_that.searchedUsers,_that.isSearchingUsers,_that.errorMessage,_that.successMessage,_that.isCheckingPin,_that.isCreatingPin,_that.isVerifyingPin,_that.hasPin,_that.pinVerified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WalletModel? wallet,  bool isLoadingWallet,  bool isProcessingTransaction,  List<Map<String, dynamic>> searchedUsers,  bool isSearchingUsers,  String? errorMessage,  String? successMessage,  bool isCheckingPin,  bool isCreatingPin,  bool isVerifyingPin,  bool? hasPin,  bool pinVerified)  $default,) {final _that = this;
switch (_that) {
case _WalletState():
return $default(_that.wallet,_that.isLoadingWallet,_that.isProcessingTransaction,_that.searchedUsers,_that.isSearchingUsers,_that.errorMessage,_that.successMessage,_that.isCheckingPin,_that.isCreatingPin,_that.isVerifyingPin,_that.hasPin,_that.pinVerified);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WalletModel? wallet,  bool isLoadingWallet,  bool isProcessingTransaction,  List<Map<String, dynamic>> searchedUsers,  bool isSearchingUsers,  String? errorMessage,  String? successMessage,  bool isCheckingPin,  bool isCreatingPin,  bool isVerifyingPin,  bool? hasPin,  bool pinVerified)?  $default,) {final _that = this;
switch (_that) {
case _WalletState() when $default != null:
return $default(_that.wallet,_that.isLoadingWallet,_that.isProcessingTransaction,_that.searchedUsers,_that.isSearchingUsers,_that.errorMessage,_that.successMessage,_that.isCheckingPin,_that.isCreatingPin,_that.isVerifyingPin,_that.hasPin,_that.pinVerified);case _:
  return null;

}
}

}

/// @nodoc


class _WalletState with DiagnosticableTreeMixin implements WalletState {
  const _WalletState({this.wallet, this.isLoadingWallet = false, this.isProcessingTransaction = false, final  List<Map<String, dynamic>> searchedUsers = const [], this.isSearchingUsers = false, this.errorMessage, this.successMessage, this.isCheckingPin = false, this.isCreatingPin = false, this.isVerifyingPin = false, this.hasPin, this.pinVerified = false}): _searchedUsers = searchedUsers;
  

@override final  WalletModel? wallet;
@override@JsonKey() final  bool isLoadingWallet;
@override@JsonKey() final  bool isProcessingTransaction;
 final  List<Map<String, dynamic>> _searchedUsers;
@override@JsonKey() List<Map<String, dynamic>> get searchedUsers {
  if (_searchedUsers is EqualUnmodifiableListView) return _searchedUsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchedUsers);
}

@override@JsonKey() final  bool isSearchingUsers;
@override final  String? errorMessage;
@override final  String? successMessage;
// PIN-related state
@override@JsonKey() final  bool isCheckingPin;
@override@JsonKey() final  bool isCreatingPin;
@override@JsonKey() final  bool isVerifyingPin;
@override final  bool? hasPin;
@override@JsonKey() final  bool pinVerified;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletStateCopyWith<_WalletState> get copyWith => __$WalletStateCopyWithImpl<_WalletState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'WalletState'))
    ..add(DiagnosticsProperty('wallet', wallet))..add(DiagnosticsProperty('isLoadingWallet', isLoadingWallet))..add(DiagnosticsProperty('isProcessingTransaction', isProcessingTransaction))..add(DiagnosticsProperty('searchedUsers', searchedUsers))..add(DiagnosticsProperty('isSearchingUsers', isSearchingUsers))..add(DiagnosticsProperty('errorMessage', errorMessage))..add(DiagnosticsProperty('successMessage', successMessage))..add(DiagnosticsProperty('isCheckingPin', isCheckingPin))..add(DiagnosticsProperty('isCreatingPin', isCreatingPin))..add(DiagnosticsProperty('isVerifyingPin', isVerifyingPin))..add(DiagnosticsProperty('hasPin', hasPin))..add(DiagnosticsProperty('pinVerified', pinVerified));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletState&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.isLoadingWallet, isLoadingWallet) || other.isLoadingWallet == isLoadingWallet)&&(identical(other.isProcessingTransaction, isProcessingTransaction) || other.isProcessingTransaction == isProcessingTransaction)&&const DeepCollectionEquality().equals(other._searchedUsers, _searchedUsers)&&(identical(other.isSearchingUsers, isSearchingUsers) || other.isSearchingUsers == isSearchingUsers)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.isCheckingPin, isCheckingPin) || other.isCheckingPin == isCheckingPin)&&(identical(other.isCreatingPin, isCreatingPin) || other.isCreatingPin == isCreatingPin)&&(identical(other.isVerifyingPin, isVerifyingPin) || other.isVerifyingPin == isVerifyingPin)&&(identical(other.hasPin, hasPin) || other.hasPin == hasPin)&&(identical(other.pinVerified, pinVerified) || other.pinVerified == pinVerified));
}


@override
int get hashCode => Object.hash(runtimeType,wallet,isLoadingWallet,isProcessingTransaction,const DeepCollectionEquality().hash(_searchedUsers),isSearchingUsers,errorMessage,successMessage,isCheckingPin,isCreatingPin,isVerifyingPin,hasPin,pinVerified);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'WalletState(wallet: $wallet, isLoadingWallet: $isLoadingWallet, isProcessingTransaction: $isProcessingTransaction, searchedUsers: $searchedUsers, isSearchingUsers: $isSearchingUsers, errorMessage: $errorMessage, successMessage: $successMessage, isCheckingPin: $isCheckingPin, isCreatingPin: $isCreatingPin, isVerifyingPin: $isVerifyingPin, hasPin: $hasPin, pinVerified: $pinVerified)';
}


}

/// @nodoc
abstract mixin class _$WalletStateCopyWith<$Res> implements $WalletStateCopyWith<$Res> {
  factory _$WalletStateCopyWith(_WalletState value, $Res Function(_WalletState) _then) = __$WalletStateCopyWithImpl;
@override @useResult
$Res call({
 WalletModel? wallet, bool isLoadingWallet, bool isProcessingTransaction, List<Map<String, dynamic>> searchedUsers, bool isSearchingUsers, String? errorMessage, String? successMessage, bool isCheckingPin, bool isCreatingPin, bool isVerifyingPin, bool? hasPin, bool pinVerified
});


@override $WalletModelCopyWith<$Res>? get wallet;

}
/// @nodoc
class __$WalletStateCopyWithImpl<$Res>
    implements _$WalletStateCopyWith<$Res> {
  __$WalletStateCopyWithImpl(this._self, this._then);

  final _WalletState _self;
  final $Res Function(_WalletState) _then;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = freezed,Object? isLoadingWallet = null,Object? isProcessingTransaction = null,Object? searchedUsers = null,Object? isSearchingUsers = null,Object? errorMessage = freezed,Object? successMessage = freezed,Object? isCheckingPin = null,Object? isCreatingPin = null,Object? isVerifyingPin = null,Object? hasPin = freezed,Object? pinVerified = null,}) {
  return _then(_WalletState(
wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletModel?,isLoadingWallet: null == isLoadingWallet ? _self.isLoadingWallet : isLoadingWallet // ignore: cast_nullable_to_non_nullable
as bool,isProcessingTransaction: null == isProcessingTransaction ? _self.isProcessingTransaction : isProcessingTransaction // ignore: cast_nullable_to_non_nullable
as bool,searchedUsers: null == searchedUsers ? _self._searchedUsers : searchedUsers // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,isSearchingUsers: null == isSearchingUsers ? _self.isSearchingUsers : isSearchingUsers // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,isCheckingPin: null == isCheckingPin ? _self.isCheckingPin : isCheckingPin // ignore: cast_nullable_to_non_nullable
as bool,isCreatingPin: null == isCreatingPin ? _self.isCreatingPin : isCreatingPin // ignore: cast_nullable_to_non_nullable
as bool,isVerifyingPin: null == isVerifyingPin ? _self.isVerifyingPin : isVerifyingPin // ignore: cast_nullable_to_non_nullable
as bool,hasPin: freezed == hasPin ? _self.hasPin : hasPin // ignore: cast_nullable_to_non_nullable
as bool?,pinVerified: null == pinVerified ? _self.pinVerified : pinVerified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletModelCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $WalletModelCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}
}

// dart format on
