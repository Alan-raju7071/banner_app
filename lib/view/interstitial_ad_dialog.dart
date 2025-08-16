import 'package:banner_app/models/mock_ad.dart';
import 'package:flutter/material.dart';


class InterstitialAdDialog extends StatelessWidget {
  final MockAd ad;
  const InterstitialAdDialog({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(ad.imageUrl, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(ad.title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(ad.description),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("Close"),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
