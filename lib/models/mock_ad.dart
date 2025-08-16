class MockAd {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String type; // 'banner' | 'interstitial'

  MockAd({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.type,
  });
}
