import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/motorcycle.dart';
import '../services/favorites_service.dart';
import '../widgets/motorcycle_card.dart';
import '../widgets/motorcycle_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() =>
      _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _favoritesService = FavoritesService();
  List<Motorcycle> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await _favoritesService
        .getFavorites();

    if (!mounted) return;

    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
          ? const Center(
              child: Text('No favorite motorcycles yet'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final motorcycle = _favorites[index];

                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: 12,
                  ),
                  child: InkWell(
                    onTap: () async {
                      await context.push(
                        '/details',
                        extra: motorcycle,
                      );
                      _loadFavorites();
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: MotorcycleCard(
                      motorcycle: motorcycle,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
