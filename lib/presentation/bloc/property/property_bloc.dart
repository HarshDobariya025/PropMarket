import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/property_repository.dart';
import 'property_event.dart';
import 'property_state.dart';

class PropertyBloc extends Bloc<PropertyEvent, PropertyState> {
  final PropertyRepository _propertyRepository;

  PropertyBloc(this._propertyRepository) : super(PropertyInitial()) {
    on<LoadAllProperties>(_onLoadAllProperties);
    on<LoadLatestProperties>(_onLoadLatestProperties);
    on<ApplyFilters>(_onApplyFilters);
    on<SearchProperties>(_onSearchProperties);
    on<ResetFilters>(_onResetFilters);
  }

  Future<void> _onLoadAllProperties(
    LoadAllProperties event,
    Emitter<PropertyState> emit,
  ) async {
    try {
      emit(PropertyLoading());
      final properties = await _propertyRepository.getAllProperties();
      
      if (properties.isEmpty) {
        emit(const PropertyEmpty('No properties available'));
      } else {
        emit(PropertyLoaded(properties: properties));
      }
    } catch (e) {
      emit(PropertyError(e.toString()));
    }
  }

  Future<void> _onLoadLatestProperties(
    LoadLatestProperties event,
    Emitter<PropertyState> emit,
  ) async {
    try {
      emit(PropertyLoading());
      final properties = await _propertyRepository.getLatestProperties(
        limit: event.limit,
      );
      
      if (properties.isEmpty) {
        emit(const PropertyEmpty('No properties available'));
      } else {
        emit(PropertyLoaded(properties: properties));
      }
    } catch (e) {
      emit(PropertyError(e.toString()));
    }
  }

  Future<void> _onApplyFilters(
    ApplyFilters event,
    Emitter<PropertyState> emit,
  ) async {
    try {
      emit(PropertyLoading());
      final properties = await _propertyRepository.searchProperties(
        type: event.type,
        city: event.city,
      );
      
      if (properties.isEmpty) {
        emit(const PropertyEmpty('No properties match your filters'));
      } else {
        emit(PropertyLoaded(
          properties: properties,
          appliedType: event.type,
          appliedCity: event.city,
        ));
      }
    } catch (e) {
      emit(PropertyError(e.toString()));
    }
  }

  Future<void> _onSearchProperties(
    SearchProperties event,
    Emitter<PropertyState> emit,
  ) async {
    try {
      emit(PropertyLoading());
      final properties = await _propertyRepository.searchProperties(
        query: event.query,
      );
      
      if (properties.isEmpty) {
        emit(const PropertyEmpty('No properties found matching your search'));
      } else {
        emit(PropertyLoaded(properties: properties));
      }
    } catch (e) {
      emit(PropertyError(e.toString()));
    }
  }

  Future<void> _onResetFilters(
    ResetFilters event,
    Emitter<PropertyState> emit,
  ) async {
    add(LoadAllProperties());
  }
}
