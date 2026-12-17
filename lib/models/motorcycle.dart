class Motorcycle {
  const Motorcycle({
    required this.id,
    required this.name,
    required this.brand,
    required this.engineCc,
    required this.cylinders,
    required this.horsepower,
    required this.topSpeed,
    required this.price,
    required this.imageUrl,
  });

  final int id;
  final String name;
  final String brand;
  final int engineCc;
  final int cylinders;
  final double horsepower;
  final double topSpeed;
  final double price;
  final String imageUrl;

  factory Motorcycle.fromJson(Map<String, dynamic> json) {
    return Motorcycle(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name:
          json['name']?.toString() ?? 'Unknown Motorcycle',
      brand: json['brand']?.toString() ?? 'Unknown Brand',
      engineCc:
          int.tryParse(json['engineCc'].toString()) ?? 0,
      cylinders:
          int.tryParse(json['cylinders'].toString()) ?? 0,
      horsepower:
          double.tryParse(json['horsepower'].toString()) ??
          0,
      topSpeed:
          double.tryParse(json['topSpeed'].toString()) ?? 0,
      price: double.tryParse(json['price'].toString()) ?? 0,
      imageUrl: json['imageUrl']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'engineCc': engineCc,
      'cylinders': cylinders,
      'horsepower': horsepower,
      'topSpeed': topSpeed,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}
