// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppRecord _$AppRecordFromJson(Map<String, dynamic> json) => _AppRecord(
  id: json['id'] as String?,
  title: json['title'] as String?,
  clientName: json['client_name'] as String?,
  deviceModel: json['device_model'] as String?,
  price: (json['price'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  details: json['details'] as String?,
);

Map<String, dynamic> _$AppRecordToJson(_AppRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'client_name': instance.clientName,
      'device_model': instance.deviceModel,
      'price': instance.price,
      'created_at': instance.createdAt.toIso8601String(),
      'details': instance.details,
    };
