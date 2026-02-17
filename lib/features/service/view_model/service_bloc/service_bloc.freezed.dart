// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServiceEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ServiceEvent()';
}


}

/// @nodoc
class $ServiceEventCopyWith<$Res>  {
$ServiceEventCopyWith(ServiceEvent _, $Res Function(ServiceEvent) __);
}


/// Adds pattern-matching-related methods to [ServiceEvent].
extension ServiceEventPatterns on ServiceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateService value)?  createService,TResult Function( _UpdateService value)?  updateService,TResult Function( _DeleteService value)?  deleteService,TResult Function( _GetService value)?  getService,TResult Function( _GetServices value)?  getServices,TResult Function( _GetServiceCategories value)?  getServiceCategories,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateService() when createService != null:
return createService(_that);case _UpdateService() when updateService != null:
return updateService(_that);case _DeleteService() when deleteService != null:
return deleteService(_that);case _GetService() when getService != null:
return getService(_that);case _GetServices() when getServices != null:
return getServices(_that);case _GetServiceCategories() when getServiceCategories != null:
return getServiceCategories(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateService value)  createService,required TResult Function( _UpdateService value)  updateService,required TResult Function( _DeleteService value)  deleteService,required TResult Function( _GetService value)  getService,required TResult Function( _GetServices value)  getServices,required TResult Function( _GetServiceCategories value)  getServiceCategories,}){
final _that = this;
switch (_that) {
case _CreateService():
return createService(_that);case _UpdateService():
return updateService(_that);case _DeleteService():
return deleteService(_that);case _GetService():
return getService(_that);case _GetServices():
return getServices(_that);case _GetServiceCategories():
return getServiceCategories(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateService value)?  createService,TResult? Function( _UpdateService value)?  updateService,TResult? Function( _DeleteService value)?  deleteService,TResult? Function( _GetService value)?  getService,TResult? Function( _GetServices value)?  getServices,TResult? Function( _GetServiceCategories value)?  getServiceCategories,}){
final _that = this;
switch (_that) {
case _CreateService() when createService != null:
return createService(_that);case _UpdateService() when updateService != null:
return updateService(_that);case _DeleteService() when deleteService != null:
return deleteService(_that);case _GetService() when getService != null:
return getService(_that);case _GetServices() when getServices != null:
return getServices(_that);case _GetServiceCategories() when getServiceCategories != null:
return getServiceCategories(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, dynamic> data,  void Function()? onSuccess,  void Function(String message)? onFailure)?  createService,TResult Function( String serviceId,  Map<String, dynamic> data,  void Function()? onSuccess,  void Function(String message)? onFailure)?  updateService,TResult Function( String serviceId,  void Function()? onSuccess,  void Function(String message)? onFailure)?  deleteService,TResult Function( String serviceId)?  getService,TResult Function()?  getServices,TResult Function()?  getServiceCategories,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateService() when createService != null:
return createService(_that.data,_that.onSuccess,_that.onFailure);case _UpdateService() when updateService != null:
return updateService(_that.serviceId,_that.data,_that.onSuccess,_that.onFailure);case _DeleteService() when deleteService != null:
return deleteService(_that.serviceId,_that.onSuccess,_that.onFailure);case _GetService() when getService != null:
return getService(_that.serviceId);case _GetServices() when getServices != null:
return getServices();case _GetServiceCategories() when getServiceCategories != null:
return getServiceCategories();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, dynamic> data,  void Function()? onSuccess,  void Function(String message)? onFailure)  createService,required TResult Function( String serviceId,  Map<String, dynamic> data,  void Function()? onSuccess,  void Function(String message)? onFailure)  updateService,required TResult Function( String serviceId,  void Function()? onSuccess,  void Function(String message)? onFailure)  deleteService,required TResult Function( String serviceId)  getService,required TResult Function()  getServices,required TResult Function()  getServiceCategories,}) {final _that = this;
switch (_that) {
case _CreateService():
return createService(_that.data,_that.onSuccess,_that.onFailure);case _UpdateService():
return updateService(_that.serviceId,_that.data,_that.onSuccess,_that.onFailure);case _DeleteService():
return deleteService(_that.serviceId,_that.onSuccess,_that.onFailure);case _GetService():
return getService(_that.serviceId);case _GetServices():
return getServices();case _GetServiceCategories():
return getServiceCategories();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, dynamic> data,  void Function()? onSuccess,  void Function(String message)? onFailure)?  createService,TResult? Function( String serviceId,  Map<String, dynamic> data,  void Function()? onSuccess,  void Function(String message)? onFailure)?  updateService,TResult? Function( String serviceId,  void Function()? onSuccess,  void Function(String message)? onFailure)?  deleteService,TResult? Function( String serviceId)?  getService,TResult? Function()?  getServices,TResult? Function()?  getServiceCategories,}) {final _that = this;
switch (_that) {
case _CreateService() when createService != null:
return createService(_that.data,_that.onSuccess,_that.onFailure);case _UpdateService() when updateService != null:
return updateService(_that.serviceId,_that.data,_that.onSuccess,_that.onFailure);case _DeleteService() when deleteService != null:
return deleteService(_that.serviceId,_that.onSuccess,_that.onFailure);case _GetService() when getService != null:
return getService(_that.serviceId);case _GetServices() when getServices != null:
return getServices();case _GetServiceCategories() when getServiceCategories != null:
return getServiceCategories();case _:
  return null;

}
}

}

