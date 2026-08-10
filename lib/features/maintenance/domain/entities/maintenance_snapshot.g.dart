// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaintenanceSnapshot _$MaintenanceSnapshotFromJson(Map<String, dynamic> json) =>
    _MaintenanceSnapshot(
      bookings:
          (json['bookings'] as List<dynamic>?)
              ?.map((e) => Booking.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Booking>[],
      inventoryReports:
          (json['inventoryReports'] as List<dynamic>?)
              ?.map((e) => InventoryReport.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <InventoryReport>[],
      inspections:
          (json['inspections'] as List<dynamic>?)
              ?.map((e) => Inspection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Inspection>[],
      tasks:
          (json['tasks'] as List<dynamic>?)
              ?.map((e) => MaintenanceTask.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MaintenanceTask>[],
      charges:
          (json['charges'] as List<dynamic>?)
              ?.map((e) => Charge.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Charge>[],
    );

Map<String, dynamic> _$MaintenanceSnapshotToJson(
  _MaintenanceSnapshot instance,
) => <String, dynamic>{
  'bookings': instance.bookings,
  'inventoryReports': instance.inventoryReports,
  'inspections': instance.inspections,
  'tasks': instance.tasks,
  'charges': instance.charges,
};
