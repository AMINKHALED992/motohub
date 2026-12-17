import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/motorcycle.dart';

class UserMotorcycleService {
  static const _storageKey = 'user_motorcycles';

  Future<List<Motorcycle>> getMotorcycles() async {
    final preferences =
        await SharedPreferences.getInstance();
    final savedItems =
        preferences.getStringList(_storageKey) ?? [];

    return savedItems
        .map(
          (item) => Motorcycle.fromJson(
            jsonDecode(item) as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> addMotorcycle(Motorcycle motorcycle) async {
    final motorcycles = await getMotorcycles();

    final updatedMotorcycles = [...motorcycles, motorcycle];

    final encodedMotorcycles = updatedMotorcycles
        .map((item) => jsonEncode(item.toJson()))
        .toList();

    final preferences =
        await SharedPreferences.getInstance();

    await preferences.setStringList(
      _storageKey,
      encodedMotorcycles,
    );
  }
}
