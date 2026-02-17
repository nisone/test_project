// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lms_course_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LmsCourseModel {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'cover_image_url') String? get coverImageUrl; String get title;@JsonKey(name: 'category_id') String? get categoryId; double get amount;@JsonKey(name: 'is_free') bool get isFree; String? get description;@JsonKey(name: 'video_url') String? get videoUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;// From view joins
@JsonKey(name: 'course_category_name') String? get courseCategoryName;@JsonKey(name: 'course_category_description') String? get courseCategoryDescription;@JsonKey(name: 'auth_user_enrolled') bool get authUserEnrolled;@JsonKey(name: 'auth_user_is_course_creator') bool get authUserIsCourseCreator;// User info
@JsonKey(name: 'user_fullname') String? get userFullname;@JsonKey(name: 'user_image_url') String? get userImageUrl;@JsonKey(name: 'user_username') String? get userUsername;@JsonKey(name: 'user_profession') String? get userProfession;@JsonKey(name: 'user_is_verified') bool get userIsVerified;// Enrollment stats
@JsonKey(name: 'enrollment_count') int get enrollmentCount;@JsonKey(name: 'course_outline') List<String>? get courseOutline;
/// Create a copy of LmsCourseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LmsCourseModelCopyWith<LmsCourseModel> get copyWith => _$LmsCourseModelCopyWithImpl<LmsCourseModel>(this as LmsCourseModel, _$identity);

  /// Serializes this LmsCourseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LmsCourseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.description, description) || other.description == description)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.courseCategoryName, courseCategoryName) || other.courseCategoryName == courseCategoryName)&&(identical(other.courseCategoryDescription, courseCategoryDescription) || other.courseCategoryDescription == courseCategoryDescription)&&(identical(other.authUserEnrolled, authUserEnrolled) || other.authUserEnrolled == authUserEnrolled)&&(identical(other.authUserIsCourseCreator, authUserIsCourseCreator) || other.authUserIsCourseCreator == authUserIsCourseCreator)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.userImageUrl, userImageUrl) || other.userImageUrl == userImageUrl)&&(identical(other.userUsername, userUsername) || other.userUsername == userUsername)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.enrollmentCount, enrollmentCount) || other.enrollmentCount == enrollmentCount)&&const DeepCollectionEquality().equals(other.courseOutline, courseOutline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,coverImageUrl,title,categoryId,amount,isFree,description,videoUrl,createdAt,updatedAt,courseCategoryName,courseCategoryDescription,authUserEnrolled,authUserIsCourseCreator,userFullname,userImageUrl,userUsername,userProfession,userIsVerified,enrollmentCount,const DeepCollectionEquality().hash(courseOutline)]);

@override
String toString() {
  return 'LmsCourseModel(id: $id, userId: $userId, coverImageUrl: $coverImageUrl, title: $title, categoryId: $categoryId, amount: $amount, isFree: $isFree, description: $description, videoUrl: $videoUrl, createdAt: $createdAt, updatedAt: $updatedAt, courseCategoryName: $courseCategoryName, courseCategoryDescription: $courseCategoryDescription, authUserEnrolled: $authUserEnrolled, authUserIsCourseCreator: $authUserIsCourseCreator, userFullname: $userFullname, userImageUrl: $userImageUrl, userUsername: $userUsername, userProfession: $userProfession, userIsVerified: $userIsVerified, enrollmentCount: $enrollmentCount, courseOutline: $courseOutline)';
}


}

