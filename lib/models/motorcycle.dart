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
    this.year = 0,
    this.category = '',
    this.torqueNm = 0,
    this.cooling = '',
    this.weightKg = 0,
    this.seatHeightMm = 0,
    this.fuelCapacityL = 0,
    this.gearbox = '',
    this.transmission = '',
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
  final int year;
  final String category;
  final double torqueNm;
  final String cooling;
  final double weightKg;
  final int seatHeightMm;
  final double fuelCapacityL;
  final String gearbox;
  final String transmission;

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
      year: int.tryParse(json['year'].toString()) ?? 0,
      category: json['category']?.toString() ?? '',
      torqueNm:
          double.tryParse(json['torqueNm'].toString()) ?? 0,
      cooling: json['cooling']?.toString() ?? '',
      weightKg:
          double.tryParse(json['weightKg'].toString()) ?? 0,
      seatHeightMm:
          int.tryParse(json['seatHeightMm'].toString()) ??
          0,
      fuelCapacityL:
          double.tryParse(
            json['fuelCapacityL'].toString(),
          ) ??
          0,
      gearbox: json['gearbox']?.toString() ?? '',
      transmission: json['transmission']?.toString() ?? '',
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
      'year': year,
      'category': category,
      'torqueNm': torqueNm,
      'cooling': cooling,
      'weightKg': weightKg,
      'seatHeightMm': seatHeightMm,
      'fuelCapacityL': fuelCapacityL,
      'gearbox': gearbox,
      'transmission': transmission,
    };
  }
}
