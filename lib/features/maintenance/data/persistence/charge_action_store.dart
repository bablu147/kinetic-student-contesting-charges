import 'dart:convert';

import 'package:kinetic_charges/features/maintenance/domain/entities/charge.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class PersistedChargeAction {
  const PersistedChargeAction({
    required this.chargeId,
    required this.status,
    required this.transitionedAt,
    required this.transitionSource,
    this.reason,
  });

  factory PersistedChargeAction.fromJson(Map<String, Object?> json) {
    if (json['version'] != schemaVersion) {
      throw FormatException('Unsupported charge action payload: $json');
    }
    return PersistedChargeAction(
      chargeId: json['chargeId']! as String,
      status: ChargeStatus.values.byName(json['status']! as String),
      reason: json['reason'] as String?,
      transitionedAt: DateTime.parse(json['transitionedAt']! as String),
      transitionSource: TransitionSource.values.byName(
        json['transitionSource']! as String,
      ),
    );
  }

  /// The payload schema version this build reads and writes.
  static const int schemaVersion = 1;

  final String chargeId;
  final ChargeStatus status;
  final String? reason;
  final DateTime transitionedAt;
  final TransitionSource transitionSource;

  Map<String, Object?> toJson() => {
    'version': schemaVersion,
    'chargeId': chargeId,
    'status': status.name,
    'reason': reason,
    'transitionedAt': transitionedAt.toUtc().toIso8601String(),
    'transitionSource': transitionSource.name,
  };
}

abstract interface class ChargeActionStore {
  Future<Map<String, PersistedChargeAction>> readAll();

  Future<void> write(PersistedChargeAction action);
}

final class SharedPreferencesChargeActionStore implements ChargeActionStore {
  const SharedPreferencesChargeActionStore();

  static const String _prefix = 'charge_action_';

  @override
  Future<Map<String, PersistedChargeAction>> readAll() async {
    final preferences = await SharedPreferences.getInstance();
    final actions = <String, PersistedChargeAction>{};
    for (final key in preferences.getKeys().where(
      (candidate) => candidate.startsWith(_prefix),
    )) {
      final encoded = preferences.getString(key);
      if (encoded == null) continue;
      try {
        final action = PersistedChargeAction.fromJson(
          jsonDecode(encoded) as Map<String, Object?>,
        );
        actions[action.chargeId] = action;
      } on Object {
        // An unreadable or future-version entry must not break loading; the
        // charge simply falls back to its seeded state.
      }
    }
    return Map.unmodifiable(actions);
  }

  @override
  Future<void> write(PersistedChargeAction action) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      '$_prefix${action.chargeId}',
      jsonEncode(action.toJson()),
    );
  }
}