/// @nodoc
abstract mixin class $LmsCourseModelCopyWith<$Res>  {
  factory $LmsCourseModelCopyWith(LmsCourseModel value, $Res Function(LmsCourseModel) _then) = _$LmsCourseModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'cover_image_url') String? coverImageUrl, String title,@JsonKey(name: 'category_id') String? categoryId, double amount,@JsonKey(name: 'is_free') bool isFree, String? description,@JsonKey(name: 'video_url') String? videoUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'course_category_name') String? courseCategoryName,@JsonKey(name: 'course_category_description') String? courseCategoryDescription,@JsonKey(name: 'auth_user_enrolled') bool authUserEnrolled,@JsonKey(name: 'auth_user_is_course_creator') bool authUserIsCourseCreator,@JsonKey(name: 'user_fullname') String? userFullname,@JsonKey(name: 'user_image_url') String? userImageUrl,@JsonKey(name: 'user_username') String? userUsername,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'enrollment_count') int enrollmentCount,@JsonKey(name: 'course_outline') List<String>? courseOutline
});




}
/// @nodoc
class _$LmsCourseModelCopyWithImpl<$Res>
    implements $LmsCourseModelCopyWith<$Res> {
  _$LmsCourseModelCopyWithImpl(this._self, this._then);

  final LmsCourseModel _self;
  final $Res Function(LmsCourseModel) _then;

/// Create a copy of LmsCourseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? coverImageUrl = freezed,Object? title = null,Object? categoryId = freezed,Object? amount = null,Object? isFree = null,Object? description = freezed,Object? videoUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? courseCategoryName = freezed,Object? courseCategoryDescription = freezed,Object? authUserEnrolled = null,Object? authUserIsCourseCreator = null,Object? userFullname = freezed,Object? userImageUrl = freezed,Object? userUsername = freezed,Object? userProfession = freezed,Object? userIsVerified = null,Object? enrollmentCount = null,Object? courseOutline = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isFree: null == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,courseCategoryName: freezed == courseCategoryName ? _self.courseCategoryName : courseCategoryName // ignore: cast_nullable_to_non_nullable
as String?,courseCategoryDescription: freezed == courseCategoryDescription ? _self.courseCategoryDescription : courseCategoryDescription // ignore: cast_nullable_to_non_nullable
as String?,authUserEnrolled: null == authUserEnrolled ? _self.authUserEnrolled : authUserEnrolled // ignore: cast_nullable_to_non_nullable
as bool,authUserIsCourseCreator: null == authUserIsCourseCreator ? _self.authUserIsCourseCreator : authUserIsCourseCreator // ignore: cast_nullable_to_non_nullable
as bool,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,userImageUrl: freezed == userImageUrl ? _self.userImageUrl : userImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userUsername: freezed == userUsername ? _self.userUsername : userUsername // ignore: cast_nullable_to_non_nullable
as String?,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,enrollmentCount: null == enrollmentCount ? _self.enrollmentCount : enrollmentCount // ignore: cast_nullable_to_non_nullable
as int,courseOutline: freezed == courseOutline ? _self.courseOutline : courseOutline // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [LmsCourseModel].
extension LmsCourseModelPatterns on LmsCourseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LmsCourseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LmsCourseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LmsCourseModel value)  $default,){
final _that = this;
switch (_that) {
case _LmsCourseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LmsCourseModel value)?  $default,){
final _that = this;
switch (_that) {
case _LmsCourseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'cover_image_url')  String? coverImageUrl,  String title, @JsonKey(name: 'category_id')  String? categoryId,  double amount, @JsonKey(name: 'is_free')  bool isFree,  String? description, @JsonKey(name: 'video_url')  String? videoUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'course_category_name')  String? courseCategoryName, @JsonKey(name: 'course_category_description')  String? courseCategoryDescription, @JsonKey(name: 'auth_user_enrolled')  bool authUserEnrolled, @JsonKey(name: 'auth_user_is_course_creator')  bool authUserIsCourseCreator, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_image_url')  String? userImageUrl, @JsonKey(name: 'user_username')  String? userUsername, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'enrollment_count')  int enrollmentCount, @JsonKey(name: 'course_outline')  List<String>? courseOutline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LmsCourseModel() when $default != null:
return $default(_that.id,_that.userId,_that.coverImageUrl,_that.title,_that.categoryId,_that.amount,_that.isFree,_that.description,_that.videoUrl,_that.createdAt,_that.updatedAt,_that.courseCategoryName,_that.courseCategoryDescription,_that.authUserEnrolled,_that.authUserIsCourseCreator,_that.userFullname,_that.userImageUrl,_that.userUsername,_that.userProfession,_that.userIsVerified,_that.enrollmentCount,_that.courseOutline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'cover_image_url')  String? coverImageUrl,  String title, @JsonKey(name: 'category_id')  String? categoryId,  double amount, @JsonKey(name: 'is_free')  bool isFree,  String? description, @JsonKey(name: 'video_url')  String? videoUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'course_category_name')  String? courseCategoryName, @JsonKey(name: 'course_category_description')  String? courseCategoryDescription, @JsonKey(name: 'auth_user_enrolled')  bool authUserEnrolled, @JsonKey(name: 'auth_user_is_course_creator')  bool authUserIsCourseCreator, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_image_url')  String? userImageUrl, @JsonKey(name: 'user_username')  String? userUsername, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'enrollment_count')  int enrollmentCount, @JsonKey(name: 'course_outline')  List<String>? courseOutline)  $default,) {final _that = this;
switch (_that) {
case _LmsCourseModel():
return $default(_that.id,_that.userId,_that.coverImageUrl,_that.title,_that.categoryId,_that.amount,_that.isFree,_that.description,_that.videoUrl,_that.createdAt,_that.updatedAt,_that.courseCategoryName,_that.courseCategoryDescription,_that.authUserEnrolled,_that.authUserIsCourseCreator,_that.userFullname,_that.userImageUrl,_that.userUsername,_that.userProfession,_that.userIsVerified,_that.enrollmentCount,_that.courseOutline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'cover_image_url')  String? coverImageUrl,  String title, @JsonKey(name: 'category_id')  String? categoryId,  double amount, @JsonKey(name: 'is_free')  bool isFree,  String? description, @JsonKey(name: 'video_url')  String? videoUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'course_category_name')  String? courseCategoryName, @JsonKey(name: 'course_category_description')  String? courseCategoryDescription, @JsonKey(name: 'auth_user_enrolled')  bool authUserEnrolled, @JsonKey(name: 'auth_user_is_course_creator')  bool authUserIsCourseCreator, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_image_url')  String? userImageUrl, @JsonKey(name: 'user_username')  String? userUsername, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'enrollment_count')  int enrollmentCount, @JsonKey(name: 'course_outline')  List<String>? courseOutline)?  $default,) {final _that = this;
switch (_that) {
case _LmsCourseModel() when $default != null:
return $default(_that.id,_that.userId,_that.coverImageUrl,_that.title,_that.categoryId,_that.amount,_that.isFree,_that.description,_that.videoUrl,_that.createdAt,_that.updatedAt,_that.courseCategoryName,_that.courseCategoryDescription,_that.authUserEnrolled,_that.authUserIsCourseCreator,_that.userFullname,_that.userImageUrl,_that.userUsername,_that.userProfession,_that.userIsVerified,_that.enrollmentCount,_that.courseOutline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LmsCourseModel implements LmsCourseModel {
  const _LmsCourseModel({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'cover_image_url') this.coverImageUrl, required this.title, @JsonKey(name: 'category_id') this.categoryId, this.amount = 0.0, @JsonKey(name: 'is_free') this.isFree = true, this.description, @JsonKey(name: 'video_url') this.videoUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'course_category_name') this.courseCategoryName, @JsonKey(name: 'course_category_description') this.courseCategoryDescription, @JsonKey(name: 'auth_user_enrolled') this.authUserEnrolled = false, @JsonKey(name: 'auth_user_is_course_creator') this.authUserIsCourseCreator = false, @JsonKey(name: 'user_fullname') this.userFullname, @JsonKey(name: 'user_image_url') this.userImageUrl, @JsonKey(name: 'user_username') this.userUsername, @JsonKey(name: 'user_profession') this.userProfession, @JsonKey(name: 'user_is_verified') this.userIsVerified = false, @JsonKey(name: 'enrollment_count') this.enrollmentCount = 0, @JsonKey(name: 'course_outline') final  List<String>? courseOutline}): _courseOutline = courseOutline;
  factory _LmsCourseModel.fromJson(Map<String, dynamic> json) => _$LmsCourseModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'cover_image_url') final  String? coverImageUrl;
