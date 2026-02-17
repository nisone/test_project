part of 'service_bloc.dart';

@freezed
abstract class ServiceEvent with _$ServiceEvent {
  const factory ServiceEvent.createService({
    required Map<String, dynamic> data,
    void Function()? onSuccess,
    void Function(String message)? onFailure,
  }) = _CreateService;

  const factory ServiceEvent.updateService({
    required String serviceId,
    required Map<String, dynamic> data,
    void Function()? onSuccess,
    void Function(String message)? onFailure,
  }) = _UpdateService;

  const factory ServiceEvent.deleteService({
    required String serviceId,
    void Function()? onSuccess,
    void Function(String message)? onFailure,
  }) = _DeleteService;

  const factory ServiceEvent.getService({
    required String serviceId,
  }) = _GetService;

  const factory ServiceEvent.getServices() = _GetServices;

  const factory ServiceEvent.getServiceCategories() = _GetServiceCategories;
}
