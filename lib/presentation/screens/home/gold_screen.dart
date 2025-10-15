import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gold_price_today/core/constants/app_constants.dart';
import 'package:gold_price_today/presentation/provider/gold_provider.dart';
import 'package:gold_price_today/presentation/widgets/gold_body.dart';
import 'package:google_fonts/google_fonts.dart';

class GoldScreen extends ConsumerWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goldPricesAsyn = ref.watch(goldPriceProvider);
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: buildAppbar(),
      body: goldPricesAsyn.when(
        data: (gold) => const GoldBody(),
        error: (err, st) => Center(child: Text('เกิดข้อผิดพลาด : $err')),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
  
    );
  }

  
  AppBar buildAppbar() {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      title: Text('ราคาทองวันนี้'),
      
      actions: [
        IconButton(onPressed: () {}, icon: SvgPicture.asset("assets/icons/notification.svg")),
      ],
    );
  }
}