@override final  String title;
@override@JsonKey(name: 'category_id') final  String? categoryId;
@override@JsonKey() final  double amount;
@override@JsonKey(name: 'is_free') final  bool isFree;
@override final  String? description;
@override@JsonKey(name: 'video_url') final  String? videoUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
// From view joins
@override@JsonKey(name: 'course_category_name') final  String? courseCategoryName;
@override@JsonKey(name: 'course_category_description') final  String? courseCategoryDescription;
@override@JsonKey(name: 'auth_user_enrolled') final  bool authUserEnrolled;
@override@JsonKey(name: 'auth_user_is_course_creator') final  bool authUserIsCourseCreator;
// User info
@override@JsonKey(name: 'user_fullname') final  String? userFullname;
@override@JsonKey(name: 'user_image_url') final  String? userImageUrl;
@override@JsonKey(name: 'user_username') final  String? userUsername;
@override@JsonKey(name: 'user_profession') final  String? userProfession;
@override@JsonKey(name: 'user_is_verified') final  bool userIsVerified;
// Enrollment stats
@override@JsonKey(name: 'enrollment_count') final  int enrollmentCount;
 final  List<String>? _courseOutline;
@override@JsonKey(name: 'course_outline') List<String>? get courseOutline {
  final value = _courseOutline;
  if (value == null) return null;
  if (_courseOutline is EqualUnmodifiableListView) return _courseOutline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of LmsCourseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LmsCourseModelCopyWith<_LmsCourseModel> get copyWith => __$LmsCourseModelCopyWithImpl<_LmsCourseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LmsCourseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LmsCourseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.description, description) || other.description == description)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.courseCategoryName, courseCategoryName) || other.courseCategoryName == courseCategoryName)&&(identical(other.courseCategoryDescription, courseCategoryDescription) || other.courseCategoryDescription == courseCategoryDescription)&&(identical(other.authUserEnrolled, authUserEnrolled) || other.authUserEnrolled == authUserEnrolled)&&(identical(other.authUserIsCourseCreator, authUserIsCourseCreator) || other.authUserIsCourseCreator == authUserIsCourseCreator)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.userImageUrl, userImageUrl) || other.userImageUrl == userImageUrl)&&(identical(other.userUsername, userUsername) || other.userUsername == userUsername)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.enrollmentCount, enrollmentCount) || other.enrollmentCount == enrollmentCount)&&const DeepCollectionEquality().equals(other._courseOutline, _courseOutline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,coverImageUrl,title,categoryId,amount,isFree,description,videoUrl,createdAt,updatedAt,courseCategoryName,courseCategoryDescription,authUserEnrolled,authUserIsCourseCreator,userFullname,userImageUrl,userUsername,userProfession,userIsVerified,enrollmentCount,const DeepCollectionEquality().hash(_courseOutline)]);

