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
      'This part of the app isn\'t included in this demo.';

  @override
  String get backAction => 'Back';

  @override
  String get noBookingLabel => 'No booking selected';

  @override
  String get maintenanceLoadFailure =>
      'Maintenance information could not be loaded.';

  @override
  String get tryAgainAction => 'Try again';

  @override
  String get openTabLabel => 'Open';

  @override
  String get historyTabLabel => 'History';

  @override
  String get bookingLabel => 'Booking';

  @override
  String bookingDateRange(String start, String end, String propertyCode) {
    return '$start – $end · $propertyCode';
  }

  @override
  String get inventorySectionTitle => 'Inventory';

  @override
  String get inspectionsSectionTitle => 'Inspections';

  @override
  String get openTasksSectionTitle => 'Open Tasks';

  @override
  String get chargesSectionTitle => 'Charges';

  @override
  String get raiseTaskAction => 'Raise Task';

  @override
  String get viewAction => 'View';

  @override
  String get payAction => 'Pay';

  @override
  String get viewReportAction => 'View report';

  @override
  String get outstandingStatus => 'Outstanding';

  @override
  String get acceptedStatus => 'Accepted';

  @override
  String get contestedStatus => 'Contested';

  @override
  String get resolvedPaidStatus => 'Resolved / Paid';

  @override
  String get outstandingBannerTitle => 'Action required';

  @override
  String outstandingBannerBody(String deadline) {
    return 'A charge has been added to your account. Please review and pay this by $deadline.';
  }

  @override
  String get acceptedBannerTitle => 'Charge accepted';

  @override
  String get acceptedBannerBody =>
      'Thank you for accepting this charge. Please go to your statement to pay.';

  @override
  String get contestedBannerTitle => 'Contest submitted';

  @override
  String get contestedBannerBody =>
      'Your contest has been submitted. We will review it and get back to you.';

  @override
  String chargeSummarySemantics(String status, String item, String amount) {
    return '$status charge for $item, $amount';
  }

  @override
  String get replaceChargeType => 'Replace';

  @override
  String get repairChargeType => 'Repair';

  @override
  String get cleanChargeType => 'Clean';

  @override
  String get contestReasonLabel => 'Your reason';

  @override
  String inventoryCompletedOn(String date) {
    return 'Completed $date';
  }

  @override
  String taskReference(String reference) {
    return 'Task ID: #$reference';
  }

  @override
  String taskRaisedOn(String date) {
    return 'Raised $date';
  }

  @override
  String get completedStatus => 'Completed';

  @override
  String get acceptedConfirmationMessage =>
      'Charge accepted and added to your statement';

  @override
  String get contestedConfirmationMessage => 'Your contest has been submitted';

  @override
  String get newTaskStatus => 'New';

  @override
  String get inProgressTaskStatus => 'In progress';

  @override
  String get outstandingTaskStatus => 'Outstanding';

  @override
  String get acceptedTaskStatus => 'Accepted';

  @override
  String get noInventoryForBooking => 'No inventory reports for this booking';

  @override
  String get noInspectionsForBooking => 'No inspections for this booking';

  @override
  String get noOpenTasksForBooking => 'No open tasks for this booking';

  @override
  String get noOpenChargesForBooking => 'No open charges for this booking';

  @override
  String get noChargeHistoryForBooking => 'No charge history for this booking';

  @override
  String get outstandingChargesSectionTitle => 'Outstanding Charges';

  @override
  String get generalSectionTitle => 'General';

  @override
  String get itemActionsSectionTitle => 'Item Actions';

  @override
  String get itemUpdatesSectionTitle => 'Item Updates';

  @override
  String get noActionRequiredLabel => 'No action required';

  @override
  String chargeAmountLine(String amount) {
    return 'Charge: $amount';
  }

  @override
  String inspectionEvidenceSemantics(String item) {
    return 'Evidence for $item';
  }

  @override
  String viewChargeForItemSemantics(String item) {
    return 'View charge for $item';
  }

  @override
  String get noOutstandingCharges =>
      'No outstanding charges from this inspection';

  @override
  String get noGeneralNotes => 'No general notes were recorded';

  @override
  String get noItemActions => 'No item actions were recorded';

  @override
  String get noItemUpdates => 'No item updates were recorded';

  @override
  String get inspectionTitle => 'Inspection';

  @override
  String get inspectionNotFoundTitle => 'Inspection not found';

  @override
  String get chargeNotFoundTitle => 'Charge not found';

  @override
  String get pageNotFoundTitle => 'Page not found';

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
  String get chargeLoadFailure => 'Charge information could not be loaded.';

  @override
  String get itemFieldLabel => 'Item';

  @override
  String get typeFieldLabel => 'Type';

  @override
  String get amountFieldLabel => 'Amount';

  @override
  String get notesFieldLabel => 'Notes';

  @override
  String get evidenceSectionTitle => 'Evidence';

  @override
  String get noEvidenceMessage => 'No evidence images were provided';

  @override
  String chargeDeadlineBody(String deadline) {
    return 'Accept or contest this charge by $deadline. After that date it will be accepted automatically.';
  }

  @override
  String get acceptedChargeDetailBody =>
      'This charge is accepted. It has been added to your statement.';

  @override
  String get contestedChargeDetailBody =>
      'Your contest has been submitted. The accommodation team will review it and contact you.';

  @override
  String get resolvedPaidChargeDetailBody =>
      'This charge has been resolved and paid. No further action is required.';

  @override
  String get contestAction => 'Contest';

  @override
  String get acceptAction => 'Accept';

  @override
  String get acceptChargeDialogTitle => 'Accept this charge?';

  @override
  String get acceptChargeDialogBody =>
      'The charge will be added to your statement and this decision cannot be undone.';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get confirmAcceptAction => 'Accept charge';

  @override
  String get chargeAcceptanceFailure =>
      'We could not accept this charge. Please try again.';

  @override
  String get acceptingChargeSemantics => 'Accepting charge';

  @override
  String viewEvidenceSemantics(int position, int total) {
    return 'View evidence image $position of $total';
  }

  @override
  String evidenceImageSemantics(int position, int total) {
    return 'Evidence image $position of $total';
  }

  @override
  String evidenceImageUnavailableSemantics(int position, int total) {
    return 'Evidence image $position of $total is unavailable';
  }

  @override
  String inspectionEvidenceUnavailableSemantics(String item) {
    return 'Evidence for $item is unavailable';
  }

  @override
  String inspectionEvidenceMissingSemantics(String item) {
    return 'No evidence image was provided for $item';
  }

  @override
  String get closeEvidenceViewerSemantics => 'Close evidence viewer';

  @override
  String get previousEvidenceAction => 'Previous evidence image';

  @override
  String get nextEvidenceAction => 'Next evidence image';

  @override
  String get contestChargeTitle => 'Contest Charge';

  @override
  String get contestChargeInstruction =>
      'Please explain in your own words why you wish to contest this charge.';

  @override
  String get reasonLabel => 'Reason';

  @override
  String get reasonGuidance =>
      'Use at least 10 characters and include any details that will help the accommodation team review your contest.';

  @override
  String get submitAction => 'Submit';

  @override
  String get contestSubmissionFailure =>
      'We could not submit your contest. Your reason is saved.';

  @override
  String get submittingContestSemantics => 'Submitting contest';
}
