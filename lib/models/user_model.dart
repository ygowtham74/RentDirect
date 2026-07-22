class UserModel {
  final String id;
  final String name;
  final String email;
  final String role; // 'tenant' or 'owner'
  final bool isVerified;
  final String profileImageUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.isVerified = false,
    this.profileImageUrl = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'isVerified': isVerified,
        'profileImageUrl': profileImageUrl,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        role: json['role'] ?? 'tenant',
        isVerified: json['isVerified'] ?? false,
        profileImageUrl: json['profileImageUrl'] ?? '',
      );

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    bool? isVerified,
    String? profileImageUrl,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}
