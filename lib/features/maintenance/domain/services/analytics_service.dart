enum AnalyticsEventType {
  chargeViewed,
  chargeAccepted,
  chargeContested,
  retryRequested,
  evidenceOpened,
}

final class AnalyticsEvent {
  const AnalyticsEvent({
    required this.type,
    required this.chargeId,
    required this.bookingId,
    required this.occurredAt,
    required this.sourceRoute,
  });

  final AnalyticsEventType type;
  final String chargeId;
  final String? bookingId;
  final DateTime occurredAt;
  final String sourceRoute;

  String get name => type.name;
}

abstract interface class AnalyticsService {
  Future<void> track(AnalyticsEvent event);
}

final class NoopAnalyticsService implements AnalyticsService {
  const NoopAnalyticsService();

  @override
  Future<void> track(AnalyticsEvent event) async {}
}
