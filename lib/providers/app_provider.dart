import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rent_easy/models/user_model.dart';
import 'package:rent_easy/models/property_model.dart';
import 'package:rent_easy/models/visit_model.dart';
import 'package:rent_easy/models/agreement_model.dart';
import 'package:rent_easy/models/notification_model.dart';
import 'package:rent_easy/services/database_service.dart';

class AppProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  
  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.light;
  UserModel? _currentUser;
  List<PropertyModel> _properties = [];
  List<VisitModel> _visits = [];
  List<AgreementModel> _agreements = [];
  List<String> _favorites = [];
  List<NotificationModel> _notifications = [];
  String _verificationStatus = 'unverified';
  bool _isLoading = false;

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  UserModel? get currentUser => _currentUser;
  List<PropertyModel> get properties => _properties;
  List<VisitModel> get visits => _visits;
  List<AgreementModel> get agreements => _agreements;
  List<String> get favorites => _favorites;
  List<NotificationModel> get notifications => _notifications;
  int get unreadNotificationsCount => _notifications.where((n) => !n.isRead).length;
  String get verificationStatus => _verificationStatus;
  bool get isLoading => _isLoading;

  AppProvider() {
    loadSettings();
    refreshProperties();
    _initMockNotifications();
  }

  void _initMockNotifications() {
    _notifications = [
      NotificationModel(
        id: 'notif_1',
        title: 'Welcome to RentEasy!',
        body: 'Find your home easily with localizations and support.',
        time: DateTime.now().subtract(const Duration(hours: 4)),
        icon: Icons.celebration_rounded,
        iconColor: Colors.purple,
      ),
      NotificationModel(
        id: 'notif_2',
        title: 'Identity Verification Required',
        body: 'Please upload identity documents to enable all lease features.',
        time: DateTime.now().subtract(const Duration(days: 1)),
        icon: Icons.gpp_maybe_rounded,
        iconColor: Colors.orange,
      ),
    ];
  }

  void addNotification(String title, String body, IconData icon, Color color) {
    _notifications.insert(0, NotificationModel(
      id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      body: body,
      time: DateTime.now(),
      icon: icon,
      iconColor: color,
    ));
    notifyListeners();
  }

  void markAllNotificationsAsRead() {
    for (var n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  // Load locale, theme, and favorites from SharedPreferences
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString('language_code') ?? 'en';
    _locale = Locale(langCode);

    final themeStr = prefs.getString('theme_mode') ?? 'light';
    _themeMode = ThemeMode.values.firstWhere(
      (e) => e.name == themeStr,
      orElse: () => ThemeMode.light,
    );

    if (_currentUser != null) {
      _favorites = prefs.getStringList('favs_${_currentUser!.id}') ?? [];
      _verificationStatus = await _db.getVerificationStatus(_currentUser!.id);
    }
    notifyListeners();
  }

  // Change Theme Mode
  Future<void> changeThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', mode.name);
    notifyListeners();
  }

  // Change App Locale
  Future<void> changeLocale(String langCode) async {
    _locale = Locale(langCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', langCode);
    notifyListeners();
  }

  // Authentication
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final user = await _db.login(email, password);
    if (user != null) {
      _currentUser = user;
      _isLoading = false;
      await loadSettings();
      await fetchUserData();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> signUp(String name, String email, String password, String role) async {
    _isLoading = true;
    notifyListeners();

    final user = await _db.signUp(name, email, password, role);
    _currentUser = user;
    _isLoading = false;
    await loadSettings();
    await fetchUserData();
  }

  Future<void> logout() async {
    _currentUser = null;
    _visits = [];
    _agreements = [];
    _favorites = [];
    _verificationStatus = 'unverified';
    notifyListeners();
  }

  // Fetch properties, visits, agreements
  Future<void> refreshProperties() async {
    _properties = await _db.getProperties();
    notifyListeners();
  }

  Future<void> fetchUserData() async {
    if (_currentUser == null) return;
    _visits = await _db.getVisits();
    _agreements = await _db.getAgreements();
    _verificationStatus = await _db.getVerificationStatus(_currentUser!.id);
    notifyListeners();
  }

  // Favorites management
  Future<void> toggleFavorite(String propertyId) async {
    if (_currentUser == null) return;
    if (_favorites.contains(propertyId)) {
      _favorites.remove(propertyId);
    } else {
      _favorites.add(propertyId);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favs_${_currentUser!.id}', _favorites);
    notifyListeners();
  }

  bool isFavorite(String propertyId) {
    return _favorites.contains(propertyId);
  }

  // Property creation (Owners)
  Future<void> createProperty({
    required String title,
    required String description,
    required double price,
    required String location,
    required String type,
    required int beds,
    required int baths,
    required List<String> amenities,
    required List<String> images,
  }) async {
    if (_currentUser == null || _currentUser!.role != 'owner') return;

    _isLoading = true;
    notifyListeners();

    final newProperty = PropertyModel(
      id: 'prop_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      price: price,
      location: location,
      ownerId: _currentUser!.id,
      images: images.isNotEmpty ? images : ['https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800'],
      amenities: amenities,
      beds: beds,
      baths: baths,
      type: type,
    );

    await _db.addProperty(newProperty);
    await refreshProperties();
    _isLoading = false;
    addNotification("Property Listed", "Your property '$title' is now active and listed.", Icons.home_work_rounded, Colors.green);
    notifyListeners();
  }

  // Visit Booking
  Future<void> scheduleVisit(String propertyId, DateTime dateTime, String notes) async {
    if (_currentUser == null || _currentUser!.role != 'tenant') return;

    _isLoading = true;
    notifyListeners();

    final visit = VisitModel(
      id: 'visit_${DateTime.now().millisecondsSinceEpoch}',
      propertyId: propertyId,
      tenantId: _currentUser!.id,
      dateTime: dateTime,
      status: 'pending',
      tenantNotes: notes,
    );

    await _db.bookVisit(visit);
    await fetchUserData();
    _isLoading = false;
    String propTitle = "your selected home";
    try {
      propTitle = _properties.firstWhere((p) => p.id == propertyId).title;
    } catch (_) {}
    addNotification("Visit Scheduled", "You successfully scheduled a visit for '$propTitle'.", Icons.today_rounded, Colors.blue);
    notifyListeners();
  }

  // Owner updates visit status
  Future<void> updateVisitStatus(String visitId, String status) async {
    _isLoading = true;
    notifyListeners();

    await _db.updateVisitStatus(visitId, status);
    await fetchUserData();
    _isLoading = false;
    String propTitle = "your property";
    try {
      final v = _visits.firstWhere((vis) => vis.id == visitId);
      propTitle = _properties.firstWhere((p) => p.id == v.propertyId).title;
    } catch (_) {}
    addNotification("Visit Status Updated", "A visit request for '$propTitle' is now $status.", Icons.update_rounded, Colors.orange);
    notifyListeners();
  }

  // Agreement Creation & Signing
  Future<void> applyForLease({
    required String propertyId,
    required String ownerId,
    required double rentAmount,
    required double securityDeposit,
    required DateTime startDate,
    required int durationMonths,
    required String tenantSignature,
    required String terms,
  }) async {
    if (_currentUser == null || _currentUser!.role != 'tenant') return;

    _isLoading = true;
    notifyListeners();

    final agreement = AgreementModel(
      id: 'agree_${DateTime.now().millisecondsSinceEpoch}',
      propertyId: propertyId,
      tenantId: _currentUser!.id,
      ownerId: ownerId,
      rentAmount: rentAmount,
      securityDeposit: securityDeposit,
      startDate: startDate,
      durationMonths: durationMonths,
      status: 'pendingOwnerSignature',
      tenantSignature: tenantSignature,
      terms: terms,
    );

    await _db.createAgreement(agreement);
    await fetchUserData();
    _isLoading = false;
    String propTitle = "property";
    try {
      propTitle = _properties.firstWhere((p) => p.id == propertyId).title;
    } catch (_) {}
    addNotification("Lease Applied", "Your lease application for '$propTitle' has been submitted.", Icons.gavel_rounded, Colors.indigo);
    notifyListeners();
  }

  Future<void> signAgreement(String agreementId, String signature) async {
    if (_currentUser == null) return;

    _isLoading = true;
    notifyListeners();

    final isTenant = _currentUser!.role == 'tenant';
    await _db.signAgreement(agreementId, signature, isTenant);
    await fetchUserData();
    _isLoading = false;
    String propTitle = "property";
    try {
      final a = _agreements.firstWhere((ag) => ag.id == agreementId);
      propTitle = _properties.firstWhere((p) => p.id == a.propertyId).title;
    } catch (_) {}
    addNotification("Agreement Signed", "The lease agreement for '$propTitle' has been signed.", Icons.edit_document, Colors.green);
    notifyListeners();
  }

  // Document Verification (KYC)
  Future<void> uploadKycDocument() async {
    if (_currentUser == null) return;

    _isLoading = true;
    notifyListeners();

    _verificationStatus = await _db.uploadVerificationDocument(_currentUser!.id);
    _isLoading = false;
    addNotification("KYC Document Uploaded", "Your KYC document verification status is now pending review.", Icons.gpp_maybe_rounded, Colors.orange);
    notifyListeners();
  }
}
