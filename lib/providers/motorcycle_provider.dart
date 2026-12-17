import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/motorcycle.dart';
import '../services/motorcycle_service.dart';
import '../services/user_motorcycle_service.dart';

final motorcycleServiceProvider =
    Provider<MotorcycleService>((ref) {
      return MotorcycleService();
    });

final userMotorcycleServiceProvider =
    Provider<UserMotorcycleService>((ref) {
      return UserMotorcycleService();
    });

final motorcyclesProvider =
    FutureProvider<List<Motorcycle>>((ref) async {
      final apiService = ref.watch(
        motorcycleServiceProvider,
      );
      final userService = ref.watch(
        userMotorcycleServiceProvider,
      );

      final apiMotorcycles = await apiService
          .getMotorcycles();
      final userMotorcycles = await userService
          .getMotorcycles();

      return [...userMotorcycles, ...apiMotorcycles];
    });
