import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

@freezed
abstract class Booking with _$Booking {
  const Booking._();

  const factory Booking({
    required String id,
    required String propertyCode,
    required String propertyName,
    required String room,
    required DateTime startsOn,
    required DateTime endsOn,
  }) = _Booking;

  factory Booking.fromJson(Map<String, Object?> json) =>
      _$BookingFromJson(json);

  String get location => '$propertyName > $room > $propertyCode';
}
