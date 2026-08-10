// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Kinetic Student';

  @override
  String get maintenanceHubTitle => 'Maintenance Hub';

  @override
  String get homeNavigation => 'Home';

  @override
  String get bookNavigation => 'Book';

  @override
  String get maintenanceNavigation => 'Maintenance';

  @override
  String get notificationsNavigation => 'Notifications';

  @override
  String get outsideDemoMessage =>
      'This area is outside the Contesting Charges demonstration.';

  @override
  String get backAction => 'Back';

  @override
  String get noBookingLabel => 'No booking selected';

  @override
  String get maintenanceLoadFailure =>
      'Maintenance information could not be loaded. Try again.';

  @override
  String get inspectionTitle => 'Inspection';

  @override
  String get inspectionNotFoundTitle => 'Inspection not found';

  @override
  String get chargeNotFoundTitle => 'Charge not found';

  @override
  String get notFoundBody =>
      'This item may have moved or is no longer available.';

  @override
  String get backToMaintenanceAction => 'Back to Maintenance';

  @override
  String get preArrivalLabel => 'Pre-Arrival';

  @override
  String get postArrivalLabel => 'Post-Arrival';

  @override
  String inspectionScreenTitle(String type, String propertyCode, String room) {
    return '$type Inspection - $propertyCode ($room)';
  }

  @override
  String get inspectionIntro =>
      'Below are the actions and updates created as part of this inspection.';

  @override
  String get chargeTitle => 'Charge';

  @override
  String get chargeLoadFailure =>
      'Charge information could not be loaded. Try again.';

  @override
  String get contestChargeTitle => 'Contest Charge';

  @override
  String get contestChargeInstruction =>
      'Please explain in your own words why you wish to contest this charge.';
}
