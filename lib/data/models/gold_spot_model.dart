/*{
    "status": "success",
    "data": {
        "timestamp": 1760624761898,
        "base_currency": "USD",
        "symbols": "XAU",
        "rates": {
            "XAU": 4258.15
        }
    }
} 
 */

import 'dart:math';

class GoldSpotModel {
  final int timestamp;
  final String baseCurrency;
  final String symbols;
  final double rate;

  GoldSpotModel({
    required this.timestamp,
    required this.baseCurrency,
    required this.symbols,
    required this.rate,
  });

  factory GoldSpotModel.fromJson(Map<String, dynamic> json) {

    final double price = (json['data']['rates']['XAU'] as num).toDouble();
    log(price);

    return GoldSpotModel(
      timestamp: json['data']['timestamp'],
      baseCurrency: json['data']['base_currency'],
      symbols: json['data']['symbols'],
      rate: (json['data']['rates']['XAU'] as num).toDouble(),
    );
  }
}
//final double price = (data['price'] as num).toDouble();
