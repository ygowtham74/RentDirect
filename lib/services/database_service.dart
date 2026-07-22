import 'package:rent_easy/models/user_model.dart';
import 'package:rent_easy/models/property_model.dart';
import 'package:rent_easy/models/visit_model.dart';
import 'package:rent_easy/models/agreement_model.dart';

class DatabaseService {
  // Singleton Pattern
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal() {
    _initMockData();
  }

  final List<UserModel> _users = [];
  final List<PropertyModel> _properties = [];
  final List<VisitModel> _visits = [];
  final List<AgreementModel> _agreements = [];
  final Map<String, String> _verificationStatuses = {}; // userId -> 'unverified', 'pending', 'verified'

  void _initMockData() {
    // 1. Mock Users
    _users.addAll([
      UserModel(
        id: 'user_tenant',
        name: 'Amit Patel',
        email: 'tenant@renteasy.com',
        role: 'tenant',
        isVerified: true,
        profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      ),
      UserModel(
        id: 'user_owner',
        name: 'Vikram Sharma',
        email: 'owner@renteasy.com',
        role: 'owner',
        isVerified: true,
        profileImageUrl: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150',
      ),
    ]);

    _verificationStatuses['user_tenant'] = 'verified';
    _verificationStatuses['user_owner'] = 'verified';

    // 2. Mock Properties
    _properties.addAll([
      PropertyModel(
        id: 'prop_1',
        title: 'Modern 2BHK Apartment',
        description: 'A beautiful, fully furnished 2BHK apartment in the heart of Indiranagar. Located in a peaceful residential street, it features high-speed Wi-Fi connection, dedicated underground parking, and 24/7 security. Just 5 minutes walk from the metro station, close to top restaurants, supermarkets, and parks. Ideal for families and young professionals.',
        price: 22000,
        location: 'Indiranagar, Bengaluru',
        ownerId: 'user_owner',
        images: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
          'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=800',
        ],
        amenities: ['Wifi', 'Parking', 'Gym', 'Security', 'AC', 'Lift'],
        beds: 2,
        baths: 2,
        type: 'Apartment',
      ),
      PropertyModel(
        id: 'prop_2',
        title: 'Cozy Studio Flat',
        description: 'Perfect for solo living or couples! This compact yet modern studio flat offers smart space management. It features a fully modular kitchen, comfortable bed, wardrobe, air conditioning, and access to a rooftop lounge. Secure building with elevator access and CCTV surveillance. Utility bills are partially included.',
        price: 14000,
        location: 'Koramangala, Bengaluru',
        ownerId: 'user_owner',
        images: [
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
          'https://images.unsplash.com/photo-1536376072261-38c75010e6c9?w=800',
        ],
        amenities: ['Wifi', 'AC', 'Lift', 'Security'],
        beds: 1,
        baths: 1,
        type: 'Studio',
      ),
      PropertyModel(
        id: 'prop_3',
        title: 'Spacious 3BHK Villa',
        description: 'Experience luxurious living in this premium 3-bedroom villa in Jubilee Hills. Features a private landscaped garden, swimming pool, home theater room, and double-height living room. High-end fittings, modular kitchen, and automated lighting controls. Gated community with clubhouse, tennis court, and round-the-clock guards.',
        price: 45000,
        location: 'Jubilee Hills, Hyderabad',
        ownerId: 'user_owner',
        images: [
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
          'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800',
          'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
        ],
        amenities: ['Wifi', 'Parking', 'Gym', 'Security', 'AC', 'Garden', 'Pool'],
        beds: 3,
        baths: 3,
        type: 'Villa',
      ),
      PropertyModel(
        id: 'prop_4',
        title: 'Elegant Penthouse with Skyline View',
        description: 'Stunning top-floor penthouse offering panoramic views of Whitefield. Includes 3 grand bedrooms with en-suite baths, a massive wrap-around balcony, private bar area, and servant quarters. State-of-the-art construction, biometric locks, fully air-conditioned, and 3 reserved parking spaces. Managed by luxury property care services.',
        price: 60000,
        location: 'Whitefield, Bengaluru',
        ownerId: 'user_owner',
        images: [
          'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        ],
        amenities: ['Wifi', 'Parking', 'Gym', 'Security', 'AC', 'Pool', 'Lift'],
        beds: 3,
        baths: 4,
        type: 'Apartment',
      ),
      PropertyModel(
        id: 'prop_5',
        title: 'Greenfield Row House',
        description: 'Charming 2-story row house located in the peaceful neighborhood of Vyttila. Highlights a private front lawn, modular kitchen, rainwater harvesting system, and car parking space. Excellent ventilation, natural lighting, and pet-friendly environment. Extremely close to top schools, hospitals, and the highway.',
        price: 30000,
        location: 'Vyttila, Kochi',
        ownerId: 'user_owner',
        images: [
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        ],
        amenities: ['Wifi', 'Parking', 'Security', 'Garden'],
        beds: 2,
        baths: 2,
        type: 'House',
      ),
    ]);

    // 3. Mock Visits
    _visits.addAll([
      VisitModel(
        id: 'visit_1',
        propertyId: 'prop_1',
        tenantId: 'user_tenant',
        dateTime: DateTime.now().add(const Duration(days: 2, hours: 4)),
        status: 'approved',
        tenantNotes: 'Looking forward to seeing the balcony view.',
      ),
      VisitModel(
        id: 'visit_2',
        propertyId: 'prop_2',
        tenantId: 'user_tenant',
        dateTime: DateTime.now().add(const Duration(days: 4, hours: 2)),
        status: 'pending',
        tenantNotes: 'I would prefer a morning slot.',
      ),
    ]);

    // 4. Mock Agreements
    _agreements.addAll([
      AgreementModel(
        id: 'agree_1',
        propertyId: 'prop_1',
        tenantId: 'user_tenant',
        ownerId: 'user_owner',
        rentAmount: 22000,
        securityDeposit: 66000,
        startDate: DateTime.now().add(const Duration(days: 10)),
        durationMonths: 11,
        status: 'pendingOwnerSignature',
        tenantSignature: 'Amit Patel',
        terms: '1. The Tenant shall pay the monthly rent on or before the 5th of every month.\n2. A security deposit of ₹66,000 shall be refunded upon vacancy, after deducting any repairs.\n3. The lease is valid for 11 months and can be renewed upon mutual consent.',
      ),
    ]);
  }

