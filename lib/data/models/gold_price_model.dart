
import 'package:gold_price_today/domain/entities/gold_price.dart';

class GoldPriceModel extends GoldPrice{
  GoldPriceModel({required super.updateTime, required super.buy, required super.sell, required super.date ,required super.buyBar,required super.sellBar,
  });


  factory GoldPriceModel.fromJson(Map<String, dynamic> json) {


    return GoldPriceModel(
      date: json['response']['update_date'] ?? '-',
      updateTime: json['response']['update_time'] ?? '-',
      buy: json['response']['price']['gold']['buy'],
      sell: json['response']['price']['gold']['sell'],
      buyBar: json['response']['price']['gold_bar']['buy'],
      sellBar: json['response']['price']['gold_bar']['sell'],

    );
  }
}

/*  "status": "success",
    "response": {
        "update_date": "16 ตุลาคม 2568",
        "update_time": "เวลา 14:20 น.",
        "price": {
            "gold": {
                "buy": "66,100.00",
                "sell": "63,899.40"
            },
            "gold_bar": {
                "buy": "65,300.00",
                "sell": "65,200.00"
            },
            "change": {
                "compare_previous": "+",
                "compare_yesterday": "+"
            }
        }
    }
} */
