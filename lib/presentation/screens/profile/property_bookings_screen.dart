import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/enhanced_property_card.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/repositories/property_repository.dart';
import '../../../domain/entities/property.dart';
import '../../bloc/bookings/bookings_cubit.dart';
import '../../bloc/bookings/bookings_state.dart';
import '../../bloc/favorites/favorites_cubit.dart';
import '../../bloc/favorites/favorites_state.dart';

class PropertyBookingsScreen extends StatelessWidget {
  const PropertyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppTheme.borderColor),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: AppTheme.textPrimary, size: 20),
              onPressed: () => context.pop(),
            ),
          ),
        ),
        title: Text(
          'My Bookings',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<BookingsCubit, BookingsState>(
        builder: (context, bookingsState) {
          if (bookingsState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (bookingsState.bookingIds.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.event_busy,
              message: 'No Bookings Yet\n\nYou have not scheduled visits for any properties yet. Start exploring to find your dream home!',
            );
          }

          final propertyRepository = context.read<PropertyRepository>();

          return FutureBuilder<List<Property>>(
            future: _fetchBookings(bookingsState.bookingIds, propertyRepository),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                return const EmptyStateWidget(
                   icon: Icons.error_outline,
                   message: 'Error Loading Bookings\n\nWe could not fetch your bookings at this time.',
                );
              }

              final properties = snapshot.data!;

              return ListView.builder(
                padding: const EdgeInsets.all(AppTheme.paddingMedium),
                itemCount: properties.length,
                itemBuilder: (context, index) {
                  final property = properties[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppTheme.paddingMedium),
                    child: Hero(
                      tag: 'booked_property_${property.id}',
                      child: Material(
                        type: MaterialType.transparency,
                        child: BlocBuilder<FavoritesCubit, FavoritesState>(
                          builder: (context, favoriteState) {
                            return EnhancedPropertyCard(
                              property: property,
                              isFavorite: favoriteState.isFavorite(property.id),
                              onTap: () {
                                context.push(
                                  '${AppConstants.propertyDetailsRoute}/${property.id}',
                                );
                              },
                              onFavoriteToggle: () {
                                context.read<FavoritesCubit>().toggleFavorite(property.id);
                              },
                            );
                          }
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Future<List<Property>> _fetchBookings(List<String> ids, PropertyRepository repository) async {
    final properties = <Property>[];
    for (final id in ids) {
      try {
        final property = await repository.getPropertyById(id);
        properties.add(property);
      } catch (_) {
        // Skip properties that couldn't be loaded
      }
    }
    return properties;
  }
}
