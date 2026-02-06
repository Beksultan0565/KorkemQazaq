import 'package:flutter/material.dart';

class PlaceDetailPage extends StatelessWidget {
  final Map<String, String> place;
  const PlaceDetailPage({Key? key, required this.place}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(place["title"]!),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(place["image"]!),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                place["history"]!,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
