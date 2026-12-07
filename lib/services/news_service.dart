import 'package:dio/dio.dart';
import 'package:news_api_with_token_time3/models/news_model.dart';

class NewsService {
  static Dio dio = Dio();
  static Future<NewsModel> fetchData({required String category}) async {
    try {
      Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=65c98384477c4caea39e9050c8554127',
      );
      return NewsModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception('Dio error: ${dioError.message}');
    } catch (otherError) {
      throw Exception('Other errors: ${otherError.toString()}');
    }
  }

  static Future<NewsModel> searchData({
    required String category,
    required String search,
  }) async {
    try {
      Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines?apiKey=65c98384477c4caea39e9050c8554127&country=us&category=$category&q=$search',
      );
      return NewsModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception('Dio error: ${dioError.message}');
    } catch (otherError) {
      throw Exception('Other errors: ${otherError.toString()}');
    }
  }
}
