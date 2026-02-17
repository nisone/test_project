// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceModel {

 String get id;@JsonKey(name: 'user_id') String get userId; String get title; String get description; String get address; double get price; String? get email;@JsonKey(name: 'phone_number') String? get phoneNumber;@JsonKey(name: 'category_id') String? get categoryId;@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'category_type') ServiceType? get categoryType;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;// User details
@JsonKey(name: 'user_fullname') String? get userFullname;@JsonKey(name: 'user_profile_image_url') String? get userProfileImageUrl;@JsonKey(name: 'user_is_verified') bool get userIsVerified;@JsonKey(name: 'user_profession') String? get userProfession;// Stats
@JsonKey(name: 'views_count') int get viewsCount;@JsonKey(name: 'review_count') int get reviewCount;@JsonKey(name: 'average_rating') double get averageRating;
/// Create a copy of ServiceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceModelCopyWith<ServiceModel> get copyWith => _$ServiceModelCopyWithImpl<ServiceModel>(this as ServiceModel, _$identity);

  /// Serializes this ServiceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.price, price) || other.price == price)&&(identical(other.email, email) || other.email == email)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.userProfileImageUrl, userProfileImageUrl) || other.userProfileImageUrl == userProfileImageUrl)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,title,description,address,price,email,phoneNumber,categoryId,categoryName,categoryType,imageUrl,createdAt,updatedAt,userFullname,userProfileImageUrl,userIsVerified,userProfession,viewsCount,reviewCount,averageRating]);

@override
String toString() {
  return 'ServiceModel(id: $id, userId: $userId, title: $title, description: $description, address: $address, price: $price, email: $email, phoneNumber: $phoneNumber, categoryId: $categoryId, categoryName: $categoryName, categoryType: $categoryType, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt, userFullname: $userFullname, userProfileImageUrl: $userProfileImageUrl, userIsVerified: $userIsVerified, userProfession: $userProfession, viewsCount: $viewsCount, reviewCount: $reviewCount, averageRating: $averageRating)';
}


}

/// @nodoc
abstract mixin class $ServiceModelCopyWith<$Res>  {
  factory $ServiceModelCopyWith(ServiceModel value, $Res Function(ServiceModel) _then) = _$ServiceModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title, String description, String address, double price, String? email,@JsonKey(name: 'phone_number') String? phoneNumber,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'category_type') ServiceType? categoryType,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'user_fullname') String? userFullname,@JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'views_count') int viewsCount,@JsonKey(name: 'review_count') int reviewCount,@JsonKey(name: 'average_rating') double averageRating
});




}
/// @nodoc
class _$ServiceModelCopyWithImpl<$Res>
    implements $ServiceModelCopyWith<$Res> {
  _$ServiceModelCopyWithImpl(this._self, this._then);

  final ServiceModel _self;
  final $Res Function(ServiceModel) _then;

/// Create a copy of ServiceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? description = null,Object? address = null,Object? price = null,Object? email = freezed,Object? phoneNumber = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? categoryType = freezed,Object? imageUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? userFullname = freezed,Object? userProfileImageUrl = freezed,Object? userIsVerified = null,Object? userProfession = freezed,Object? viewsCount = null,Object? reviewCount = null,Object? averageRating = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as ServiceType?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,userProfileImageUrl: freezed == userProfileImageUrl ? _self.userProfileImageUrl : userProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,viewsCount: null == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,averageRating: null == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceModel].
extension ServiceModelPatterns on ServiceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceModel value)  $default,){
final _that = this;
switch (_that) {
case _ServiceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceModel value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String description,  String address,  double price,  String? email, @JsonKey(name: 'phone_number')  String? phoneNumber, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'category_type')  ServiceType? categoryType, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'review_count')  int reviewCount, @JsonKey(name: 'average_rating')  double averageRating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceModel() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.description,_that.address,_that.price,_that.email,_that.phoneNumber,_that.categoryId,_that.categoryName,_that.categoryType,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.userFullname,_that.userProfileImageUrl,_that.userIsVerified,_that.userProfession,_that.viewsCount,_that.reviewCount,_that.averageRating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String description,  String address,  double price,  String? email, @JsonKey(name: 'phone_number')  String? phoneNumber, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'category_type')  ServiceType? categoryType, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'review_count')  int reviewCount, @JsonKey(name: 'average_rating')  double averageRating)  $default,) {final _that = this;
switch (_that) {
case _ServiceModel():
return $default(_that.id,_that.userId,_that.title,_that.description,_that.address,_that.price,_that.email,_that.phoneNumber,_that.categoryId,_that.categoryName,_that.categoryType,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.userFullname,_that.userProfileImageUrl,_that.userIsVerified,_that.userProfession,_that.viewsCount,_that.reviewCount,_that.averageRating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String title,  String description,  String address,  double price,  String? email, @JsonKey(name: 'phone_number')  String? phoneNumber, @JsonKey(name: 'category_id')  String? categoryId, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'category_type')  ServiceType? categoryType, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'review_count')  int reviewCount, @JsonKey(name: 'average_rating')  double averageRating)?  $default,) {final _that = this;
switch (_that) {
case _ServiceModel() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.description,_that.address,_that.price,_that.email,_that.phoneNumber,_that.categoryId,_that.categoryName,_that.categoryType,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.userFullname,_that.userProfileImageUrl,_that.userIsVerified,_that.userProfession,_that.viewsCount,_that.reviewCount,_that.averageRating);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceModel implements ServiceModel {
  const _ServiceModel({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.title, required this.description, required this.address, required this.price, this.email, @JsonKey(name: 'phone_number') this.phoneNumber, @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'category_type') this.categoryType, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'user_fullname') this.userFullname, @JsonKey(name: 'user_profile_image_url') this.userProfileImageUrl, @JsonKey(name: 'user_is_verified') this.userIsVerified = false, @JsonKey(name: 'user_profession') this.userProfession, @JsonKey(name: 'views_count') this.viewsCount = 0, @JsonKey(name: 'review_count') this.reviewCount = 0, @JsonKey(name: 'average_rating') this.averageRating = 0.0});
  factory _ServiceModel.fromJson(Map<String, dynamic> json) => _$ServiceModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String title;
