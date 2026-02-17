import 'dart:async';
import 'dart:collection';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/features/service/model/service_category.dart';
import 'package:naija_impact/features/service/model/service_model.dart';
import 'package:naija_impact/features/service/repo/service_repo.dart';
import 'package:naija_impact/features/service/view/pagination/services_pagination.dart';
import 'package:naija_impact/features/service/view/pagination/user_services_pagination.dart';

part 'service_event.dart';
part 'service_state.dart';
part 'service_bloc.freezed.dart';

@injectable
class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final ServicesPagination servicesPagination;
  final UserServicesPagination userServicesPagination;
  final ServiceRepo _serviceRepo;

  ServiceBloc(
    this.servicesPagination,
    this.userServicesPagination,
    this._serviceRepo,
  ) : super(const ServiceState()) {
    on<_CreateService>(_onCreateService, transformer: droppable());
    on<_UpdateService>(_onUpdateService, transformer: droppable());
    on<_DeleteService>(_onDeleteService, transformer: droppable());
    on<_GetService>(_onGetService, transformer: restartable());
    on<_GetServices>(_onGetServices, transformer: restartable());
    on<_GetServiceCategories>(
      _onGetServiceCategories,
      transformer: restartable(),
    );
  }

  Future<void> _onCreateService(
    _CreateService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _serviceRepo
        .createService(HashMap.from(event.data))
        .run();

    result.match(
      (failure) {
        print(failure);
        event.onFailure?.call(failure.message);
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (service) {
        event.onSuccess?.call();
        addServiceToPagination(service);
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            service: service,
            services: [service, ...state.services],
          ),
        );
      },
    );
  }

  Future<void> _onUpdateService(
    _UpdateService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _serviceRepo
        .updateService(event.serviceId, HashMap.from(event.data))
        .run();

    result.match(
      (failure) {
        event.onFailure?.call(failure.message);
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (service) {
        event.onSuccess?.call();
        updateServiceInPagination(service);
        final updatedServices = state.services.map((s) {
          return s.id == service.id ? service : s;
        }).toList();

        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            service: service,
            services: updatedServices,
          ),
        );
      },
    );
  }

  Future<void> _onDeleteService(
    _DeleteService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _serviceRepo.deleteService(event.serviceId).run();

    result.match(
      (failure) {
        event.onFailure?.call(failure.message);
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (_) {
        event.onSuccess?.call();
        removeServiceFromPagination(event.serviceId);
        final updatedServices = state.services
            .where((s) => s.id != event.serviceId)
            .toList();
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            services: updatedServices,
          ),
        );
      },
    );
  }

  Future<void> _onGetService(
    _GetService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _serviceRepo.getService(event.serviceId).run();

    result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (service) => emit(
        state.copyWith(
          status: CommonStateStatus.success,
          service: service,
        ),
      ),
    );
  }

  Future<void> _onGetServices(
    _GetServices event,
    Emitter<ServiceState> emit,
  ) async {
    // Handled by ServicesPagination controller in UI
  }

  Future<void> _onGetServiceCategories(
    _GetServiceCategories event,
    Emitter<ServiceState> emit,
  ) async {
    // emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _serviceRepo.getServiceCategories().run();

    result.match(
      (failure) => emit(
        state.copyWith(
          // status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (categories) => emit(
        state.copyWith(
          // status: CommonStateStatus.success,
          categories: categories,
        ),
      ),
    );
  }

  void updateServiceInPagination(ServiceModel service) {
    servicesPagination.updateFast((s) => s.id == service.id, (_) => service);
    userServicesPagination.updateFast(
      (s) => s.id == service.id,
      (_) => service,
    );
  }

  void removeServiceFromPagination(String serviceId) {
    servicesPagination.removeFast((s) => s.id == serviceId);
    userServicesPagination.removeFast((s) => s.id == serviceId);
  }

  void addServiceToPagination(ServiceModel service) {
    servicesPagination.addFast(service, atIndex: 0);
  }

  @override
  Future<void> close() {
    servicesPagination.dispose();
    userServicesPagination.dispose();
    return super.close();
  }
}