/// @nodoc


class _CreateService implements ServiceEvent {
  const _CreateService({required final  Map<String, dynamic> data, this.onSuccess, this.onFailure}): _data = data;
  

 final  Map<String, dynamic> _data;
 Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}

 final  void Function()? onSuccess;
 final  void Function(String message)? onFailure;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateServiceCopyWith<_CreateService> get copyWith => __$CreateServiceCopyWithImpl<_CreateService>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateService&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),onSuccess,onFailure);

@override
String toString() {
  return 'ServiceEvent.createService(data: $data, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$CreateServiceCopyWith<$Res> implements $ServiceEventCopyWith<$Res> {
  factory _$CreateServiceCopyWith(_CreateService value, $Res Function(_CreateService) _then) = __$CreateServiceCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> data, void Function()? onSuccess, void Function(String message)? onFailure
});




}
/// @nodoc
class __$CreateServiceCopyWithImpl<$Res>
    implements _$CreateServiceCopyWith<$Res> {
  __$CreateServiceCopyWithImpl(this._self, this._then);

  final _CreateService _self;
  final $Res Function(_CreateService) _then;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_CreateService(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function()?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String message)?,
  ));
}


}

/// @nodoc


class _UpdateService implements ServiceEvent {
  const _UpdateService({required this.serviceId, required final  Map<String, dynamic> data, this.onSuccess, this.onFailure}): _data = data;
  

 final  String serviceId;
 final  Map<String, dynamic> _data;
 Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}

 final  void Function()? onSuccess;
 final  void Function(String message)? onFailure;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateServiceCopyWith<_UpdateService> get copyWith => __$UpdateServiceCopyWithImpl<_UpdateService>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateService&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,serviceId,const DeepCollectionEquality().hash(_data),onSuccess,onFailure);

@override
String toString() {
  return 'ServiceEvent.updateService(serviceId: $serviceId, data: $data, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$UpdateServiceCopyWith<$Res> implements $ServiceEventCopyWith<$Res> {
  factory _$UpdateServiceCopyWith(_UpdateService value, $Res Function(_UpdateService) _then) = __$UpdateServiceCopyWithImpl;
@useResult
$Res call({
 String serviceId, Map<String, dynamic> data, void Function()? onSuccess, void Function(String message)? onFailure
});




}
/// @nodoc
class __$UpdateServiceCopyWithImpl<$Res>
    implements _$UpdateServiceCopyWith<$Res> {
  __$UpdateServiceCopyWithImpl(this._self, this._then);

  final _UpdateService _self;
  final $Res Function(_UpdateService) _then;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serviceId = null,Object? data = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_UpdateService(
serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function()?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String message)?,
  ));
}


}

