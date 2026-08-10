import 'package:freezed_annotation/freezed_annotation.dart';

part 'inspection.freezed.dart';
part 'inspection.g.dart';

enum InspectionType { preArrival, postArrival }

@freezed
abstract class InspectionNote with _$InspectionNote {
  const factory InspectionNote({
    required DateTime notedOn,
    required String text,
  }) = _InspectionNote;

  factory InspectionNote.fromJson(Map<String, Object?> json) =>
      _$InspectionNoteFromJson(json);
}

@freezed
abstract class InspectionItemAction with _$InspectionItemAction {
  const factory InspectionItemAction({
    required String id,
    required String item,
    required String notes,
    required String location,
    String? evidenceAssetPath,
    String? chargeId,
  }) = _InspectionItemAction;

  factory InspectionItemAction.fromJson(Map<String, Object?> json) =>
      _$InspectionItemActionFromJson(json);
}

@freezed
abstract class InspectionItemUpdate with _$InspectionItemUpdate {
  const factory InspectionItemUpdate({
    required String id,
    required String item,
    required String conditionNote,
  }) = _InspectionItemUpdate;

  factory InspectionItemUpdate.fromJson(Map<String, Object?> json) =>
      _$InspectionItemUpdateFromJson(json);
}

@freezed
abstract class Inspection with _$Inspection {
  const factory Inspection({
    required String id,
    required String bookingId,
    required InspectionType type,
    required DateTime inspectedOn,
    @Default(<InspectionNote>[]) List<InspectionNote> generalNotes,
    @Default(<InspectionItemAction>[]) List<InspectionItemAction> itemActions,
    @Default(<InspectionItemUpdate>[]) List<InspectionItemUpdate> itemUpdates,
  }) = _Inspection;

  factory Inspection.fromJson(Map<String, Object?> json) =>
      _$InspectionFromJson(json);
}
