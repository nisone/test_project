// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'funding_transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FundingTransactionModel {

 String get id;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'funding_id') String get fundingId;@JsonKey(name: 'funding_type') FundingType get fundingType; double get amount; String get reference;@JsonKey(name: 'transaction_status') TransactionStatus get transactionStatus;
/// Create a copy of FundingTransactionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FundingTransactionModelCopyWith<FundingTransactionModel> get copyWith => _$FundingTransactionModelCopyWithImpl<FundingTransactionModel>(this as FundingTransactionModel, _$identity);

  /// Serializes this FundingTransactionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FundingTransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fundingId, fundingId) || other.fundingId == fundingId)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.transactionStatus, transactionStatus) || other.transactionStatus == transactionStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,userId,fundingId,fundingType,amount,reference,transactionStatus);

@override
String toString() {
  return 'FundingTransactionModel(id: $id, createdAt: $createdAt, userId: $userId, fundingId: $fundingId, fundingType: $fundingType, amount: $amount, reference: $reference, transactionStatus: $transactionStatus)';
}


}

/// @nodoc
abstract mixin class $FundingTransactionModelCopyWith<$Res>  {
  factory $FundingTransactionModelCopyWith(FundingTransactionModel value, $Res Function(FundingTransactionModel) _then) = _$FundingTransactionModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'funding_id') String fundingId,@JsonKey(name: 'funding_type') FundingType fundingType, double amount, String reference,@JsonKey(name: 'transaction_status') TransactionStatus transactionStatus
});




}
/// @nodoc
class _$FundingTransactionModelCopyWithImpl<$Res>
    implements $FundingTransactionModelCopyWith<$Res> {
  _$FundingTransactionModelCopyWithImpl(this._self, this._then);

  final FundingTransactionModel _self;
  final $Res Function(FundingTransactionModel) _then;

/// Create a copy of FundingTransactionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? userId = null,Object? fundingId = null,Object? fundingType = null,Object? amount = null,Object? reference = null,Object? transactionStatus = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fundingId: null == fundingId ? _self.fundingId : fundingId // ignore: cast_nullable_to_non_nullable
as String,fundingType: null == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as FundingType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,transactionStatus: null == transactionStatus ? _self.transactionStatus : transactionStatus // ignore: cast_nullable_to_non_nullable
as TransactionStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [FundingTransactionModel].
extension FundingTransactionModelPatterns on FundingTransactionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FundingTransactionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FundingTransactionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FundingTransactionModel value)  $default,){
final _that = this;
switch (_that) {
case _FundingTransactionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FundingTransactionModel value)?  $default,){
final _that = this;
switch (_that) {
case _FundingTransactionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'funding_id')  String fundingId, @JsonKey(name: 'funding_type')  FundingType fundingType,  double amount,  String reference, @JsonKey(name: 'transaction_status')  TransactionStatus transactionStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FundingTransactionModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.userId,_that.fundingId,_that.fundingType,_that.amount,_that.reference,_that.transactionStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'funding_id')  String fundingId, @JsonKey(name: 'funding_type')  FundingType fundingType,  double amount,  String reference, @JsonKey(name: 'transaction_status')  TransactionStatus transactionStatus)  $default,) {final _that = this;
switch (_that) {
case _FundingTransactionModel():
return $default(_that.id,_that.createdAt,_that.userId,_that.fundingId,_that.fundingType,_that.amount,_that.reference,_that.transactionStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'funding_id')  String fundingId, @JsonKey(name: 'funding_type')  FundingType fundingType,  double amount,  String reference, @JsonKey(name: 'transaction_status')  TransactionStatus transactionStatus)?  $default,) {final _that = this;
switch (_that) {
case _FundingTransactionModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.userId,_that.fundingId,_that.fundingType,_that.amount,_that.reference,_that.transactionStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FundingTransactionModel implements FundingTransactionModel {
  const _FundingTransactionModel({required this.id, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'funding_id') required this.fundingId, @JsonKey(name: 'funding_type') required this.fundingType, required this.amount, required this.reference, @JsonKey(name: 'transaction_status') required this.transactionStatus});
  factory _FundingTransactionModel.fromJson(Map<String, dynamic> json) => _$FundingTransactionModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'funding_id') final  String fundingId;
@override@JsonKey(name: 'funding_type') final  FundingType fundingType;
@override final  double amount;
@override final  String reference;
@override@JsonKey(name: 'transaction_status') final  TransactionStatus transactionStatus;

/// Create a copy of FundingTransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FundingTransactionModelCopyWith<_FundingTransactionModel> get copyWith => __$FundingTransactionModelCopyWithImpl<_FundingTransactionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FundingTransactionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FundingTransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fundingId, fundingId) || other.fundingId == fundingId)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.transactionStatus, transactionStatus) || other.transactionStatus == transactionStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,userId,fundingId,fundingType,amount,reference,transactionStatus);

@override
String toString() {
  return 'FundingTransactionModel(id: $id, createdAt: $createdAt, userId: $userId, fundingId: $fundingId, fundingType: $fundingType, amount: $amount, reference: $reference, transactionStatus: $transactionStatus)';
}


}

/// @nodoc
abstract mixin class _$FundingTransactionModelCopyWith<$Res> implements $FundingTransactionModelCopyWith<$Res> {
  factory _$FundingTransactionModelCopyWith(_FundingTransactionModel value, $Res Function(_FundingTransactionModel) _then) = __$FundingTransactionModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'funding_id') String fundingId,@JsonKey(name: 'funding_type') FundingType fundingType, double amount, String reference,@JsonKey(name: 'transaction_status') TransactionStatus transactionStatus
});




}
/// @nodoc
class __$FundingTransactionModelCopyWithImpl<$Res>
    implements _$FundingTransactionModelCopyWith<$Res> {
  __$FundingTransactionModelCopyWithImpl(this._self, this._then);

  final _FundingTransactionModel _self;
  final $Res Function(_FundingTransactionModel) _then;

/// Create a copy of FundingTransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? userId = null,Object? fundingId = null,Object? fundingType = null,Object? amount = null,Object? reference = null,Object? transactionStatus = null,}) {
  return _then(_FundingTransactionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fundingId: null == fundingId ? _self.fundingId : fundingId // ignore: cast_nullable_to_non_nullable
as String,fundingType: null == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as FundingType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,transactionStatus: null == transactionStatus ? _self.transactionStatus : transactionStatus // ignore: cast_nullable_to_non_nullable
as TransactionStatus,
  ));
}


}

// dart format on
