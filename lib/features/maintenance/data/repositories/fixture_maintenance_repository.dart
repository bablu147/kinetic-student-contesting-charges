import 'dart:async';

import 'package:kinetic_charges/core/clock/app_clock.dart';
import 'package:kinetic_charges/core/errors/app_failure.dart';
import 'package:kinetic_charges/features/maintenance/data/dto/maintenance_fixture_dto.dart';
import 'package:kinetic_charges/features/maintenance/data/persistence/charge_action_store.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:kinetic_charges/features/maintenance/domain/entities/maintenance_snapshot.dart';
import 'package:kinetic_charges/features/maintenance/domain/repositories/maintenance_repository.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/charge_lifecycle_service.dart';

typedef Delay = Future<void> Function(Duration duration);

final class FixtureMaintenanceRepository implements MaintenanceRepository {
  factory FixtureMaintenanceRepository({
    required MaintenanceFixtureLoader fixtureLoader,
    required ChargeActionStore actionStore,
    required ChargeLifecycleService lifecycle,
    required AppClock clock,
    Duration latency = Duration.zero,
    Delay? delay,
    bool failNextCommand = false,
  }) {
    return FixtureMaintenanceRepository._(
      fixtureLoader: fixtureLoader,
      actionStore: actionStore,
      lifecycle: lifecycle,
      clock: clock,
      latency: latency,
      delay: delay ?? _defaultDelay,
      failNextCommand: failNextCommand,
    );
  }

  FixtureMaintenanceRepository._({
    required this._fixtureLoader,
    required this._actionStore,
    required this._lifecycle,
    required this._clock,
    required this._latency,
    required this._delay,
    required this._failNextCommand,
  });

  final MaintenanceFixtureLoader _fixtureLoader;
  final ChargeActionStore _actionStore;
  final ChargeLifecycleService _lifecycle;
  final AppClock _clock;
  final Duration _latency;
  final Delay _delay;
  final StreamController<MaintenanceSnapshot> _controller =
      StreamController<MaintenanceSnapshot>.broadcast();

  MaintenanceSnapshot? _seedSnapshot;
  MaintenanceSnapshot? _snapshot;
  bool _failNextCommand;

  @override
  Stream<MaintenanceSnapshot> watchSnapshot() async* {
    final current = _snapshot;
    if (current != null) yield current;
    yield* _controller.stream;
  }

  @override
  Future<MaintenanceSnapshot> load() async {
    await _simulateLatency();
    _seedSnapshot ??= await _fixtureLoader.load();
    final actions = await _actionStore.readAll();
    final now = _clock.now();
    final charges = <Charge>[];

    for (final seededCharge in _seedSnapshot!.charges) {
      final action = actions[seededCharge.id];
      var charge = action == null
          ? seededCharge
          : seededCharge.copyWith(
              status: action.status,
              transitionedAt: action.transitionedAt,
              transitionSource: action.transitionSource,
              contestReason: action.reason,
            );
      final processed = _lifecycle.applyDeadline(charge, now: now);
      if (processed != charge) {
        charge = processed;
        await _persist(charge);
      }
      charges.add(charge);
    }

    final result = _seedSnapshot!.copyWith(charges: charges);
    _publish(result);
    return result;
  }

  @override
  Future<Charge> getCharge(String chargeId) async {
    await _ensureLoaded();
    return _requireCharge(chargeId);
  }

  @override
  Future<Charge> acceptCharge(String chargeId) async {
    await _ensureLoaded();
    await _prepareCommand();
    final now = _clock.now();
    final accepted = _lifecycle.accept(
      await _applyCommandDeadline(chargeId, now: now),
      at: now,
      source: TransitionSource.student,
    );
    await _persist(accepted);
    _replaceCharge(accepted);
    return accepted;
  }

  @override
  Future<Charge> contestCharge(String chargeId, String reason) async {
    await _ensureLoaded();
    await _prepareCommand();
    final now = _clock.now();
    final contested = _lifecycle.contest(
      await _applyCommandDeadline(chargeId, now: now),
      reason: reason,
      at: now,
    );
    await _persist(contested);
    _replaceCharge(contested);
    return contested;
  }

  Future<void> _ensureLoaded() async {
    if (_snapshot == null) await load();
  }

  Charge _requireCharge(String chargeId) {
    final charge = _snapshot?.findChargeById(chargeId);
    if (charge == null) throw ChargeNotFoundFailure(chargeId);
    return charge;
  }

  Future<Charge> _applyCommandDeadline(
    String chargeId, {
    required DateTime now,
  }) async {
    final current = _requireCharge(chargeId);
    final processed = _lifecycle.applyDeadline(current, now: now);
    if (processed != current) {
      await _persist(processed);
      _replaceCharge(processed);
    }
    return processed;
  }

  Future<void> _prepareCommand() async {
    await _simulateLatency();
    if (_failNextCommand) {
      _failNextCommand = false;
      throw const SimulatedNetworkFailure();
    }
  }

  Future<void> _persist(Charge charge) {
    return _actionStore.write(
      PersistedChargeAction(
        chargeId: charge.id,
        status: charge.status,
        reason: charge.contestReason,
        transitionedAt: charge.transitionedAt!,
        transitionSource: charge.transitionSource!,
      ),
    );
  }

  void _replaceCharge(Charge updated) {
    final current = _snapshot!;
    final charges = current.charges
        .map((charge) => charge.id == updated.id ? updated : charge)
        .toList(growable: false);
    _publish(current.copyWith(charges: charges));
  }

  void _publish(MaintenanceSnapshot snapshot) {
    _snapshot = snapshot;
    _controller.add(snapshot);
  }

  Future<void> _simulateLatency() {
    if (_latency == Duration.zero) return Future<void>.value();
    return _delay(_latency);
  }

  static Future<void> _defaultDelay(Duration duration) =>
      Future<void>.delayed(duration);
}
