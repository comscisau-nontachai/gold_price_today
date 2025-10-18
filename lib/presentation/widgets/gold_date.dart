import 'package:flutter/material.dart';
import 'package:gold_price_today/data/models/gold_price_model.dart';

class GoldDate extends StatelessWidget {
  const GoldDate({super.key, required this.goldPriceLast});

  final GoldPriceModel goldPriceLast;

  @override
  Widget build(BuildContext context) {
    return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                goldPriceLast.date,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              Text(
                goldPriceLast.updateTime,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          );
  }
}
