import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';

sealed class AppFailure implements Exception {
  const AppFailure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class InvalidChargeTransition extends AppFailure {
  InvalidChargeTransition({
    required this.chargeId,
    required this.from,
    required this.attemptedAction,
  }) : super(
         'Charge $chargeId cannot transition from ${from.name} via '
         '$attemptedAction.',
       );

  final String chargeId;
  final ChargeStatus from;
  final String attemptedAction;
}

final class InvalidContestReason extends AppFailure {
  const InvalidContestReason()
    : super('A contest reason must contain at least 10 characters.');
}

final class ChargeNotFoundFailure extends AppFailure {
  ChargeNotFoundFailure(this.chargeId)
    : super('No charge exists with id $chargeId.');

  final String chargeId;
}

final class SimulatedNetworkFailure extends AppFailure {
  const SimulatedNetworkFailure()
    : super('The simulated service is temporarily unavailable.');
}

final class UnexpectedFailure extends AppFailure {
  UnexpectedFailure(Object error) : super('Unexpected failure: $error');
}