@override
String toString() {
  return 'LmsCourseModel(id: $id, userId: $userId, coverImageUrl: $coverImageUrl, title: $title, categoryId: $categoryId, amount: $amount, isFree: $isFree, description: $description, videoUrl: $videoUrl, createdAt: $createdAt, updatedAt: $updatedAt, courseCategoryName: $courseCategoryName, courseCategoryDescription: $courseCategoryDescription, authUserEnrolled: $authUserEnrolled, authUserIsCourseCreator: $authUserIsCourseCreator, userFullname: $userFullname, userImageUrl: $userImageUrl, userUsername: $userUsername, userProfession: $userProfession, userIsVerified: $userIsVerified, enrollmentCount: $enrollmentCount, courseOutline: $courseOutline)';
}


}

/// @nodoc
abstract mixin class _$LmsCourseModelCopyWith<$Res> implements $LmsCourseModelCopyWith<$Res> {
  factory _$LmsCourseModelCopyWith(_LmsCourseModel value, $Res Function(_LmsCourseModel) _then) = __$LmsCourseModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'cover_image_url') String? coverImageUrl, String title,@JsonKey(name: 'category_id') String? categoryId, double amount,@JsonKey(name: 'is_free') bool isFree, String? description,@JsonKey(name: 'video_url') String? videoUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'course_category_name') String? courseCategoryName,@JsonKey(name: 'course_category_description') String? courseCategoryDescription,@JsonKey(name: 'auth_user_enrolled') bool authUserEnrolled,@JsonKey(name: 'auth_user_is_course_creator') bool authUserIsCourseCreator,@JsonKey(name: 'user_fullname') String? userFullname,@JsonKey(name: 'user_image_url') String? userImageUrl,@JsonKey(name: 'user_username') String? userUsername,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'enrollment_count') int enrollmentCount,@JsonKey(name: 'course_outline') List<String>? courseOutline
});




}
/// @nodoc
class __$LmsCourseModelCopyWithImpl<$Res>
    implements _$LmsCourseModelCopyWith<$Res> {
  __$LmsCourseModelCopyWithImpl(this._self, this._then);

  final _LmsCourseModel _self;
  final $Res Function(_LmsCourseModel) _then;

/// Create a copy of LmsCourseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? coverImageUrl = freezed,Object? title = null,Object? categoryId = freezed,Object? amount = null,Object? isFree = null,Object? description = freezed,Object? videoUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? courseCategoryName = freezed,Object? courseCategoryDescription = freezed,Object? authUserEnrolled = null,Object? authUserIsCourseCreator = null,Object? userFullname = freezed,Object? userImageUrl = freezed,Object? userUsername = freezed,Object? userProfession = freezed,Object? userIsVerified = null,Object? enrollmentCount = null,Object? courseOutline = freezed,}) {
  return _then(_LmsCourseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isFree: null == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,courseCategoryName: freezed == courseCategoryName ? _self.courseCategoryName : courseCategoryName // ignore: cast_nullable_to_non_nullable
as String?,courseCategoryDescription: freezed == courseCategoryDescription ? _self.courseCategoryDescription : courseCategoryDescription // ignore: cast_nullable_to_non_nullable
as String?,authUserEnrolled: null == authUserEnrolled ? _self.authUserEnrolled : authUserEnrolled // ignore: cast_nullable_to_non_nullable
as bool,authUserIsCourseCreator: null == authUserIsCourseCreator ? _self.authUserIsCourseCreator : authUserIsCourseCreator // ignore: cast_nullable_to_non_nullable
as bool,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,userImageUrl: freezed == userImageUrl ? _self.userImageUrl : userImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userUsername: freezed == userUsername ? _self.userUsername : userUsername // ignore: cast_nullable_to_non_nullable
as String?,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,enrollmentCount: null == enrollmentCount ? _self.enrollmentCount : enrollmentCount // ignore: cast_nullable_to_non_nullable
as int,courseOutline: freezed == courseOutline ? _self._courseOutline : courseOutline // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
