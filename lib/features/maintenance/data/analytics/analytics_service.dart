import 'package:kinetic_charges/features/maintenance/domain/services/analytics_service.dart';

final class InMemoryAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> _events = [];

  List<AnalyticsEvent> get events => List.unmodifiable(_events);

  @override
  Future<void> track(AnalyticsEvent event) async {
    _events.add(event);
  }
}
