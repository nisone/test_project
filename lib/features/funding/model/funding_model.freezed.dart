// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'funding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FundingModel {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'cover_image_url') String? get coverImageUrl; String get title;@JsonKey(name: 'category_id') String? get categoryId;@JsonKey(name: 'goal_amount') double get goalAmount; String? get impact; String? get description;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'funding_type') FundingType? get fundingType;// Joined field from user_detail_view
@JsonKey(name: 'created_by', fromJson: _profileFromJson) ProfileModel? get createdBy;// Computed fields from funding_detail_view
@JsonKey(name: 'amount_raised') double get amountRaised;@JsonKey(name: 'total_donors') int get totalDonors;// Category fields from funding_categories
@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'category_description') String? get categoryDescription;
/// Create a copy of FundingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FundingModelCopyWith<FundingModel> get copyWith => _$FundingModelCopyWithImpl<FundingModel>(this as FundingModel, _$identity);

  /// Serializes this FundingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FundingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.goalAmount, goalAmount) || other.goalAmount == goalAmount)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.amountRaised, amountRaised) || other.amountRaised == amountRaised)&&(identical(other.totalDonors, totalDonors) || other.totalDonors == totalDonors)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryDescription, categoryDescription) || other.categoryDescription == categoryDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,coverImageUrl,title,categoryId,goalAmount,impact,description,createdAt,updatedAt,fundingType,createdBy,amountRaised,totalDonors,categoryName,categoryDescription);

@override
String toString() {
  return 'FundingModel(id: $id, userId: $userId, coverImageUrl: $coverImageUrl, title: $title, categoryId: $categoryId, goalAmount: $goalAmount, impact: $impact, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, fundingType: $fundingType, createdBy: $createdBy, amountRaised: $amountRaised, totalDonors: $totalDonors, categoryName: $categoryName, categoryDescription: $categoryDescription)';
}


}

/// @nodoc
abstract mixin class $FundingModelCopyWith<$Res>  {
  factory $FundingModelCopyWith(FundingModel value, $Res Function(FundingModel) _then) = _$FundingModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'cover_image_url') String? coverImageUrl, String title,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'goal_amount') double goalAmount, String? impact, String? description,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'funding_type') FundingType? fundingType,@JsonKey(name: 'created_by', fromJson: _profileFromJson) ProfileModel? createdBy,@JsonKey(name: 'amount_raised') double amountRaised,@JsonKey(name: 'total_donors') int totalDonors,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'category_description') String? categoryDescription
});


$ProfileModelCopyWith<$Res>? get createdBy;

}
/// @nodoc
class _$FundingModelCopyWithImpl<$Res>
    implements $FundingModelCopyWith<$Res> {
  _$FundingModelCopyWithImpl(this._self, this._then);

  final FundingModel _self;
  final $Res Function(FundingModel) _then;

/// Create a copy of FundingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? coverImageUrl = freezed,Object? title = null,Object? categoryId = freezed,Object? goalAmount = null,Object? impact = freezed,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? fundingType = freezed,Object? createdBy = freezed,Object? amountRaised = null,Object? totalDonors = null,Object? categoryName = freezed,Object? categoryDescription = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,goalAmount: null == goalAmount ? _self.goalAmount : goalAmount // ignore: cast_nullable_to_non_nullable
as double,impact: freezed == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,fundingType: freezed == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as FundingType?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as ProfileModel?,amountRaised: null == amountRaised ? _self.amountRaised : amountRaised // ignore: cast_nullable_to_non_nullable
as double,totalDonors: null == totalDonors ? _self.totalDonors : totalDonors // ignore: cast_nullable_to_non_nullable
as int,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryDescription: freezed == categoryDescription ? _self.categoryDescription : categoryDescription // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FundingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<$Res>? get createdBy {
    if (_self.createdBy == null) {
    return null;
  }

  return $ProfileModelCopyWith<$Res>(_self.createdBy!, (value) {
    return _then(_self.copyWith(createdBy: value));
  });
}
}


/// Adds pattern-matching-related methods to [FundingModel].
extension FundingModelPatterns on FundingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FundingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FundingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FundingModel value)  $default,){
final _that = this;
switch (_that) {
case _FundingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FundingModel value)?  $default,){
final _that = this;
switch (_that) {
case _FundingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'cover_image_url')  String? coverImageUrl,  String title, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'goal_amount')  double goalAmount,  String? impact,  String? description, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'funding_type')  FundingType? fundingType, @JsonKey(name: 'created_by', fromJson: _profileFromJson)  ProfileModel? createdBy, @JsonKey(name: 'amount_raised')  double amountRaised, @JsonKey(name: 'total_donors')  int totalDonors, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'category_description')  String? categoryDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FundingModel() when $default != null:
return $default(_that.id,_that.userId,_that.coverImageUrl,_that.title,_that.categoryId,_that.goalAmount,_that.impact,_that.description,_that.createdAt,_that.updatedAt,_that.fundingType,_that.createdBy,_that.amountRaised,_that.totalDonors,_that.categoryName,_that.categoryDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'cover_image_url')  String? coverImageUrl,  String title, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'goal_amount')  double goalAmount,  String? impact,  String? description, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'funding_type')  FundingType? fundingType, @JsonKey(name: 'created_by', fromJson: _profileFromJson)  ProfileModel? createdBy, @JsonKey(name: 'amount_raised')  double amountRaised, @JsonKey(name: 'total_donors')  int totalDonors, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'category_description')  String? categoryDescription)  $default,) {final _that = this;
switch (_that) {
case _FundingModel():
return $default(_that.id,_that.userId,_that.coverImageUrl,_that.title,_that.categoryId,_that.goalAmount,_that.impact,_that.description,_that.createdAt,_that.updatedAt,_that.fundingType,_that.createdBy,_that.amountRaised,_that.totalDonors,_that.categoryName,_that.categoryDescription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'cover_image_url')  String? coverImageUrl,  String title, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'goal_amount')  double goalAmount,  String? impact,  String? description, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'funding_type')  FundingType? fundingType, @JsonKey(name: 'created_by', fromJson: _profileFromJson)  ProfileModel? createdBy, @JsonKey(name: 'amount_raised')  double amountRaised, @JsonKey(name: 'total_donors')  int totalDonors, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'category_description')  String? categoryDescription)?  $default,) {final _that = this;
switch (_that) {
case _FundingModel() when $default != null:
return $default(_that.id,_that.userId,_that.coverImageUrl,_that.title,_that.categoryId,_that.goalAmount,_that.impact,_that.description,_that.createdAt,_that.updatedAt,_that.fundingType,_that.createdBy,_that.amountRaised,_that.totalDonors,_that.categoryName,_that.categoryDescription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FundingModel implements FundingModel {
  const _FundingModel({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'cover_image_url') this.coverImageUrl, required this.title, @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'goal_amount') required this.goalAmount, this.impact, this.description, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'funding_type') this.fundingType, @JsonKey(name: 'created_by', fromJson: _profileFromJson) this.createdBy, @JsonKey(name: 'amount_raised') this.amountRaised = 0, @JsonKey(name: 'total_donors') this.totalDonors = 0, @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'category_description') this.categoryDescription});
  factory _FundingModel.fromJson(Map<String, dynamic> json) => _$FundingModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override final  String title;
