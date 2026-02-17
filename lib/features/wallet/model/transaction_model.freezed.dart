// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionModel {

 String get id;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'user_id') String get userId; double get amount; String? get ref; TransactionType? get type; TransactionStatus? get status;@JsonKey(name: 'account_name') String? get accountName;@JsonKey(name: 'account_number') String? get accountNumber;@JsonKey(name: 'bank_code') String? get bankCode;@JsonKey(name: 'bank_name') String? get bankName;@JsonKey(name: 'other_user_id') String? get otherUserId;// Joined field for display purposes (when fetching with user details)
@JsonKey(name: 'other_user') Map<String, dynamic>? get otherUser;
/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionModelCopyWith<TransactionModel> get copyWith => _$TransactionModelCopyWithImpl<TransactionModel>(this as TransactionModel, _$identity);

  /// Serializes this TransactionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.ref, ref) || other.ref == ref)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.bankCode, bankCode) || other.bankCode == bankCode)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.otherUserId, otherUserId) || other.otherUserId == otherUserId)&&const DeepCollectionEquality().equals(other.otherUser, otherUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,userId,amount,ref,type,status,accountName,accountNumber,bankCode,bankName,otherUserId,const DeepCollectionEquality().hash(otherUser));

@override
String toString() {
  return 'TransactionModel(id: $id, createdAt: $createdAt, userId: $userId, amount: $amount, ref: $ref, type: $type, status: $status, accountName: $accountName, accountNumber: $accountNumber, bankCode: $bankCode, bankName: $bankName, otherUserId: $otherUserId, otherUser: $otherUser)';
}


}

/// @nodoc
abstract mixin class $TransactionModelCopyWith<$Res>  {
  factory $TransactionModelCopyWith(TransactionModel value, $Res Function(TransactionModel) _then) = _$TransactionModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'user_id') String userId, double amount, String? ref, TransactionType? type, TransactionStatus? status,@JsonKey(name: 'account_name') String? accountName,@JsonKey(name: 'account_number') String? accountNumber,@JsonKey(name: 'bank_code') String? bankCode,@JsonKey(name: 'bank_name') String? bankName,@JsonKey(name: 'other_user_id') String? otherUserId,@JsonKey(name: 'other_user') Map<String, dynamic>? otherUser
});




}
/// @nodoc
class _$TransactionModelCopyWithImpl<$Res>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._self, this._then);

  final TransactionModel _self;
  final $Res Function(TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? userId = null,Object? amount = null,Object? ref = freezed,Object? type = freezed,Object? status = freezed,Object? accountName = freezed,Object? accountNumber = freezed,Object? bankCode = freezed,Object? bankName = freezed,Object? otherUserId = freezed,Object? otherUser = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,ref: freezed == ref ? _self.ref : ref // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,accountName: freezed == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String?,accountNumber: freezed == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankCode: freezed == bankCode ? _self.bankCode : bankCode // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,otherUserId: freezed == otherUserId ? _self.otherUserId : otherUserId // ignore: cast_nullable_to_non_nullable
as String?,otherUser: freezed == otherUser ? _self.otherUser : otherUser // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionModel].
extension TransactionModelPatterns on TransactionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionModel value)  $default,){
final _that = this;
switch (_that) {
case _TransactionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionModel value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'user_id')  String userId,  double amount,  String? ref,  TransactionType? type,  TransactionStatus? status, @JsonKey(name: 'account_name')  String? accountName, @JsonKey(name: 'account_number')  String? accountNumber, @JsonKey(name: 'bank_code')  String? bankCode, @JsonKey(name: 'bank_name')  String? bankName, @JsonKey(name: 'other_user_id')  String? otherUserId, @JsonKey(name: 'other_user')  Map<String, dynamic>? otherUser)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.userId,_that.amount,_that.ref,_that.type,_that.status,_that.accountName,_that.accountNumber,_that.bankCode,_that.bankName,_that.otherUserId,_that.otherUser);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'user_id')  String userId,  double amount,  String? ref,  TransactionType? type,  TransactionStatus? status, @JsonKey(name: 'account_name')  String? accountName, @JsonKey(name: 'account_number')  String? accountNumber, @JsonKey(name: 'bank_code')  String? bankCode, @JsonKey(name: 'bank_name')  String? bankName, @JsonKey(name: 'other_user_id')  String? otherUserId, @JsonKey(name: 'other_user')  Map<String, dynamic>? otherUser)  $default,) {final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that.id,_that.createdAt,_that.userId,_that.amount,_that.ref,_that.type,_that.status,_that.accountName,_that.accountNumber,_that.bankCode,_that.bankName,_that.otherUserId,_that.otherUser);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'user_id')  String userId,  double amount,  String? ref,  TransactionType? type,  TransactionStatus? status, @JsonKey(name: 'account_name')  String? accountName, @JsonKey(name: 'account_number')  String? accountNumber, @JsonKey(name: 'bank_code')  String? bankCode, @JsonKey(name: 'bank_name')  String? bankName, @JsonKey(name: 'other_user_id')  String? otherUserId, @JsonKey(name: 'other_user')  Map<String, dynamic>? otherUser)?  $default,) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.userId,_that.amount,_that.ref,_that.type,_that.status,_that.accountName,_that.accountNumber,_that.bankCode,_that.bankName,_that.otherUserId,_that.otherUser);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionModel implements TransactionModel {
  const _TransactionModel({required this.id, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'user_id') required this.userId, required this.amount, this.ref, this.type, this.status, @JsonKey(name: 'account_name') this.accountName, @JsonKey(name: 'account_number') this.accountNumber, @JsonKey(name: 'bank_code') this.bankCode, @JsonKey(name: 'bank_name') this.bankName, @JsonKey(name: 'other_user_id') this.otherUserId, @JsonKey(name: 'other_user') final  Map<String, dynamic>? otherUser}): _otherUser = otherUser;
  factory _TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  double amount;
