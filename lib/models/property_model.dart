class PropertyModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String location;
  final String ownerId;
  final List<String> images;
  final List<String> amenities;
  final int beds;
  final int baths;
  final String type; // 'Apartment', 'House', 'Villa', 'Studio'
  final bool isAvailable;

  PropertyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.ownerId,
    required this.images,
    required this.amenities,
    required this.beds,
    required this.baths,
    required this.type,
    this.isAvailable = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'price': price,
        'location': location,
        'ownerId': ownerId,
        'images': images,
        'amenities': amenities,
        'beds': beds,
        'baths': baths,
        'type': type,
        'isAvailable': isAvailable,
      };

  factory PropertyModel.fromJson(Map<String, dynamic> json) => PropertyModel(
        id: json['id'] ?? '',
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        price: (json['price'] ?? 0.0).toDouble(),
        location: json['location'] ?? '',
        ownerId: json['ownerId'] ?? '',
        images: List<String>.from(json['images'] ?? []),
        amenities: List<String>.from(json['amenities'] ?? []),
        beds: json['beds'] ?? 1,
        baths: json['baths'] ?? 1,
        type: json['type'] ?? 'Apartment',
        isAvailable: json['isAvailable'] ?? true,
      );

  PropertyModel copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    String? location,
    String? ownerId,
    List<String>? images,
    List<String>? amenities,
    int? beds,
    int? baths,
    String? type,
    bool? isAvailable,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      location: location ?? this.location,
      ownerId: ownerId ?? this.ownerId,
      images: images ?? this.images,
      amenities: amenities ?? this.amenities,
      beds: beds ?? this.beds,
      baths: baths ?? this.baths,
      type: type ?? this.type,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}
