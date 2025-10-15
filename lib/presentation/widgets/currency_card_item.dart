import 'package:flutter/material.dart';

class CurrencyCardItem extends StatelessWidget {
  const CurrencyCardItem({super.key, required this.title, required this.valueCurrecy, required this.imgPath});

  final String title;
  final String valueCurrecy;
  final String imgPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Image.asset(imgPath),
              ),

              SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 14)),
            ],
          ),
          Text(valueCurrecy, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
