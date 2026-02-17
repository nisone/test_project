// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CourseEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseEvent()';
}


}

/// @nodoc
class $CourseEventCopyWith<$Res>  {
$CourseEventCopyWith(CourseEvent _, $Res Function(CourseEvent) __);
}


/// Adds pattern-matching-related methods to [CourseEvent].
extension CourseEventPatterns on CourseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateCourse value)?  createCourse,TResult Function( _UpdateCourse value)?  updateCourse,TResult Function( _DeleteCourse value)?  deleteCourse,TResult Function( _GetCourse value)?  getCourse,TResult Function( _EnrollInCourse value)?  enrollInCourse,TResult Function( _UnenrollFromCourse value)?  unenrollFromCourse,TResult Function( _GetCategories value)?  getCategories,TResult Function( _CreateCategory value)?  createCategory,TResult Function( _PurchaseAndEnroll value)?  purchaseAndEnroll,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateCourse() when createCourse != null:
return createCourse(_that);case _UpdateCourse() when updateCourse != null:
return updateCourse(_that);case _DeleteCourse() when deleteCourse != null:
return deleteCourse(_that);case _GetCourse() when getCourse != null:
return getCourse(_that);case _EnrollInCourse() when enrollInCourse != null:
return enrollInCourse(_that);case _UnenrollFromCourse() when unenrollFromCourse != null:
return unenrollFromCourse(_that);case _GetCategories() when getCategories != null:
return getCategories(_that);case _CreateCategory() when createCategory != null:
return createCategory(_that);case _PurchaseAndEnroll() when purchaseAndEnroll != null:
return purchaseAndEnroll(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateCourse value)  createCourse,required TResult Function( _UpdateCourse value)  updateCourse,required TResult Function( _DeleteCourse value)  deleteCourse,required TResult Function( _GetCourse value)  getCourse,required TResult Function( _EnrollInCourse value)  enrollInCourse,required TResult Function( _UnenrollFromCourse value)  unenrollFromCourse,required TResult Function( _GetCategories value)  getCategories,required TResult Function( _CreateCategory value)  createCategory,required TResult Function( _PurchaseAndEnroll value)  purchaseAndEnroll,}){
final _that = this;
switch (_that) {
case _CreateCourse():
return createCourse(_that);case _UpdateCourse():
return updateCourse(_that);case _DeleteCourse():
return deleteCourse(_that);case _GetCourse():
return getCourse(_that);case _EnrollInCourse():
return enrollInCourse(_that);case _UnenrollFromCourse():
return unenrollFromCourse(_that);case _GetCategories():
return getCategories(_that);case _CreateCategory():
return createCategory(_that);case _PurchaseAndEnroll():
return purchaseAndEnroll(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateCourse value)?  createCourse,TResult? Function( _UpdateCourse value)?  updateCourse,TResult? Function( _DeleteCourse value)?  deleteCourse,TResult? Function( _GetCourse value)?  getCourse,TResult? Function( _EnrollInCourse value)?  enrollInCourse,TResult? Function( _UnenrollFromCourse value)?  unenrollFromCourse,TResult? Function( _GetCategories value)?  getCategories,TResult? Function( _CreateCategory value)?  createCategory,TResult? Function( _PurchaseAndEnroll value)?  purchaseAndEnroll,}){
final _that = this;
switch (_that) {
case _CreateCourse() when createCourse != null:
return createCourse(_that);case _UpdateCourse() when updateCourse != null:
return updateCourse(_that);case _DeleteCourse() when deleteCourse != null:
return deleteCourse(_that);case _GetCourse() when getCourse != null:
return getCourse(_that);case _EnrollInCourse() when enrollInCourse != null:
return enrollInCourse(_that);case _UnenrollFromCourse() when unenrollFromCourse != null:
return unenrollFromCourse(_that);case _GetCategories() when getCategories != null:
return getCategories(_that);case _CreateCategory() when createCategory != null:
return createCategory(_that);case _PurchaseAndEnroll() when purchaseAndEnroll != null:
return purchaseAndEnroll(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HashMap<String, dynamic> data)?  createCourse,TResult Function( String courseId,  HashMap<String, dynamic> data)?  updateCourse,TResult Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  deleteCourse,TResult Function( String courseId)?  getCourse,TResult Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  enrollInCourse,TResult Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  unenrollFromCourse,TResult Function()?  getCategories,TResult Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  createCategory,TResult Function( String courseId,  double amount,  String pin,  VoidCallback? onSuccess,  VoidCallback? onFailure,  VoidCallback? onInsufficientBalance,  VoidCallback? onPinError)?  purchaseAndEnroll,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCourse() when createCourse != null:
return createCourse(_that.data);case _UpdateCourse() when updateCourse != null:
return updateCourse(_that.courseId,_that.data);case _DeleteCourse() when deleteCourse != null:
return deleteCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _GetCourse() when getCourse != null:
return getCourse(_that.courseId);case _EnrollInCourse() when enrollInCourse != null:
return enrollInCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _UnenrollFromCourse() when unenrollFromCourse != null:
return unenrollFromCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _GetCategories() when getCategories != null:
return getCategories();case _CreateCategory() when createCategory != null:
return createCategory(_that.data,_that.onSuccess,_that.onFailure);case _PurchaseAndEnroll() when purchaseAndEnroll != null:
return purchaseAndEnroll(_that.courseId,_that.amount,_that.pin,_that.onSuccess,_that.onFailure,_that.onInsufficientBalance,_that.onPinError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HashMap<String, dynamic> data)  createCourse,required TResult Function( String courseId,  HashMap<String, dynamic> data)  updateCourse,required TResult Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  deleteCourse,required TResult Function( String courseId)  getCourse,required TResult Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  enrollInCourse,required TResult Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  unenrollFromCourse,required TResult Function()  getCategories,required TResult Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  VoidCallback? onFailure)  createCategory,required TResult Function( String courseId,  double amount,  String pin,  VoidCallback? onSuccess,  VoidCallback? onFailure,  VoidCallback? onInsufficientBalance,  VoidCallback? onPinError)  purchaseAndEnroll,}) {final _that = this;
switch (_that) {
case _CreateCourse():
return createCourse(_that.data);case _UpdateCourse():
return updateCourse(_that.courseId,_that.data);case _DeleteCourse():
return deleteCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _GetCourse():
return getCourse(_that.courseId);case _EnrollInCourse():
return enrollInCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _UnenrollFromCourse():
return unenrollFromCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _GetCategories():
return getCategories();case _CreateCategory():
return createCategory(_that.data,_that.onSuccess,_that.onFailure);case _PurchaseAndEnroll():
return purchaseAndEnroll(_that.courseId,_that.amount,_that.pin,_that.onSuccess,_that.onFailure,_that.onInsufficientBalance,_that.onPinError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HashMap<String, dynamic> data)?  createCourse,TResult? Function( String courseId,  HashMap<String, dynamic> data)?  updateCourse,TResult? Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  deleteCourse,TResult? Function( String courseId)?  getCourse,TResult? Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  enrollInCourse,TResult? Function( String courseId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  unenrollFromCourse,TResult? Function()?  getCategories,TResult? Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  createCategory,TResult? Function( String courseId,  double amount,  String pin,  VoidCallback? onSuccess,  VoidCallback? onFailure,  VoidCallback? onInsufficientBalance,  VoidCallback? onPinError)?  purchaseAndEnroll,}) {final _that = this;
switch (_that) {
case _CreateCourse() when createCourse != null:
return createCourse(_that.data);case _UpdateCourse() when updateCourse != null:
return updateCourse(_that.courseId,_that.data);case _DeleteCourse() when deleteCourse != null:
return deleteCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _GetCourse() when getCourse != null:
return getCourse(_that.courseId);case _EnrollInCourse() when enrollInCourse != null:
return enrollInCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _UnenrollFromCourse() when unenrollFromCourse != null:
return unenrollFromCourse(_that.courseId,_that.onSuccess,_that.onFailure);case _GetCategories() when getCategories != null:
return getCategories();case _CreateCategory() when createCategory != null:
return createCategory(_that.data,_that.onSuccess,_that.onFailure);case _PurchaseAndEnroll() when purchaseAndEnroll != null:
return purchaseAndEnroll(_that.courseId,_that.amount,_that.pin,_that.onSuccess,_that.onFailure,_that.onInsufficientBalance,_that.onPinError);case _:
  return null;

}
}

}

