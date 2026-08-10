import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_report.freezed.dart';
part 'inventory_report.g.dart';

@freezed
abstract class InventoryReport with _$InventoryReport {
  const factory InventoryReport({
    required String id,
    required String bookingId,
    required String title,
    required DateTime completedOn,
  }) = _InventoryReport;

  factory InventoryReport.fromJson(Map<String, Object?> json) =>
      _$InventoryReportFromJson(json);
}
