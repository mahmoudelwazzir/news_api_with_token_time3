import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/providers/auth_provider.dart';
import 'package:news_api_with_token_time3/providers/news_provider.dart';
import 'package:news_api_with_token_time3/views/sign_up_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider(),),
        ChangeNotifierProvider(create: (context) => NewsProvider(),)
      ],
      child: MaterialApp(
        home: SignUpScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}