import 'package:flutter/material.dart';

class GoldDate extends StatelessWidget {
  const GoldDate({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "18 พฤษภาคม 2565",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              Text(
                'เวลา 16:37 น.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          );
  }
}
