class AgreementModel {
  final String id;
  final String propertyId;
  final String tenantId;
  final String ownerId;
  final double rentAmount;
  final double securityDeposit;
  final DateTime startDate;
  final int durationMonths;
  final String status; // 'pendingOwnerSignature', 'pendingTenantSignature', 'active', 'completed'
  final String? ownerSignature;
  final String? tenantSignature;
  final String terms;

  AgreementModel({
    required this.id,
    required this.propertyId,
    required this.tenantId,
    required this.ownerId,
    required this.rentAmount,
    required this.securityDeposit,
    required this.startDate,
    required this.durationMonths,
    this.status = 'pendingOwnerSignature',
    this.ownerSignature,
    this.tenantSignature,
    required this.terms,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'propertyId': propertyId,
        'tenantId': tenantId,
        'ownerId': ownerId,
        'rentAmount': rentAmount,
        'securityDeposit': securityDeposit,
        'startDate': startDate.toIso8601String(),
        'durationMonths': durationMonths,
        'status': status,
        'ownerSignature': ownerSignature,
        'tenantSignature': tenantSignature,
        'terms': terms,
      };

  factory AgreementModel.fromJson(Map<String, dynamic> json) => AgreementModel(
        id: json['id'] ?? '',
        propertyId: json['propertyId'] ?? '',
        tenantId: json['tenantId'] ?? '',
        ownerId: json['ownerId'] ?? '',
        rentAmount: (json['rentAmount'] ?? 0.0).toDouble(),
        securityDeposit: (json['securityDeposit'] ?? 0.0).toDouble(),
        startDate: DateTime.parse(json['startDate'] ?? DateTime.now().toIso8601String()),
        durationMonths: json['durationMonths'] ?? 11,
        status: json['status'] ?? 'pendingOwnerSignature',
        ownerSignature: json['ownerSignature'],
        tenantSignature: json['tenantSignature'],
        terms: json['terms'] ?? '',
      );

  AgreementModel copyWith({
    String? id,
    String? propertyId,
    String? tenantId,
    String? ownerId,
    double? rentAmount,
    double? securityDeposit,
    DateTime? startDate,
    int? durationMonths,
    String? status,
    String? ownerSignature,
    String? tenantSignature,
    String? terms,
  }) {
    return AgreementModel(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      tenantId: tenantId ?? this.tenantId,
      ownerId: ownerId ?? this.ownerId,
      rentAmount: rentAmount ?? this.rentAmount,
      securityDeposit: securityDeposit ?? this.securityDeposit,
      startDate: startDate ?? this.startDate,
      durationMonths: durationMonths ?? this.durationMonths,
      status: status ?? this.status,
      ownerSignature: ownerSignature ?? this.ownerSignature,
      tenantSignature: tenantSignature ?? this.tenantSignature,
      terms: terms ?? this.terms,
    );
  }
}
