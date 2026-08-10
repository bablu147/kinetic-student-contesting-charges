import 'package:freezed_annotation/freezed_annotation.dart';

part 'charge.freezed.dart';
part 'charge.g.dart';

enum ChargeStatus { outstanding, accepted, contested, resolvedPaid }

enum ChargeType { replace, repair, clean }

enum TransitionSource { student, deadline, operator }

@freezed
abstract class Charge with _$Charge {
  const Charge._();

  const factory Charge({
    required String id,
    required String bookingId,
    String? inspectionId,
    required ChargeType type,
    required String item,
    required String notes,
    required int amountMinor,
    required String currencyCode,
    @Default(<String>[]) List<String> evidenceAssetPaths,
    required DateTime raisedAt,
    @Default(30) int gracePeriodDays,
    required ChargeStatus status,
    DateTime? transitionedAt,
    TransitionSource? transitionSource,
    String? contestReason,
  }) = _Charge;

  factory Charge.fromJson(Map<String, Object?> json) => _$ChargeFromJson(json);

  DateTime get deadline => raisedAt.add(Duration(days: gracePeriodDays));
}
