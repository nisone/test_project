// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationPayload {

@JsonKey(name: 'resource_type') String get resourceType;@JsonKey(name: 'resource_id') String get resourceId; Triggerer? get triggerer; Map<String, dynamic>? get content;
/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPayloadCopyWith<NotificationPayload> get copyWith => _$NotificationPayloadCopyWithImpl<NotificationPayload>(this as NotificationPayload, _$identity);

  /// Serializes this NotificationPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPayload&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.triggerer, triggerer) || other.triggerer == triggerer)&&const DeepCollectionEquality().equals(other.content, content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,resourceId,triggerer,const DeepCollectionEquality().hash(content));

@override
String toString() {
  return 'NotificationPayload(resourceType: $resourceType, resourceId: $resourceId, triggerer: $triggerer, content: $content)';
}


}

/// @nodoc
abstract mixin class $NotificationPayloadCopyWith<$Res>  {
  factory $NotificationPayloadCopyWith(NotificationPayload value, $Res Function(NotificationPayload) _then) = _$NotificationPayloadCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'resource_type') String resourceType,@JsonKey(name: 'resource_id') String resourceId, Triggerer? triggerer, Map<String, dynamic>? content
});


$TriggererCopyWith<$Res>? get triggerer;

}
/// @nodoc
class _$NotificationPayloadCopyWithImpl<$Res>
    implements $NotificationPayloadCopyWith<$Res> {
  _$NotificationPayloadCopyWithImpl(this._self, this._then);

  final NotificationPayload _self;
  final $Res Function(NotificationPayload) _then;

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceType = null,Object? resourceId = null,Object? triggerer = freezed,Object? content = freezed,}) {
  return _then(_self.copyWith(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,resourceId: null == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String,triggerer: freezed == triggerer ? _self.triggerer : triggerer // ignore: cast_nullable_to_non_nullable
as Triggerer?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriggererCopyWith<$Res>? get triggerer {
    if (_self.triggerer == null) {
    return null;
  }

  return $TriggererCopyWith<$Res>(_self.triggerer!, (value) {
    return _then(_self.copyWith(triggerer: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationPayload].
extension NotificationPayloadPatterns on NotificationPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPayload value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPayload value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'resource_type')  String resourceType, @JsonKey(name: 'resource_id')  String resourceId,  Triggerer? triggerer,  Map<String, dynamic>? content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPayload() when $default != null:
return $default(_that.resourceType,_that.resourceId,_that.triggerer,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'resource_type')  String resourceType, @JsonKey(name: 'resource_id')  String resourceId,  Triggerer? triggerer,  Map<String, dynamic>? content)  $default,) {final _that = this;
switch (_that) {
case _NotificationPayload():
return $default(_that.resourceType,_that.resourceId,_that.triggerer,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'resource_type')  String resourceType, @JsonKey(name: 'resource_id')  String resourceId,  Triggerer? triggerer,  Map<String, dynamic>? content)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPayload() when $default != null:
return $default(_that.resourceType,_that.resourceId,_that.triggerer,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationPayload implements NotificationPayload {
  const _NotificationPayload({@JsonKey(name: 'resource_type') required this.resourceType, @JsonKey(name: 'resource_id') required this.resourceId, this.triggerer, final  Map<String, dynamic>? content}): _content = content;
  factory _NotificationPayload.fromJson(Map<String, dynamic> json) => _$NotificationPayloadFromJson(json);

@override@JsonKey(name: 'resource_type') final  String resourceType;
@override@JsonKey(name: 'resource_id') final  String resourceId;
@override final  Triggerer? triggerer;
 final  Map<String, dynamic>? _content;
@override Map<String, dynamic>? get content {
  final value = _content;
  if (value == null) return null;
  if (_content is EqualUnmodifiableMapView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPayloadCopyWith<_NotificationPayload> get copyWith => __$NotificationPayloadCopyWithImpl<_NotificationPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPayload&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.triggerer, triggerer) || other.triggerer == triggerer)&&const DeepCollectionEquality().equals(other._content, _content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,resourceId,triggerer,const DeepCollectionEquality().hash(_content));

@override
String toString() {
  return 'NotificationPayload(resourceType: $resourceType, resourceId: $resourceId, triggerer: $triggerer, content: $content)';
}


}

/// @nodoc
abstract mixin class _$NotificationPayloadCopyWith<$Res> implements $NotificationPayloadCopyWith<$Res> {
  factory _$NotificationPayloadCopyWith(_NotificationPayload value, $Res Function(_NotificationPayload) _then) = __$NotificationPayloadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'resource_type') String resourceType,@JsonKey(name: 'resource_id') String resourceId, Triggerer? triggerer, Map<String, dynamic>? content
});


@override $TriggererCopyWith<$Res>? get triggerer;

}
/// @nodoc
class __$NotificationPayloadCopyWithImpl<$Res>
    implements _$NotificationPayloadCopyWith<$Res> {
  __$NotificationPayloadCopyWithImpl(this._self, this._then);

  final _NotificationPayload _self;
  final $Res Function(_NotificationPayload) _then;

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceType = null,Object? resourceId = null,Object? triggerer = freezed,Object? content = freezed,}) {
  return _then(_NotificationPayload(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,resourceId: null == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as String,triggerer: freezed == triggerer ? _self.triggerer : triggerer // ignore: cast_nullable_to_non_nullable
as Triggerer?,content: freezed == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of NotificationPayload
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriggererCopyWith<$Res>? get triggerer {
    if (_self.triggerer == null) {
    return null;
  }

  return $TriggererCopyWith<$Res>(_self.triggerer!, (value) {
    return _then(_self.copyWith(triggerer: value));
  });
}
}


/// @nodoc
mixin _$Triggerer {

 String get id; String? get name;@JsonKey(name: 'image_url') String? get imageUrl;
/// Create a copy of Triggerer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriggererCopyWith<Triggerer> get copyWith => _$TriggererCopyWithImpl<Triggerer>(this as Triggerer, _$identity);

  /// Serializes this Triggerer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Triggerer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,imageUrl);

@override
String toString() {
  return 'Triggerer(id: $id, name: $name, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $TriggererCopyWith<$Res>  {
  factory $TriggererCopyWith(Triggerer value, $Res Function(Triggerer) _then) = _$TriggererCopyWithImpl;
@useResult
$Res call({
 String id, String? name,@JsonKey(name: 'image_url') String? imageUrl
});




}
/// @nodoc
class _$TriggererCopyWithImpl<$Res>
    implements $TriggererCopyWith<$Res> {
  _$TriggererCopyWithImpl(this._self, this._then);

  final Triggerer _self;
  final $Res Function(Triggerer) _then;

/// Create a copy of Triggerer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Triggerer].
extension TriggererPatterns on Triggerer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Triggerer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Triggerer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Triggerer value)  $default,){
final _that = this;
switch (_that) {
case _Triggerer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Triggerer value)?  $default,){
final _that = this;
switch (_that) {
case _Triggerer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? name, @JsonKey(name: 'image_url')  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Triggerer() when $default != null:
return $default(_that.id,_that.name,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? name, @JsonKey(name: 'image_url')  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _Triggerer():
return $default(_that.id,_that.name,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? name, @JsonKey(name: 'image_url')  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _Triggerer() when $default != null:
return $default(_that.id,_that.name,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Triggerer implements Triggerer {
  const _Triggerer({required this.id, this.name, @JsonKey(name: 'image_url') this.imageUrl});
  factory _Triggerer.fromJson(Map<String, dynamic> json) => _$TriggererFromJson(json);

@override final  String id;
@override final  String? name;
@override@JsonKey(name: 'image_url') final  String? imageUrl;

/// Create a copy of Triggerer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriggererCopyWith<_Triggerer> get copyWith => __$TriggererCopyWithImpl<_Triggerer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TriggererToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Triggerer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,imageUrl);

@override
String toString() {
  return 'Triggerer(id: $id, name: $name, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$TriggererCopyWith<$Res> implements $TriggererCopyWith<$Res> {
  factory _$TriggererCopyWith(_Triggerer value, $Res Function(_Triggerer) _then) = __$TriggererCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name,@JsonKey(name: 'image_url') String? imageUrl
});




}
/// @nodoc
class __$TriggererCopyWithImpl<$Res>
    implements _$TriggererCopyWith<$Res> {
  __$TriggererCopyWithImpl(this._self, this._then);

  final _Triggerer _self;
  final $Res Function(_Triggerer) _then;

/// Create a copy of Triggerer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? imageUrl = freezed,}) {
  return _then(_Triggerer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationModel {

 String get id;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'actor_id') String? get actorId; NotificationType get type; NotificationCategory get category; String get title; String? get body; NotificationPayload? get data;@JsonKey(name: 'reference_id') String? get referenceId;@JsonKey(name: 'reference_type') ReferenceType? get referenceType; String get status;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;// Joined actor fields from view
@JsonKey(name: 'actor_fullname') String? get actorFullname;@JsonKey(name: 'actor_username') String? get actorUsername;@JsonKey(name: 'actor_profile_image_url') String? get actorProfileImageUrl;@JsonKey(name: 'actor_is_verified') bool get actorIsVerified;// Computed field from notification_reads via view
@JsonKey(name: 'is_read') bool get isRead;// Computed unread count
@JsonKey(name: 'user_unread_count') int get userUnreadCount;
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationModelCopyWith<NotificationModel> get copyWith => _$NotificationModelCopyWithImpl<NotificationModel>(this as NotificationModel, _$identity);

  /// Serializes this NotificationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.data, data) || other.data == data)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.referenceType, referenceType) || other.referenceType == referenceType)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.actorFullname, actorFullname) || other.actorFullname == actorFullname)&&(identical(other.actorUsername, actorUsername) || other.actorUsername == actorUsername)&&(identical(other.actorProfileImageUrl, actorProfileImageUrl) || other.actorProfileImageUrl == actorProfileImageUrl)&&(identical(other.actorIsVerified, actorIsVerified) || other.actorIsVerified == actorIsVerified)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.userUnreadCount, userUnreadCount) || other.userUnreadCount == userUnreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,actorId,type,category,title,body,data,referenceId,referenceType,status,createdAt,updatedAt,actorFullname,actorUsername,actorProfileImageUrl,actorIsVerified,isRead,userUnreadCount]);

@override
String toString() {
  return 'NotificationModel(id: $id, userId: $userId, actorId: $actorId, type: $type, category: $category, title: $title, body: $body, data: $data, referenceId: $referenceId, referenceType: $referenceType, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, actorFullname: $actorFullname, actorUsername: $actorUsername, actorProfileImageUrl: $actorProfileImageUrl, actorIsVerified: $actorIsVerified, isRead: $isRead, userUnreadCount: $userUnreadCount)';
}


}

/// @nodoc
abstract mixin class $NotificationModelCopyWith<$Res>  {
  factory $NotificationModelCopyWith(NotificationModel value, $Res Function(NotificationModel) _then) = _$NotificationModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'actor_id') String? actorId, NotificationType type, NotificationCategory category, String title, String? body, NotificationPayload? data,@JsonKey(name: 'reference_id') String? referenceId,@JsonKey(name: 'reference_type') ReferenceType? referenceType, String status,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'actor_fullname') String? actorFullname,@JsonKey(name: 'actor_username') String? actorUsername,@JsonKey(name: 'actor_profile_image_url') String? actorProfileImageUrl,@JsonKey(name: 'actor_is_verified') bool actorIsVerified,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'user_unread_count') int userUnreadCount
});


$NotificationPayloadCopyWith<$Res>? get data;

}
/// @nodoc
class _$NotificationModelCopyWithImpl<$Res>
    implements $NotificationModelCopyWith<$Res> {
  _$NotificationModelCopyWithImpl(this._self, this._then);

  final NotificationModel _self;
  final $Res Function(NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? actorId = freezed,Object? type = null,Object? category = null,Object? title = null,Object? body = freezed,Object? data = freezed,Object? referenceId = freezed,Object? referenceType = freezed,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? actorFullname = freezed,Object? actorUsername = freezed,Object? actorProfileImageUrl = freezed,Object? actorIsVerified = null,Object? isRead = null,Object? userUnreadCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NotificationCategory,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NotificationPayload?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,referenceType: freezed == referenceType ? _self.referenceType : referenceType // ignore: cast_nullable_to_non_nullable
as ReferenceType?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,actorFullname: freezed == actorFullname ? _self.actorFullname : actorFullname // ignore: cast_nullable_to_non_nullable
as String?,actorUsername: freezed == actorUsername ? _self.actorUsername : actorUsername // ignore: cast_nullable_to_non_nullable
as String?,actorProfileImageUrl: freezed == actorProfileImageUrl ? _self.actorProfileImageUrl : actorProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,actorIsVerified: null == actorIsVerified ? _self.actorIsVerified : actorIsVerified // ignore: cast_nullable_to_non_nullable
as bool,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,userUnreadCount: null == userUnreadCount ? _self.userUnreadCount : userUnreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPayloadCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NotificationPayloadCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationModel].
extension NotificationModelPatterns on NotificationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationModel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'actor_id')  String? actorId,  NotificationType type,  NotificationCategory category,  String title,  String? body,  NotificationPayload? data, @JsonKey(name: 'reference_id')  String? referenceId, @JsonKey(name: 'reference_type')  ReferenceType? referenceType,  String status, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'actor_fullname')  String? actorFullname, @JsonKey(name: 'actor_username')  String? actorUsername, @JsonKey(name: 'actor_profile_image_url')  String? actorProfileImageUrl, @JsonKey(name: 'actor_is_verified')  bool actorIsVerified, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'user_unread_count')  int userUnreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.userId,_that.actorId,_that.type,_that.category,_that.title,_that.body,_that.data,_that.referenceId,_that.referenceType,_that.status,_that.createdAt,_that.updatedAt,_that.actorFullname,_that.actorUsername,_that.actorProfileImageUrl,_that.actorIsVerified,_that.isRead,_that.userUnreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'actor_id')  String? actorId,  NotificationType type,  NotificationCategory category,  String title,  String? body,  NotificationPayload? data, @JsonKey(name: 'reference_id')  String? referenceId, @JsonKey(name: 'reference_type')  ReferenceType? referenceType,  String status, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'actor_fullname')  String? actorFullname, @JsonKey(name: 'actor_username')  String? actorUsername, @JsonKey(name: 'actor_profile_image_url')  String? actorProfileImageUrl, @JsonKey(name: 'actor_is_verified')  bool actorIsVerified, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'user_unread_count')  int userUnreadCount)  $default,) {final _that = this;
switch (_that) {
case _NotificationModel():
return $default(_that.id,_that.userId,_that.actorId,_that.type,_that.category,_that.title,_that.body,_that.data,_that.referenceId,_that.referenceType,_that.status,_that.createdAt,_that.updatedAt,_that.actorFullname,_that.actorUsername,_that.actorProfileImageUrl,_that.actorIsVerified,_that.isRead,_that.userUnreadCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'actor_id')  String? actorId,  NotificationType type,  NotificationCategory category,  String title,  String? body,  NotificationPayload? data, @JsonKey(name: 'reference_id')  String? referenceId, @JsonKey(name: 'reference_type')  ReferenceType? referenceType,  String status, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'actor_fullname')  String? actorFullname, @JsonKey(name: 'actor_username')  String? actorUsername, @JsonKey(name: 'actor_profile_image_url')  String? actorProfileImageUrl, @JsonKey(name: 'actor_is_verified')  bool actorIsVerified, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'user_unread_count')  int userUnreadCount)?  $default,) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.userId,_that.actorId,_that.type,_that.category,_that.title,_that.body,_that.data,_that.referenceId,_that.referenceType,_that.status,_that.createdAt,_that.updatedAt,_that.actorFullname,_that.actorUsername,_that.actorProfileImageUrl,_that.actorIsVerified,_that.isRead,_that.userUnreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationModel implements NotificationModel {
  const _NotificationModel({required this.id, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'actor_id') this.actorId, required this.type, required this.category, required this.title, this.body, this.data, @JsonKey(name: 'reference_id') this.referenceId, @JsonKey(name: 'reference_type') this.referenceType, required this.status, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'actor_fullname') this.actorFullname, @JsonKey(name: 'actor_username') this.actorUsername, @JsonKey(name: 'actor_profile_image_url') this.actorProfileImageUrl, @JsonKey(name: 'actor_is_verified') this.actorIsVerified = false, @JsonKey(name: 'is_read') this.isRead = false, @JsonKey(name: 'user_unread_count') this.userUnreadCount = 0});
  factory _NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'actor_id') final  String? actorId;
