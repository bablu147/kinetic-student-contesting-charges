// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryReport _$InventoryReportFromJson(Map<String, dynamic> json) =>
    _InventoryReport(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      title: json['title'] as String,
      completedOn: DateTime.parse(json['completedOn'] as String),
    );

Map<String, dynamic> _$InventoryReportToJson(_InventoryReport instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'title': instance.title,
      'completedOn': instance.completedOn.toIso8601String(),
    };
