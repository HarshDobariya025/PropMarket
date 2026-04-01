import 'package:equatable/equatable.dart';
import '../../../domain/entities/property.dart';

abstract class PropertyState extends Equatable {
  const PropertyState();

  @override
  List<Object?> get props => [];
}

class PropertyInitial extends PropertyState {}

class PropertyLoading extends PropertyState {}

class PropertyLoaded extends PropertyState {
  final List<Property> properties;
  final String? appliedType;
  final String? appliedCity;

  const PropertyLoaded({
    required this.properties,
    this.appliedType,
    this.appliedCity,
  });

  @override
  List<Object?> get props => [properties, appliedType, appliedCity];
}

class PropertyEmpty extends PropertyState {
  final String message;

  const PropertyEmpty(this.message);

  @override
  List<Object?> get props => [message];
}

class PropertyError extends PropertyState {
  final String message;

  const PropertyError(this.message);

  @override
  List<Object?> get props => [message];
}
