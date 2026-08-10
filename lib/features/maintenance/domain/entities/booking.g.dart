// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: json['id'] as String,
  propertyCode: json['propertyCode'] as String,
  propertyName: json['propertyName'] as String,
  room: json['room'] as String,
  startsOn: DateTime.parse(json['startsOn'] as String),
  endsOn: DateTime.parse(json['endsOn'] as String),
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'id': instance.id,
  'propertyCode': instance.propertyCode,
  'propertyName': instance.propertyName,
  'room': instance.room,
  'startsOn': instance.startsOn.toIso8601String(),
  'endsOn': instance.endsOn.toIso8601String(),
};
