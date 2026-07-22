// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'RentEasy';

  @override
  String get splashSubtitle => 'Your Safe & Easy Home Rental';

  @override
  String get welcomeTitle1 => 'Find Your Perfect Home';

  @override
  String get welcomeDesc1 =>
      'Browse premium verified properties tailored to your budget and style.';

  @override
  String get welcomeTitle2 => 'Schedule Visits Instantly';

  @override
  String get welcomeDesc2 =>
      'Book in-person or virtual property tours with just a single tap.';

  @override
  String get welcomeTitle3 => 'Secure Digital Leases';

  @override
  String get welcomeDesc3 =>
      'Generate, sign, and store legally binding rental agreements safely.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get selectRole => 'Select Your Role';

  @override
  String get tenantRoleTitle => 'I am a Tenant';

  @override
  String get tenantRoleDesc => 'I want to search and rent beautiful homes.';

  @override
  String get ownerRoleTitle => 'I am a Property Owner';

  @override
  String get ownerRoleDesc => 'I want to list properties and manage visits.';

  @override
  String get loginTitle => 'Welcome Back';

  @override
  String get loginSubtitle => 'Log in to continue managing your rentals';

  @override
  String get emailLabel => 'Email Address';

  @override
  String get emailHint => 'Enter your email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get loginButton => 'Log In';

  @override
  String get signUpPrompt => 'Don\'t have an account? Sign Up';

  @override
  String get signUpTitle => 'Create Account';

  @override
  String get signUpSubtitle => 'Join RentEasy to start renting';

  @override
  String get nameLabel => 'Full Name';

  @override
  String get nameHint => 'Enter your full name';

  @override
  String get roleLabel => 'Account Role';

  @override
  String get signUpButton => 'Sign Up';

  @override
  String get loginPrompt => 'Already have an account? Log In';

  @override
  String get searchHint => 'Search location, type, amenities...';

  @override
  String get filterTitle => 'Filters';

  @override
  String get all => 'All';

  @override
  String get apartment => 'Apartment';

  @override
  String get house => 'House';

  @override
  String get villa => 'Villa';

  @override
  String get studio => 'Studio';

  @override
  String get popularProperties => 'Popular Properties';

  @override
  String get viewAll => 'View All';

  @override
  String get noPropertiesFound => 'No properties found.';

  @override
  String beds(num count) {
    return '$count Beds';
  }

  @override
  String baths(num count) {
    return '$count Baths';
  }

  @override
  String rentPerMonth(String price) {
    return '₹$price/mo';
  }

  @override
  String get propertyDetails => 'Property Details';

  @override
  String get amenities => 'Amenities';

  @override
  String get description => 'Description';

  @override
  String get ownerContact => 'Owner Contact';

  @override
  String get bookVisitCTA => 'Book a Visit';

  @override
  String get applyLeaseCTA => 'Apply for Lease';

  @override
  String get favoriteAdded => 'Added to Favorites';

  @override
  String get favoriteRemoved => 'Removed from Favorites';

  @override
  String get scheduleVisitTitle => 'Book a Visit Slot';

  @override
  String get selectDate => 'Select Visit Date';

  @override
  String get selectTimeSlot => 'Select Time Slot';

  @override
  String get visitNotesLabel => 'Notes for Owner (Optional)';

  @override
  String get visitNotesHint =>
      'e.g., I\'d prefer a morning slot if possible...';

  @override
  String get confirmBooking => 'Confirm Booking';

  @override
  String get visitBookedSuccess => 'Visit booked successfully!';

  @override
  String get favoritesTitle => 'My Favorites';

  @override
  String get noFavoritesYet => 'No favorite properties added yet.';

  @override
  String get visitsTitle => 'My Visits';

  @override
  String get noVisitsYet => 'No visits scheduled yet.';

  @override
  String get agreementsTitle => 'Rent Agreements';

  @override
  String get noAgreementsYet => 'No active or pending agreements.';

  @override
  String get ownerDashboardTitle => 'Owner Dashboard';

  @override
  String get totalEarnings => 'Total Earnings';

  @override
  String get activeListings => 'Active Listings';

  @override
  String get pendingVisits => 'Pending Visits';

  @override
  String get activeLeases => 'Active Leases';

  @override
  String get addPropertyTitle => 'Add New Property';

  @override
  String get propertyTitleLabel => 'Property Title';

  @override
  String get propertyTitleHint => 'e.g., Luxury 2BHK Apartment';

  @override
  String get rentPriceLabel => 'Monthly Rent (INR)';

  @override
  String get rentPriceHint => 'e.g., 25000';

  @override
  String get locationLabel => 'Location/Address';

  @override
  String get locationHint => 'e.g., Indiranagar, Bengaluru';

  @override
  String get descriptionLabel => 'Detailed Description';

  @override
  String get descriptionHint => 'Provide property specifications, terms...';

  @override
  String get bedsLabel => 'Bedrooms';

  @override
  String get bathsLabel => 'Bathrooms';

  @override
  String get selectPropertyImages => 'Select Property Images';

  @override
  String get submitProperty => 'Publish Listing';

  @override
  String get propertyAddedSuccess => 'Property listed successfully!';

  @override
  String get documentVerificationTitle => 'KYC & Verification';

  @override
  String get verificationStatus => 'Verification Status';

  @override
  String get unverifiedStatus => 'Unverified';

  @override
  String get pendingStatus => 'Pending Approval';

  @override
  String get verifiedStatus => 'Verified';

  @override
  String get uploadDocumentCTA => 'Upload ID Proof (Aadhaar/PAN)';

  @override
  String get documentUploadedSuccess =>
      'Document uploaded successfully for review.';

  @override
  String get supportTitle => 'Help & Support';

  @override
  String get faqTitle => 'Frequently Asked Questions';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get supportChatTitle => 'Support Chat';

  @override
  String get chatInputHint => 'Type a message...';

  @override
  String get chatBotWelcome => 'Hello! How can I help you today with RentEasy?';

  @override
  String get logOut => 'Log Out';
}
