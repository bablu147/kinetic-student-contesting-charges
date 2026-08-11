import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Kinetic Student'**
  String get appTitle;

  /// No description provided for @maintenanceHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Hub'**
  String get maintenanceHubTitle;

  /// No description provided for @homeNavigation.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNavigation;

  /// No description provided for @bookNavigation.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookNavigation;

  /// No description provided for @maintenanceNavigation.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenanceNavigation;

  /// No description provided for @notificationsNavigation.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsNavigation;

  /// No description provided for @outsideDemoMessage.
  ///
  /// In en, this message translates to:
  /// **'This part of the app isn\'t included in this demo.'**
  String get outsideDemoMessage;

  /// No description provided for @backAction.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backAction;

  /// No description provided for @noBookingLabel.
  ///
  /// In en, this message translates to:
  /// **'No booking selected'**
  String get noBookingLabel;

  /// No description provided for @maintenanceLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Maintenance information could not be loaded.'**
  String get maintenanceLoadFailure;

  /// No description provided for @tryAgainAction.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgainAction;

  /// No description provided for @openTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openTabLabel;

  /// No description provided for @historyTabLabel.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTabLabel;

  /// No description provided for @bookingLabel.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get bookingLabel;

  /// No description provided for @bookingDateRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} · {propertyCode}'**
  String bookingDateRange(String start, String end, String propertyCode);

  /// No description provided for @inventorySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventorySectionTitle;

  /// No description provided for @inspectionsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Inspections'**
  String get inspectionsSectionTitle;

  /// No description provided for @openTasksSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Tasks'**
  String get openTasksSectionTitle;

  /// No description provided for @chargesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Charges'**
  String get chargesSectionTitle;

  /// No description provided for @raiseTaskAction.
  ///
  /// In en, this message translates to:
  /// **'Raise Task'**
  String get raiseTaskAction;

  /// No description provided for @viewAction.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewAction;

  /// No description provided for @payAction.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get payAction;

  /// No description provided for @viewReportAction.
  ///
  /// In en, this message translates to:
  /// **'View report'**
  String get viewReportAction;

  /// No description provided for @outstandingStatus.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get outstandingStatus;

  /// No description provided for @acceptedStatus.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get acceptedStatus;

  /// No description provided for @contestedStatus.
  ///
  /// In en, this message translates to:
  /// **'Contested'**
  String get contestedStatus;

  /// No description provided for @resolvedPaidStatus.
  ///
  /// In en, this message translates to:
  /// **'Resolved / Paid'**
  String get resolvedPaidStatus;

  /// No description provided for @outstandingBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Action required'**
  String get outstandingBannerTitle;

  /// No description provided for @outstandingBannerBody.
  ///
  /// In en, this message translates to:
  /// **'A charge has been added to your account. Please review and pay this by {deadline}.'**
  String outstandingBannerBody(String deadline);

  /// No description provided for @acceptedBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Charge accepted'**
  String get acceptedBannerTitle;

  /// No description provided for @acceptedBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you for accepting this charge. Please go to your statement to pay.'**
  String get acceptedBannerBody;

  /// No description provided for @contestedBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Contest submitted'**
  String get contestedBannerTitle;

  /// No description provided for @contestedBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Your contest has been submitted. We will review it and get back to you.'**
  String get contestedBannerBody;

  /// No description provided for @chargeSummarySemantics.
  ///
  /// In en, this message translates to:
  /// **'{status} charge for {item}, {amount}'**
  String chargeSummarySemantics(String status, String item, String amount);

  /// No description provided for @replaceChargeType.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replaceChargeType;

  /// No description provided for @repairChargeType.
  ///
  /// In en, this message translates to:
  /// **'Repair'**
  String get repairChargeType;

  /// No description provided for @cleanChargeType.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get cleanChargeType;

  /// No description provided for @contestReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Your reason'**
  String get contestReasonLabel;

  /// No description provided for @inventoryCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed {date}'**
  String inventoryCompletedOn(String date);

  /// No description provided for @taskReference.
  ///
  /// In en, this message translates to:
  /// **'Task ID: #{reference}'**
  String taskReference(String reference);

  /// No description provided for @taskRaisedOn.
  ///
  /// In en, this message translates to:
  /// **'Raised {date}'**
  String taskRaisedOn(String date);

  /// No description provided for @completedStatus.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedStatus;

  /// No description provided for @acceptedConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Charge accepted and added to your statement'**
  String get acceptedConfirmationMessage;

  /// No description provided for @contestedConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Your contest has been submitted'**
  String get contestedConfirmationMessage;

  /// No description provided for @newTaskStatus.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newTaskStatus;

  /// No description provided for @inProgressTaskStatus.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgressTaskStatus;

  /// No description provided for @outstandingTaskStatus.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get outstandingTaskStatus;

  /// No description provided for @acceptedTaskStatus.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get acceptedTaskStatus;

  /// No description provided for @noInventoryForBooking.
  ///
  /// In en, this message translates to:
  /// **'No inventory reports for this booking'**
  String get noInventoryForBooking;

  /// No description provided for @noInspectionsForBooking.
  ///
  /// In en, this message translates to:
  /// **'No inspections for this booking'**
  String get noInspectionsForBooking;

  /// No description provided for @noOpenTasksForBooking.
  ///
  /// In en, this message translates to:
  /// **'No open tasks for this booking'**
  String get noOpenTasksForBooking;

  /// No description provided for @noOpenChargesForBooking.
  ///
  /// In en, this message translates to:
  /// **'No open charges for this booking'**
  String get noOpenChargesForBooking;

  /// No description provided for @noChargeHistoryForBooking.
  ///
  /// In en, this message translates to:
  /// **'No charge history for this booking'**
  String get noChargeHistoryForBooking;

  /// No description provided for @outstandingChargesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Outstanding Charges'**
  String get outstandingChargesSectionTitle;

  /// No description provided for @generalSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSectionTitle;

  /// No description provided for @itemActionsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Item Actions'**
  String get itemActionsSectionTitle;

  /// No description provided for @itemUpdatesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Item Updates'**
  String get itemUpdatesSectionTitle;

  /// No description provided for @noActionRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'No action required'**
  String get noActionRequiredLabel;

  /// No description provided for @chargeAmountLine.
  ///
  /// In en, this message translates to:
  /// **'Charge: {amount}'**
  String chargeAmountLine(String amount);

  /// No description provided for @inspectionEvidenceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Evidence for {item}'**
  String inspectionEvidenceSemantics(String item);

  /// No description provided for @viewChargeForItemSemantics.
  ///
  /// In en, this message translates to:
  /// **'View charge for {item}'**
  String viewChargeForItemSemantics(String item);

  /// No description provided for @noOutstandingCharges.
  ///
  /// In en, this message translates to:
  /// **'No outstanding charges from this inspection'**
  String get noOutstandingCharges;

  /// No description provided for @noGeneralNotes.
  ///
  /// In en, this message translates to:
  /// **'No general notes were recorded'**
  String get noGeneralNotes;

  /// No description provided for @noItemActions.
  ///
  /// In en, this message translates to:
  /// **'No item actions were recorded'**
  String get noItemActions;

  /// No description provided for @noItemUpdates.
  ///
  /// In en, this message translates to:
  /// **'No item updates were recorded'**
  String get noItemUpdates;

  /// No description provided for @inspectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Inspection'**
  String get inspectionTitle;

  /// No description provided for @inspectionNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Inspection not found'**
  String get inspectionNotFoundTitle;

  /// No description provided for @chargeNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Charge not found'**
  String get chargeNotFoundTitle;

  /// No description provided for @pageNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFoundTitle;

  /// No description provided for @notFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This item may have moved or is no longer available.'**
  String get notFoundBody;

  /// No description provided for @backToMaintenanceAction.
  ///
  /// In en, this message translates to:
  /// **'Back to Maintenance'**
  String get backToMaintenanceAction;

  /// No description provided for @preArrivalLabel.
  ///
  /// In en, this message translates to:
  /// **'Pre-Arrival'**
  String get preArrivalLabel;

  /// No description provided for @postArrivalLabel.
  ///
  /// In en, this message translates to:
  /// **'Post-Arrival'**
  String get postArrivalLabel;

  /// No description provided for @inspectionScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'{type} Inspection - {propertyCode} ({room})'**
  String inspectionScreenTitle(String type, String propertyCode, String room);

  /// No description provided for @inspectionIntro.
  ///
  /// In en, this message translates to:
  /// **'Below are the actions and updates created as part of this inspection.'**
  String get inspectionIntro;

  /// No description provided for @chargeTitle.
  ///
  /// In en, this message translates to:
  /// **'Charge'**
  String get chargeTitle;

  /// No description provided for @chargeLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Charge information could not be loaded.'**
  String get chargeLoadFailure;

  /// No description provided for @itemFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get itemFieldLabel;

  /// No description provided for @typeFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeFieldLabel;

  /// No description provided for @amountFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountFieldLabel;

  /// No description provided for @notesFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesFieldLabel;

  /// No description provided for @evidenceSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Evidence'**
  String get evidenceSectionTitle;

  /// No description provided for @noEvidenceMessage.
  ///
  /// In en, this message translates to:
  /// **'No evidence images were provided'**
  String get noEvidenceMessage;

  /// No description provided for @chargeDeadlineBody.
  ///
  /// In en, this message translates to:
  /// **'Accept or contest this charge by {deadline}. After that date it will be accepted automatically.'**
  String chargeDeadlineBody(String deadline);

  /// No description provided for @acceptedChargeDetailBody.
  ///
  /// In en, this message translates to:
  /// **'This charge is accepted. It has been added to your statement.'**
  String get acceptedChargeDetailBody;

  /// No description provided for @contestedChargeDetailBody.
  ///
  /// In en, this message translates to:
  /// **'Your contest has been submitted. The accommodation team will review it and contact you.'**
  String get contestedChargeDetailBody;

  /// No description provided for @resolvedPaidChargeDetailBody.
  ///
  /// In en, this message translates to:
  /// **'This charge has been resolved and paid. No further action is required.'**
  String get resolvedPaidChargeDetailBody;

  /// No description provided for @contestAction.
  ///
  /// In en, this message translates to:
  /// **'Contest'**
  String get contestAction;

  /// No description provided for @acceptAction.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptAction;

  /// No description provided for @acceptChargeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept this charge?'**
  String get acceptChargeDialogTitle;

  /// No description provided for @acceptChargeDialogBody.
  ///
  /// In en, this message translates to:
  /// **'The charge will be added to your statement and this decision cannot be undone.'**
  String get acceptChargeDialogBody;

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @confirmAcceptAction.
  ///
  /// In en, this message translates to:
  /// **'Accept charge'**
  String get confirmAcceptAction;

  /// No description provided for @chargeAcceptanceFailure.
  ///
  /// In en, this message translates to:
  /// **'We could not accept this charge. Please try again.'**
  String get chargeAcceptanceFailure;

  /// No description provided for @acceptingChargeSemantics.
  ///
  /// In en, this message translates to:
  /// **'Accepting charge'**
  String get acceptingChargeSemantics;

  /// No description provided for @viewEvidenceSemantics.
  ///
  /// In en, this message translates to:
  /// **'View evidence image {position} of {total}'**
  String viewEvidenceSemantics(int position, int total);

  /// No description provided for @evidenceImageSemantics.
  ///
  /// In en, this message translates to:
  /// **'Evidence image {position} of {total}'**
  String evidenceImageSemantics(int position, int total);

  /// No description provided for @evidenceImageUnavailableSemantics.
  ///
  /// In en, this message translates to:
  /// **'Evidence image {position} of {total} is unavailable'**
  String evidenceImageUnavailableSemantics(int position, int total);

  /// No description provided for @inspectionEvidenceUnavailableSemantics.
  ///
  /// In en, this message translates to:
  /// **'Evidence for {item} is unavailable'**
  String inspectionEvidenceUnavailableSemantics(String item);

  /// No description provided for @inspectionEvidenceMissingSemantics.
  ///
  /// In en, this message translates to:
  /// **'No evidence image was provided for {item}'**
  String inspectionEvidenceMissingSemantics(String item);

  /// No description provided for @closeEvidenceViewerSemantics.
  ///
  /// In en, this message translates to:
  /// **'Close evidence viewer'**
  String get closeEvidenceViewerSemantics;

  /// No description provided for @previousEvidenceAction.
  ///
  /// In en, this message translates to:
  /// **'Previous evidence image'**
  String get previousEvidenceAction;

  /// No description provided for @nextEvidenceAction.
  ///
  /// In en, this message translates to:
  /// **'Next evidence image'**
  String get nextEvidenceAction;

  /// No description provided for @contestChargeTitle.
  ///
  /// In en, this message translates to:
  /// **'Contest Charge'**
  String get contestChargeTitle;

  /// No description provided for @contestChargeInstruction.
  ///
  /// In en, this message translates to:
  /// **'Please explain in your own words why you wish to contest this charge.'**
  String get contestChargeInstruction;

  /// No description provided for @reasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reasonLabel;

  /// No description provided for @reasonGuidance.
  ///
  /// In en, this message translates to:
  /// **'Use at least 10 characters and include any details that will help the accommodation team review your contest.'**
  String get reasonGuidance;

  /// No description provided for @submitAction.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitAction;

  /// No description provided for @contestSubmissionFailure.
  ///
  /// In en, this message translates to:
  /// **'We could not submit your contest. Your reason is saved.'**
  String get contestSubmissionFailure;

  /// No description provided for @submittingContestSemantics.
  ///
  /// In en, this message translates to:
  /// **'Submitting contest'**
  String get submittingContestSemantics;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
