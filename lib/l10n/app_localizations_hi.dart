// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'रेंटईज़ी';

  @override
  String get splashSubtitle => 'आपका सुरक्षित और आसान घर किराया';

  @override
  String get welcomeTitle1 => 'अपना आदर्श घर खोजें';

  @override
  String get welcomeDesc1 =>
      'अपने बजट और शैली के अनुसार प्रीमियम सत्यापित संपत्तियों को ब्राउज़ करें।';

  @override
  String get welcomeTitle2 => 'तुरंत विज़िट शेड्यूल करें';

  @override
  String get welcomeDesc2 =>
      'केवल एक टैप के साथ व्यक्तिगत या वर्चुअल प्रॉपर्टी टूर बुक करें।';

  @override
  String get welcomeTitle3 => 'सुरक्षित डिजिटल लीज';

  @override
  String get welcomeDesc3 =>
      'कानूनी रूप से बाध्यकारी किराये के समझौतों को सुरक्षित रूप से बनाएं, साइन करें और स्टोर करें।';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get next => 'अगला';

  @override
  String get skip => 'छोड़ें';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get selectRole => 'अपनी भूमिका चुनें';

  @override
  String get tenantRoleTitle => 'मैं एक किरायेदार हूँ';

  @override
  String get tenantRoleDesc => 'मैं सुंदर घर खोजना और किराए पर लेना चाहता हूँ।';

  @override
  String get ownerRoleTitle => 'मैं एक संपत्ति मालिक हूँ';

  @override
  String get ownerRoleDesc =>
      'मैं संपत्तियों को सूचीबद्ध करना और विज़िट का प्रबंधन करना चाहता हूँ।';

  @override
  String get loginTitle => 'स्वागत हे';

  @override
  String get loginSubtitle =>
      'अपने किराये के प्रबंधन को जारी रखने के लिए लॉगिन करें';

  @override
  String get emailLabel => 'ईमेल पता';

  @override
  String get emailHint => 'अपना ईमेल दर्ज करें';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get passwordHint => 'अपना पासवर्ड दर्ज करें';

  @override
  String get loginButton => 'लॉग इन करें';

  @override
  String get signUpPrompt => 'खाता नहीं है? साइन अप करें';

  @override
  String get signUpTitle => 'खाता बनाएं';

  @override
  String get signUpSubtitle => 'किराए पर लेने के लिए रेंटईज़ी में शामिल हों';

  @override
  String get nameLabel => 'पूरा नाम';

  @override
  String get nameHint => 'अपना पूरा नाम दर्ज करें';

  @override
  String get roleLabel => 'खाता भूमिका';

  @override
  String get signUpButton => 'साइन अप करें';

  @override
  String get loginPrompt => 'पहले से ही एक खाता है? लॉग इन करें';

  @override
  String get searchHint => 'स्थान, प्रकार, सुविधाएं खोजें...';

  @override
  String get filterTitle => 'फिल्टर';

  @override
  String get all => 'सभी';

  @override
  String get apartment => 'अपार्टमेंट';

  @override
  String get house => 'मकान';

  @override
  String get villa => 'विला';

  @override
  String get studio => 'स्टूडियो';

  @override
  String get popularProperties => 'लोकप्रिय संपत्तियां';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get noPropertiesFound => 'कोई संपत्ति नहीं मिली।';

  @override
  String beds(num count) {
    return '$count बेडरूम';
  }

  @override
  String baths(num count) {
    return '$count बाथरूम';
  }

  @override
  String rentPerMonth(String price) {
    return '₹$price/माह';
  }

  @override
  String get propertyDetails => 'संपत्ति का विवरण';

  @override
  String get amenities => 'सुविधाएं';

  @override
  String get description => 'विवरण';

  @override
  String get ownerContact => 'मालिक से संपर्क करें';

  @override
  String get bookVisitCTA => 'विज़िट बुक करें';

  @override
  String get applyLeaseCTA => 'लीज के लिए आवेदन करें';

  @override
  String get favoriteAdded => 'पसंदीदा में जोड़ा गया';

  @override
  String get favoriteRemoved => 'पसंदीदा से हटाया गया';

  @override
  String get scheduleVisitTitle => 'विज़िट स्लॉट बुक करें';

  @override
  String get selectDate => 'विज़िट की तारीख चुनें';

  @override
  String get selectTimeSlot => 'समय स्लॉट चुनें';

  @override
  String get visitNotesLabel => 'मालिक के लिए नोट्स (वैकल्पिक)';

  @override
  String get visitNotesHint =>
      'जैसे, यदि संभव हो तो मैं सुबह का स्लॉट पसंद करूँगा...';

  @override
  String get confirmBooking => 'बुकिंग की पुष्टि करें';

  @override
  String get visitBookedSuccess => 'विज़िट सफलतापूर्वक बुक हो गई है!';

  @override
  String get favoritesTitle => 'मेरे पसंदीदा';

  @override
  String get noFavoritesYet => 'अभी तक कोई पसंदीदा संपत्ति नहीं जोड़ी गई है।';

  @override
  String get visitsTitle => 'मेरी विज़िट';

  @override
  String get noVisitsYet => 'अभी तक कोई विज़िट शेड्यूल नहीं की गई है।';

  @override
  String get agreementsTitle => 'किराया समझौता';

  @override
  String get noAgreementsYet => 'कोई सक्रिय या लंबित समझौता नहीं।';

  @override
  String get ownerDashboardTitle => 'मालिक डैशबोर्ड';

  @override
  String get totalEarnings => 'कुल कमाई';

  @override
  String get activeListings => 'सक्रिय सूचियां';

  @override
  String get pendingVisits => 'लंबित विज़िट';

  @override
  String get activeLeases => 'सक्रिय लीज';

  @override
  String get addPropertyTitle => 'नई संपत्ति जोड़ें';

  @override
  String get propertyTitleLabel => 'संपत्ति का शीर्षक';

  @override
  String get propertyTitleHint => 'जैसे, लक्जरी 2BHK अपार्टमेंट';

  @override
  String get rentPriceLabel => 'मासिक किराया (INR)';

  @override
  String get rentPriceHint => 'जैसे, 25000';

  @override
  String get locationLabel => 'स्थान/पता';

  @override
  String get locationHint => 'जैसे, इंदिरा नगर, बेंगलुरु';

  @override
  String get descriptionLabel => 'विस्तृत विवरण';

  @override
  String get descriptionHint => 'संपत्ति विनिर्देशों, शर्तों को प्रदान करें...';

  @override
  String get bedsLabel => 'बेडरूम संख्या';

  @override
  String get bathsLabel => 'बाथरूम संख्या';

  @override
  String get selectPropertyImages => 'संपत्ति की छवियां चुनें';

  @override
  String get submitProperty => 'सूची प्रकाशित करें';

  @override
  String get propertyAddedSuccess => 'संपत्ति सफलतापूर्वक सूचीबद्ध की गई!';

  @override
  String get documentVerificationTitle => 'KYC और सत्यापन';

  @override
  String get verificationStatus => 'सत्यापन स्थिति';

  @override
  String get unverifiedStatus => 'असत्यापित';

  @override
  String get pendingStatus => 'अनुमोदन लंबित';

  @override
  String get verifiedStatus => 'सत्यापित';

  @override
  String get uploadDocumentCTA => 'आईडी प्रमाण अपलोड करें (आधार/पैन)';

  @override
  String get documentUploadedSuccess =>
      'समीक्षा के लिए दस्तावेज़ सफलतापूर्वक अपलोड किया गया।';

  @override
  String get supportTitle => 'सहायता और समर्थन';

  @override
  String get faqTitle => 'अक्सर पूछे जाने वाले प्रश्न';

  @override
  String get contactUs => 'हमसे संपर्क करें';

  @override
  String get supportChatTitle => 'सपोर्ट चैट';

  @override
  String get chatInputHint => 'एक संदेश टाइप करें...';

  @override
  String get chatBotWelcome =>
      'नमस्ते! आज मैं रेंटईज़ी के साथ आपकी क्या मदद कर सकता हूँ?';

  @override
  String get logOut => 'लॉग आउट';
}
