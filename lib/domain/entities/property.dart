import 'package:equatable/equatable.dart';

class Property extends Equatable {
  final String id;
  final String title;
  final double price;
  final String address;
  final String city;
  final String type;
  final List<String> images;
  final String description;
  final double latitude;
  final double longitude;
  final int bedrooms;
  final int bathrooms;
  final double sqft;
  final DateTime createdAt;
  final List<String> amenities;
  final List<String> rules;
  final int? leaseLength; // in months
  final int? constructionYear;

  const Property({
    required this.id,
    required this.title,
    required this.price,
    required this.address,
    required this.city,
    required this.type,
    required this.images,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.bedrooms,
    required this.bathrooms,
    required this.sqft,
    required this.createdAt,
    this.amenities = const [],
    this.rules = const [],
    this.leaseLength,
    this.constructionYear,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        price,
        address,
        city,
        type,
        images,
        description,
        latitude,
        longitude,
        bedrooms,
        bathrooms,
        sqft,
        createdAt,
        amenities,
        rules,
        leaseLength,
        constructionYear,
      ];
}
