import 'package:mohe_center/config/util/result.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/models/search_result.dart';
import 'package:mohe_center/repos/data_repo.dart';
import 'package:mohe_center/state/records_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'records_provider.g.dart';

@riverpod
class Records extends _$Records {
  late DataRepo _dataRepo;

  @override
  RecordsState build() {
    _dataRepo = ref.watch(dataRepoProvider);
    _fetchInitial();
    return RecordsState();
  }

  Future<void> _fetchInitial() async {
    final result = await _dataRepo.fetchRecords();
    if (result is Success<List<AppRecord>>) {
      state = state.copyWith(allRecords: result.data);
    } else {
      state = state.copyWith(
        errorMessage: (result as Failure).message.toString(),
      );
    }
  }

  Future<void> _fetchMoreAll() async {
    final lastRecord = state.allRecords.last;
    final result = await _dataRepo.fetchRecords(
      afterCursor: lastRecord.createdAt,
    );
    if (result is Success<List<AppRecord>>) {
      state = state.copyWith(
        allRecords: [...state.allRecords, ...result.data],
        hasMoreAll: result.data.isNotEmpty,
      );
    } else {
      state = state.copyWith(
        errorMessage: (result as Failure).message.toString(),
      );
    }
  }

  Future<void> _fetchMoreSearched() async {
    final result = await _dataRepo.searchRecordsByClientName(
      state.searchQuery,
      state.pageNumber + 1,
    );
    if (result is Success<SearchResult>) {
      state = state.copyWith(
        searchedRecords: [...state.searchedRecords, ...result.data.records],
        hasMoreSearched: result.data.records.isNotEmpty,
        pageNumber: state.pageNumber + 1,
      );
    } else {
      state = state.copyWith(
        errorMessage: (result as Failure).message.toString(),
      );
    }
  }

  void fetchMore() async {
    if (state.isLoading) {
      return;
    }
    if (state.isSearching) {
      if (!state.hasMoreSearched) {
        return;
      }
      if (state.searchedRecords.isEmpty) {
        state = state.copyWith(hasMoreSearched: false);
        return;
      }
      state = state.copyWith(isLoading: true);
      await _fetchMoreSearched();
      state = state.copyWith(isLoading: false);
    } else {
      if (!state.hasMoreAll) {
        return;
      }
      if (state.allRecords.isEmpty) {
        state = state.copyWith(hasMoreAll: false);
        return;
      }
      state = state.copyWith(isLoading: true);
      await _fetchMoreAll();
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> insertRecord(AppRecord record) async {
    final result = await _dataRepo.insertRecord(record);
    switch (result) {
      case Success<void>():
        state = state.copyWith(allRecords: [record, ...state.allRecords]);
        break;
      case Failure(:final message):
        state = state.copyWith(errorMessage: message.toString());
        break;
    }
  }

  Future<void> deleteRecord(String id) async {
    final result = await _dataRepo.deleteRecord(id);
    if (result is Success<void>) {
      state = state.copyWith(
        allRecords: state.allRecords
            .where((record) => record.id != id)
            .toList(),
        searchedRecords: state.searchedRecords
            .where((record) => record.id != id)
            .toList(),
      );
    } else {
      state = state.copyWith(
        errorMessage: (result as Failure).message.toString(),
      );
    }
  }

  Future<void> updateRecord(AppRecord record) async {
    final result = await _dataRepo.updateRecord(record);
    if (result is Success<void>) {
      state = state.copyWith(
        allRecords: [
          for (final item in state.allRecords)
            if (item.id == record.id) record else item,
        ],
        searchedRecords: [
          for (final item in state.searchedRecords)
            if (item.id == record.id) record else item,
        ],
      );
    } else {
      state = state.copyWith(
        errorMessage: (result as Failure).message.toString(),
      );
    }
  }

  Future<void> searchRecordsByClientName(String name) async {
    state = state.copyWith(searchQuery: name.trim(), pageNumber: 1, searchedRecords: []);
    if (name.trim().isEmpty) return;
    final result = await _dataRepo.searchRecordsByClientName(
      name,
      state.pageNumber,
    );
    if (result is Success<SearchResult>) {
      state = state.copyWith(
        searchedRecords: result.data.records,
      );
    } else {
      state = state.copyWith(
        errorMessage: (result as Failure).message.toString(),
      );
    }
  }
}