@override final  String? ref;
@override final  TransactionType? type;
@override final  TransactionStatus? status;
@override@JsonKey(name: 'account_name') final  String? accountName;
@override@JsonKey(name: 'account_number') final  String? accountNumber;
@override@JsonKey(name: 'bank_code') final  String? bankCode;
@override@JsonKey(name: 'bank_name') final  String? bankName;
@override@JsonKey(name: 'other_user_id') final  String? otherUserId;
// Joined field for display purposes (when fetching with user details)
 final  Map<String, dynamic>? _otherUser;
// Joined field for display purposes (when fetching with user details)
@override@JsonKey(name: 'other_user') Map<String, dynamic>? get otherUser {
  final value = _otherUser;
  if (value == null) return null;
  if (_otherUser is EqualUnmodifiableMapView) return _otherUser;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionModelCopyWith<_TransactionModel> get copyWith => __$TransactionModelCopyWithImpl<_TransactionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.ref, ref) || other.ref == ref)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.bankCode, bankCode) || other.bankCode == bankCode)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.otherUserId, otherUserId) || other.otherUserId == otherUserId)&&const DeepCollectionEquality().equals(other._otherUser, _otherUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,userId,amount,ref,type,status,accountName,accountNumber,bankCode,bankName,otherUserId,const DeepCollectionEquality().hash(_otherUser));

@override
String toString() {
  return 'TransactionModel(id: $id, createdAt: $createdAt, userId: $userId, amount: $amount, ref: $ref, type: $type, status: $status, accountName: $accountName, accountNumber: $accountNumber, bankCode: $bankCode, bankName: $bankName, otherUserId: $otherUserId, otherUser: $otherUser)';
}


}

/// @nodoc
abstract mixin class _$TransactionModelCopyWith<$Res> implements $TransactionModelCopyWith<$Res> {
  factory _$TransactionModelCopyWith(_TransactionModel value, $Res Function(_TransactionModel) _then) = __$TransactionModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'user_id') String userId, double amount, String? ref, TransactionType? type, TransactionStatus? status,@JsonKey(name: 'account_name') String? accountName,@JsonKey(name: 'account_number') String? accountNumber,@JsonKey(name: 'bank_code') String? bankCode,@JsonKey(name: 'bank_name') String? bankName,@JsonKey(name: 'other_user_id') String? otherUserId,@JsonKey(name: 'other_user') Map<String, dynamic>? otherUser
});




}
/// @nodoc
class __$TransactionModelCopyWithImpl<$Res>
    implements _$TransactionModelCopyWith<$Res> {
  __$TransactionModelCopyWithImpl(this._self, this._then);

  final _TransactionModel _self;
  final $Res Function(_TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? userId = null,Object? amount = null,Object? ref = freezed,Object? type = freezed,Object? status = freezed,Object? accountName = freezed,Object? accountNumber = freezed,Object? bankCode = freezed,Object? bankName = freezed,Object? otherUserId = freezed,Object? otherUser = freezed,}) {
  return _then(_TransactionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,ref: freezed == ref ? _self.ref : ref // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,accountName: freezed == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String?,accountNumber: freezed == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankCode: freezed == bankCode ? _self.bankCode : bankCode // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,otherUserId: freezed == otherUserId ? _self.otherUserId : otherUserId // ignore: cast_nullable_to_non_nullable
as String?,otherUser: freezed == otherUser ? _self._otherUser : otherUser // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
