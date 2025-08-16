import 'package:banner_app/models/mock_ad.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AdController {
  final SharedPreferences prefs;
  final int cooldownSeconds;

  AdController(this.prefs, {this.cooldownSeconds = 90});

  final List<MockAd> _bannerAds = [
    MockAd(
      id: 'b1',
      title: 'Super Sneakers',
      description: 'Run faster. Jump higher. Mock offer inside!',
      imageUrl: 'https://picsum.photos/seed/banner1/800/400',
      type: 'banner',
    ),
    MockAd(
      id: 'b2',
      title: 'Bean Bliss Coffee',
      description: 'Wake up happy. Fresh roasted vibes only.',
      imageUrl: 'https://picsum.photos/seed/banner2/800/400',
      type: 'banner',
    ),
  ];

  final List<MockAd> _interstitialAds = [
    MockAd(
      id: 'i1',
      title: 'Mega Sale Weekend',
      description: 'Up to 70% off (mock)! Don’t miss out.',
      imageUrl: 'https://picsum.photos/seed/interstitial1/1200/800',
      type: 'interstitial',
    ),
    MockAd(
      id: 'i2',
      title: 'Learn Flutter Fast',
      description: 'Courses from zero to hero. (mock)',
      imageUrl: 'https://picsum.photos/seed/interstitial2/1200/800',
      type: 'interstitial',
    ),
  ];

  List<MockAd> get bannerAds => List.unmodifiable(_bannerAds);
  List<MockAd> get interstitialAds => List.unmodifiable(_interstitialAds);

  // -------- persistence keys --------
  static String _keyCount(String id) => 'ad_count_$id';
  static String _keyLastShown(String id) => 'ad_last_shown_$id';

  Future<void> _recordImpression(MockAd ad) async {
    final count = prefs.getInt(_keyCount(ad.id)) ?? 0;
    await prefs.setInt(_keyCount(ad.id), count + 1);
    await prefs.setInt(_keyLastShown(ad.id), DateTime.now().millisecondsSinceEpoch);
  }

  bool _isCooledDown(String adId) {
    final last = prefs.getInt(_keyLastShown(adId));
    if (last == null) return true;
    final since = DateTime.now().millisecondsSinceEpoch - last;
    return since > cooldownSeconds * 1000;
  }

  MockAd? nextBanner() {
    for (final ad in _bannerAds) {
      if (_isCooledDown(ad.id)) {
        _recordImpression(ad);
        return ad;
      }
    }
    return null;
  }

  MockAd? nextInterstitial() {
    for (final ad in _interstitialAds) {
      if (_isCooledDown(ad.id)) {
        _recordImpression(ad);
        return ad;
      }
    }
    return null;
  }

  int impressionsFor(String adId) => prefs.getInt(_keyCount(adId)) ?? 0;
}
