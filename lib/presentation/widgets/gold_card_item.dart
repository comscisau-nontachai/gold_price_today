import 'package:flutter/material.dart';
import 'package:gold_price_today/core/utils/converter.dart';
import 'package:gold_price_today/data/models/gold_price_model.dart';

class GoldCardItem extends StatefulWidget {
  const GoldCardItem({
    super.key,
    required this.goldPrice,
    required this.title,
    required this.isGoldBar,
  });

  final GoldPriceModel goldPrice;
  final String title;
  final bool isGoldBar;
  

  @override
  State<GoldCardItem> createState() => _GoldCardItemState();
}

class _GoldCardItemState extends State<GoldCardItem> {

  @override
  Widget build(BuildContext context) {

    final String imgIconPath = (widget.isGoldBar) ? "assets/icons/ic_gold.png" : "assets/icons/ic_gold_chain.png";

    return Container(
      width: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              //buildPriceUpdateToday(true,1550),
              buildCardIcon(imgIconPath),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    'รับซื้อ (บาท)',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '฿${widget.isGoldBar ? widget.goldPrice.sellBar : widget.goldPrice.sell}',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ขายออก (บาท)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              // const Text(
              //   'ครั้งที่ 25',
              //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500 ),
              // ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '฿${widget.isGoldBar ? widget.goldPrice.buyBar : widget.goldPrice.buy}',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              //buildPriceUpdateToday(false , 123 , isUpdateCount: true)
            ],
          ),
        ],
      ),
    );
  }

  Widget buildPriceUpdateToday(bool isPlus, int value, {bool isUpdateCount = false}) {
    Color changePriceColor = isPlus ? Colors.green : Colors.red;

    return Container(
      decoration: BoxDecoration(
        color: changePriceColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 4, right: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isPlus ? Icons.arrow_drop_up : Icons.arrow_drop_down,
              color: changePriceColor,
              size: isUpdateCount ? 48 : 24,
            ),
            Text(
              value.convertToStringWithComma(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: changePriceColor,
                fontSize: isUpdateCount ? 26 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCardIcon(String imgPath) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Image.asset(imgPath),
      ),
    );
  }
}
