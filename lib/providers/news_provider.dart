import 'package:flutter/foundation.dart';
import 'package:news_api_with_token_time3/models/news_model.dart';
import 'package:news_api_with_token_time3/services/news_service.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;
  NewsModel? searchModel;

  Future<void> getNewsProvider({required String category}) async {
    newsModel = null;
    notifyListeners();
    newsModel = await NewsService.fetchData(category: category);
    notifyListeners();
  }

  Future<void> searchNewsProvider({
    required String category,
    required String search,
  }) async {
    searchModel = await NewsService.searchData(
      category: category,
      search: search,
    );
    notifyListeners();
  }
}
