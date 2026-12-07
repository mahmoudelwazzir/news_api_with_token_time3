import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/providers/news_provider.dart';
import 'package:news_api_with_token_time3/views/home_page.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  final String label;
  const CategoryItem({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<NewsProvider>().getNewsProvider(category: label);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomePage(category: label.toLowerCase())),
        );
      },
      child: SizedBox(
        width: 40,
        height: 40,
        child: Card(
          color: Colors.black,
          child: Center(
            child: Text(label, style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
