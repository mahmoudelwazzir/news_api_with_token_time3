import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/widgets/category_item.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Row(
            children: [
              Expanded(child: CategoryItem(label: 'Sports')),
              const SizedBox(width: 5),
              Expanded(child: CategoryItem(label: 'Politics')),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              Expanded(child: CategoryItem(label: 'Science')),
              const SizedBox(width: 5),
              Expanded(child: CategoryItem(label: 'Business')),
            ],
          ),
        ],
      ),
    );
  }
}
