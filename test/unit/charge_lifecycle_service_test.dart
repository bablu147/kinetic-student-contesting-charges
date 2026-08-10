import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/charge_lifecycle_service.dart';

void main() {
  final service = ChargeLifecycleService();
  final now = DateTime.utc(2026, 7, 10, 12);

  group('ChargeLifecycleService', () {
    test('accepts an outstanding charge by student action', () {
      final accepted = service.accept(
        buildCharge(),
        at: now,
        source: TransitionSource.student,
      );

      expect(accepted.status, ChargeStatus.accepted);
      expect(accepted.transitionedAt, now);
      expect(accepted.transitionSource, TransitionSource.student);
      expect(accepted.contestReason, isNull);
    });

    test('contests an outstanding charge and trims its reason', () {
      final contested = service.contest(
        buildCharge(),
        reason: '  My roommate caused this damage.  ',
        at: now,
      );

      expect(contested.status, ChargeStatus.contested);
      expect(contested.contestReason, 'My roommate caused this damage.');
      expect(contested.transitionedAt, now);
      expect(contested.transitionSource, TransitionSource.student);
    });

    test('rejects a contest reason shorter than ten trimmed characters', () {
      expect(
        () => service.contest(buildCharge(), reason: '  too short  ', at: now),
        throwsA(isA<InvalidContestReason>()),
      );
    });

    test('rejects a duplicate or otherwise invalid transition', () {
      final accepted = buildCharge().copyWith(status: ChargeStatus.accepted);

      expect(
        () =>
            service.accept(accepted, at: now, source: TransitionSource.student),
        throwsA(
          isA<InvalidChargeTransition>()
              .having((failure) => failure.chargeId, 'charge id', 'charge-001')
              .having(
                (failure) => failure.from,
                'source state',
                ChargeStatus.accepted,
              ),
        ),
      );
    });

    test('keeps a charge outstanding immediately before its deadline', () {
      final result = service.applyDeadline(
        buildCharge(),
        now: DateTime.utc(2026, 7, 30, 23, 59, 59),
      );

      expect(result.status, ChargeStatus.outstanding);
      expect(result.transitionedAt, isNull);
    });

    test('automatically accepts a charge at its exact deadline', () {
      final deadline = DateTime.utc(2026, 7, 31);

      final result = service.applyDeadline(buildCharge(), now: deadline);

      expect(result.status, ChargeStatus.accepted);
      expect(result.transitionedAt, deadline);
      expect(result.transitionSource, TransitionSource.deadline);
    });

    test('uses each charge configurable grace period', () {
      final charge = buildCharge().copyWith(gracePeriodDays: 14);

      expect(charge.deadline, DateTime.utc(2026, 7, 15));
      expect(
        service.applyDeadline(charge, now: DateTime.utc(2026, 7, 15)).status,
        ChargeStatus.accepted,
      );
    });

    test('does not alter a non-outstanding charge during deadline checks', () {
      final contested = buildCharge().copyWith(
        status: ChargeStatus.contested,
        contestReason: 'The damage predates my booking.',
      );

      final result = service.applyDeadline(
        contested,
        now: DateTime.utc(2026, 8, 1),
      );

      expect(result, same(contested));
    });
  });
}

Charge buildCharge() {
  return Charge(
    id: 'charge-001',
    bookingId: 'booking-001',
    inspectionId: 'inspection-001',
    type: ChargeType.replace,
    item: 'Wardrobe',
    notes: 'Doors are hanging off.',
    amountMinor: 2500,
    currencyCode: 'GBP',
    evidenceAssetPaths: const [
      'assets/images/wardrobe_1.webp',
      'assets/images/wardrobe_2.webp',
    ],
    raisedAt: DateTime.utc(2026, 7, 1),
    gracePeriodDays: 30,
    status: ChargeStatus.outstanding,
  );
}
