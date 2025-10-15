import 'dart:convert';
import 'package:gold_price_today/domain/entities/gold_entity.dart';
import 'package:http/http.dart' as http;

class GoldRemoteDatasource {
  final http.Client client;

  GoldRemoteDatasource({required this.client});

  Future<GoldEntity> fetchGoldPrice() async {
    final url = Uri.parse("https://api.gold-api.com/price/XAU");
    final response = await client.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return GoldEntity.fromJson(data);
    } else {
      throw Exception("Failed to load gold prices.");
    }
  }
}
