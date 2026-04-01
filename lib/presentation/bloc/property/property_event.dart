import 'package:equatable/equatable.dart';
import '../../../domain/entities/property.dart';

abstract class PropertyEvent extends Equatable {
  const PropertyEvent();

  @override
  List<Object?> get props => [];
}

class LoadAllProperties extends PropertyEvent {}

class LoadLatestProperties extends PropertyEvent {
  final int limit;

  const LoadLatestProperties({this.limit = 10});

  @override
  List<Object?> get props => [limit];
}

class ApplyFilters extends PropertyEvent {
  final String? type;
  final String? city;

  const ApplyFilters({this.type, this.city});

  @override
  List<Object?> get props => [type, city];
}

class SearchProperties extends PropertyEvent {
  final String query;

  const SearchProperties(this.query);

  @override
  List<Object?> get props => [query];
}

class ResetFilters extends PropertyEvent {}
