import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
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
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final imagePath = motorcycle.imageUrl.isNotEmpty
        ? motorcycle.imageUrl
        : AppAssets.defaultBike;

    final details = <String, String?>{
      'Year': _spec(motorcycle.year, ''),
      'Category': _text(motorcycle.category),
      'Cylinders': _spec(motorcycle.cylinders, ''),
      'Cooling': _text(motorcycle.cooling),
      'Gearbox': _text(motorcycle.gearbox),
      'Transmission': _text(motorcycle.transmission),
      'Weight (dry)': _spec(motorcycle.weightKg, 'kg'),
      'Seat height': _spec(motorcycle.seatHeightMm, 'mm'),
      'Fuel capacity': _spec(motorcycle.fuelCapacityL, 'L'),
    };

    final visibleDetails = details.entries
        .where((entry) => entry.value != null)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: _isFavorite ? colors.primary : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              imagePath,
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 240,
                  color: colors.surfaceContainerHighest,
                  child: Icon(
                    Icons.two_wheeler,
                    size: 96,
                    color: colors.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            motorcycle.brand,
            style: textTheme.titleMedium?.copyWith(
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            motorcycle.name,
            style: textTheme.headlineSmall,
          ),
          if (motorcycle.category.isNotEmpty ||
              motorcycle.year > 0) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                if (motorcycle.category.isNotEmpty)
                  Chip(label: Text(motorcycle.category)),
                if (motorcycle.year > 0)
                  Chip(label: Text('${motorcycle.year}')),
              ],
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.settings,
                  label: 'Engine',
                  value:
                      _spec(motorcycle.engineCc, 'CC') ??
                      'N/A',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.bolt,
                  label: 'Horsepower',
                  value:
                      _spec(motorcycle.horsepower, 'HP') ??
                      'N/A',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.rotate_right,
                  label: 'Torque',
                  value:
                      _spec(motorcycle.torqueNm, 'Nm') ??
                      'N/A',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.speed,
                  label: 'Top Speed',
                  value:
                      _spec(motorcycle.topSpeed, 'km/h') ??
                      'N/A',
                ),
              ),
            ],
          ),
          if (motorcycle.price > 0) ...[
            const SizedBox(height: 12),
            _StatCard(
              icon: Icons.attach_money,
              label: 'Price',
              value:
                  '\$${motorcycle.price.toStringAsFixed(0)}',
            ),
          ],
          if (visibleDetails.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Specifications',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: Column(
                  children: [
                    for (
                      var i = 0;
                      i < visibleDetails.length;
                      i++
                    ) ...[
                      if (i > 0) const Divider(height: 1),
                      _DetailRow(
                        label: visibleDetails[i].key,
                        value: visibleDetails[i].value!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String? _spec(num value, String unit) {
  if (value <= 0) {
    return null;
  }

  final text = value == value.roundToDouble()
      ? value.round().toString()
      : value.toString();

  return unit.isEmpty ? text : '$text $unit';
}

String? _text(String value) {
  return value.trim().isEmpty ? null : value;
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(height: 12),
            Text(value, style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
