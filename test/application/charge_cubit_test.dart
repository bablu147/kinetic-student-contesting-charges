import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/application/charge/charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

import '../helpers/fake_maintenance_repository.dart';

void main() {
  group('ChargeCubit', () {
    blocTest<ChargeCubit, ChargeState>(
      'loads a charge for review',
      build: () =>
          ChargeCubit(FakeMaintenanceRepository(), chargeId: 'charge-001'),
      act: (cubit) => cubit.load(),
      expect: () => [
        isA<ChargeState>().having(
          (state) => state.status,
          'status',
          ChargeViewStatus.loading,
        ),
        isA<ChargeState>()
            .having((state) => state.status, 'status', ChargeViewStatus.ready)
            .having((state) => state.charge?.item, 'item', 'Wardrobe'),
      ],
    );

    test(
      'prevents repeated accept commands while submission is active',
      () async {
        final repository = FakeMaintenanceRepository();
        final cubit = ChargeCubit(repository, chargeId: 'charge-001');
        await cubit.load();

        final first = cubit.accept();
        final second = cubit.accept();
        await Future.wait([first, second]);

        expect(repository.acceptCommandCount, 1);
        expect(cubit.state.status, ChargeViewStatus.success);
        expect(cubit.state.charge?.status, ChargeStatus.accepted);
        await cubit.close();
        await repository.dispose();
      },
    );

    blocTest<ChargeCubit, ChargeState>(
      'retains the reviewed charge when acceptance fails',
      build: () => ChargeCubit(
        FakeMaintenanceRepository(commandFailure: true),
        chargeId: 'charge-001',
      ),
      act: (cubit) async {
        await cubit.load();
        await cubit.accept();
      },
      expect: () => [
        isA<ChargeState>().having(
          (state) => state.status,
          'status',
          ChargeViewStatus.loading,
        ),
        isA<ChargeState>().having(
          (state) => state.status,
          'status',
          ChargeViewStatus.ready,
        ),
        isA<ChargeState>().having(
          (state) => state.status,
          'status',
          ChargeViewStatus.submitting,
        ),
        isA<ChargeState>()
            .having((state) => state.status, 'status', ChargeViewStatus.failure)
            .having((state) => state.charge?.item, 'item', 'Wardrobe'),
      ],
    );
  });
}
