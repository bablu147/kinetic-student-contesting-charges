// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaintenanceTask _$MaintenanceTaskFromJson(Map<String, dynamic> json) =>
    _MaintenanceTask(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      category: json['category'] as String,
      notes: json['notes'] as String,
      location: json['location'] as String,
      raisedOn: DateTime.parse(json['raisedOn'] as String),
      status: $enumDecode(_$MaintenanceTaskStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$MaintenanceTaskToJson(_MaintenanceTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'category': instance.category,
      'notes': instance.notes,
      'location': instance.location,
      'raisedOn': instance.raisedOn.toIso8601String(),
      'status': _$MaintenanceTaskStatusEnumMap[instance.status]!,
    };

const _$MaintenanceTaskStatusEnumMap = {
  MaintenanceTaskStatus.newTask: 'newTask',
  MaintenanceTaskStatus.inProgress: 'inProgress',
  MaintenanceTaskStatus.outstanding: 'outstanding',
  MaintenanceTaskStatus.accepted: 'accepted',
};
