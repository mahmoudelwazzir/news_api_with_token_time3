import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/models/news_model.dart';

// ignore: must_be_immutable
class DetailsPage extends StatelessWidget {
  Articles model;
  DetailsPage({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.network(
            model.urlToImage,
            fit: BoxFit.contain,
            width: 600,
            height: 200,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.broken_image);
            },
          ),
          const SizedBox(height: 5),
          Text(model.title),
          const SizedBox(height: 5),
          Text(model.description),
        ],
      ),
    );
  }
}
