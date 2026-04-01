import '../entities/property.dart';

abstract class PropertyRepository {
  Future<List<Property>> getAllProperties();
  Future<List<Property>> getLatestProperties({int limit = 10});
  Future<Property> getPropertyById(String id);
  Future<List<Property>> searchProperties({
    String? query,
    String? type,
    String? city,
  });
}