/// @nodoc


class _CreateCourse implements CourseEvent {
  const _CreateCourse({required this.data});
  

 final  HashMap<String, dynamic> data;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCourseCopyWith<_CreateCourse> get copyWith => __$CreateCourseCopyWithImpl<_CreateCourse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCourse&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'CourseEvent.createCourse(data: $data)';
}


}

/// @nodoc
abstract mixin class _$CreateCourseCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$CreateCourseCopyWith(_CreateCourse value, $Res Function(_CreateCourse) _then) = __$CreateCourseCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$CreateCourseCopyWithImpl<$Res>
    implements _$CreateCourseCopyWith<$Res> {
  __$CreateCourseCopyWithImpl(this._self, this._then);

  final _CreateCourse _self;
  final $Res Function(_CreateCourse) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_CreateCourse(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _UpdateCourse implements CourseEvent {
  const _UpdateCourse({required this.courseId, required this.data});
  

 final  String courseId;
 final  HashMap<String, dynamic> data;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCourseCopyWith<_UpdateCourse> get copyWith => __$UpdateCourseCopyWithImpl<_UpdateCourse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCourse&&(identical(other.courseId, courseId) || other.courseId == courseId)&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,courseId,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'CourseEvent.updateCourse(courseId: $courseId, data: $data)';
}


}

/// @nodoc
abstract mixin class _$UpdateCourseCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$UpdateCourseCopyWith(_UpdateCourse value, $Res Function(_UpdateCourse) _then) = __$UpdateCourseCopyWithImpl;
@useResult
$Res call({
 String courseId, HashMap<String, dynamic> data
});




}
/// @nodoc
class __$UpdateCourseCopyWithImpl<$Res>
    implements _$UpdateCourseCopyWith<$Res> {
  __$UpdateCourseCopyWithImpl(this._self, this._then);

  final _UpdateCourse _self;
  final $Res Function(_UpdateCourse) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? data = null,}) {
  return _then(_UpdateCourse(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _DeleteCourse implements CourseEvent {
  const _DeleteCourse(this.courseId, {this.onSuccess, this.onFailure});
  

 final  String courseId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCourseCopyWith<_DeleteCourse> get copyWith => __$DeleteCourseCopyWithImpl<_DeleteCourse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteCourse&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,courseId,onSuccess,onFailure);

@override
String toString() {
  return 'CourseEvent.deleteCourse(courseId: $courseId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$DeleteCourseCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$DeleteCourseCopyWith(_DeleteCourse value, $Res Function(_DeleteCourse) _then) = __$DeleteCourseCopyWithImpl;
@useResult
$Res call({
 String courseId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$DeleteCourseCopyWithImpl<$Res>
    implements _$DeleteCourseCopyWith<$Res> {
  __$DeleteCourseCopyWithImpl(this._self, this._then);

  final _DeleteCourse _self;
  final $Res Function(_DeleteCourse) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_DeleteCourse(
null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _GetCourse implements CourseEvent {
  const _GetCourse(this.courseId);
  

 final  String courseId;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCourseCopyWith<_GetCourse> get copyWith => __$GetCourseCopyWithImpl<_GetCourse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCourse&&(identical(other.courseId, courseId) || other.courseId == courseId));
}


@override
int get hashCode => Object.hash(runtimeType,courseId);

@override
String toString() {
  return 'CourseEvent.getCourse(courseId: $courseId)';
}


}

/// @nodoc
abstract mixin class _$GetCourseCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$GetCourseCopyWith(_GetCourse value, $Res Function(_GetCourse) _then) = __$GetCourseCopyWithImpl;
@useResult
$Res call({
 String courseId
});




}
/// @nodoc
class __$GetCourseCopyWithImpl<$Res>
    implements _$GetCourseCopyWith<$Res> {
  __$GetCourseCopyWithImpl(this._self, this._then);

  final _GetCourse _self;
  final $Res Function(_GetCourse) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courseId = null,}) {
  return _then(_GetCourse(
null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EnrollInCourse implements CourseEvent {
  const _EnrollInCourse(this.courseId, {this.onSuccess, this.onFailure});
  

 final  String courseId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnrollInCourseCopyWith<_EnrollInCourse> get copyWith => __$EnrollInCourseCopyWithImpl<_EnrollInCourse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnrollInCourse&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,courseId,onSuccess,onFailure);

@override
String toString() {
  return 'CourseEvent.enrollInCourse(courseId: $courseId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$EnrollInCourseCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$EnrollInCourseCopyWith(_EnrollInCourse value, $Res Function(_EnrollInCourse) _then) = __$EnrollInCourseCopyWithImpl;
@useResult
$Res call({
 String courseId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$EnrollInCourseCopyWithImpl<$Res>
    implements _$EnrollInCourseCopyWith<$Res> {
  __$EnrollInCourseCopyWithImpl(this._self, this._then);

  final _EnrollInCourse _self;
  final $Res Function(_EnrollInCourse) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_EnrollInCourse(
null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _UnenrollFromCourse implements CourseEvent {
  const _UnenrollFromCourse(this.courseId, {this.onSuccess, this.onFailure});
  

 final  String courseId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnenrollFromCourseCopyWith<_UnenrollFromCourse> get copyWith => __$UnenrollFromCourseCopyWithImpl<_UnenrollFromCourse>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnenrollFromCourse&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,courseId,onSuccess,onFailure);

@override
String toString() {
  return 'CourseEvent.unenrollFromCourse(courseId: $courseId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$UnenrollFromCourseCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$UnenrollFromCourseCopyWith(_UnenrollFromCourse value, $Res Function(_UnenrollFromCourse) _then) = __$UnenrollFromCourseCopyWithImpl;
@useResult
$Res call({
 String courseId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$UnenrollFromCourseCopyWithImpl<$Res>
    implements _$UnenrollFromCourseCopyWith<$Res> {
  __$UnenrollFromCourseCopyWithImpl(this._self, this._then);

  final _UnenrollFromCourse _self;
  final $Res Function(_UnenrollFromCourse) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_UnenrollFromCourse(
null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _GetCategories implements CourseEvent {
  const _GetCategories();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCategories);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseEvent.getCategories()';
}


}




/// @nodoc


class _CreateCategory implements CourseEvent {
  const _CreateCategory({required this.data, this.onSuccess, this.onFailure});
  

 final  HashMap<String, dynamic> data;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCategoryCopyWith<_CreateCategory> get copyWith => __$CreateCategoryCopyWithImpl<_CreateCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCategory&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),onSuccess,onFailure);

@override
String toString() {
  return 'CourseEvent.createCategory(data: $data, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$CreateCategoryCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$CreateCategoryCopyWith(_CreateCategory value, $Res Function(_CreateCategory) _then) = __$CreateCategoryCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$CreateCategoryCopyWithImpl<$Res>
    implements _$CreateCategoryCopyWith<$Res> {
  __$CreateCategoryCopyWithImpl(this._self, this._then);

  final _CreateCategory _self;
  final $Res Function(_CreateCategory) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_CreateCategory(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _PurchaseAndEnroll implements CourseEvent {
  const _PurchaseAndEnroll({required this.courseId, required this.amount, required this.pin, this.onSuccess, this.onFailure, this.onInsufficientBalance, this.onPinError});
  

 final  String courseId;
 final  double amount;
 final  String pin;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;
 final  VoidCallback? onInsufficientBalance;
 final  VoidCallback? onPinError;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseAndEnrollCopyWith<_PurchaseAndEnroll> get copyWith => __$PurchaseAndEnrollCopyWithImpl<_PurchaseAndEnroll>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseAndEnroll&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure)&&(identical(other.onInsufficientBalance, onInsufficientBalance) || other.onInsufficientBalance == onInsufficientBalance)&&(identical(other.onPinError, onPinError) || other.onPinError == onPinError));
}


@override
int get hashCode => Object.hash(runtimeType,courseId,amount,pin,onSuccess,onFailure,onInsufficientBalance,onPinError);

@override
String toString() {
  return 'CourseEvent.purchaseAndEnroll(courseId: $courseId, amount: $amount, pin: $pin, onSuccess: $onSuccess, onFailure: $onFailure, onInsufficientBalance: $onInsufficientBalance, onPinError: $onPinError)';
}


}

/// @nodoc
abstract mixin class _$PurchaseAndEnrollCopyWith<$Res> implements $CourseEventCopyWith<$Res> {
  factory _$PurchaseAndEnrollCopyWith(_PurchaseAndEnroll value, $Res Function(_PurchaseAndEnroll) _then) = __$PurchaseAndEnrollCopyWithImpl;
@useResult
$Res call({
 String courseId, double amount, String pin, VoidCallback? onSuccess, VoidCallback? onFailure, VoidCallback? onInsufficientBalance, VoidCallback? onPinError
});




}
/// @nodoc
class __$PurchaseAndEnrollCopyWithImpl<$Res>
    implements _$PurchaseAndEnrollCopyWith<$Res> {
  __$PurchaseAndEnrollCopyWithImpl(this._self, this._then);

  final _PurchaseAndEnroll _self;
  final $Res Function(_PurchaseAndEnroll) _then;

/// Create a copy of CourseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? amount = null,Object? pin = null,Object? onSuccess = freezed,Object? onFailure = freezed,Object? onInsufficientBalance = freezed,Object? onPinError = freezed,}) {
  return _then(_PurchaseAndEnroll(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onInsufficientBalance: freezed == onInsufficientBalance ? _self.onInsufficientBalance : onInsufficientBalance // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onPinError: freezed == onPinError ? _self.onPinError : onPinError // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc
mixin _$CourseState {

 CommonStateStatus get status; LmsCourseModel? get course; List<LmsCourseCategoryModel> get categories; String? get failureMessage; bool get isEnrollmentLoading;
/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseStateCopyWith<CourseState> get copyWith => _$CourseStateCopyWithImpl<CourseState>(this as CourseState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseState&&(identical(other.status, status) || other.status == status)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isEnrollmentLoading, isEnrollmentLoading) || other.isEnrollmentLoading == isEnrollmentLoading));
}


@override
int get hashCode => Object.hash(runtimeType,status,course,const DeepCollectionEquality().hash(categories),failureMessage,isEnrollmentLoading);

@override
String toString() {
  return 'CourseState(status: $status, course: $course, categories: $categories, failureMessage: $failureMessage, isEnrollmentLoading: $isEnrollmentLoading)';
}


}

/// @nodoc
abstract mixin class $CourseStateCopyWith<$Res>  {
  factory $CourseStateCopyWith(CourseState value, $Res Function(CourseState) _then) = _$CourseStateCopyWithImpl;
@useResult
$Res call({
 CommonStateStatus status, LmsCourseModel? course, List<LmsCourseCategoryModel> categories, String? failureMessage, bool isEnrollmentLoading
});


$LmsCourseModelCopyWith<$Res>? get course;

}
/// @nodoc
class _$CourseStateCopyWithImpl<$Res>
    implements $CourseStateCopyWith<$Res> {
  _$CourseStateCopyWithImpl(this._self, this._then);

  final CourseState _self;
  final $Res Function(CourseState) _then;

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? course = freezed,Object? categories = null,Object? failureMessage = freezed,Object? isEnrollmentLoading = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as LmsCourseModel?,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<LmsCourseCategoryModel>,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isEnrollmentLoading: null == isEnrollmentLoading ? _self.isEnrollmentLoading : isEnrollmentLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LmsCourseModelCopyWith<$Res>? get course {
    if (_self.course == null) {
    return null;
  }

  return $LmsCourseModelCopyWith<$Res>(_self.course!, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseState].
extension CourseStatePatterns on CourseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseState value)  $default,){
final _that = this;
switch (_that) {
case _CourseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseState value)?  $default,){
final _that = this;
switch (_that) {
case _CourseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommonStateStatus status,  LmsCourseModel? course,  List<LmsCourseCategoryModel> categories,  String? failureMessage,  bool isEnrollmentLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseState() when $default != null:
return $default(_that.status,_that.course,_that.categories,_that.failureMessage,_that.isEnrollmentLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommonStateStatus status,  LmsCourseModel? course,  List<LmsCourseCategoryModel> categories,  String? failureMessage,  bool isEnrollmentLoading)  $default,) {final _that = this;
switch (_that) {
case _CourseState():
return $default(_that.status,_that.course,_that.categories,_that.failureMessage,_that.isEnrollmentLoading);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommonStateStatus status,  LmsCourseModel? course,  List<LmsCourseCategoryModel> categories,  String? failureMessage,  bool isEnrollmentLoading)?  $default,) {final _that = this;
switch (_that) {
case _CourseState() when $default != null:
return $default(_that.status,_that.course,_that.categories,_that.failureMessage,_that.isEnrollmentLoading);case _:
  return null;

}
}

}

/// @nodoc


class _CourseState implements CourseState {
  const _CourseState({this.status = CommonStateStatus.initial, this.course, final  List<LmsCourseCategoryModel> categories = const [], this.failureMessage, this.isEnrollmentLoading = false}): _categories = categories;
  

@override@JsonKey() final  CommonStateStatus status;
@override final  LmsCourseModel? course;
 final  List<LmsCourseCategoryModel> _categories;
@override@JsonKey() List<LmsCourseCategoryModel> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  String? failureMessage;
@override@JsonKey() final  bool isEnrollmentLoading;

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseStateCopyWith<_CourseState> get copyWith => __$CourseStateCopyWithImpl<_CourseState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseState&&(identical(other.status, status) || other.status == status)&&(identical(other.course, course) || other.course == course)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isEnrollmentLoading, isEnrollmentLoading) || other.isEnrollmentLoading == isEnrollmentLoading));
}


@override
int get hashCode => Object.hash(runtimeType,status,course,const DeepCollectionEquality().hash(_categories),failureMessage,isEnrollmentLoading);

@override
String toString() {
  return 'CourseState(status: $status, course: $course, categories: $categories, failureMessage: $failureMessage, isEnrollmentLoading: $isEnrollmentLoading)';
}


}

/// @nodoc
abstract mixin class _$CourseStateCopyWith<$Res> implements $CourseStateCopyWith<$Res> {
  factory _$CourseStateCopyWith(_CourseState value, $Res Function(_CourseState) _then) = __$CourseStateCopyWithImpl;
@override @useResult
$Res call({
 CommonStateStatus status, LmsCourseModel? course, List<LmsCourseCategoryModel> categories, String? failureMessage, bool isEnrollmentLoading
});


@override $LmsCourseModelCopyWith<$Res>? get course;

}
/// @nodoc
class __$CourseStateCopyWithImpl<$Res>
    implements _$CourseStateCopyWith<$Res> {
  __$CourseStateCopyWithImpl(this._self, this._then);

  final _CourseState _self;
  final $Res Function(_CourseState) _then;

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? course = freezed,Object? categories = null,Object? failureMessage = freezed,Object? isEnrollmentLoading = null,}) {
  return _then(_CourseState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as LmsCourseModel?,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<LmsCourseCategoryModel>,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isEnrollmentLoading: null == isEnrollmentLoading ? _self.isEnrollmentLoading : isEnrollmentLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LmsCourseModelCopyWith<$Res>? get course {
    if (_self.course == null) {
    return null;
  }

  return $LmsCourseModelCopyWith<$Res>(_self.course!, (value) {
    return _then(_self.copyWith(course: value));
  });
}
}

// dart format on
