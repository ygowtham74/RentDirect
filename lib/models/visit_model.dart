class VisitModel {
  final String id;
  final String propertyId;
  final String tenantId;
  final DateTime dateTime;
  final String status; // 'pending', 'approved', 'rejected', 'completed'
  final String tenantNotes;

  VisitModel({
    required this.id,
    required this.propertyId,
    required this.tenantId,
    required this.dateTime,
    this.status = 'pending',
    this.tenantNotes = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'propertyId': propertyId,
        'tenantId': tenantId,
        'dateTime': dateTime.toIso8601String(),
        'status': status,
        'tenantNotes': tenantNotes,
      };

  factory VisitModel.fromJson(Map<String, dynamic> json) => VisitModel(
        id: json['id'] ?? '',
        propertyId: json['propertyId'] ?? '',
        tenantId: json['tenantId'] ?? '',
        dateTime: DateTime.parse(json['dateTime'] ?? DateTime.now().toIso8601String()),
        status: json['status'] ?? 'pending',
        tenantNotes: json['tenantNotes'] ?? '',
      );

  VisitModel copyWith({
    String? id,
    String? propertyId,
    String? tenantId,
    DateTime? dateTime,
    String? status,
    String? tenantNotes,
  }) {
    return VisitModel(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      tenantId: tenantId ?? this.tenantId,
      dateTime: dateTime ?? this.dateTime,
      status: status ?? this.status,
      tenantNotes: tenantNotes ?? this.tenantNotes,
    );
  }
}
