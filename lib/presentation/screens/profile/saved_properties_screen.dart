import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/repositories/property_repository.dart';
import '../../bloc/favorites/favorites_cubit.dart';
import '../../bloc/favorites/favorites_state.dart';
import '../../widgets/loading_indicator.dart';
import '../../widgets/property_card.dart';

class SavedPropertiesScreen extends StatelessWidget {
  const SavedPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Saved Properties',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        iconTheme: const IconThemeData(color: AppTheme.textPrimary),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const LoadingIndicator();
          }

          if (state.favoriteIds.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: AppTheme.textLight,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No saved properties yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Properties you heart will appear here.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return FutureBuilder<List<Property>>(
            future: _loadFavoriteProperties(context, state.favoriteIds),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LoadingIndicator();
              }

              if (snapshot.hasError || !snapshot.hasData) {
                return const Center(
                  child: Text('Error loading saved properties.'),
                );
              }

              final properties = snapshot.data!;
              if (properties.isEmpty) {
                 return const Center(
                  child: Text('No saved properties yet.'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(AppTheme.paddingMedium),
                itemCount: properties.length,
                itemBuilder: (context, index) {
                  final property = properties[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppTheme.paddingMedium),
                    child: PropertyCard(
                      property: property,
                      onTap: () {
                        context.push(
                          '${AppConstants.propertyDetailsRoute}/${property.id}',
                        );
                      },
                      trailing: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 20,
                        child: IconButton(
                          icon: const Icon(
                            Icons.favorite,
                            color: AppTheme.accentColor,
                            size: 20,
                          ),
                          onPressed: () {
                            context
                                .read<FavoritesCubit>()
                                .toggleFavorite(property.id);
                          },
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

  Future<List<Property>> _loadFavoriteProperties(
    BuildContext context,
    List<String> favoriteIds,
  ) async {
    final repository = context.read<PropertyRepository>();
    final properties = <Property>[];

    for (final id in favoriteIds) {
      try {
        final property = await repository.getPropertyById(id);
        properties.add(property);
      } catch (e) {
        // Skip if not found
      }
    }

    return properties;
  }
}
