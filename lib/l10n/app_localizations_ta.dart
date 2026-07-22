// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'ரெண்ட்ஈஸி';

  @override
  String get splashSubtitle => 'உங்கள் பாதுகாப்பான மற்றும் எளிதான வாடகை இல்லம்';

  @override
  String get welcomeTitle1 => 'உங்கள் சிறந்த இல்லத்தைக் கண்டறியுங்கள்';

  @override
  String get welcomeDesc1 =>
      'உங்கள் பட்ஜெட் மற்றும் பாணிக்கு ஏற்ற பிரீமியம் சரிபார்க்கப்பட்ட வீடுகளை உலாவுக.';

  @override
  String get welcomeTitle2 => 'உடனடி வருகை திட்டமிடல்';

  @override
  String get welcomeDesc2 =>
      'ஒரே தட்டலில் நேரடி அல்லது ஆன்லைன் வீட்டு வருகையை முன்பதிவு செய்க.';

  @override
  String get welcomeTitle3 => 'பாதுகாப்பான டிஜிட்டல் குத்தகைகள்';

  @override
  String get welcomeDesc3 =>
      'சட்டப்பூர்வமான வாடகை ஒப்பந்தங்களை பாதுகாப்பாக உருவாக்கி, கையெழுத்திட்டு, சேமித்து வைக்கவும்.';

  @override
  String get getStarted => 'தொடங்குக';

  @override
  String get next => 'அடுத்து';

  @override
  String get skip => 'தவிர்';

  @override
  String get selectLanguage => 'மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectRole => 'உங்கள் பாத்திரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get tenantRoleTitle => 'நான் ஒரு வாடகைதாரர்';

  @override
  String get tenantRoleDesc =>
      'நான் அழகான வீடுகளைத் தேடி வாடகைக்கு எடுக்க விரும்புகிறேன்.';

  @override
  String get ownerRoleTitle => 'நான் ஒரு வீட்டு உரிமையாளர்';

  @override
  String get ownerRoleDesc =>
      'நான் வீடுகளைப் பட்டியலிட்டு வருகைகளை நிர்வகிக்க விரும்புகிறேன்.';

  @override
  String get loginTitle => 'மீண்டும் வருக';

  @override
  String get loginSubtitle => 'உங்கள் வாடகைகளை நிர்வகிக்க உள்நுழையவும்';

  @override
  String get emailLabel => 'மின்னஞ்சல் முகவரி';

  @override
  String get emailHint => 'உங்கள் மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get passwordLabel => 'கடவுச்சொல்';

  @override
  String get passwordHint => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get loginButton => 'உள்நுழை';

  @override
  String get signUpPrompt => 'கணக்கு இல்லையா? பதிவு செய்க';

  @override
  String get signUpTitle => 'கணக்கை உருவாக்கு';

  @override
  String get signUpSubtitle => 'வாடகைக்கு எடுக்க ரெண்ட்ஈஸியில் இணையுங்கள்';

  @override
  String get nameLabel => 'முழு பெயர்';

  @override
  String get nameHint => 'உங்கள் முழு பெயரை உள்ளிடவும்';

  @override
  String get roleLabel => 'கணக்கு பாத்திரம்';

  @override
  String get signUpButton => 'பதிவு செய்க';

  @override
  String get loginPrompt => 'ஏற்கனவே கணக்கு உள்ளதா? உள்நுழை';

  @override
  String get searchHint => 'இடம், வகை, வசதிகளைத் தேடுங்கள்...';

  @override
  String get filterTitle => 'வடிகட்டிகள்';

  @override
  String get all => 'அனைத்தும்';

  @override
  String get apartment => 'அபார்ட்மெண்ட்';

  @override
  String get house => 'வீடு';

  @override
  String get villa => 'வில்லா';

  @override
  String get studio => 'ஸ்டுடியோ';

  @override
  String get popularProperties => 'பிரபலமான வீடுகள்';

  @override
  String get viewAll => 'அனைத்தையும் காட்டு';

  @override
  String get noPropertiesFound => 'வீடுகள் எதுவும் கிடைக்கவில்லை.';

  @override
  String beds(num count) {
    return '$count படுக்கையறைகள்';
  }

  @override
  String baths(num count) {
    return '$count குளியலறைகள்';
  }

  @override
  String rentPerMonth(String price) {
    return '₹$price/மாதம்';
  }

  @override
  String get propertyDetails => 'வீட்டின் விவரங்கள்';

  @override
  String get amenities => 'வசதிகள்';

  @override
  String get description => 'விளக்கம்';

  @override
  String get ownerContact => 'உரிமையாளர் தொடர்பு';

  @override
  String get bookVisitCTA => 'வருகை முன்பதிவு';

  @override
  String get applyLeaseCTA => 'குத்தகைக்கு விண்ணப்பி';

  @override
  String get favoriteAdded => 'விருப்பங்களில் சேர்க்கப்பட்டது';

  @override
  String get favoriteRemoved => 'விருப்பங்களிலிருந்து நீக்கப்பட்டது';

  @override
  String get scheduleVisitTitle => 'வருகை நேரத்தை முன்பதிவு செய்க';

  @override
  String get selectDate => 'வருகை தேதியைத் தேர்ந்தெடு';

  @override
  String get selectTimeSlot => 'நேரத்தைத் தேர்ந்தெடு';

  @override
  String get visitNotesLabel => 'உரிமையாளருக்கான குறிப்புகள் (விருப்பத்தேர்வு)';

  @override
  String get visitNotesHint =>
      'எ.கா. முடிந்தால் காலை நேரத்தை விரும்புகிறேன்...';

  @override
  String get confirmBooking => 'முன்பதிவை உறுதி செய்';

  @override
  String get visitBookedSuccess => 'வருகை முன்பதிவு வெற்றிகரமாக முடிந்தது!';

  @override
  String get favoritesTitle => 'எனக்கு பிடித்தவை';

  @override
  String get noFavoritesYet =>
      'விருப்பமான வீடுகள் எதுவும் இன்னும் சேர்க்கப்படவில்லை.';

  @override
  String get visitsTitle => 'எனது வருகைகள்';

  @override
  String get noVisitsYet => 'வருகைகள் எதுவும் இன்னும் திட்டமிடப்படவில்லை.';

  @override
  String get agreementsTitle => 'வாடகை ஒப்பந்தங்கள்';

  @override
  String get noAgreementsYet =>
      'செயலில் உள்ள அல்லது நிலுவையில் உள்ள ஒப்பந்தங்கள் இல்லை.';

  @override
  String get ownerDashboardTitle => 'உரிமையாளர் டாஷ்போர்டு';

  @override
  String get totalEarnings => 'மொத்த வருமானம்';

  @override
  String get activeListings => 'செயலில் உள்ள பட்டியல்கள்';

  @override
  String get pendingVisits => 'நிலுவையில் உள்ள வருகைகள்';

  @override
  String get activeLeases => 'செயலில் உள்ள குத்தகைகள்';

  @override
  String get addPropertyTitle => 'புதிய வீட்டைச் சேர்';

  @override
  String get propertyTitleLabel => 'வீட்டின் தலைப்பு';

  @override
  String get propertyTitleHint => 'எ.கா. சொகுசு 2BHK அபார்ட்மெண்ட்';

  @override
  String get rentPriceLabel => 'மாத வாடகை (INR)';

  @override
  String get rentPriceHint => 'எ.கா. 25000';

  @override
  String get locationLabel => 'இடம்/முகவரி';

  @override
  String get locationHint => 'எ.கா. இந்திரா நகர், பெங்களூரு';

  @override
  String get descriptionLabel => 'விரிவான விளக்கம்';

  @override
  String get descriptionHint => 'வீட்டின் விவரங்கள், நிபந்தனைகளை வழங்கவும்...';

  @override
  String get bedsLabel => 'படுக்கையறைகள் எண்ணிக்கை';

  @override
  String get bathsLabel => 'குளியலறைகள் எண்ணிக்கை';

  @override
  String get selectPropertyImages => 'வீட்டு படங்களைத் தேர்ந்தெடு';

  @override
  String get submitProperty => 'பட்டியலை வெளியிடு';

  @override
  String get propertyAddedSuccess => 'வீடு வெற்றிகரமாக பட்டியலிடப்பட்டது!';

  @override
  String get documentVerificationTitle => 'KYC மற்றும் சரிபார்ப்பு';

  @override
  String get verificationStatus => 'சரிபார்ப்பு நிலை';

  @override
  String get unverifiedStatus => 'சரிபார்க்கப்படவில்லை';

  @override
  String get pendingStatus => 'ஒப்புதலுக்கு நிலுவையில் உள்ளது';

  @override
  String get verifiedStatus => 'சரிபார்க்கப்பட்டது';

  @override
  String get uploadDocumentCTA => 'அடையாள சான்றை பதிவேற்றுக (ஆதார்/பான்)';

  @override
  String get documentUploadedSuccess =>
      'மதிப்பாய்விற்காக ஆவணம் வெற்றிகரமாக பதிவேற்றப்பட்டது.';

  @override
  String get supportTitle => 'உதவி & ஆதரவு';

  @override
  String get faqTitle => 'அடிக்கடி கேட்கப்படும் கேள்விகள்';

  @override
  String get contactUs => 'எங்களைத் தொடர்பு கொள்ளவும்';

  @override
  String get supportChatTitle => 'ஆதரவு அரட்டை';

  @override
  String get chatInputHint => 'ஒரு செய்தியைத் தட்டச்சு செய்க...';

  @override
  String get chatBotWelcome =>
      'வணக்கம்! ரெண்ட்ஈஸி மூலம் இன்று உங்களுக்கு நான் எவ்வாறு உதவ முடியும்?';

  @override
  String get logOut => 'வெளியேறு';
}
