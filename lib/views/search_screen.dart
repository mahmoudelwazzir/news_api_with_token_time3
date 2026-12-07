import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/providers/news_provider.dart';
import 'package:news_api_with_token_time3/widgets/news_items.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class SearchScreen extends StatelessWidget {
  final String category;
  TextEditingController searchController = TextEditingController();

  SearchScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SearchBar(
            controller: searchController,
            onChanged: (value) {
              context.read<NewsProvider>().searchNewsProvider(
                category: category,
                search: searchController.text,
              );
            },
            leading: Icon(Icons.search),
            hintText: 'search..',
          ),
          SizedBox(height: 20),
          Expanded(
            child: Consumer<NewsProvider>(
              builder: (context, value, child) {
                var data = value.searchModel?.articles;
                if (data == null) {
                  return Text('no news');
                }
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return NewsItems(model: data[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
