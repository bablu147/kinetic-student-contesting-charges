import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/application/contest/contest_charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

import '../helpers/fake_maintenance_repository.dart';

void main() {
  group('ContestChargeCubit', () {
    test('enables submit only for ten trimmed characters', () async {
      final repository = FakeMaintenanceRepository();
      final cubit = ContestChargeCubit(repository, chargeId: 'charge-001');

      cubit.reasonChanged('   too short   ');
      expect(cubit.state.canSubmit, isFalse);
      cubit.reasonChanged('  1234567890  ');
      expect(cubit.state.canSubmit, isTrue);

      await cubit.close();
      await repository.dispose();
    });

    blocTest<ContestChargeCubit, ContestChargeState>(
      'optimistically contests then completes with normalized repository data',
      build: () => ContestChargeCubit(
        FakeMaintenanceRepository(),
        chargeId: 'charge-001',
      ),
      act: (cubit) async {
        cubit.reasonChanged('  The damage predates my booking.  ');
        await cubit.submit();
      },
      verify: (cubit) {
        expect(cubit.state.status, SubmissionStatus.success);
        expect(cubit.state.charge?.status, ChargeStatus.contested);
        expect(
          cubit.state.charge?.contestReason,
          'The damage predates my booking.',
        );
      },
    );

    blocTest<ContestChargeCubit, ContestChargeState>(
      'rolls back optimistic status and retains reason on failure',
      build: () => ContestChargeCubit(
        FakeMaintenanceRepository(commandFailure: true),
        chargeId: 'charge-001',
      ),
      act: (cubit) async {
        cubit.reasonChanged('My roommate caused this damage.');
        await cubit.submit();
      },
      verify: (cubit) {
        expect(cubit.state.status, SubmissionStatus.failure);
        expect(cubit.state.isOptimisticallyContested, isFalse);
        expect(cubit.state.reason, 'My roommate caused this damage.');
        expect(cubit.state.failure, isNotNull);
      },
    );

    test(
      'prevents repeated contest commands while submission is active',
      () async {
        final repository = FakeMaintenanceRepository();
        final cubit = ContestChargeCubit(repository, chargeId: 'charge-001')
          ..reasonChanged('The damage predates my booking.');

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
