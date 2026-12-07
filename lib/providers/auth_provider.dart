import 'package:flutter/cupertino.dart';
import 'package:news_api_with_token_time3/models/auth_model.dart';
import 'package:news_api_with_token_time3/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<void> registrationDataProvider({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    authModel = await AuthService.registrationData(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    notifyListeners();
  }

  Future<void> loginDataProvider({
    required String email,
    required String password,
  }) async {
    authModel = await AuthService.loginData(email: email, password: password);
    notifyListeners();
  }
}
