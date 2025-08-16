import 'package:banner_app/models/mock_ad.dart';
import 'package:flutter/material.dart';


class AdBannerWidget extends StatelessWidget {
  final MockAd ad;
  final VoidCallback onLearnMore;
  const AdBannerWidget({super.key, required this.ad, required this.onLearnMore});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Card(
        child: Column(
          children: [
            Image.network(ad.imageUrl, fit: BoxFit.cover),
            ListTile(
              title: Text(ad.title),
              subtitle: Text(ad.description),
              trailing: TextButton(onPressed: onLearnMore, child: const Text("Learn More")),
            ),
          ],
        ),
      ),
    );
  }
}
