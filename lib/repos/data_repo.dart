import 'package:mohe_center/config/util/result.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/models/search_result.dart';
import 'package:mohe_center/providers/supabase_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'data_repo.g.dart';

@riverpod
DataRepo dataRepo(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return DataRepo(client);
}

class DataRepo {
  final SupabaseClient _client;

  DataRepo(this._client);

  Future<Result<void, Object?>> insertRecord(AppRecord record) async {
    try {
      await _client.from('records_view').insert(record.toJson());
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  Future<Result<List<AppRecord>, Object?>> fetchRecords({
    DateTime? afterCursor,
  }) async {
    try {
      final response = await _client.rpc(
        'get_oldest_client_records',
        params: {
          'p_cursor_created_at': afterCursor?.toIso8601String(),
          'p_limit': 20,
        },
      );
      final records = List<AppRecord>.from(response.map((e) => AppRecord.fromJson(e)));
      return Success(records);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  Future<Result<void, Object?>> deleteRecord(String id) async {
    try {
      // Supabase doesn't throw when nothing matched, so ask for the deleted rows.
      final deleted = await _client
          .from('records')
          .delete()
          .eq('id', id)
          .select('id');
      if (deleted.isEmpty) return const Failure('Record was not deleted');
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  Future<Result<void, Object?>> updateRecord(AppRecord record) async {
    try {
      await _client.rpc(
        'update_record',
        params: {
          'r_id': record.id,
          'r_title': record.title,
          'r_device_model': record.deviceModel,
          'r_price': record.price,
          'r_details': record.details,
          'r_date': record.createdAt.toIso8601String(),
          'c_name': record.clientName,
        },
      );
      return const Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  Future<Result<SearchResult, Object?>> searchRecordsByClientName(
    String name,
    int pageNumber,
  ) async {
    try {
      final response = await _client.rpc(
        'search_records_by_client_name',
        params: {
          'search_term': name,
          'page_number': pageNumber,
          'page_size': 20,
        },
      );
      final records = List<AppRecord>.from(
        response.map((e) => AppRecord.fromJson(e)),
      );
      return Success(
        SearchResult(
          records: records,
          totalCount: response.isNotEmpty
              ? response[0]['total_count'] as int
              : 0,
        ),
      );
    } catch (e) {
      return Failure(e.toString());
    }
  }
}