  // Auth Operations
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600)); // Simulate delay
    try {
      final user = _users.firstWhere(
        (u) => u.email.trim().toLowerCase() == email.trim().toLowerCase(),
      );
      // For mock login, any password that is at least 6 characters works
      if (password.length >= 6) {
        return user;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<UserModel> signUp(String name, String email, String password, String role) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final id = 'user_${DateTime.now().millisecondsSinceEpoch}';
    final newUser = UserModel(
      id: id,
      name: name,
      email: email,
      role: role,
      isVerified: false,
      profileImageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
    );
    _users.add(newUser);
    _verificationStatuses[id] = 'unverified';
    return newUser;
  }

  // Property Operations
  Future<List<PropertyModel>> getProperties() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_properties);
  }

  Future<PropertyModel> addProperty(PropertyModel property) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _properties.add(property);
    return property;
  }

  // Visit Operations
  Future<List<VisitModel>> getVisits() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_visits);
  }

  Future<VisitModel> bookVisit(VisitModel visit) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _visits.add(visit);
    return visit;
  }

  Future<VisitModel> updateVisitStatus(String visitId, String status) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _visits.indexWhere((v) => v.id == visitId);
    if (index != -1) {
      final updated = _visits[index].copyWith(status: status);
      _visits[index] = updated;
      return updated;
    }
    throw Exception("Visit not found");
  }

  // Agreement Operations
  Future<List<AgreementModel>> getAgreements() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_agreements);
  }

  Future<AgreementModel> createAgreement(AgreementModel agreement) async {
    await Future.delayed(const Duration(milliseconds: 700));
    _agreements.add(agreement);
    return agreement;
  }

  Future<AgreementModel> signAgreement(String agreementId, String signature, bool isTenant) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final index = _agreements.indexWhere((a) => a.id == agreementId);
    if (index != -1) {
      final agreement = _agreements[index];
      AgreementModel updated;
      if (isTenant) {
        updated = agreement.copyWith(
          tenantSignature: signature,
          status: agreement.ownerSignature != null ? 'active' : 'pendingOwnerSignature',
        );
      } else {
        updated = agreement.copyWith(
          ownerSignature: signature,
          status: agreement.tenantSignature != null ? 'active' : 'pendingTenantSignature',
        );
      }
      _agreements[index] = updated;
      return updated;
    }
    throw Exception("Agreement not found");
  }

  // KYC Operations
  Future<String> getVerificationStatus(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _verificationStatuses[userId] ?? 'unverified';
  }

  Future<String> uploadVerificationDocument(String userId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _verificationStatuses[userId] = 'pending';
    return 'pending';
  }
}
