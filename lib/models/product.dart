class Product {
  final int idCar;
  final List<String> photoUrls;
  final String brandName;
  final String modelName;
  final double startingPrice;

  Product({
    required this.idCar,
    required this.photoUrls,
    required this.brandName,
    required this.modelName,
    required this.startingPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final photoUrlString = json['photo_url'] as String;
    final photoUrls = photoUrlString
        .split(',')
        .map((url) => url.trim())
        .where((url) => url.isNotEmpty)
        .toList();

    return Product(
      idCar: json['id_car'],
      photoUrls: photoUrls,
      brandName: json['brand_name'],
      modelName: json['model_name'],
      startingPrice: (json['starting_price'] as num).toDouble(),
    );
  }
}
