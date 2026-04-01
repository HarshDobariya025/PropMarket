import '../models/property_model.dart';

class MockPropertyDataSource {
  static final List<PropertyModel> _properties = [
    PropertyModel(
      id: '1',
      title: 'Modern Downtown Apartment',
      price: 2500.00,
      address: '123 Main Street',
      city: 'New York',
      type: 'Apartment',
      images: [
        'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
        'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=800',
        'https://images.unsplash.com/photo-1515263487990-61b07816b324?w=800',
      ],
      description: 'Spacious luxury apartment in the heart of downtown. Features modern finishes, stainless steel appliances, and floor-to-ceiling windows with stunning city views.',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1200,
      latitude: 40.7128,
      longitude: -74.0060,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      amenities: [
        'Air Conditioning',
        'Storage',
        'Refrigerator',
        'Freezer',
        'Dishwasher',
        'Microwave',
      ],
      rules: [
        'No pets allowed',
        'No smoking allowed in the property',
        'Maximum occupancy (e.g. 2 people)',
      ],
      leaseLength: 12,
      constructionYear: 2005,
    ),
    PropertyModel(
      id: '3',
      title: 'Cozy Suburban House',
      price: 1800,
      address: '456 Oak Avenue',
      city: 'Chicago',
      type: 'House',
      images: [
        'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800',
        'https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=800',
      ],
      description: 'Beautiful house with a large backyard and modern amenities',
      bedrooms: 3,
      bathrooms: 2,
      sqft: 1800,
      latitude: 41.8781,
      longitude: -87.6298,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    PropertyModel(
      id: '4',
      title: 'Modern Condo with View',
      price: 2200,
      address: '789 Market St',
      city: 'San Francisco',
      type: 'Condo',
      images: [
        'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
        'https://images.unsplash.com/photo-1601760562234-9814eea6663a?w=800',
      ],
      description: 'Stunning condo with panoramic city and bay views',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1100,
      latitude: 37.7749,
      longitude: -122.4194,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    PropertyModel(
      id: '5',
      title: 'Spacious Townhouse',
      price: 2000,
      address: '321 Elm Street',
      city: 'Seattle',
      type: 'Townhouse',
      images: [
        'https://images.unsplash.com/photo-1605276374104-dee2a0ed3cd6?w=800',
        'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
      ],
      description: 'Three-story townhouse with garage and patio',
      bedrooms: 3,
      bathrooms: 3,
      sqft: 2000,
      latitude: 47.6062,
      longitude: -122.3321,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    PropertyModel(
      id: '6',
      title: 'Charming Cottage',
      price: 1500,
      address: '654 Pine Road',
      city: 'Portland',
      type: 'Cottage',
      images: [
        'https://images.unsplash.com/photo-1570129477492-45c003edd2be?w=800',
        'https://images.unsplash.com/photo-1583608205776-bfd35f0d9f83?w=800',
      ],
      description: 'Quaint cottage in a peaceful neighborhood',
      bedrooms: 2,
      bathrooms: 1,
      sqft: 900,
      latitude: 45.5152,
      longitude: -122.6784,
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    PropertyModel(
      id: '7',
      title: 'Penthouse Suite',
      price: 3500,
      address: '100 Skyline Blvd',
      city: 'Miami',
      type: 'Apartment',
      images: [
        'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800',
      ],
      description: 'Luxurious penthouse with ocean views and rooftop access',
      bedrooms: 3,
      bathrooms: 3,
      sqft: 2500,
      latitude: 25.7617,
      longitude: -80.1918,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    PropertyModel(
      id: '8',
      title: 'Garden Apartment',
      price: 1600,
      address: '88 Garden Lane',
      city: 'Austin',
      type: 'Apartment',
      images: [
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
        'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
      ],
      description: 'Ground floor apartment with private garden access',
      bedrooms: 2,
      bathrooms: 1,
      sqft: 950,
      latitude: 30.2672,
      longitude: -97.7431,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    PropertyModel(
      id: '9',
      title: 'Contemporary Loft',
      price: 2100,
      address: '500 Industrial Way',
      city: 'Los Angeles',
      type: 'Studio',
      images: [
        'https://images.unsplash.com/photo-1536376072261-38c75010e6c9?w=800',
        'https://images.unsplash.com/photo-1571624436279-b272aff752b5?w=800',
      ],
      description: 'Open-concept loft with exposed brick and high ceilings',
      bedrooms: 1,
      bathrooms: 1,
      sqft: 1000,
      latitude: 34.0522,
      longitude: -118.2437,
      createdAt: DateTime.now().subtract(const Duration(days: 9)),
    ),
    PropertyModel(
      id: '10',
      title: 'Family Home',
      price: 2400,
      address: '200 Maple Drive',
      city: 'Denver',
      type: 'House',
      images: [
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
        'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=800',
      ],
      description: 'Spacious family home near parks and schools',
      bedrooms: 4,
      bathrooms: 3,
      sqft: 2200,
      latitude: 39.7392,
      longitude: -104.9903,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    PropertyModel(
      id: '11',
      title: 'Executive Condo',
      price: 2800,
      address: '777 Executive Plaza',
      city: 'San Diego',
      type: 'Condo',
      images: [
        'https://images.unsplash.com/photo-1600047509358-9dc75507daeb?w=800',
        'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=800',
      ],
      description: 'High-rise condo with concierge and amenities',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1400,
      latitude: 32.7157,
      longitude: -117.1611,
      createdAt: DateTime.now().subtract(const Duration(days: 11)),
    ),
    PropertyModel(
      id: '12',
      title: 'Waterfront Townhouse',
      price: 3200,
      address: '45 Harbor View',
      city: 'Boston',
      type: 'Townhouse',
      images: [
        'https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=800',
        'https://images.unsplash.com/photo-1600573472550-8090b5e0745e?w=800',
      ],
      description: 'Stunning waterfront townhouse with private dock',
      bedrooms: 3,
      bathrooms: 3,
      sqft: 2100,
      latitude: 42.3584,
      longitude: -71.0598,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
    PropertyModel(
      id: '13',
      title: 'Downtown Studio Loft',
      price: 1400,
      address: '999 Broadway',
      city: 'New York',
      type: 'Studio',
      images: [
        'https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=800',
        'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800',
      ],
      description: 'Trendy studio loft in vibrant downtown area',
      bedrooms: 1,
      bathrooms: 1,
      sqft: 550,
      latitude: 40.7589,
      longitude: -73.9851,
      createdAt: DateTime.now().subtract(const Duration(days: 13)),
    ),
    PropertyModel(
      id: '14',
      title: 'Suburban Villa',
      price: 2900,
      address: '150 Willow Creek',
      city: 'Phoenix',
      type: 'House',
      images: [
        'https://images.unsplash.com/photo-1600585154363-67eb9e2e2099?w=800',
        'https://images.unsplash.com/photo-1600585154084-4e5fe7c39198?w=800',
      ],
      description: 'Mediterranean-style villa with pool and spa',
      bedrooms: 4,
      bathrooms: 3,
      sqft: 2800,
      latitude: 33.4484,
      longitude: -112.0740,
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    PropertyModel(
      id: '15',
      title: 'Riverside Apartment',
      price: 1750,
      address: '300 River Road',
      city: 'Philadelphia',
      type: 'Apartment',
      images: [
        'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800',
        'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800',
      ],
      description: 'Modern apartment with river views and balcony',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1150,
      latitude: 39.9526,
      longitude: -75.1652,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    PropertyModel(
      id: '16',
      title: 'Mountain View Cottage',
      price: 1650,
      address: '88 Mountain Trail',
      city: 'Denver',
      type: 'Cottage',
      images: [
        'https://images.unsplash.com/photo-1600563438938-a9a27216b4f5?w=800',
        'https://images.unsplash.com/photo-1600566752355-35792bedcfea?w=800',
      ],
      description: 'Cozy cottage with stunning mountain views',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1050,
      latitude: 39.7294,
      longitude: -104.8319,
      createdAt: DateTime.now().subtract(const Duration(days: 16)),
    ),
    PropertyModel(
      id: '17',
      title: 'Urban Townhouse',
      price: 2300,
      address: '75 City Center Dr',
      city: 'Chicago',
      type: 'Townhouse',
      images: [
        'https://images.unsplash.com/photo-1600047509782-20d39509f26d?w=800',
        'https://images.unsplash.com/photo-1600566753151-384129cf4e3e?w=800',
      ],
      description: 'Modern townhouse in prime urban location',
      bedrooms: 3,
      bathrooms: 2,
      sqft: 1750,
      latitude: 41.8819,
      longitude: -87.6278,
      createdAt: DateTime.now().subtract(const Duration(days: 17)),
    ),
    PropertyModel(
      id: '18',
      title: 'Beachside Condo',
      price: 2600,
      address: '1 Ocean Drive',
      city: 'Miami',
      type: 'Condo',
      images: [
        'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        'https://images.unsplash.com/photo-1600573472592-401b489a3cdc?w=800',
      ],
      description: 'Beachfront condo with direct ocean access',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1300,
      latitude: 25.7907,
      longitude: -80.1300,
      createdAt: DateTime.now().subtract(const Duration(days: 18)),
    ),
    PropertyModel(
      id: '19',
      title: 'Historic Apartment',
      price: 1900,
      address: '250 Heritage Square',
      city: 'San Francisco',
      type: 'Apartment',
      images: [
        'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=800',
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
      ],
      description: 'Charming apartment in historic building',
      bedrooms: 2,
      bathrooms: 1,
      sqft: 1000,
      latitude: 37.7937,
      longitude: -122.3965,
      createdAt: DateTime.now().subtract(const Duration(days: 19)),
    ),
    PropertyModel(
      id: '20',
      title: 'Tech District Studio',
      price: 1550,
      address: '400 Silicon Valley Blvd',
      city: 'Austin',
      type: 'Studio',
      images: [
        'https://images.unsplash.com/photo-1600047509358-9dc75507daeb?w=800',
        'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800',
      ],
      description: 'Modern studio in tech district with smart home features',
      bedrooms: 1,
      bathrooms: 1,
      sqft: 600,
      latitude: 30.2711,
      longitude: -97.7437,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
  ];

  Future<List<PropertyModel>> getAllProperties() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _properties;
  }

  Future<List<PropertyModel>> getLatestProperties({int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final sortedProperties = List<PropertyModel>.from(_properties)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedProperties.take(limit).toList();
  }

  Future<PropertyModel?> getPropertyById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _properties.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<PropertyModel>> searchProperties({
    String? query,
    String? type,
    String? city,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var filtered = _properties;

    if (query != null && query.isNotEmpty) {
      final lowerQuery = query.toLowerCase();
      filtered = filtered.where((p) {
        return p.title.toLowerCase().contains(lowerQuery) ||
            p.city.toLowerCase().contains(lowerQuery) ||
            p.address.toLowerCase().contains(lowerQuery) ||
            p.type.toLowerCase().contains(lowerQuery);
      }).toList();
    }

    if (type != null && type != 'All') {
      filtered = filtered.where((p) => p.type == type).toList();
    }

    if (city != null && city != 'All Locations') {
      filtered = filtered.where((p) => p.city == city).toList();
    }

    return filtered;
  }
}
