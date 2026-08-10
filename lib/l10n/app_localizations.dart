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
  /// **'This area is outside the Contesting Charges demonstration.'**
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
  /// **'Maintenance information could not be loaded. Try again.'**
  String get maintenanceLoadFailure;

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
  /// **'Charge information could not be loaded. Try again.'**
  String get chargeLoadFailure;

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
