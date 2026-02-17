part of 'service_bloc.dart';

@freezed
abstract class ServiceState with _$ServiceState {
  const factory ServiceState({
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    ServiceModel? service,
    @Default([]) List<ServiceModel> services,
    @Default([]) List<ServiceCategory> categories,
    String? failureMessage,
  }) = _ServiceState;
}
