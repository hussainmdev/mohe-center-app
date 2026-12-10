import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mohe_center/models/record.dart';

part 'search_result.freezed.dart';

part 'search_result.g.dart';

@freezed
abstract class SearchResult with _$SearchResult {
  const SearchResult._();

  const factory SearchResult({
    @JsonKey(name: 'records') required List<AppRecord> records,
    @JsonKey(name: 'total_count') required int totalCount,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);
}
