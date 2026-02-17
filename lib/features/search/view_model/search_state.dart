import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:naija_impact/features/search/model/search_result_model.dart';

part 'search_state.freezed.dart';
part 'search_state.g.dart';

@freezed
abstract class SearchState with _$SearchState {
  const SearchState._();

  const factory SearchState.initial({
    @Default([]) List<String> searchHistory,
  }) = _Initial;

  const factory SearchState.loading({
    @Default([]) List<String> searchHistory,
  }) = _Loading;

  const factory SearchState.success({
    required List<SearchResultModel> results,
    @Default([]) List<String> searchHistory,
  }) = _Success;

  const factory SearchState.error({
    required String message,
    @Default([]) List<String> searchHistory,
  }) = _Error;

  factory SearchState.fromJson(Map<String, dynamic> json) =>
      _$SearchStateFromJson(json);
}
