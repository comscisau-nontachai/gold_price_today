import 'dart:convert';
import 'package:gold_price_today/data/models/currency_convert_model.dart';
import 'package:gold_price_today/data/models/gold_price_model.dart';
import 'package:gold_price_today/data/models/gold_spot_model.dart';
import 'package:gold_price_today/domain/entities/gold_entity.dart';
import 'package:http/http.dart' as http;

class GoldRemoteDatasource {
  final http.Client client;
  final apiKeyGold = "sk_354093D2dC5D1f91F31DFa759559d1118c35F76984eD017c";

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

  Future<GoldPriceModel> fetchLastetGoldPrice() async {
    final url = Uri.parse("https://api.chnwt.dev/thai-gold-api/latest");
    final response = await client.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return GoldPriceModel.fromJson(data);
    } else {
      throw Exception("Failed to load latest gold price");
    }
  }

  Future<GoldSpotModel> fetchXAU() async {
    final url = Uri.parse("https://metals.g.apised.com/v1/latest?symbols=XAU&base_currency=USD");
    final response = await client.get(
      url,
      headers: {
        "Accept": "application/json",
        "x-api-key": apiKeyGold,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return GoldSpotModel.fromJson(data);
    } else {
      throw Exception("Failed to XAU price");
    }
  }

  Future<CurrencyConvertModel> fetchTHB() async {
    final url = Uri.parse("https://currency-converter.g.apised.com/v1/convert?from=USD&to=THB&amount=1");
    final response = await client.get(
      url,
      headers: {
        "Accept": "application/json",
        "x-api-key": apiKeyGold,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return CurrencyConvertModel.fromJson(data);
    } else {
      throw Exception("Failed to THB price");
    }
  }
}
