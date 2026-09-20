import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdMobBannerItem extends StatefulWidget {
  const AdMobBannerItem({super.key});
  final String ADMOB_ANDROID_BANNER_ID = 'ca-app-pub-1787292132881960/8890227859'; //ca-app-pub-3940256099942544/9214589741 Test Ad Unit ID

  @override
  State<AdMobBannerItem> createState() => _AdMobBannerItemState();
}

class _AdMobBannerItemState extends State<AdMobBannerItem> {
  BannerAd? _bannerAd;
  bool _isLoading = false;
  int? _loadedWidth;


  String get _adUnitId {
    /*if (defaultTargetPlatform == TargetPlatform.android) {
      return const String.fromEnvironment('ADMOB_ANDROID_BANNER_ID');
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return const String.fromEnvironment('ADMOB_IOS_BANNER_ID');
    }*/
    return widget.ADMOB_ANDROID_BANNER_ID;
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Future<void> _loadBanner(int width) async {
    if (_adUnitId.isEmpty ||
        width <= 0 ||
        _isLoading ||
        _loadedWidth == width) {
      return;
    }

    _isLoading = true;
    final adSize =
        await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(width);
    if (!mounted || adSize == null) {
      _isLoading = false;
      return;
    }

    final banner = BannerAd(
      adUnitId: _adUnitId,
      size: adSize,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted) {
            ad.dispose();
            return;
          }
          setState(() {
            _bannerAd = ad as BannerAd;
            _isLoading = false;
            _loadedWidth = width;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          if (mounted) {
            setState(() => _isLoading = false);
          }
        },
      ),
    );
    await banner.load();
  }

  @override
  Widget build(BuildContext context) {
    if (_adUnitId.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.truncate();
        WidgetsBinding.instance.addPostFrameCallback((_) => _loadBanner(width));
        final banner = _bannerAd;
        if (banner == null) {
          return const SizedBox.shrink();
        }
        return SizedBox(
          width: banner.size.width.toDouble(),
          height: banner.size.height.toDouble(),
          child: AdWidget(ad: banner),
        );
      },
    );
  }
}