/// @nodoc


class _DeleteService implements ServiceEvent {
  const _DeleteService({required this.serviceId, this.onSuccess, this.onFailure});
  

 final  String serviceId;
 final  void Function()? onSuccess;
 final  void Function(String message)? onFailure;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteServiceCopyWith<_DeleteService> get copyWith => __$DeleteServiceCopyWithImpl<_DeleteService>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteService&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,serviceId,onSuccess,onFailure);

@override
String toString() {
  return 'ServiceEvent.deleteService(serviceId: $serviceId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$DeleteServiceCopyWith<$Res> implements $ServiceEventCopyWith<$Res> {
  factory _$DeleteServiceCopyWith(_DeleteService value, $Res Function(_DeleteService) _then) = __$DeleteServiceCopyWithImpl;
@useResult
$Res call({
 String serviceId, void Function()? onSuccess, void Function(String message)? onFailure
});




}
/// @nodoc
class __$DeleteServiceCopyWithImpl<$Res>
    implements _$DeleteServiceCopyWith<$Res> {
  __$DeleteServiceCopyWithImpl(this._self, this._then);

  final _DeleteService _self;
  final $Res Function(_DeleteService) _then;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serviceId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_DeleteService(
serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function()?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String message)?,
  ));
}


}

/// @nodoc


class _GetService implements ServiceEvent {
  const _GetService({required this.serviceId});
  

 final  String serviceId;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetServiceCopyWith<_GetService> get copyWith => __$GetServiceCopyWithImpl<_GetService>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetService&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId));
}


@override
int get hashCode => Object.hash(runtimeType,serviceId);

@override
String toString() {
  return 'ServiceEvent.getService(serviceId: $serviceId)';
}


}

/// @nodoc
abstract mixin class _$GetServiceCopyWith<$Res> implements $ServiceEventCopyWith<$Res> {
  factory _$GetServiceCopyWith(_GetService value, $Res Function(_GetService) _then) = __$GetServiceCopyWithImpl;
@useResult
$Res call({
 String serviceId
});




}
/// @nodoc
class __$GetServiceCopyWithImpl<$Res>
    implements _$GetServiceCopyWith<$Res> {
  __$GetServiceCopyWithImpl(this._self, this._then);

  final _GetService _self;
  final $Res Function(_GetService) _then;

/// Create a copy of ServiceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serviceId = null,}) {
  return _then(_GetService(
serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetServices implements ServiceEvent {
  const _GetServices();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetServices);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ServiceEvent.getServices()';
}


}




/// @nodoc


class _GetServiceCategories implements ServiceEvent {
  const _GetServiceCategories();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetServiceCategories);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ServiceEvent.getServiceCategories()';
}


}




/// @nodoc
mixin _$ServiceState {

 CommonStateStatus get status; ServiceModel? get service; List<ServiceModel> get services; List<ServiceCategory> get categories; String? get failureMessage;
/// Create a copy of ServiceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceStateCopyWith<ServiceState> get copyWith => _$ServiceStateCopyWithImpl<ServiceState>(this as ServiceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceState&&(identical(other.status, status) || other.status == status)&&(identical(other.service, service) || other.service == service)&&const DeepCollectionEquality().equals(other.services, services)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,service,const DeepCollectionEquality().hash(services),const DeepCollectionEquality().hash(categories),failureMessage);

@override
String toString() {
  return 'ServiceState(status: $status, service: $service, services: $services, categories: $categories, failureMessage: $failureMessage)';
}


}

