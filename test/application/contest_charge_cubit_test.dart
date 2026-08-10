import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/application/contest/contest_charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

import '../helpers/fake_maintenance_repository.dart';

void main() {
  group('ContestChargeCubit', () {
    test('enables submit only for ten trimmed characters', () async {
      final repository = FakeMaintenanceRepository();
      final cubit = ContestChargeCubit(repository, chargeId: 'charge-001');

      expect(cubit.state.canSubmit, isFalse);
      await cubit.load();
      cubit.reasonChanged('   too short   ');
      expect(cubit.state.canSubmit, isFalse);
      cubit.reasonChanged('  1234567890  ');
      expect(cubit.state.canSubmit, isTrue);

      await cubit.close();
      await repository.dispose();
    });

    blocTest<ContestChargeCubit, ContestChargeState>(
      'loads an outstanding charge as eligible before enabling decisions',
      build: () => ContestChargeCubit(
        FakeMaintenanceRepository(),
        chargeId: 'charge-001',
        clock: FixedClock(DateTime.utc(2026, 8, 10, 12)),
      ),
      act: (cubit) => cubit.load(),
      expect: () => [
        isA<ContestChargeState>().having(
          (state) => state.loadStatus,
          'load status',
          ContestChargeLoadStatus.loading,
        ),
        isA<ContestChargeState>()
            .having(
              (state) => state.loadStatus,
              'load status',
              ContestChargeLoadStatus.eligible,
            )
            .having((state) => state.charge?.id, 'loaded charge', 'charge-001'),
      ],
    );

    blocTest<ContestChargeCubit, ContestChargeState>(
      'loads a missing charge into a safe not-found state',
      build: () =>
          ContestChargeCubit(FakeMaintenanceRepository(), chargeId: 'missing'),
      act: (cubit) => cubit.load(),
      expect: () => [
        isA<ContestChargeState>().having(
          (state) => state.loadStatus,
          'load status',
          ContestChargeLoadStatus.loading,
        ),
        isA<ContestChargeState>()
            .having(
              (state) => state.loadStatus,
              'load status',
              ContestChargeLoadStatus.notFound,
            )
            .having(
              (state) => state.failure,
              'failure',
              isA<ChargeNotFoundFailure>(),
            ),
      ],
    );

    blocTest<ContestChargeCubit, ContestChargeState>(
      'loads a non-outstanding charge as ineligible',
      build: () {
        final snapshot = buildTestSnapshot();
        final charge = snapshot
            .findChargeById('charge-001')!
            .copyWith(
              status: ChargeStatus.accepted,
              transitionedAt: DateTime.utc(2026, 8, 9),
              transitionSource: TransitionSource.student,
            );
        return ContestChargeCubit(
          FakeMaintenanceRepository(
            snapshot: snapshot.copyWith(
              charges: [charge, snapshot.charges.last],
            ),
          ),
          chargeId: charge.id,
        );
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        isA<ContestChargeState>().having(
          (state) => state.loadStatus,
          'load status',
          ContestChargeLoadStatus.loading,
        ),
        isA<ContestChargeState>()
            .having(
              (state) => state.loadStatus,
              'load status',
              ContestChargeLoadStatus.ineligible,
            )
            .having(
              (state) => state.charge?.status,
              'charge status',
              ChargeStatus.accepted,
            ),
      ],
    );

    blocTest<ContestChargeCubit, ContestChargeState>(
      'loads an outstanding charge at its exact deadline as ineligible',
      build: () => ContestChargeCubit(
        FakeMaintenanceRepository(),
        chargeId: 'charge-001',
        clock: FixedClock(DateTime.utc(2026, 8, 24)),
      ),
      act: (cubit) => cubit.load(),
      expect: () => [
        isA<ContestChargeState>().having(
          (state) => state.loadStatus,
          'load status',
          ContestChargeLoadStatus.loading,
        ),
        isA<ContestChargeState>().having(
          (state) => state.loadStatus,
          'load status',
          ContestChargeLoadStatus.ineligible,
        ),
      ],
    );

    test(
      'emits a real optimistic contest then uses normalized repository data',
      () async {
        final gate = Completer<void>();
        final repository = FakeMaintenanceRepository(contestCommandGate: gate);
        final optimisticAt = DateTime.utc(2026, 8, 10, 9);
        final cubit = ContestChargeCubit(
          repository,
          chargeId: 'charge-001',
          clock: FixedClock(optimisticAt),
        );
        await cubit.load();
        cubit.reasonChanged('  The damage predates my booking.  ');

        final submission = cubit.submit();
        await Future<void>.delayed(Duration.zero);

        expect(cubit.state.status, SubmissionStatus.submitting);
        expect(cubit.state.isOptimisticallyContested, isTrue);
        expect(cubit.state.charge?.status, ChargeStatus.contested);
        expect(
          cubit.state.charge?.contestReason,
          'The damage predates my booking.',
        );
        expect(cubit.state.charge?.transitionedAt, optimisticAt);
        expect(cubit.state.charge?.transitionSource, TransitionSource.student);
        expect(
          repository.snapshot.findChargeById('charge-001')?.status,
          ChargeStatus.outstanding,
        );

        gate.complete();
        await submission;

        expect(cubit.state.status, SubmissionStatus.success);
        expect(cubit.state.charge?.status, ChargeStatus.contested);
        expect(
          cubit.state.charge?.contestReason,
          'The damage predates my booking.',
        );
        expect(
          cubit.state.charge?.transitionedAt,
          DateTime.utc(2026, 8, 10, 12),
        );
        await cubit.close();
        await repository.dispose();
      },
    );

    test(
      'rolls back the optimistic charge and retains reason on failure',
      () async {
        final gate = Completer<void>();
        final repository = FakeMaintenanceRepository(
          commandFailure: true,
          contestCommandGate: gate,
        );
        final cubit = ContestChargeCubit(
          repository,
          chargeId: 'charge-001',
          clock: FixedClock(DateTime.utc(2026, 8, 10, 9)),
        );
        await cubit.load();
        cubit.reasonChanged('My roommate caused this damage.');

        final submission = cubit.submit();
        await Future<void>.delayed(Duration.zero);
        expect(cubit.state.charge?.status, ChargeStatus.contested);

        gate.complete();
        await submission;

        expect(cubit.state.status, SubmissionStatus.failure);
        expect(cubit.state.isOptimisticallyContested, isFalse);
        expect(cubit.state.charge?.status, ChargeStatus.outstanding);
        expect(cubit.state.charge?.contestReason, isNull);
        expect(cubit.state.reason, 'My roommate caused this damage.');
        expect(cubit.state.failure, isNotNull);
        await cubit.close();
        await repository.dispose();
      },
    );

    test(
      'prevents repeated contest commands while submission is active',
      () async {
        final repository = FakeMaintenanceRepository();
        final cubit = ContestChargeCubit(repository, chargeId: 'charge-001');
        await cubit.load();
        cubit.reasonChanged('The damage predates my booking.');

        final first = cubit.submit();
        final second = cubit.submit();
        await Future.wait([first, second]);

        expect(repository.contestCommandCount, 1);
        await cubit.close();
        await repository.dispose();
      },
    );
  });
}
