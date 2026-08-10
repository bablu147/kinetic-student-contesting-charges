// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inspection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InspectionNote _$InspectionNoteFromJson(Map<String, dynamic> json) =>
    _InspectionNote(
      notedOn: DateTime.parse(json['notedOn'] as String),
      text: json['text'] as String,
    );

Map<String, dynamic> _$InspectionNoteToJson(_InspectionNote instance) =>
    <String, dynamic>{
      'notedOn': instance.notedOn.toIso8601String(),
      'text': instance.text,
    };

_InspectionItemAction _$InspectionItemActionFromJson(
  Map<String, dynamic> json,
) => _InspectionItemAction(
  id: json['id'] as String,
  item: json['item'] as String,
  notes: json['notes'] as String,
  location: json['location'] as String,
  evidenceAssetPath: json['evidenceAssetPath'] as String?,
  chargeId: json['chargeId'] as String?,
);

Map<String, dynamic> _$InspectionItemActionToJson(
  _InspectionItemAction instance,
) => <String, dynamic>{
  'id': instance.id,
  'item': instance.item,
  'notes': instance.notes,
  'location': instance.location,
  'evidenceAssetPath': instance.evidenceAssetPath,
  'chargeId': instance.chargeId,
};

_InspectionItemUpdate _$InspectionItemUpdateFromJson(
  Map<String, dynamic> json,
) => _InspectionItemUpdate(
  id: json['id'] as String,
  item: json['item'] as String,
  conditionNote: json['conditionNote'] as String,
);

Map<String, dynamic> _$InspectionItemUpdateToJson(
  _InspectionItemUpdate instance,
) => <String, dynamic>{
  'id': instance.id,
  'item': instance.item,
  'conditionNote': instance.conditionNote,
};

_Inspection _$InspectionFromJson(Map<String, dynamic> json) => _Inspection(
  id: json['id'] as String,
  bookingId: json['bookingId'] as String,
  type: $enumDecode(_$InspectionTypeEnumMap, json['type']),
  inspectedOn: DateTime.parse(json['inspectedOn'] as String),
  generalNotes:
      (json['generalNotes'] as List<dynamic>?)
          ?.map((e) => InspectionNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <InspectionNote>[],
  itemActions:
      (json['itemActions'] as List<dynamic>?)
          ?.map((e) => InspectionItemAction.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <InspectionItemAction>[],
  itemUpdates:
      (json['itemUpdates'] as List<dynamic>?)
          ?.map((e) => InspectionItemUpdate.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <InspectionItemUpdate>[],
);

Map<String, dynamic> _$InspectionToJson(_Inspection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'type': _$InspectionTypeEnumMap[instance.type]!,
      'inspectedOn': instance.inspectedOn.toIso8601String(),
      'generalNotes': instance.generalNotes,
      'itemActions': instance.itemActions,
      'itemUpdates': instance.itemUpdates,
    };

const _$InspectionTypeEnumMap = {
  InspectionType.preArrival: 'preArrival',
  InspectionType.postArrival: 'postArrival',
};
