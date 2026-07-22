// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'റെന്റ്ഈസി';

  @override
  String get splashSubtitle => 'നിങ്ങളുടെ സുരക്ഷിതവും എളുപ്പവുമായ വാടക വീട്';

  @override
  String get welcomeTitle1 => 'നിങ്ങളുടെ അനുയോജ്യമായ വീട് കണ്ടെത്തുക';

  @override
  String get welcomeDesc1 =>
      'നിങ്ങളുടെ ബഡ്ജറ്റിനും ശൈലിക്കും അനുയോജ്യമായ പ്രീമിയം വീടുകൾ തിരയുക.';

  @override
  String get welcomeTitle2 => 'സന്ദർശനങ്ങൾ ഉടൻ ഷെഡ്യൂൾ ചെയ്യുക';

  @override
  String get welcomeDesc2 =>
      'ഒറ്റ ടാപ്പിലൂടെ നേരിട്ടുള്ളതോ ഓൺലൈനോ ആയ സന്ദർശനം ബുക്ക് ചെയ്യുക.';

  @override
  String get welcomeTitle3 => 'സുരക്ഷിത ഡിജിറ്റൽ കരാറുകൾ';

  @override
  String get welcomeDesc3 =>
      'നിയമപരമായ വാടക കരാറുകൾ സുരക്ഷിതമായി നിർമ്മിച്ച് ഒപ്പിട്ട് സൂക്ഷിക്കുക.';

  @override
  String get getStarted => 'ആരംഭിക്കുക';

  @override
  String get next => 'അടുത്തത്';

  @override
  String get skip => 'ഒഴിവാക്കുക';

  @override
  String get selectLanguage => 'ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get selectRole => 'നിങ്ങളുടെ റോൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get tenantRoleTitle => 'ഞാൻ ഒരു വാടകക്കാരനാണ്';

  @override
  String get tenantRoleDesc =>
      'എനിക്ക് മനോഹരമായ വീടുകൾ തിരഞ്ഞ് വാടകയ്‌ക്കെടുക്കണം.';

  @override
  String get ownerRoleTitle => 'ഞാൻ ഒരു വീട്ടുടമസ്ഥനാണ്';

  @override
  String get ownerRoleDesc =>
      'എനിക്ക് വീടുകൾ ലിസ്റ്റ് ചെയ്യാനും സന്ദർശനങ്ങൾ കൈകാര്യം ചെയ്യാനും വേണം.';

  @override
  String get loginTitle => 'വീണ്ടും സ്വാഗതം';

  @override
  String get loginSubtitle =>
      'നിങ്ങളുടെ വാടക വിവരങ്ങൾ കൈകാര്യം ചെയ്യാൻ ലോഗിൻ ചെയ്യുക';

  @override
  String get emailLabel => 'ഇമെയിൽ വിലാസം';

  @override
  String get emailHint => 'ഇമെയിൽ നൽകുക';

  @override
  String get passwordLabel => 'പാസ്‌വേഡ്';

  @override
  String get passwordHint => 'പാസ്‌വേഡ് നൽകുക';

  @override
  String get loginButton => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get signUpPrompt => 'അക്കൗണ്ട് ഇല്ലേ? സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String get signUpTitle => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get signUpSubtitle => 'വാടകയ്‌ക്കെടുക്കാൻ റെന്റ്ഈസിയിൽ ചേരുക';

  @override
  String get nameLabel => 'മുഴുവൻ പേര്';

  @override
  String get nameHint => 'മുഴുവൻ പേര് നൽകുക';

  @override
  String get roleLabel => 'അക്കൗണ്ട് റോൾ';

  @override
  String get signUpButton => 'സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String get loginPrompt => 'ഇതിനകം അക്കൗണ്ട് ഉണ്ടോ? ലോഗിൻ ചെയ്യുക';

  @override
  String get searchHint => 'സ്ഥലം, തരം, സൗകര്യങ്ങൾ തിരയുക...';

  @override
  String get filterTitle => 'ഫിൽട്ടറുകൾ';

  @override
  String get all => 'എല്ലാം';

  @override
  String get apartment => 'അപ്പാർട്ട്മെന്റ്';

  @override
  String get house => 'വീട്';

  @override
  String get villa => 'വില്ല';

  @override
  String get studio => 'സ്റ്റുഡിയോ';

  @override
  String get popularProperties => 'പ്രശസ്തമായ വീടുകൾ';

  @override
  String get viewAll => 'എല്ലാം കാണുക';

  @override
  String get noPropertiesFound => 'വീടുകൾ ഒന്നും കണ്ടെത്താനായില്ല.';

  @override
  String beds(num count) {
    return '$count ബെഡ്‌റൂമുകൾ';
  }

  @override
  String baths(num count) {
    return '$count ബാത്ത്റൂമുകൾ';
  }

  @override
  String rentPerMonth(String price) {
    return '₹$price/മാസം';
  }

  @override
  String get propertyDetails => 'വീടിന്റെ വിവരങ്ങൾ';

  @override
  String get amenities => 'സൗകര്യങ്ങൾ';

  @override
  String get description => 'വിവരണം';

  @override
  String get ownerContact => 'ഉടമയുടെ വിവരങ്ങൾ';

  @override
  String get bookVisitCTA => 'സന്ദർശനം ബുക്ക് ചെയ്യുക';

  @override
  String get applyLeaseCTA => 'കരാറിന് അപേക്ഷിക്കുക';

  @override
  String get favoriteAdded => 'പ്രിയപ്പെട്ടവയിൽ ചേർത്തു';

  @override
  String get favoriteRemoved => 'പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കി';

  @override
  String get scheduleVisitTitle => 'സന്ദർശന സമയം ബുക്ക് ചെയ്യുക';

  @override
  String get selectDate => 'സന്ദർശന തീയതി തിരഞ്ഞെടുക്കുക';

  @override
  String get selectTimeSlot => 'സമയം തിരഞ്ഞെടുക്കുക';

  @override
  String get visitNotesLabel => 'ഉടമയ്ക്കുള്ള കുറിപ്പുകൾ (ഓപ്ഷണൽ)';

  @override
  String get visitNotesHint =>
      'ഉദാഹരണത്തിന്, സാധ്യമെങ്കിൽ രാവിലെ സമയം തിരഞ്ഞെടുക്കാൻ ഞാൻ ആഗ്രഹിക്കുന്നു...';

  @override
  String get confirmBooking => 'ബുക്കിംഗ് സ്ഥിരീകരിക്കുക';

  @override
  String get visitBookedSuccess => 'സന്ദർശനം വിജയകരമായി ബുക്ക് ചെയ്തു!';

  @override
  String get favoritesTitle => 'എന്റെ പ്രിയപ്പെട്ടവ';

  @override
  String get noFavoritesYet =>
      'പ്രിയപ്പെട്ട വീടുകൾ ഒന്നും ഇതുവരെ ചേർത്തിട്ടില്ല.';

  @override
  String get visitsTitle => 'എന്റെ സന്ദർശനങ്ങൾ';

  @override
  String get noVisitsYet => 'സന്ദർശനങ്ങൾ ഒന്നും ഇതുവരെ ഷെഡ്യൂൾ ചെയ്തിട്ടില്ല.';

  @override
  String get agreementsTitle => 'വാടക കരാറുകൾ';

  @override
  String get noAgreementsYet =>
      'സജീവമായോ തീർച്ചപ്പെടുത്താത്തതോ ആയ കരാറുകൾ ഇല്ല.';

  @override
  String get ownerDashboardTitle => 'ഉടമയുടെ ഡാഷ്‌ബോർഡ്';

  @override
  String get totalEarnings => 'ആകെ വരുമാനം';

  @override
  String get activeListings => 'സജീവ ലിസ്റ്റിംഗുകൾ';

  @override
  String get pendingVisits => 'തീരുമാനമാകാത്ത സന്ദർശനങ്ങൾ';

  @override
  String get activeLeases => 'സജീവ കരാറുകൾ';

  @override
  String get addPropertyTitle => 'പുതിയ വീട് ചേർക്കുക';

  @override
  String get propertyTitleLabel => 'വീടിന്റെ പേര്';

  @override
  String get propertyTitleHint => 'ഉദാ. ലക്ഷ്വറി 2BHK അപ്പാർട്ട്മെന്റ്';

  @override
  String get rentPriceLabel => 'പ്രതിമാസ വാടക (INR)';

  @override
  String get rentPriceHint => 'ഉദാ. 25000';

  @override
  String get locationLabel => 'സ്ഥലം/വിലാസം';

  @override
  String get locationHint => 'ഉദാ. ഇന്ദിരാ നഗർ, ബംഗളൂരു';

  @override
  String get descriptionLabel => 'വിശദമായ വിവരണം';

  @override
  String get descriptionHint => 'വീടിന്റെ വിവരങ്ങളും വ്യവസ്ഥകളും നൽകുക...';

  @override
  String get bedsLabel => 'ബെഡ്‌റൂമുകൾ';

  @override
  String get bathsLabel => 'ബാത്ത്റൂമുകൾ';

  @override
  String get selectPropertyImages => 'വീടിന്റെ ചിത്രങ്ങൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get submitProperty => 'ലിസ്റ്റിംഗ് പ്രസിദ്ധീകരിക്കുക';

  @override
  String get propertyAddedSuccess => 'വീട് വിജയകരമായി ലിസ്റ്റ് ചെയ്തു!';

  @override
  String get documentVerificationTitle => 'KYC & വെരിഫിക്കേഷൻ';

  @override
  String get verificationStatus => 'വെരിഫിക്കേഷൻ നില';

  @override
  String get unverifiedStatus => 'വെരിഫൈ ചെയ്തിട്ടില്ല';

  @override
  String get pendingStatus => 'അംഗീകാരത്തിനായി കാത്തിരിക്കുന്നു';

  @override
  String get verifiedStatus => 'വെരിഫൈ ചെയ്തു';

  @override
  String get uploadDocumentCTA => 'തിരിച്ചറിയൽ രേഖ അപ്‌ലോഡ് ചെയ്യുക (ആധാർ/പാൻ)';

  @override
  String get documentUploadedSuccess =>
      'പരിശോധനയ്ക്കായി രേഖ വിജയകരമായി അപ്‌ലോഡ് ചെയ്തു.';

  @override
  String get supportTitle => 'സഹായവും പിന്തുണയും';

  @override
  String get faqTitle => 'പതിവായി ചോദിക്കുന്ന ചോദ്യങ്ങൾ';

  @override
  String get contactUs => 'ഞങ്ങളെ ബന്ധപ്പെടുക';

  @override
  String get supportChatTitle => 'സപ്പോർട്ട് ചാറ്റ്';

  @override
  String get chatInputHint => 'സന്ദേശം ടൈപ്പ് ചെയ്യുക...';

  @override
  String get chatBotWelcome =>
      'ഹലോ! റെന്റ്ഈസിയിലൂടെ ഇന്ന് ഞാൻ നിങ്ങളെ എങ്ങനെ സഹായിക്കണം?';

  @override
  String get logOut => 'ലോഗ് ഔട്ട്';
}
