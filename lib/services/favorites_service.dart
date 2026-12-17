import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/motorcycle.dart';

class FavoritesService {
  static const _favoritesKey = 'favorite_motorcycles';

  Future<List<Motorcycle>> getFavorites() async {
    final preferences =
        await SharedPreferences.getInstance();
    final savedItems =
        preferences.getStringList(_favoritesKey) ?? [];

    return savedItems
        .map(
          (item) => Motorcycle.fromJson(
            jsonDecode(item) as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> addFavorite(Motorcycle motorcycle) async {
    final favorites = await getFavorites();

    final alreadyExists = favorites.any(
      (item) => item.id == motorcycle.id,
    );

    if (alreadyExists) {
      return;
    }

    await _saveFavorites([...favorites, motorcycle]);
  }

  Future<void> removeFavorite(int motorcycleId) async {
    final favorites = await getFavorites();

    final updatedFavorites = favorites
        .where((item) => item.id != motorcycleId)
        .toList();

    await _saveFavorites(updatedFavorites);
  }

  Future<bool> isFavorite(int motorcycleId) async {
    final favorites = await getFavorites();

    return favorites.any((item) => item.id == motorcycleId);
  }

  Future<void> _saveFavorites(
    List<Motorcycle> favorites,
  ) async {
    final preferences =
        await SharedPreferences.getInstance();

    final encodedFavorites = favorites
        .map(
          (motorcycle) => jsonEncode(motorcycle.toJson()),
        )
        .toList();

    await preferences.setStringList(
      _favoritesKey,
      encodedFavorites,
    );
  }
}
