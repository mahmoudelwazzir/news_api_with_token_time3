import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/models/news_model.dart';
import 'package:news_api_with_token_time3/views/details_page.dart';

// ignore: must_be_immutable
class NewsItems extends StatelessWidget {
  Articles model;
  NewsItems({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsPage(model: model)),
        );
      },
      child: Card(
        child: Column(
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
      ),
    );
  }
}
