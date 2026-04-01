import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // Favorites
  Future<List<String>> getFavorites() async {
    final favoritesJson = _prefs.getString('favorites');
    if (favoritesJson == null) return [];
    return List<String>.from(json.decode(favoritesJson));
  }

  Future<void> saveFavorites(List<String> favorites) async {
    await _prefs.setString('favorites', json.encode(favorites));
  }

  Future<void> addFavorite(String propertyId) async {
    final favorites = await getFavorites();
    if (!favorites.contains(propertyId)) {
      favorites.add(propertyId);
      await saveFavorites(favorites);
    }
  }

  Future<void> removeFavorite(String propertyId) async {
    final favorites = await getFavorites();
    favorites.remove(propertyId);
    await saveFavorites(favorites);
  }

  // Bookings
  Future<List<String>> getBookings() async {
    final bookingsJson = _prefs.getString('bookings');
    if (bookingsJson == null) return [];
    return List<String>.from(json.decode(bookingsJson));
  }

  Future<void> saveBookings(List<String> bookings) async {
    await _prefs.setString('bookings', json.encode(bookings));
  }

  Future<void> addBooking(String propertyId) async {
    final bookings = await getBookings();
    if (!bookings.contains(propertyId)) {
      bookings.add(propertyId);
      await saveBookings(bookings);
    }
  }

  Future<void> removeBooking(String propertyId) async {
    final bookings = await getBookings();
    bookings.remove(propertyId);
    await saveBookings(bookings);
  }

  // User Data
  Future<void> saveUserData(String userData) async {
    await _prefs.setString('user_data', userData);
  }

  String? getUserData() {
    return _prefs.getString('user_data');
  }

  Future<void> clearUserData() async {
    await _prefs.remove('user_data');
  }

  // Auth Token
  Future<void> saveToken(String token) async {
    await _prefs.setString('user_token', token);
  }

  String? getToken() {
    return _prefs.getString('user_token');
  }

  Future<void> clearToken() async {
    await _prefs.remove('user_token');
  }

  // Messages
  Future<List<Map<String, dynamic>>> getMessages() async {
    final messagesJson = _prefs.getString('messages');
    if (messagesJson == null) return [];
    return List<Map<String, dynamic>>.from(json.decode(messagesJson));
  }

  Future<void> saveMessages(List<Map<String, dynamic>> messages) async {
    await _prefs.setString('messages', json.encode(messages));
  }

  // Clear all data
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