@override final  NotificationType type;
@override final  NotificationCategory category;
@override final  String title;
@override final  String? body;
@override final  NotificationPayload? data;
@override@JsonKey(name: 'reference_id') final  String? referenceId;
@override@JsonKey(name: 'reference_type') final  ReferenceType? referenceType;
@override final  String status;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
// Joined actor fields from view
@override@JsonKey(name: 'actor_fullname') final  String? actorFullname;
@override@JsonKey(name: 'actor_username') final  String? actorUsername;
@override@JsonKey(name: 'actor_profile_image_url') final  String? actorProfileImageUrl;
@override@JsonKey(name: 'actor_is_verified') final  bool actorIsVerified;
// Computed field from notification_reads via view
@override@JsonKey(name: 'is_read') final  bool isRead;
// Computed unread count
@override@JsonKey(name: 'user_unread_count') final  int userUnreadCount;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationModelCopyWith<_NotificationModel> get copyWith => __$NotificationModelCopyWithImpl<_NotificationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.data, data) || other.data == data)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.referenceType, referenceType) || other.referenceType == referenceType)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.actorFullname, actorFullname) || other.actorFullname == actorFullname)&&(identical(other.actorUsername, actorUsername) || other.actorUsername == actorUsername)&&(identical(other.actorProfileImageUrl, actorProfileImageUrl) || other.actorProfileImageUrl == actorProfileImageUrl)&&(identical(other.actorIsVerified, actorIsVerified) || other.actorIsVerified == actorIsVerified)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.userUnreadCount, userUnreadCount) || other.userUnreadCount == userUnreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,actorId,type,category,title,body,data,referenceId,referenceType,status,createdAt,updatedAt,actorFullname,actorUsername,actorProfileImageUrl,actorIsVerified,isRead,userUnreadCount]);

