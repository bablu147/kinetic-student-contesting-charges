import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/features/maintenance/application/charge/charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/application/contest/contest_charge_cubit.dart';
import 'package:kinetic_charges/features/maintenance/data/analytics/in_memory_analytics_service.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';

import '../helpers/fake_maintenance_repository.dart';

void main() {
  group('InMemoryAnalyticsService', () {
    test('records typed events through an immutable view', () async {
      final analytics = InMemoryAnalyticsService();
      final event = AnalyticsEvent(
        type: AnalyticsEventType.chargeViewed,
        chargeId: 'charge-001',
        bookingId: 'booking-001',
        occurredAt: DateTime.utc(2026, 8, 10, 12),
        sourceRoute: '/charges/charge-001',
      );

      await analytics.track(event);

      expect(analytics.events, [event]);
      expect(() => analytics.events.add(event), throwsUnsupportedError);
    });

    test(
      'tracks charge viewed then accepted with deterministic metadata',
      () async {
        final analytics = InMemoryAnalyticsService();
        final repository = FakeMaintenanceRepository();
        final cubit = ChargeCubit(
          repository,
          chargeId: 'charge-001',
          analytics: analytics,
          clock: FixedClock(DateTime.utc(2026, 8, 10, 12)),
        );

        await cubit.load();
        await cubit.accept();

        expect(analytics.events.map((event) => event.type.name), [
          'chargeViewed',
          'chargeAccepted',
        ]);
        expect(analytics.events.last.chargeId, 'charge-001');
        expect(analytics.events.last.bookingId, 'booking-001');
        expect(analytics.events.last.occurredAt, DateTime.utc(2026, 8, 10, 12));
        await cubit.close();
        await repository.dispose();
      },
    );

    test('tracks failed-contest retry then success', () async {
      final analytics = InMemoryAnalyticsService();
      final repository = FakeMaintenanceRepository(commandFailure: true);
      final cubit = ContestChargeCubit(
        repository,
        chargeId: 'charge-001',
        analytics: analytics,
        clock: FixedClock(DateTime.utc(2026, 8, 10, 12)),
      );
      await cubit.load();
      cubit.reasonChanged('The damage predates my booking.');

      await cubit.submit();
      repository.commandFailure = false;
      await cubit.submit();

      expect(analytics.events.map((event) => event.type.name), [
        'retryRequested',
        'chargeContested',
      ]);
      await cubit.close();
      await repository.dispose();
    });
  });
}
