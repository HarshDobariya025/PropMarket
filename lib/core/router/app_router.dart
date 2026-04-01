import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';
import '../../domain/repositories/property_repository.dart';
import '../../presentation/bloc/auth/auth_cubit.dart';
import '../../presentation/bloc/auth/auth_state.dart';
import '../../presentation/screens/auth/sign_in_screen.dart';
import '../../presentation/screens/auth/sign_up_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/explore/explore_screen.dart';
import '../../presentation/screens/messages/messages_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/profile/saved_properties_screen.dart';
import '../../presentation/screens/profile/property_bookings_screen.dart';
import '../../presentation/screens/profile/notifications_screen.dart';
import '../../presentation/screens/profile/privacy_security_screen.dart';
import '../../presentation/screens/property/property_details_screen.dart';
import '../../presentation/screens/property/contact_agent_screen.dart';
import '../../presentation/screens/property/schedule_visit_screen.dart';
import '../../domain/entities/property.dart';
import '../../presentation/widgets/main_scaffold.dart';

class AppRouter {
  final AuthCubit authCubit;
  final PropertyRepository propertyRepository;

  AppRouter({
    required this.authCubit,
    required this.propertyRepository,
  });

  late final GoRouter router = GoRouter(
    initialLocation: AppConstants.homeRoute,
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    redirect: (context, state) {
      final isAuthenticated = authCubit.state is AuthAuthenticated;
      // Protected routes that require authentication
      final protectedRoutes = [
        AppConstants.messagesRoute,
        AppConstants.profileRoute,
        AppConstants.savedPropertiesRoute,
        AppConstants.contactAgentRoute,
        AppConstants.scheduleVisitRoute,
        AppConstants.propertyBookingsRoute,
        AppConstants.notificationsRoute,
        AppConstants.privacySecurityRoute,
      ];

      final isProtectedRoute = protectedRoutes.any(
        (route) => state.matchedLocation.startsWith(route),
      );

      // Redirect to sign in if trying to access protected route without auth
      if (isProtectedRoute && !isAuthenticated) {
        return AppConstants.signInRoute;
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: AppConstants.signInRoute,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppConstants.signUpRoute,
        builder: (context, state) => const SignUpScreen(),
      ),
      // Main Shell Route with Bottom Navigation
      ShellRoute(
        builder: (context, state, child) {
          int currentIndex = 0;
          final location = state.matchedLocation;
          
          if (location.startsWith(AppConstants.exploreRoute)) {
            currentIndex = 1;
          } else if (location.startsWith(AppConstants.messagesRoute)) {
            currentIndex = 2;
          } else if (location.startsWith(AppConstants.profileRoute)) {
            currentIndex = 3;
          } else {
            currentIndex = 0;
          }

          return MainScaffold(
            currentIndex: currentIndex,
            child: child,
          );
        },
        routes: [
          // Home
          GoRoute(
            path: AppConstants.homeRoute,
            builder: (context, state) => const HomeScreen(),
          ),
          // Explore
          GoRoute(
            path: AppConstants.exploreRoute,
            builder: (context, state) => const ExploreScreen(),
          ),
          // Messages (Auth Required)
          GoRoute(
            path: AppConstants.messagesRoute,
            builder: (context, state) => const MessagesScreen(),
          ),
          // Profile (Auth Required)
          GoRoute(
            path: AppConstants.profileRoute,
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      // Saved Properties (Auth Required, outside shell)
      GoRoute(
        path: AppConstants.savedPropertiesRoute,
        builder: (context, state) => const SavedPropertiesScreen(),
      ),
      // Property Bookings (Auth Required, outside shell)
      GoRoute(
        path: AppConstants.propertyBookingsRoute,
        builder: (context, state) => const PropertyBookingsScreen(),
      ),
      // Notifications (Auth Required, outside shell)
      GoRoute(
        path: AppConstants.notificationsRoute,
        builder: (context, state) => const NotificationsScreen(),
      ),
      // Privacy & Security (Auth Required, outside shell)
      GoRoute(
        path: AppConstants.privacySecurityRoute,
        builder: (context, state) => const PrivacySecurityScreen(),
      ),
      // Contact Agent (Auth Required, outside shell)
      GoRoute(
        path: AppConstants.contactAgentRoute,
        builder: (context, state) {
          final property = state.extra as Property;
          return ContactAgentScreen(property: property);
        },
      ),
      // Schedule Visit (Auth Required, outside shell)
      GoRoute(
        path: AppConstants.scheduleVisitRoute,
        builder: (context, state) {
          final property = state.extra as Property;
          return ScheduleVisitScreen(property: property);
        },
      ),
      // Property Details (outside shell to remove bottom nav)
      GoRoute(
        path: '${AppConstants.propertyDetailsRoute}/:id',
        builder: (context, state) {
          final propertyId = state.pathParameters['id']!;
          return FutureBuilder(
            future: propertyRepository.getPropertyById(propertyId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (snapshot.hasError || !snapshot.hasData) {
                return Scaffold(
                  appBar: AppBar(title: const Text('Error')),
                  body: const Center(
                    child: Text('Property not found'),
                  ),
                );
              }

              return PropertyDetailsScreen(property: snapshot.data!);
            },
          );
        },
      ),
    ],
  );
}

// Helper class to make GoRouter refresh when auth state changes
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
