import 'dart:convert';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/local_storage_service.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final LocalStorageService _storage;
  User? _currentUser;

  AuthRepositoryImpl(this._storage) {
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    final userData = _storage.getUserData();
    if (userData != null) {
      try {
        _currentUser = UserModel.fromJson(json.decode(userData));
      } catch (e) {
        _currentUser = null;
      }
    }
  }

  @override
  bool get isAuthenticated => _currentUser != null;

  @override
  Future<User?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<User> signIn(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock authentication - in real app, this would validate against backend
    final user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: email.split('@')[0],
      createdAt: DateTime.now(),
    );

    _currentUser = user;
    await _storage.saveUserData(json.encode(user.toJson()));
    await _storage.saveToken('mock_token_${user.id}');

    return user;
  }

  @override
  Future<User> signUp(String email, String password, String name) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    final user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      createdAt: DateTime.now(),
    );

    _currentUser = user;
    await _storage.saveUserData(json.encode(user.toJson()));
    await _storage.saveToken('mock_token_${user.id}');

    return user;
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    await _storage.clearUserData();
    await _storage.clearToken();
  }

  @override
  Future<void> deleteAccount() async {
    _currentUser = null;
    await _storage.clearAll();
  }
}
