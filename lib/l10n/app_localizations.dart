import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('ml'),
    Locale('ta'),
    Locale('te'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'RentEasy'**
  String get appTitle;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Safe & Easy Home Rental'**
  String get splashSubtitle;

  /// No description provided for @welcomeTitle1.
  ///
  /// In en, this message translates to:
  /// **'Find Your Perfect Home'**
  String get welcomeTitle1;

  /// No description provided for @welcomeDesc1.
  ///
  /// In en, this message translates to:
  /// **'Browse premium verified properties tailored to your budget and style.'**
  String get welcomeDesc1;

  /// No description provided for @welcomeTitle2.
  ///
  /// In en, this message translates to:
  /// **'Schedule Visits Instantly'**
  String get welcomeTitle2;

  /// No description provided for @welcomeDesc2.
  ///
  /// In en, this message translates to:
  /// **'Book in-person or virtual property tours with just a single tap.'**
  String get welcomeDesc2;

  /// No description provided for @welcomeTitle3.
  ///
  /// In en, this message translates to:
  /// **'Secure Digital Leases'**
  String get welcomeTitle3;

  /// No description provided for @welcomeDesc3.
  ///
  /// In en, this message translates to:
  /// **'Generate, sign, and store legally binding rental agreements safely.'**
  String get welcomeDesc3;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @selectRole.
  ///
  /// In en, this message translates to:
  /// **'Select Your Role'**
  String get selectRole;

  /// No description provided for @tenantRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'I am a Tenant'**
  String get tenantRoleTitle;

  /// No description provided for @tenantRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'I want to search and rent beautiful homes.'**
  String get tenantRoleDesc;

  /// No description provided for @ownerRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'I am a Property Owner'**
  String get ownerRoleTitle;

  /// No description provided for @ownerRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'I want to list properties and manage visits.'**
  String get ownerRoleDesc;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to continue managing your rentals'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get loginButton;

  /// No description provided for @signUpPrompt.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign Up'**
  String get signUpPrompt;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join RentEasy to start renting'**
  String get signUpSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get nameLabel;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get nameHint;

  /// No description provided for @roleLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Role'**
  String get roleLabel;

  /// No description provided for @signUpButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUpButton;

  /// No description provided for @loginPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log In'**
  String get loginPrompt;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search location, type, amenities...'**
  String get searchHint;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filterTitle;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @apartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get apartment;

  /// No description provided for @house.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get house;

  /// No description provided for @villa.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get villa;

  /// No description provided for @studio.
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get studio;

  /// No description provided for @popularProperties.
  ///
  /// In en, this message translates to:
  /// **'Popular Properties'**
  String get popularProperties;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @noPropertiesFound.
  ///
  /// In en, this message translates to:
  /// **'No properties found.'**
  String get noPropertiesFound;

  /// No description provided for @beds.
  ///
  /// In en, this message translates to:
  /// **'{count} Beds'**
  String beds(num count);

  /// No description provided for @baths.
  ///
  /// In en, this message translates to:
  /// **'{count} Baths'**
  String baths(num count);

  /// No description provided for @rentPerMonth.
  ///
  /// In en, this message translates to:
  /// **'₹{price}/mo'**
  String rentPerMonth(String price);

  /// No description provided for @propertyDetails.
  ///
  /// In en, this message translates to:
  /// **'Property Details'**
  String get propertyDetails;

  /// No description provided for @amenities.
  ///
  /// In en, this message translates to:
  /// **'Amenities'**
  String get amenities;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @ownerContact.
  ///
  /// In en, this message translates to:
  /// **'Owner Contact'**
  String get ownerContact;

  /// No description provided for @bookVisitCTA.
  ///
  /// In en, this message translates to:
  /// **'Book a Visit'**
  String get bookVisitCTA;

  /// No description provided for @applyLeaseCTA.
  ///
  /// In en, this message translates to:
  /// **'Apply for Lease'**
  String get applyLeaseCTA;

  /// No description provided for @favoriteAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to Favorites'**
  String get favoriteAdded;

  /// No description provided for @favoriteRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from Favorites'**
  String get favoriteRemoved;

  /// No description provided for @scheduleVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Book a Visit Slot'**
  String get scheduleVisitTitle;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Visit Date'**
  String get selectDate;

  /// No description provided for @selectTimeSlot.
  ///
  /// In en, this message translates to:
  /// **'Select Time Slot'**
  String get selectTimeSlot;

  /// No description provided for @visitNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes for Owner (Optional)'**
  String get visitNotesLabel;

  /// No description provided for @visitNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., I\'d prefer a morning slot if possible...'**
  String get visitNotesHint;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm Booking'**
  String get confirmBooking;

  /// No description provided for @visitBookedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Visit booked successfully!'**
  String get visitBookedSuccess;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get favoritesTitle;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorite properties added yet.'**
  String get noFavoritesYet;

  /// No description provided for @visitsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Visits'**
  String get visitsTitle;

  /// No description provided for @noVisitsYet.
  ///
  /// In en, this message translates to:
  /// **'No visits scheduled yet.'**
  String get noVisitsYet;

  /// No description provided for @agreementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Rent Agreements'**
  String get agreementsTitle;

  /// No description provided for @noAgreementsYet.
  ///
  /// In en, this message translates to:
  /// **'No active or pending agreements.'**
  String get noAgreementsYet;

  /// No description provided for @ownerDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Owner Dashboard'**
  String get ownerDashboardTitle;

  /// No description provided for @totalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total Earnings'**
  String get totalEarnings;

  /// No description provided for @activeListings.
  ///
  /// In en, this message translates to:
  /// **'Active Listings'**
  String get activeListings;

  /// No description provided for @pendingVisits.
  ///
  /// In en, this message translates to:
  /// **'Pending Visits'**
  String get pendingVisits;

  /// No description provided for @activeLeases.
  ///
  /// In en, this message translates to:
  /// **'Active Leases'**
  String get activeLeases;

  /// No description provided for @addPropertyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Property'**
  String get addPropertyTitle;

  /// No description provided for @propertyTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Property Title'**
  String get propertyTitleLabel;

  /// No description provided for @propertyTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Luxury 2BHK Apartment'**
  String get propertyTitleHint;

  /// No description provided for @rentPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly Rent (INR)'**
  String get rentPriceLabel;

  /// No description provided for @rentPriceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 25000'**
  String get rentPriceHint;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location/Address'**
  String get locationLabel;

  /// No description provided for @locationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Indiranagar, Bengaluru'**
  String get locationHint;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Detailed Description'**
  String get descriptionLabel;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Provide property specifications, terms...'**
  String get descriptionHint;

  /// No description provided for @bedsLabel.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms'**
  String get bedsLabel;

  /// No description provided for @bathsLabel.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get bathsLabel;

  /// No description provided for @selectPropertyImages.
  ///
  /// In en, this message translates to:
  /// **'Select Property Images'**
  String get selectPropertyImages;

  /// No description provided for @submitProperty.
  ///
  /// In en, this message translates to:
  /// **'Publish Listing'**
  String get submitProperty;

  /// No description provided for @propertyAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Property listed successfully!'**
  String get propertyAddedSuccess;

  /// No description provided for @documentVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'KYC & Verification'**
  String get documentVerificationTitle;

  /// No description provided for @verificationStatus.
  ///
  /// In en, this message translates to:
  /// **'Verification Status'**
  String get verificationStatus;

  /// No description provided for @unverifiedStatus.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverifiedStatus;

  /// No description provided for @pendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Pending Approval'**
  String get pendingStatus;

  /// No description provided for @verifiedStatus.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedStatus;

  /// No description provided for @uploadDocumentCTA.
  ///
  /// In en, this message translates to:
  /// **'Upload ID Proof (Aadhaar/PAN)'**
  String get uploadDocumentCTA;

  /// No description provided for @documentUploadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Document uploaded successfully for review.'**
  String get documentUploadedSuccess;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get supportTitle;

  /// No description provided for @faqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get faqTitle;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @supportChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Support Chat'**
  String get supportChatTitle;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get chatInputHint;

  /// No description provided for @chatBotWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hello! How can I help you today with RentEasy?'**
  String get chatBotWelcome;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;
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
      <String>['en', 'hi', 'ml', 'ta', 'te'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ml':
      return AppLocalizationsMl();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
