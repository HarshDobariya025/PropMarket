class AppConstants {
  // App Info
  static const String appName = 'PropMarket';
  
  // Property Types
  static const List<String> propertyTypes = [
    'All',
    'Apartment',
    'House',
    'Condo',
    'Townhouse',
    'Studio',
    'Cottage',
  ];
  
  // Sample Cities
  static const List<String> cities = [
    'All Locations',
    'New York',
    'Los Angeles',
    'Chicago',
    'Houston',
    'Phoenix',
    'Philadelphia',
    'San Antonio',
    'San Diego',
    'Dallas',
    'San Jose',
  ];
  
  // Routes
  static const String homeRoute = '/';
  static const String exploreRoute = '/explore';
  static const String messagesRoute = '/messages';
  static const String profileRoute = '/profile';
  static const String savedPropertiesRoute = '/saved-properties';
  static const String contactAgentRoute = '/contact-agent';
  static const String scheduleVisitRoute = '/schedule-visit';
  static const String propertyBookingsRoute = '/property-bookings';
  static const String notificationsRoute = '/notifications';
  static const String privacySecurityRoute = '/privacy-security';
  static const String signInRoute = '/signin';
  static const String signUpRoute = '/signup';
  static const String propertyDetailsRoute = '/property';
  
  // Local Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String favoritesKey = 'favorites';
  static const String messagesKey = 'messages';
}
