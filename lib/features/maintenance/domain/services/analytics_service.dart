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
}

abstract interface class AnalyticsService {
  Future<void> track(AnalyticsEvent event);
}

extension SafeAnalytics on AnalyticsService {
  /// Tracking failures are swallowed: analytics must never interrupt a
  /// charge decision or block evidence review.
  Future<void> trackSafely(AnalyticsEvent event) async {
    try {
      await track(event);
    } on Object {
      // Intentionally ignored.
    }
  }
}

final class NoopAnalyticsService implements AnalyticsService {
  const NoopAnalyticsService();

  @override
  Future<void> track(AnalyticsEvent event) async {}
}