@override
String toString() {
  return 'NotificationModel(id: $id, userId: $userId, actorId: $actorId, type: $type, category: $category, title: $title, body: $body, data: $data, referenceId: $referenceId, referenceType: $referenceType, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, actorFullname: $actorFullname, actorUsername: $actorUsername, actorProfileImageUrl: $actorProfileImageUrl, actorIsVerified: $actorIsVerified, isRead: $isRead, userUnreadCount: $userUnreadCount)';
}


}

/// @nodoc
abstract mixin class _$NotificationModelCopyWith<$Res> implements $NotificationModelCopyWith<$Res> {
  factory _$NotificationModelCopyWith(_NotificationModel value, $Res Function(_NotificationModel) _then) = __$NotificationModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'actor_id') String? actorId, NotificationType type, NotificationCategory category, String title, String? body, NotificationPayload? data,@JsonKey(name: 'reference_id') String? referenceId,@JsonKey(name: 'reference_type') ReferenceType? referenceType, String status,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'actor_fullname') String? actorFullname,@JsonKey(name: 'actor_username') String? actorUsername,@JsonKey(name: 'actor_profile_image_url') String? actorProfileImageUrl,@JsonKey(name: 'actor_is_verified') bool actorIsVerified,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'user_unread_count') int userUnreadCount
});


