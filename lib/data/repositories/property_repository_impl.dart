import '../../domain/entities/property.dart';
import '../../domain/repositories/property_repository.dart';
import '../datasources/mock_property_datasource.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  final MockPropertyDataSource _dataSource;

  PropertyRepositoryImpl(this._dataSource);

  @override
  Future<List<Property>> getAllProperties() async {
    return await _dataSource.getAllProperties();
  }

  @override
  Future<List<Property>> getLatestProperties({int limit = 10}) async {
    return await _dataSource.getLatestProperties(limit: limit);
  }

  @override
  Future<Property> getPropertyById(String id) async {
    final property = await _dataSource.getPropertyById(id);
    if (property == null) {
      throw Exception('Property not found');
    }
    return property;
  }

  @override
  Future<List<Property>> searchProperties({
    String? query,
    String? type,
    String? city,
  }) async {
    return await _dataSource.searchProperties(query: query, type: type, city: city);
  }
}
