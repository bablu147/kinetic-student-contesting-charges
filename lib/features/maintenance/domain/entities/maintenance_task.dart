import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance_task.freezed.dart';
part 'maintenance_task.g.dart';

enum MaintenanceTaskStatus { newTask, inProgress, outstanding, accepted }

@freezed
abstract class MaintenanceTask with _$MaintenanceTask {
  const factory MaintenanceTask({
    required String id,
    required String bookingId,
    required String category,
    required String notes,
    required String location,
    required DateTime raisedOn,
    required MaintenanceTaskStatus status,
  }) = _MaintenanceTask;

  factory MaintenanceTask.fromJson(Map<String, Object?> json) =>
      _$MaintenanceTaskFromJson(json);
}
