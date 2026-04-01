import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/entities/property.dart';
import '../../bloc/favorites/favorites_cubit.dart';
import '../../bloc/favorites/favorites_state.dart';
import '../../bloc/auth/auth_cubit.dart';
import '../../bloc/auth/auth_state.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final Property property;

  const PropertyDetailsScreen({
    super.key,
    required this.property,
  });

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  late GoogleMapController _mapController;
  bool _isDescriptionExpanded = false;

  void _handleScheduleVisit() {
    final authState = context.read<AuthCubit>().state;
    if (authState is! AuthAuthenticated) {
      context.go(AppConstants.signInRoute);
      return;
    }

    context.push(AppConstants.scheduleVisitRoute, extra: widget.property);
  }

  void _handleContactAgent() {
    final authState = context.read<AuthCubit>().state;
    if (authState is! AuthAuthenticated) {
      context.go(AppConstants.signInRoute);
      return;
    }

    context.push(AppConstants.contactAgentRoute, extra: widget.property);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero Image with Overlay Buttons
          SliverToBoxAdapter(
            child: Stack(
              children: [
                // Hero Image
                SizedBox(
                  height: 350,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: widget.property.images.first,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppTheme.borderColor,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppTheme.borderColor,
                      child: const Icon(Icons.error),
                    ),
                  ),
                ),
                // Overlay Buttons
                Positioned(
                  top: 40,
                  left: 16,
                  right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back Button
                      CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        radius: 22,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: AppTheme.textPrimary, size: 22),
                          onPressed: () => context.go(AppConstants.homeRoute),
                        ),
                      ),
                      // Favorite and Share Buttons
                      Row(
                        children: [
                          // Favorite Button
                          BlocBuilder<FavoritesCubit, FavoritesState>(
                            builder: (context, state) {
                              final isFavorite = state.isFavorite(widget.property.id);
                              return CircleAvatar(
                                backgroundColor: Colors.white.withOpacity(0.9),
                                radius: 22,
                                child: IconButton(
                                  icon: Icon(
                                    isFavorite ? Icons.favorite : Icons.favorite_border,
                                    color: isFavorite ? AppTheme.accentColor : AppTheme.textPrimary,
                                    size: 22,
                                  ),
                                  onPressed: () {
                                    context
                                        .read<FavoritesCubit>()
                                        .toggleFavorite(widget.property.id);
                                  },
                                ),
                              );
                            },
                          ),
                          const SizedBox(width: 12),
                          // Share Button
                          CircleAvatar(
                            backgroundColor: Colors.white.withOpacity(0.9),
                            radius: 22,
                            child: IconButton(
                              icon: const Icon(Icons.share, color: AppTheme.textPrimary, size: 22),
                              onPressed: () {
                                Share.share(
                                  'Check out this property: ${widget.property.title}\n'
                                  '${widget.property.address}, ${widget.property.city}\n'
                                  '\$${widget.property.price.toStringAsFixed(0)}/mo',
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Property Details Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.property.title,
                          style: AppTheme.headingMedium,
                        ),
                      ),
                      Text(
                        '\$${widget.property.price.toStringAsFixed(0)}',
                        style: AppTheme.priceText.copyWith(fontSize: 24),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Address
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 18, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${widget.property.address}, ${widget.property.city}',
                          style: AppTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Property Info Badges
                  Row(
                    children: [
                      _buildInfoBadge(Icons.bed, '${widget.property.bedrooms} Beds'),
                      const SizedBox(width: 12),
                      _buildInfoBadge(Icons.bathtub, '${widget.property.bathrooms} Baths'),
                      const SizedBox(width: 12),
                      _buildInfoBadge(Icons.home, widget.property.type),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // About Section
                  Text('About this ${widget.property.type}', style: AppTheme.headingSmall),
                  const SizedBox(height: 12),
                  Text(
                    widget.property.description,
                    style: AppTheme.bodyLarge.copyWith(color: AppTheme.textSecondary),
                    maxLines: _isDescriptionExpanded ? null : 3,
                    overflow: _isDescriptionExpanded ? null : TextOverflow.ellipsis,
                  ),
                  if (widget.property.description.length > 150)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isDescriptionExpanded = !_isDescriptionExpanded;
                        });
                      },
                      child: Text(_isDescriptionExpanded ? 'Show Less' : 'Read More'),
                    ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.borderColor.withOpacity(0.5)),
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: Column(
                      children: [
                        _buildDetailRow('Price:', '\$${widget.property.price.toStringAsFixed(0)}'),
                        const Divider(height: 24),
                        _buildDetailRow(
                          'Lease Length:',
                          widget.property.leaseLength != null
                              ? '${widget.property.leaseLength! ~/ 12} year${widget.property.leaseLength! ~/ 12! != 1 ? 's' : ''}'
                              : 'N/A',
                        ),
                        const Divider(height: 24),
                        _buildDetailRow(
                          'Construction Year:',
                          widget.property.constructionYear?.toString() ?? 'N/A',
                        ),
                        const Divider(height: 24),
                        _buildDetailRow(
                          'Square Meters:',
                          '${(widget.property.sqft * 0.092903).toStringAsFixed(0)} m²',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Location Section
                  const Text('Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      height: 200,
                      child: GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: LatLng(
                            widget.property.latitude,
                            widget.property.longitude,
                          ),
                          zoom: 14,
                        ),
                        onMapCreated: (controller) {
                          _mapController = controller;
                        },
                        markers: {
                          Marker(
                            markerId: MarkerId(widget.property.id),
                            position: LatLng(
                              widget.property.latitude,
                              widget.property.longitude,
                            ),
                          ),
                        },
                        zoomControlsEnabled: true,
                        myLocationButtonEnabled: false,
                        scrollGesturesEnabled: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Amenities Section
                  if (widget.property.amenities.isNotEmpty) ...[
                    const Text('Amenities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: widget.property.amenities.map((amenity) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.check, size: 18, color: Colors.black87),
                              const SizedBox(width: 8),
                              Text(amenity, style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                  ],
                  // Property Rules Section
                  if (widget.property.rules.isNotEmpty) ...[
                    const Text('Property Rules', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        children: widget.property.rules.asMap().entries.map((entry) {
                          final index = entry.key;
                          final rule = entry.value;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.block,
                                      size: 20,
                                      color: Colors.black87,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(rule, style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500)),
                                    ),
                                  ],
                                ),
                              ),
                              if (index < widget.property.rules.length - 1)
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Divider(height: 1, color: Colors.black12),
                                ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      // Bottom Action Buttons
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.paddingMedium),
          child: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, authState) {
              if (authState is! AuthAuthenticated) {
                return ElevatedButton(
                  onPressed: () => context.go(AppConstants.signInRoute),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Sign in to book a visit'),
                );
              }

              return Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _handleScheduleVisit,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        side: const BorderSide(color: AppTheme.primaryColor),
                        foregroundColor: AppTheme.primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Schedule Visit', style: AppTheme.buttonText),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleContactAgent,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                      child: const Text('Contact Agent', style: AppTheme.buttonText),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100), // Pill shaped
        border: Border.all(color: AppTheme.borderColor.withOpacity(0.5)),
        boxShadow: AppTheme.softShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppTheme.textSecondary),
          const SizedBox(width: 6),
          Text(label, style: AppTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTheme.bodyLarge),
        Text(
          value,
          style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
