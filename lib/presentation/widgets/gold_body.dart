import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gold_price_today/core/utils/converter.dart';
import 'package:gold_price_today/data/models/currency_convert_model.dart';
import 'package:gold_price_today/data/models/gold_price_model.dart';
import 'package:gold_price_today/data/models/gold_spot_model.dart';
import 'package:gold_price_today/presentation/provider/gold_provider.dart';
import 'package:gold_price_today/presentation/widgets/admob_banner_item.dart';
import 'package:gold_price_today/presentation/widgets/currency_card_item.dart';
import 'package:gold_price_today/presentation/widgets/gold_card_item.dart';
import 'package:gold_price_today/presentation/widgets/gold_date.dart';
import 'package:gold_price_today/presentation/widgets/gold_graph_card.dart';

class GoldBody extends ConsumerWidget {
  const GoldBody({super.key, required this.goldLastPrice});

  final GoldPriceModel goldLastPrice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyProvider = ref.watch(currencyDataProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GoldDate(goldPriceLast: goldLastPrice),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  GoldCardItem(
                    goldPrice: goldLastPrice,
                    title: "ทองรูปพรรณ",
                    isGoldBar: false,
                  ),
                  SizedBox(width: 12),
                  GoldCardItem(
                    goldPrice: goldLastPrice,
                    title: "ทองคำแท่ง",
                    isGoldBar: true,
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            const AdMobBannerItem(),
            SizedBox(height: 12),
            currencyProvider.when(
              data: (currentItem) => CurrencyLayout(
                goldSpotModel: currentItem.goldSpotModel,
                currencyConvertModel: currentItem.currencyConvertModel,
              ),
              error: (err, st) => Center(child: Text('เกิดข้อผิดพลาด : $err')),
              loading: () => Center(child: CircularProgressIndicator()),
            ),
            SizedBox(height: 12),
            GoldGraphCard(),
          ],
        ),
      ),
    );
  }
}

class CurrencyLayout extends StatelessWidget {
  const CurrencyLayout({
    super.key,
    required this.goldSpotModel,
    required this.currencyConvertModel,
  });

  final GoldSpotModel goldSpotModel;
  final CurrencyConvertModel currencyConvertModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: CurrencyCardItem(
            title: "XAU/USD",
            valueCurrecy: goldSpotModel.rate.convertToStringWithComma(),
            imgPath: "assets/icons/ic_gold.png",
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: CurrencyCardItem(
            title: "THB/USD",
            valueCurrecy: currencyConvertModel.covertAmount
                .convertToStringWithComma(),
            imgPath: "assets/icons/ic_thailand.png",
          ),
        ),
      ],
    );
  }
}
