import 'package:dio/dio.dart';

import '../models/motorcycle.dart';

class MotorcycleService {
  MotorcycleService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://api-motorcycles.dataandapis.com/v1',
              headers: {
                'Accept': 'application/json',
                'X-Api-Key': const String.fromEnvironment(
                  'MOTORCYCLE_API_KEY',
                ),
              },
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          );

  final Dio _dio;

  static const List<String> _imageNames = [
    'bike_01.jpg',
    'bike_02.jpg',
    'bike_03.jpg',
    'bike_04.jpg',
    'bike_05.jpg',
    'bike_06.jpg',
    'bike_07.jpg',
    'bike_08.jpg',
    'bike_09.jpg',
  ];

  static const Map<String, String> _customImages = {
    'supermoto': 'bike_04.jpg',
    'roadster': 'bike_05.jpg',
  };

  Future<List<Motorcycle>> getMotorcycles({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _dio.get(
        '/motorcycles',
        queryParameters: {'page': page, 'limit': limit},
      );

      final data = response.data as Map<String, dynamic>;
      final results =
          data['results'] as List<dynamic>? ?? [];

      return results
          .asMap()
          .entries
          .map(
            (entry) => _fromApiJson(
              entry.value as Map<String, dynamic>,
              entry.key,
            ),
          )
          .toList();
    } on DioException catch (error) {
      throw MotorcycleApiException(_getErrorMessage(error));
    }
  }

  Motorcycle _fromApiJson(
    Map<String, dynamic> json,
    int index,
  ) {
    final engine = json['engine'] is Map
        ? Map<String, dynamic>.from(json['engine'] as Map)
        : <String, dynamic>{};

    final engineType = engine['type']?.toString() ?? '';
    final id = int.tryParse(json['id'].toString()) ?? index;
    final name =
        json['model']?.toString() ?? 'Unknown Model';

    return Motorcycle(
      id: id,
      name: name,
      brand: json['brand']?.toString() ?? 'Unknown Brand',
      engineCc:
          (engine['displacementCcm'] as num?)?.round() ?? 0,
      cylinders: _extractCylinders(engineType),
      horsepower:
          (engine['powerHp'] as num?)?.toDouble() ?? 0,
      topSpeed:
          (json['topSpeedKmh'] as num?)?.toDouble() ?? 0,
      price: 0,
      imageUrl: _getBikeImage(index: index, name: name),
      year: (json['year'] as num?)?.round() ?? 0,
      category: json['category']?.toString() ?? '',
      torqueNm:
          (engine['torqueNm'] as num?)?.toDouble() ?? 0,
      cooling: engine['cooling']?.toString() ?? '',
      weightKg:
          (json['dryWeightKg'] as num?)?.toDouble() ?? 0,
      seatHeightMm:
          (json['seatHeightMm'] as num?)?.round() ?? 0,
      fuelCapacityL:
          (json['fuelCapacityL'] as num?)?.toDouble() ?? 0,
      gearbox: json['gearbox']?.toString() ?? '',
      transmission: json['transmission']?.toString() ?? '',
    );
  }

  String _getBikeImage({
    required int index,
    required String name,
  }) {
    final lowerName = name.toLowerCase();

    for (final entry in _customImages.entries) {
      if (lowerName.contains(entry.key.toLowerCase())) {
        return 'assets/images/${entry.value}';
      }
    }

    final fileName =
        _imageNames[index % _imageNames.length];
    return 'assets/images/$fileName';
  }

  int _extractCylinders(String engineType) {
    final match = RegExp(r'V(\d+)|(\d+)[ -]?cylinder')
        .firstMatch(engineType.toLowerCase());

    if (match != null) {
      return int.tryParse(
            match.group(1) ?? match.group(2) ?? '',
          ) ??
          0;
    }

    return 0;
  }

  String _getErrorMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The request timed out. Try again.';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      case DioExceptionType.badResponse:
        if (error.response?.statusCode == 401) {
          return 'Invalid API key.';
        }

        return 'Server error. Try again later.';
      default:
        return 'Something went wrong. Try again.';
    }
  }
}

class MotorcycleApiException implements Exception {
  const MotorcycleApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
