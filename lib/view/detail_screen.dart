import 'package:banner_app/models/content_item.dart';
import 'package:flutter/material.dart';


class DetailScreen extends StatelessWidget {
  final ContentItem item;
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(item.subtitle),
      ),
    );
  }
}
