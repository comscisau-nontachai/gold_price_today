import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gold_price_today/core/constants/app_constants.dart';
import 'package:gold_price_today/presentation/provider/gold_provider.dart';
import 'package:gold_price_today/presentation/widgets/gold_body.dart';
import 'package:gold_price_today/presentation/widgets/loading_background.dart';

class GoldScreen extends ConsumerStatefulWidget {
  const GoldScreen({super.key});

  @override
  ConsumerState<GoldScreen> createState() => _GoldScreenState();
}

class _GoldScreenState extends ConsumerState<GoldScreen> {
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(goldPriceLastedProvider, (previouse, next) {
      setState(() {
        isLoading = next.isLoading;
      });
    });

    final goldPriceLast = ref.watch(goldPriceLastedProvider);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: buildAppbar(),
      body: goldPriceLast.when(
        data: (gold) => LoadingBackground(
          isLoading: isLoading,
          child: GoldBody(goldLastPrice: gold),
        ),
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
        //IconButton(onPressed: () {}, icon: SvgPicture.asset("assets/icons/notification.svg"))
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(50),
            ),
            child: IconButton(
              onPressed: () {
                ref.refresh(goldPriceLastedProvider);
              },
              icon: Image.asset("assets/icons/ic_refresh.png"),
            ),
          ),
        ),
      ],
    );
  }
}
