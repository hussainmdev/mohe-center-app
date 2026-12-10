import 'package:freezed_annotation/freezed_annotation.dart';

part 'record.freezed.dart';

part 'record.g.dart';

@freezed
abstract class AppRecord with _$AppRecord {
  const AppRecord._();
  const factory AppRecord({
    @JsonKey(name: 'id') required String? id,
    @JsonKey(name: 'title')required String? title,
    @JsonKey(name: 'client_name')required String? clientName,
    @JsonKey(name: 'client_id', includeFromJson: false)String? clientId,
    @JsonKey(name: 'device_model')required String? deviceModel,
    @JsonKey(name: 'price')required int price,
    @JsonKey(name: 'created_at')required DateTime createdAt,
    @JsonKey(name: 'details')String? details,
  }) = _AppRecord;

  factory AppRecord.fromJson(Map<String, dynamic> json) => _$AppRecordFromJson(json);

}