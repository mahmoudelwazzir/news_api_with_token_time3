import 'package:dio/dio.dart';
import 'package:news_api_with_token_time3/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static const String baseUrl = 'https://e-shoppingapi.runasp.net/api';

  static Future<AuthModel> registrationData({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        '$baseUrl/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception('Dio error: ${dioError.message}');
    } catch (otherError) {
      throw Exception('Other error: ${otherError.toString()}');
    }
  }

  static Future<AuthModel> loginData({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        '$baseUrl/auth/login',
        data: {'email': email, 'password': password},
      );
      AuthModel model = AuthModel.fromJson(response.data);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      preferences.setString('token', model.data!['token']);
      return model;
    } on DioException catch (dioError) {
      throw Exception('Dio error: ${dioError.message}');
    } catch (otherError) {
      throw Exception('Other error: ${otherError.toString()}');
    }
  }
}
