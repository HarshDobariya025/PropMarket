import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/datasources/local_storage_service.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final LocalStorageService _storage;

  FavoritesCubit(this._storage) : super(const FavoritesState()) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    emit(state.copyWith(isLoading: true));
    final favorites = await _storage.getFavorites();
    emit(FavoritesState(favoriteIds: favorites, isLoading: false));
  }

  Future<void> toggleFavorite(String propertyId) async {
    if (state.isFavorite(propertyId)) {
      await _removeFavorite(propertyId);
    } else {
      await _addFavorite(propertyId);
    }
  }

  Future<void> _addFavorite(String propertyId) async {
    final updatedFavorites = List<String>.from(state.favoriteIds)
      ..add(propertyId);
    emit(state.copyWith(favoriteIds: updatedFavorites));
    await _storage.addFavorite(propertyId);
  }

  Future<void> _removeFavorite(String propertyId) async {
    final updatedFavorites = List<String>.from(state.favoriteIds)
      ..remove(propertyId);
    emit(state.copyWith(favoriteIds: updatedFavorites));
    await _storage.removeFavorite(propertyId);
  }
}
