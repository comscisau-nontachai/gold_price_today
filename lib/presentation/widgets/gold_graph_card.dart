import 'package:flutter/material.dart';
import 'package:gold_price_today/presentation/widgets/trading_view_chart.dart';

class GoldGraphCard extends StatelessWidget {
  const GoldGraphCard({super.key});

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.35,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 5,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: TradingViewChart(),
      
    );
  }
}

