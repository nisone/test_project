import 'dart:collection';
import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/core/services/media_service.dart';
import 'package:naija_impact/features/service/model/service_category.dart';
import 'package:naija_impact/features/service/model/service_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class ServiceRepo {
  TaskEither<Failure, ServiceModel> createService(
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, ServiceModel> updateService(
    String serviceId,
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, Unit> deleteService(String serviceId);
  TaskEither<Failure, ServiceModel> getService(String serviceId);
  TaskEither<Failure, List<ServiceModel>> getServices(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<ServiceModel>> getUserServices(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<ServiceCategory>> getServiceCategories();
}

@Injectable(as: ServiceRepo)
class ServiceRepoImpl implements ServiceRepo {
  ServiceRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, ServiceModel> createService(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final imageFile = data['image_file'] as File;

        final imageUrl = await MediaService().uploadFile(
          imageFile,
          folder: 'media',
        );

        data['cover_image_url'] = imageUrl;

        data.remove('image_file');
        final response = await _client
            .from(DatabaseConstants.servicesTable)
            .insert(data)
            .select()
            .single();

        // Fetch the full model from the view to include joined fields
        return getService(response['id'] as String).run().then(
          (result) => result.match(
            (failure) => throw Exception(failure.message),
            (service) => service,
          ),
        );
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, ServiceModel> updateService(
    String serviceId,
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.servicesTable)
            .update(data)
            .eq('id', serviceId)
            .eq('user_id', _currentUserId!)
            .select()
            .single();
        // Fetch the full model from the view to include joined fields
        return getService(response['id'] as String).run().then(
          (result) => result.match(
            (failure) => throw Exception(failure.message),
            (service) => service,
          ),
        );
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteService(String serviceId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.servicesTable)
            .delete()
            .eq('id', serviceId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, ServiceModel> getService(String serviceId) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.servicesDetailView)
            .select()
            .eq('id', serviceId)
            .single();

        return ServiceModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ServiceModel>> getServices(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = params['limit'] as int? ?? 20;
        final offset = params['offset'] as int? ?? 0;
        final categoryName = params['category_name'] as String?;
        final categoryType = params['category_type'] as ServiceType?;

        var query = _client.from(DatabaseConstants.servicesDetailView).select();

        if (categoryName != null) {
          query = query.eq('category_name', categoryName);
        }

        if (categoryType != null) {
          query = query.eq('category_type', categoryType.name);
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(ServiceModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ServiceModel>> getUserServices(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final userId = params['user_id'] as String;
        final limit = params['limit'] as int? ?? 20;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.servicesDetailView)
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(ServiceModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ServiceCategory>> getServiceCategories() {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.servicesCategoriesTable)
            .select()
            .order('name', ascending: true);

        return response.map(ServiceCategory.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }
}
