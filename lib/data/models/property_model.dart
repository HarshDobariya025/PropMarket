import '../../domain/entities/property.dart';

class PropertyModel extends Property {
  const PropertyModel({
    required super.id,
    required super.title,
    required super.price,
    required super.address,
    required super.city,
    required super.type,
    required super.images,
    required super.description,
    required super.latitude,
    required super.longitude,
    required super.bedrooms,
    required super.bathrooms,
    required super.sqft,
    required super.createdAt,
    super.amenities,
    super.rules,
    super.leaseLength,
    super.constructionYear,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as String,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      address: json['address'] as String,
      city: json['city'] as String,
      type: json['type'] as String,
      images: List<String>.from(json['images'] as List),
      description: json['description'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      bedrooms: json['bedrooms'] as int,
      bathrooms: json['bathrooms'] as int,
      sqft: (json['sqft'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      amenities: json['amenities'] != null ? List<String>.from(json['amenities'] as List) : const [],
      rules: json['rules'] != null ? List<String>.from(json['rules'] as List) : const [],
      leaseLength: json['leaseLength'] as int?,
      constructionYear: json['constructionYear'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'address': address,
      'city': city,
      'type': type,
      'images': images,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'sqft': sqft,
      'createdAt': createdAt.toIso8601String(),
      'amenities': amenities,
      'rules': rules,
      if (leaseLength != null) 'leaseLength': leaseLength,
      if (constructionYear != null) 'constructionYear': constructionYear,
    };
  }
}
