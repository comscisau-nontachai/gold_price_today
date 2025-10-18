import 'package:gold_price_today/data/models/gold_spot_model.dart';

class CurrencyConvertModel {
  final String from;
  final String to;
  final double amountTo;
  final double covertAmount;

  CurrencyConvertModel({
    required this.from,
    required this.to,
    required this.amountTo,
    required this.covertAmount,
  });

  factory CurrencyConvertModel.fromJson(Map<String, dynamic> json) {
  
    return CurrencyConvertModel(
      from: json['data']['from'],
      to: json['data']['from'],
      amountTo: (json['data']['amountToConvert'] as num).toDouble(), 
      covertAmount: (json['data']['convertedAmount'] as num).toDouble()
    );
  }
}


//main class
class CurrencyDataModel{
  final CurrencyConvertModel currencyConvertModel;
  final GoldSpotModel goldSpotModel;

  CurrencyDataModel({required this.currencyConvertModel, required this.goldSpotModel});
}


/* {
rate: (json['data']['rates']['XAU'] as num).toDouble(),
    "status": "success",
    "data": {
        "from": "USD",
        "to": "THB",
        "amountToConvert": 1,
        "convertedAmount": 32.6600038
    }
} */




