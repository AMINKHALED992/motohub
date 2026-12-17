import 'package:flutter/material.dart';

import '../models/motorcycle.dart';
import '../services/favorites_service.dart';

class MotorcycleDetailsScreen extends StatefulWidget {
  const MotorcycleDetailsScreen({
    super.key,
    required this.motorcycle,
  });

  final Motorcycle motorcycle;

  @override
  State<MotorcycleDetailsScreen> createState() {
    return _MotorcycleDetailsScreenState();
  }
}

class _MotorcycleDetailsScreenState
    extends State<MotorcycleDetailsScreen> {
  final _favoritesService = FavoritesService();
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadFavoriteStatus();
  }

  Future<void> _loadFavoriteStatus() async {
    final isFavorite = await _favoritesService.isFavorite(
      widget.motorcycle.id,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isFavorite = isFavorite;
    });
  }

  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await _favoritesService.removeFavorite(
        widget.motorcycle.id,
      );
    } else {
      await _favoritesService.addFavorite(
        widget.motorcycle,
      );
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final motorcycle = widget.motorcycle;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${motorcycle.brand} ${motorcycle.name}',
        ),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.two_wheeler, size: 120),
          const SizedBox(height: 20),
          Text(
            '${motorcycle.brand} ${motorcycle.name}',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headlineSmall,
          ),
          const SizedBox(height: 24),
          _SpecificationTile(
            title: 'Engine',
            value: '${motorcycle.engineCc} CC',
          ),
          _SpecificationTile(
            title: 'Cylinders',
            value: '${motorcycle.cylinders}',
          ),
          _SpecificationTile(
            title: 'Horsepower',
            value: '${motorcycle.horsepower} HP',
          ),
          _SpecificationTile(
            title: 'Top Speed',
            value: '${motorcycle.topSpeed} km/h',
          ),
          _SpecificationTile(
            title: 'Price',
            value:
                '\$${motorcycle.price.toStringAsFixed(0)}',
          ),
        ],
      ),
    );
  }
}

class _SpecificationTile extends StatelessWidget {
  const _SpecificationTile({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
