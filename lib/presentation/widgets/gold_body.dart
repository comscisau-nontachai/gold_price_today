import 'package:flutter/material.dart';
import 'package:gold_price_today/presentation/widgets/currency_card_item.dart';
import 'package:gold_price_today/presentation/widgets/gold_card_item.dart';
import 'package:gold_price_today/presentation/widgets/gold_date.dart';
import 'package:gold_price_today/presentation/widgets/gold_graph_card.dart';
import 'package:gold_price_today/presentation/widgets/trading_view_chart.dart';

class GoldBody extends StatefulWidget {
  const GoldBody({super.key});

  @override
  State<GoldBody> createState() => _GoldBodyState();
}

class _GoldBodyState extends State<GoldBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GoldDate(),
          SizedBox(height: 20),
          GoldCardItem(),
          SizedBox(height: 12),
          CurrencyLayout(),
          SizedBox(height: 12,),
          GoldGraphCard()
        ],
      ),
    );
  }
}


class CurrencyLayout extends StatelessWidget {
  const CurrencyLayout({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: CurrencyCardItem(
            title: "XAU/USD",
            valueCurrecy: "4345",
            imgPath: "assets/icons/ic_gold.png",
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: CurrencyCardItem(
            title: "THB/USD",
            valueCurrecy: "32.54",
            imgPath: "assets/icons/ic_thailand.png",
          ),
        ),
      ],
    );
  }
}
