class GoldEntity {
  final String name;
  final double price;

  GoldEntity({required this.name, required this.price});

  factory GoldEntity.fromJson(Map<String, dynamic> json) {
    return GoldEntity(name: json["name"], price: json["price"]);
  }
}
