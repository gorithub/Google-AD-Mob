import 'package:flutter/material.dart';
import 'package:flutter_ad_mob/helper.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // for banner ad
BannerAd? _bannerAd;
InterstitialAd? _interstitialAd;
RewardedAd? _rewardedAd;
 
void _loadBannerAd() {
  BannerAd(
    size: AdSize.banner,
    adUnitId: AdHelper.bannerAdUnitId,
    listener: BannerAdListener(
      onAdLoaded: (ad) {
        setState(() {
          _bannerAd = ad as BannerAd;
        });
      },
      onAdFailedToLoad: (ad, error) {
        print("Failed to load banner ad: ${error.message}");
        ad.dispose();
        // Retry loading after a delay
        Future.delayed(const Duration(seconds: 5), () => _loadBannerAd());
      },
    ),
    request: AdRequest(),
  ).load();
}
 void _loadinterstitialAd() {
    InterstitialAd.load(
      adUnitId: AdHelper.interstitialAdUnitId,
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              _loadinterstitialAd();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              _loadinterstitialAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          print("Failed to load ad:${error.message}");
          // Retry loading after a delay
          Future.delayed(const Duration(seconds: 10), () => _loadinterstitialAd());
        },
      ),
      request: AdRequest(),
    );
  }
  void _loadRewardedAd() {
   RewardedAd.load(
     adUnitId: AdHelper.rewardedAdUnitId,
     rewardedAdLoadCallback: RewardedAdLoadCallback(
       onAdLoaded: (ad) {
         _rewardedAd = ad;
         ad.fullScreenContentCallback = FullScreenContentCallback(
           onAdDismissedFullScreenContent: (ad) {
             ad.dispose();
             _loadRewardedAd();
           },
           onAdFailedToShowFullScreenContent: (ad, error) {
             ad.dispose();
             _loadRewardedAd();
           },
         );
       },
       onAdFailedToLoad: (error) {
         print("Failed to load ad:${error.message}");
         // Retry loading after a delay
         Future.delayed(const Duration(seconds: 10), () => _loadRewardedAd());
       },
     ),
     request: AdRequest(),
   );
 }
@override
void initState() {
  _loadBannerAd();
  _loadinterstitialAd();
  _loadRewardedAd();
  super.initState();
}

@override
void dispose() {
  _bannerAd?.dispose();
  _interstitialAd?.dispose();
  _rewardedAd?.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Google AdMob"),
    ),
    body: Column(
      children: [
        Center(
          child: _bannerAd != null
              ? SizedBox(
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                )
              : const CircularProgressIndicator(),
        ),
        Center(
          child: ElevatedButton(
            onPressed: () {
              if (_rewardedAd != null) {
                _rewardedAd!.show(
                  onUserEarnedReward: (ad, reward) {
                    print(
                      "User earned reward : ${reward.amount} ${reward.type}",
                    );
                  },
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Rewarded Ad is not loaded yet.")),
                );
              }
            },
            child: const Text("Watch ad for Reward"),
          ),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        if (_interstitialAd != null) {
          _interstitialAd!.show();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Interstitial Ad is not loaded yet.")),
          );
        }
      },
      child: const Icon(Icons.add),
    ),
  );
}
}