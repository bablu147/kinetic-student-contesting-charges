// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'charge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Charge _$ChargeFromJson(Map<String, dynamic> json) => _Charge(
  id: json['id'] as String,
  bookingId: json['bookingId'] as String,
  inspectionId: json['inspectionId'] as String?,
  type: $enumDecode(_$ChargeTypeEnumMap, json['type']),
  item: json['item'] as String,
  notes: json['notes'] as String,
  amountMinor: (json['amountMinor'] as num).toInt(),
  currencyCode: json['currencyCode'] as String,
  evidenceAssetPaths:
      (json['evidenceAssetPaths'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  raisedAt: DateTime.parse(json['raisedAt'] as String),
  gracePeriodDays: (json['gracePeriodDays'] as num?)?.toInt() ?? 30,
  status: $enumDecode(_$ChargeStatusEnumMap, json['status']),
  transitionedAt: json['transitionedAt'] == null
      ? null
      : DateTime.parse(json['transitionedAt'] as String),
  transitionSource: $enumDecodeNullable(
    _$TransitionSourceEnumMap,
    json['transitionSource'],
  ),
  contestReason: json['contestReason'] as String?,
);

Map<String, dynamic> _$ChargeToJson(_Charge instance) => <String, dynamic>{
  'id': instance.id,
  'bookingId': instance.bookingId,
  'inspectionId': instance.inspectionId,
  'type': _$ChargeTypeEnumMap[instance.type]!,
  'item': instance.item,
  'notes': instance.notes,
  'amountMinor': instance.amountMinor,
  'currencyCode': instance.currencyCode,
  'evidenceAssetPaths': instance.evidenceAssetPaths,
  'raisedAt': instance.raisedAt.toIso8601String(),
  'gracePeriodDays': instance.gracePeriodDays,
  'status': _$ChargeStatusEnumMap[instance.status]!,
  'transitionedAt': instance.transitionedAt?.toIso8601String(),
  'transitionSource': _$TransitionSourceEnumMap[instance.transitionSource],
  'contestReason': instance.contestReason,
};

const _$ChargeTypeEnumMap = {
  ChargeType.replace: 'replace',
  ChargeType.repair: 'repair',
  ChargeType.clean: 'clean',
};

const _$ChargeStatusEnumMap = {
  ChargeStatus.outstanding: 'outstanding',
  ChargeStatus.accepted: 'accepted',
  ChargeStatus.contested: 'contested',
  ChargeStatus.resolvedPaid: 'resolvedPaid',
};

const _$TransitionSourceEnumMap = {
  TransitionSource.student: 'student',
  TransitionSource.deadline: 'deadline',
  TransitionSource.operator: 'operator',
};