/// @nodoc
abstract mixin class $ServiceStateCopyWith<$Res>  {
  factory $ServiceStateCopyWith(ServiceState value, $Res Function(ServiceState) _then) = _$ServiceStateCopyWithImpl;
@useResult
$Res call({
 CommonStateStatus status, ServiceModel? service, List<ServiceModel> services, List<ServiceCategory> categories, String? failureMessage
});


$ServiceModelCopyWith<$Res>? get service;

}
/// @nodoc
class _$ServiceStateCopyWithImpl<$Res>
    implements $ServiceStateCopyWith<$Res> {
  _$ServiceStateCopyWithImpl(this._self, this._then);

  final ServiceState _self;
  final $Res Function(ServiceState) _then;

/// Create a copy of ServiceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? service = freezed,Object? services = null,Object? categories = null,Object? failureMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as ServiceModel?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<ServiceModel>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<ServiceCategory>,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ServiceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServiceModelCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $ServiceModelCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServiceState].
extension ServiceStatePatterns on ServiceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceState value)  $default,){
final _that = this;
switch (_that) {
case _ServiceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceState value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommonStateStatus status,  ServiceModel? service,  List<ServiceModel> services,  List<ServiceCategory> categories,  String? failureMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceState() when $default != null:
return $default(_that.status,_that.service,_that.services,_that.categories,_that.failureMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommonStateStatus status,  ServiceModel? service,  List<ServiceModel> services,  List<ServiceCategory> categories,  String? failureMessage)  $default,) {final _that = this;
switch (_that) {
case _ServiceState():
return $default(_that.status,_that.service,_that.services,_that.categories,_that.failureMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommonStateStatus status,  ServiceModel? service,  List<ServiceModel> services,  List<ServiceCategory> categories,  String? failureMessage)?  $default,) {final _that = this;
switch (_that) {
case _ServiceState() when $default != null:
return $default(_that.status,_that.service,_that.services,_that.categories,_that.failureMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ServiceState implements ServiceState {
  const _ServiceState({this.status = CommonStateStatus.initial, this.service, final  List<ServiceModel> services = const [], final  List<ServiceCategory> categories = const [], this.failureMessage}): _services = services,_categories = categories;
  

@override@JsonKey() final  CommonStateStatus status;
@override final  ServiceModel? service;
 final  List<ServiceModel> _services;
@override@JsonKey() List<ServiceModel> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

 final  List<ServiceCategory> _categories;
@override@JsonKey() List<ServiceCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  String? failureMessage;

/// Create a copy of ServiceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceStateCopyWith<_ServiceState> get copyWith => __$ServiceStateCopyWithImpl<_ServiceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceState&&(identical(other.status, status) || other.status == status)&&(identical(other.service, service) || other.service == service)&&const DeepCollectionEquality().equals(other._services, _services)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,service,const DeepCollectionEquality().hash(_services),const DeepCollectionEquality().hash(_categories),failureMessage);

@override
String toString() {
  return 'ServiceState(status: $status, service: $service, services: $services, categories: $categories, failureMessage: $failureMessage)';
}


}

/// @nodoc
abstract mixin class _$ServiceStateCopyWith<$Res> implements $ServiceStateCopyWith<$Res> {
  factory _$ServiceStateCopyWith(_ServiceState value, $Res Function(_ServiceState) _then) = __$ServiceStateCopyWithImpl;
@override @useResult
$Res call({
 CommonStateStatus status, ServiceModel? service, List<ServiceModel> services, List<ServiceCategory> categories, String? failureMessage
});


@override $ServiceModelCopyWith<$Res>? get service;

}
/// @nodoc
class __$ServiceStateCopyWithImpl<$Res>
    implements _$ServiceStateCopyWith<$Res> {
  __$ServiceStateCopyWithImpl(this._self, this._then);

  final _ServiceState _self;
  final $Res Function(_ServiceState) _then;

/// Create a copy of ServiceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? service = freezed,Object? services = null,Object? categories = null,Object? failureMessage = freezed,}) {
  return _then(_ServiceState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as ServiceModel?,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<ServiceModel>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<ServiceCategory>,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ServiceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServiceModelCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $ServiceModelCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}

// dart format on