@override@JsonKey(name: 'category_id') final  String? categoryId;
@override@JsonKey(name: 'goal_amount') final  double goalAmount;
@override final  String? impact;
@override final  String? description;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'funding_type') final  FundingType? fundingType;
// Joined field from user_detail_view
@override@JsonKey(name: 'created_by', fromJson: _profileFromJson) final  ProfileModel? createdBy;
// Computed fields from funding_detail_view
@override@JsonKey(name: 'amount_raised') final  double amountRaised;
@override@JsonKey(name: 'total_donors') final  int totalDonors;
// Category fields from funding_categories
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'category_description') final  String? categoryDescription;

/// Create a copy of FundingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FundingModelCopyWith<_FundingModel> get copyWith => __$FundingModelCopyWithImpl<_FundingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FundingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FundingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.goalAmount, goalAmount) || other.goalAmount == goalAmount)&&(identical(other.impact, impact) || other.impact == impact)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.fundingType, fundingType) || other.fundingType == fundingType)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.amountRaised, amountRaised) || other.amountRaised == amountRaised)&&(identical(other.totalDonors, totalDonors) || other.totalDonors == totalDonors)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryDescription, categoryDescription) || other.categoryDescription == categoryDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,coverImageUrl,title,categoryId,goalAmount,impact,description,createdAt,updatedAt,fundingType,createdBy,amountRaised,totalDonors,categoryName,categoryDescription);

@override
String toString() {
  return 'FundingModel(id: $id, userId: $userId, coverImageUrl: $coverImageUrl, title: $title, categoryId: $categoryId, goalAmount: $goalAmount, impact: $impact, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, fundingType: $fundingType, createdBy: $createdBy, amountRaised: $amountRaised, totalDonors: $totalDonors, categoryName: $categoryName, categoryDescription: $categoryDescription)';
}


}

/// @nodoc
abstract mixin class _$FundingModelCopyWith<$Res> implements $FundingModelCopyWith<$Res> {
  factory _$FundingModelCopyWith(_FundingModel value, $Res Function(_FundingModel) _then) = __$FundingModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'cover_image_url') String? coverImageUrl, String title,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'goal_amount') double goalAmount, String? impact, String? description,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'funding_type') FundingType? fundingType,@JsonKey(name: 'created_by', fromJson: _profileFromJson) ProfileModel? createdBy,@JsonKey(name: 'amount_raised') double amountRaised,@JsonKey(name: 'total_donors') int totalDonors,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'category_description') String? categoryDescription
});


@override $ProfileModelCopyWith<$Res>? get createdBy;

}
/// @nodoc
class __$FundingModelCopyWithImpl<$Res>
    implements _$FundingModelCopyWith<$Res> {
  __$FundingModelCopyWithImpl(this._self, this._then);

  final _FundingModel _self;
  final $Res Function(_FundingModel) _then;

/// Create a copy of FundingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? coverImageUrl = freezed,Object? title = null,Object? categoryId = freezed,Object? goalAmount = null,Object? impact = freezed,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? fundingType = freezed,Object? createdBy = freezed,Object? amountRaised = null,Object? totalDonors = null,Object? categoryName = freezed,Object? categoryDescription = freezed,}) {
  return _then(_FundingModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,goalAmount: null == goalAmount ? _self.goalAmount : goalAmount // ignore: cast_nullable_to_non_nullable
as double,impact: freezed == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,fundingType: freezed == fundingType ? _self.fundingType : fundingType // ignore: cast_nullable_to_non_nullable
as FundingType?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as ProfileModel?,amountRaised: null == amountRaised ? _self.amountRaised : amountRaised // ignore: cast_nullable_to_non_nullable
as double,totalDonors: null == totalDonors ? _self.totalDonors : totalDonors // ignore: cast_nullable_to_non_nullable
as int,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryDescription: freezed == categoryDescription ? _self.categoryDescription : categoryDescription // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FundingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<$Res>? get createdBy {
    if (_self.createdBy == null) {
    return null;
  }

  return $ProfileModelCopyWith<$Res>(_self.createdBy!, (value) {
    return _then(_self.copyWith(createdBy: value));
  });
}
}

// dart format on
