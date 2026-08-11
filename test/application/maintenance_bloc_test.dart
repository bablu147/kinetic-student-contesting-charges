import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/application/maintenance/maintenance_bloc.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

import '../helpers/fake_maintenance_repository.dart';

void main() {
  group('MaintenanceBloc', () {
    late FakeMaintenanceRepository repository;

    setUp(() => repository = FakeMaintenanceRepository());
    tearDown(() => repository.dispose());

    blocTest<MaintenanceBloc, MaintenanceState>(
      'loads data and selects the first booking Open tab',
      build: () => MaintenanceBloc(repository),
      act: (bloc) => bloc.add(const MaintenanceStarted()),
      expect: () => [
        isA<MaintenanceState>().having(
          (state) => state.status,
          'status',
          MaintenanceViewStatus.loading,
        ),
        isA<MaintenanceState>()
            .having(
              (state) => state.status,
              'status',
              MaintenanceViewStatus.success,
            )
            .having(
              (state) => state.selectedBookingId,
              'selected booking',
              'booking-001',
            )
            .having(
              (state) => state.selectedTab,
              'selected tab',
              MaintenanceTab.open,
            ),
      ],
    );

    blocTest<MaintenanceBloc, MaintenanceState>(
      'switches booking and tab without reloading data',
      build: () => MaintenanceBloc(repository),
      act: (bloc) async {
        bloc.add(const MaintenanceStarted());
        await bloc.stream.firstWhere(
          (state) => state.status == MaintenanceViewStatus.success,
        );
        bloc
          ..add(const MaintenanceBookingSelected('booking-002'))
          ..add(const MaintenanceTabSelected(MaintenanceTab.history));
      },
      skip: 2,
      expect: () => [
        isA<MaintenanceState>().having(
          (state) => state.selectedBookingId,
          'selected booking',
          'booking-002',
        ),
        isA<MaintenanceState>().having(
          (state) => state.selectedTab,
          'selected tab',
          MaintenanceTab.history,
        ),
      ],
      verify: (_) => expect(repository.loadCallCount, 1),
    );

    blocTest<MaintenanceBloc, MaintenanceState>(
      'surfaces a typed loading failure',
      build: () =>
          MaintenanceBloc(FakeMaintenanceRepository(loadFailure: true)),
      act: (bloc) => bloc.add(const MaintenanceStarted()),
      expect: () => [
        isA<MaintenanceState>().having(
          (state) => state.status,
          'status',
          MaintenanceViewStatus.loading,
        ),
        isA<MaintenanceState>()
            .having(
              (state) => state.status,
              'status',
              MaintenanceViewStatus.failure,
            )
            .having((state) => state.failure, 'failure', isNotNull),
      ],
    );

    test(
      'applies an accepted transition published by the repository',
      () async {
        final bloc = MaintenanceBloc(repository)
          ..add(const MaintenanceStarted());
        await bloc.stream.firstWhere(
          (state) => state.status == MaintenanceViewStatus.success,
        );
        final charge = repository.snapshot.findChargeById('charge-001')!;

        repository.emitSnapshot(
          repository.snapshot.copyWith(
            charges: [
              charge.copyWith(status: ChargeStatus.accepted),
              ...repository.snapshot.charges.where(
                (candidate) => candidate.id != charge.id,
              ),
            ],
          ),
        );

        final updated = await bloc.stream.firstWhere(
          (state) =>
              state.snapshot?.findChargeById('charge-001')?.status ==
              ChargeStatus.accepted,
        );
        expect(updated.status, MaintenanceViewStatus.success);
        await bloc.close();
      },
    );

    test(
      'wraps an unexpected refresh exception as a recoverable failure',
      () async {
        final bloc = MaintenanceBloc(repository)
          ..add(const MaintenanceStarted());
        await bloc.stream.firstWhere(
          (state) => state.status == MaintenanceViewStatus.success,
        );
        repository.nextLoadError = StateError('Malformed persisted action');

        bloc.add(const MaintenanceRefreshRequested());

        final failed = await bloc.stream.firstWhere(
          (state) => state.status == MaintenanceViewStatus.failure,
        );
        expect(failed.failure, isA<UnexpectedFailure>());
        expect(failed.snapshot, isNotNull);
        await bloc.close();
      },
    );
  });
}
