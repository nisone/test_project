import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_category.freezed.dart';
part 'service_category.g.dart';

enum ServiceType {
  @JsonValue('artisan')
  artisan,
  @JsonValue('professional')
  professional,
}

@freezed
abstract class ServiceCategory with _$ServiceCategory {
  const factory ServiceCategory({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: 'service_type') required ServiceType serviceType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ServiceCategory;

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);
}
