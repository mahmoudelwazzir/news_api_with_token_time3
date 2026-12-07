import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/providers/news_provider.dart';
import 'package:news_api_with_token_time3/views/search_screen.dart';
import 'package:news_api_with_token_time3/widgets/news_items.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  final String category;
  const HomePage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen(category: category,)),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, value, child) {
          var data = value.newsModel?.articles;
          if (data == null) {
            value.getNewsProvider(category: category);
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return NewsItems(model: data[index]);
            },
          );
        },
      ),
    );
  }
}
