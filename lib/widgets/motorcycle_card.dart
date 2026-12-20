import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../models/motorcycle.dart';

class MotorcycleCard extends StatelessWidget {
  const MotorcycleCard({
    super.key,
    required this.motorcycle,
  });

  final Motorcycle motorcycle;

  @override
  Widget build(BuildContext context) {
    final imagePath = motorcycle.imageUrl.isNotEmpty
        ? motorcycle.imageUrl
        : AppAssets.defaultBike;

    return Card(
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            imagePath,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 60,
                height: 60,
                color: Colors.grey.shade200,
                child: const Icon(
                  Icons.two_wheeler,
                  size: 36,
                ),
              );
            },
          ),
        ),
        title: Text(
          '${motorcycle.brand} ${motorcycle.name}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${motorcycle.engineCc} CC • '
          '${motorcycle.cylinders} Cylinders\n'
          '${motorcycle.horsepower} HP • '
          '${motorcycle.topSpeed} km/h',
        ),
        isThreeLine: true,
        trailing: motorcycle.price > 0
            ? Text(
                '\$${motorcycle.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              )
            : null,
      ),
    );
  }
}
