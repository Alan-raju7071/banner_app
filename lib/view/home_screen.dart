import 'package:banner_app/controller/ad_controller.dart';
import 'package:banner_app/models/content_item.dart';
import 'package:banner_app/widgets/ad_banner_widget.dart';
import 'package:banner_app/widgets/content_card.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'detail_screen.dart';
import 'interstitial_ad_dialog.dart';


class HomeScreen extends StatefulWidget {
  final SharedPreferences prefs;
  const HomeScreen({super.key, required this.prefs});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late AdController adController;
  late List<ContentItem> content;
  int openedPosts = 0;
  static const int interstitialEvery = 3;
  static const int adFrequency = 4;

  @override
  void initState() {
    super.initState();
    adController = AdController(widget.prefs);
    content = List.generate(
      20,
      (i) => ContentItem(
        id: i,
        title: "Post #${i + 1}",
        subtitle: "This is a description for post ${i + 1}",
        imageUrl: "",
      ),
    );
  }

  void _openPost(ContentItem item) async {
    openedPosts++;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DetailScreen(item: item),
    ));

    if (openedPosts % interstitialEvery == 0) {
      final ad = adController.nextInterstitial();
      if (ad != null && mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => InterstitialAdDialog(ad: ad),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ad Banner App")),
      body: ListView.builder(
        itemCount: content.length + content.length ~/ adFrequency,
        itemBuilder: (context, index) {
          if ((index + 1) % (adFrequency + 1) == 0) {
            final ad = adController.nextBanner();
            if (ad == null) return const SizedBox.shrink();
            return AdBannerWidget(
              ad: ad,
              onLearnMore: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Clicked: ${ad.title}")),
              ),
            );
          }
          final adSlotsBefore = (index + 1) ~/ (adFrequency + 1);
          final item = content[index - adSlotsBefore];
          return ContentCard(item: item, onTap: () => _openPost(item));
        },
      ),
    );
  }
}
