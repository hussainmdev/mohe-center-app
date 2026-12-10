import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mohe_center/models/record.dart';

part 'records_state.freezed.dart';

@freezed
abstract class RecordsState with _$RecordsState {
  const RecordsState._();

  const factory RecordsState({
    @Default([]) List<AppRecord> allRecords,
    @Default([]) List<AppRecord> searchedRecords,
    @Default(null) String? errorMessage,
    @Default(true) bool hasMoreAll,
    @Default(true) bool hasMoreSearched,
    @Default(false) bool isLoading,
    @Default(1) int pageNumber,
    @Default('') String searchQuery,
  }) = _RecordsState;

  bool get isSearching => searchQuery.isNotEmpty;
  List<AppRecord> get activeRecords => isSearching ? searchedRecords : allRecords;
}
