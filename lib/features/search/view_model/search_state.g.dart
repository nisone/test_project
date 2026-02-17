// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Initial _$InitialFromJson(Map<String, dynamic> json) => _Initial(
  searchHistory:
      (json['searchHistory'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$InitialToJson(_Initial instance) => <String, dynamic>{
  'searchHistory': instance.searchHistory,
  'runtimeType': instance.$type,
};

_Loading _$LoadingFromJson(Map<String, dynamic> json) => _Loading(
  searchHistory:
      (json['searchHistory'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$LoadingToJson(_Loading instance) => <String, dynamic>{
  'searchHistory': instance.searchHistory,
  'runtimeType': instance.$type,
};

_Success _$SuccessFromJson(Map<String, dynamic> json) => _Success(
  results: (json['results'] as List<dynamic>)
      .map((e) => SearchResultModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  searchHistory:
      (json['searchHistory'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$SuccessToJson(_Success instance) => <String, dynamic>{
  'results': instance.results,
  'searchHistory': instance.searchHistory,
  'runtimeType': instance.$type,
};

_Error _$ErrorFromJson(Map<String, dynamic> json) => _Error(
  message: json['message'] as String,
  searchHistory:
      (json['searchHistory'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ErrorToJson(_Error instance) => <String, dynamic>{
  'message': instance.message,
  'searchHistory': instance.searchHistory,
  'runtimeType': instance.$type,
};
