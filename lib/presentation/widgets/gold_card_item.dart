
import 'package:flutter/material.dart';
import 'package:gold_price_today/core/utils/converter.dart';

class GoldCardItem extends StatefulWidget {
  const GoldCardItem({super.key});

  @override
  State<GoldCardItem> createState() => _GoldCardItemState();
}

class _GoldCardItemState extends State<GoldCardItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 5,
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
              Expanded(child: Text('ทองรูปพรรณ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),),
              buildPriceUpdateToday(true,1550),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Image.network(
                  //   'https://upload.wikimedia.org/wikipedia/en/a/a4/Flag_of_the_United_States.svg',
                  //   width: 20,
                  //   height: 20,
                  //   fit: BoxFit.cover,
                  // ),
                  //const SizedBox(width: 8),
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
              const Text(
                '\฿40,500',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              // Icon(Icons.visibility_outlined, color: Colors.grey[700], size: 28),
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

                  const Text(
                    'ครั้งที่ 25',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500 ),
                  ),
                ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '฿41,500',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              buildPriceUpdateToday(false , 123 , isUpdateCount: true)
            ],
          ),
        ],
      ),
    );
  }

  Widget buildPriceUpdateToday(bool isPlus , int value , {bool isUpdateCount = false}) {
    Color changePriceColor = isPlus ? Colors.green : Colors.red;

    return Container(
      decoration: BoxDecoration(
        color: changePriceColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(50),
      ), 
      child: Padding(
        padding: const EdgeInsets.only(left: 4,right: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isPlus ? Icons.arrow_drop_up : Icons.arrow_drop_down, color: changePriceColor , size: isUpdateCount ? 48 : 24,),
            Text(
              value.convertToStringWithComma(),
              style: TextStyle(fontWeight: FontWeight.bold, color: changePriceColor ,fontSize: isUpdateCount ? 26 : 14),
            ),
          ],
        ),
      ),
    );
  }
}