@override $NotificationPayloadCopyWith<$Res>? get data;

}
/// @nodoc
class __$NotificationModelCopyWithImpl<$Res>
    implements _$NotificationModelCopyWith<$Res> {
  __$NotificationModelCopyWithImpl(this._self, this._then);

  final _NotificationModel _self;
  final $Res Function(_NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? actorId = freezed,Object? type = null,Object? category = null,Object? title = null,Object? body = freezed,Object? data = freezed,Object? referenceId = freezed,Object? referenceType = freezed,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? actorFullname = freezed,Object? actorUsername = freezed,Object? actorProfileImageUrl = freezed,Object? actorIsVerified = null,Object? isRead = null,Object? userUnreadCount = null,}) {
  return _then(_NotificationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NotificationCategory,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NotificationPayload?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,referenceType: freezed == referenceType ? _self.referenceType : referenceType // ignore: cast_nullable_to_non_nullable
as ReferenceType?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,actorFullname: freezed == actorFullname ? _self.actorFullname : actorFullname // ignore: cast_nullable_to_non_nullable
as String?,actorUsername: freezed == actorUsername ? _self.actorUsername : actorUsername // ignore: cast_nullable_to_non_nullable
as String?,actorProfileImageUrl: freezed == actorProfileImageUrl ? _self.actorProfileImageUrl : actorProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,actorIsVerified: null == actorIsVerified ? _self.actorIsVerified : actorIsVerified // ignore: cast_nullable_to_non_nullable
as bool,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,userUnreadCount: null == userUnreadCount ? _self.userUnreadCount : userUnreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPayloadCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NotificationPayloadCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$NotificationRead {

 String get id;@JsonKey(name: 'notification_id') String get notificationId;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of NotificationRead
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationReadCopyWith<NotificationRead> get copyWith => _$NotificationReadCopyWithImpl<NotificationRead>(this as NotificationRead, _$identity);

  /// Serializes this NotificationRead to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationRead&&(identical(other.id, id) || other.id == id)&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,notificationId,userId,createdAt);

@override
String toString() {
  return 'NotificationRead(id: $id, notificationId: $notificationId, userId: $userId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $NotificationReadCopyWith<$Res>  {
  factory $NotificationReadCopyWith(NotificationRead value, $Res Function(NotificationRead) _then) = _$NotificationReadCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'notification_id') String notificationId,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$NotificationReadCopyWithImpl<$Res>
    implements $NotificationReadCopyWith<$Res> {
  _$NotificationReadCopyWithImpl(this._self, this._then);

  final NotificationRead _self;
  final $Res Function(NotificationRead) _then;

/// Create a copy of NotificationRead
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? notificationId = null,Object? userId = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,notificationId: null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationRead].
extension NotificationReadPatterns on NotificationRead {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationRead value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationRead() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationRead value)  $default,){
final _that = this;
switch (_that) {
case _NotificationRead():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationRead value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationRead() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'notification_id')  String notificationId, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationRead() when $default != null:
return $default(_that.id,_that.notificationId,_that.userId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'notification_id')  String notificationId, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _NotificationRead():
return $default(_that.id,_that.notificationId,_that.userId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'notification_id')  String notificationId, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _NotificationRead() when $default != null:
return $default(_that.id,_that.notificationId,_that.userId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationRead implements NotificationRead {
  const _NotificationRead({required this.id, @JsonKey(name: 'notification_id') required this.notificationId, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'created_at') required this.createdAt});
  factory _NotificationRead.fromJson(Map<String, dynamic> json) => _$NotificationReadFromJson(json);

@override final  String id;
@override@JsonKey(name: 'notification_id') final  String notificationId;
@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of NotificationRead
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationReadCopyWith<_NotificationRead> get copyWith => __$NotificationReadCopyWithImpl<_NotificationRead>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationReadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationRead&&(identical(other.id, id) || other.id == id)&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,notificationId,userId,createdAt);

@override
String toString() {
  return 'NotificationRead(id: $id, notificationId: $notificationId, userId: $userId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$NotificationReadCopyWith<$Res> implements $NotificationReadCopyWith<$Res> {
  factory _$NotificationReadCopyWith(_NotificationRead value, $Res Function(_NotificationRead) _then) = __$NotificationReadCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'notification_id') String notificationId,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$NotificationReadCopyWithImpl<$Res>
    implements _$NotificationReadCopyWith<$Res> {
  __$NotificationReadCopyWithImpl(this._self, this._then);

  final _NotificationRead _self;
  final $Res Function(_NotificationRead) _then;

/// Create a copy of NotificationRead
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? notificationId = null,Object? userId = null,Object? createdAt = null,}) {
  return _then(_NotificationRead(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,notificationId: null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