@override final  String description;
@override final  String address;
@override final  double price;
@override final  String? email;
@override@JsonKey(name: 'phone_number') final  String? phoneNumber;
@override@JsonKey(name: 'category_id') final  String? categoryId;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'category_type') final  ServiceType? categoryType;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
// User details
@override@JsonKey(name: 'user_fullname') final  String? userFullname;
@override@JsonKey(name: 'user_profile_image_url') final  String? userProfileImageUrl;
@override@JsonKey(name: 'user_is_verified') final  bool userIsVerified;
@override@JsonKey(name: 'user_profession') final  String? userProfession;
// Stats
@override@JsonKey(name: 'views_count') final  int viewsCount;
@override@JsonKey(name: 'review_count') final  int reviewCount;
@override@JsonKey(name: 'average_rating') final  double averageRating;

/// Create a copy of ServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceModelCopyWith<_ServiceModel> get copyWith => __$ServiceModelCopyWithImpl<_ServiceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.price, price) || other.price == price)&&(identical(other.email, email) || other.email == email)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.userProfileImageUrl, userProfileImageUrl) || other.userProfileImageUrl == userProfileImageUrl)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,title,description,address,price,email,phoneNumber,categoryId,categoryName,categoryType,imageUrl,createdAt,updatedAt,userFullname,userProfileImageUrl,userIsVerified,userProfession,viewsCount,reviewCount,averageRating]);

@override
String toString() {
  return 'ServiceModel(id: $id, userId: $userId, title: $title, description: $description, address: $address, price: $price, email: $email, phoneNumber: $phoneNumber, categoryId: $categoryId, categoryName: $categoryName, categoryType: $categoryType, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt, userFullname: $userFullname, userProfileImageUrl: $userProfileImageUrl, userIsVerified: $userIsVerified, userProfession: $userProfession, viewsCount: $viewsCount, reviewCount: $reviewCount, averageRating: $averageRating)';
}


}

/// @nodoc
abstract mixin class _$ServiceModelCopyWith<$Res> implements $ServiceModelCopyWith<$Res> {
  factory _$ServiceModelCopyWith(_ServiceModel value, $Res Function(_ServiceModel) _then) = __$ServiceModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title, String description, String address, double price, String? email,@JsonKey(name: 'phone_number') String? phoneNumber,@JsonKey(name: 'category_id') String? categoryId,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'category_type') ServiceType? categoryType,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'user_fullname') String? userFullname,@JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'views_count') int viewsCount,@JsonKey(name: 'review_count') int reviewCount,@JsonKey(name: 'average_rating') double averageRating
});




}
/// @nodoc
class __$ServiceModelCopyWithImpl<$Res>
    implements _$ServiceModelCopyWith<$Res> {
  __$ServiceModelCopyWithImpl(this._self, this._then);

  final _ServiceModel _self;
  final $Res Function(_ServiceModel) _then;

/// Create a copy of ServiceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? description = null,Object? address = null,Object? price = null,Object? email = freezed,Object? phoneNumber = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? categoryType = freezed,Object? imageUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? userFullname = freezed,Object? userProfileImageUrl = freezed,Object? userIsVerified = null,Object? userProfession = freezed,Object? viewsCount = null,Object? reviewCount = null,Object? averageRating = null,}) {
  return _then(_ServiceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as ServiceType?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,userProfileImageUrl: freezed == userProfileImageUrl ? _self.userProfileImageUrl : userProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,viewsCount: null == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,averageRating: null == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
