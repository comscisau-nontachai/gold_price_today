import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gold_price_today/core/constants/app_constants.dart';
import 'package:gold_price_today/presentation/provider/gold_provider.dart';
import 'package:gold_price_today/presentation/widgets/gold_body.dart';
import 'package:gold_price_today/presentation/widgets/loading_background.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class GoldScreen extends ConsumerStatefulWidget {
  const GoldScreen({super.key});

  @override
  ConsumerState<GoldScreen> createState() => _GoldScreenState();
}

class _GoldScreenState extends ConsumerState<GoldScreen> {
  bool isLoading = false;

  // Provider that initializes the Mobile Ads SDK
  final adInitializationProvider = FutureProvider<InitializationStatus>((ref) async {
    return await MobileAds.instance.initialize();
  });

  @override
  void initState() {
    super.initState();
    _startAppFlow();
  }

  Future<void> _startAppFlow() async {
    // 1. Minimum delay for logo visibility
    final minSplashDuration = Future.delayed(const Duration(seconds: 2));

    // 2. Fetch/await the Riverpod ad provider in the background
    // .catchError ensures app navigation won't break if ad network initialization fails
    final adsInit = ref.read(adInitializationProvider.future).catchError((_) {});

    // Wait for both minimum splash display time and ad setup
    await Future.wait([minSplashDuration, adsInit]);

    if (!mounted) return;

    // 3. Navigate to Main Screen
    // Navigator.of(context).pushReplacement(
    //   MaterialPageRoute(builder: (context) => const GoldScreen()),
    // );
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
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.6),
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
