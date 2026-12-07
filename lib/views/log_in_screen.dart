import 'package:flutter/material.dart';
import 'package:news_api_with_token_time3/providers/auth_provider.dart';
import 'package:news_api_with_token_time3/views/category_screen.dart';
import 'package:news_api_with_token_time3/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class LogInScreen extends StatelessWidget {
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    var providerObject = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Register',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 38,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Register your account to login',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 15),
                //email
                CustomTextField(
                  controller: emailController,
                  formKey: formKey,
                  label: 'Email',
                  prefixIcon: Icons.email,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                //password
                CustomTextField(
                  controller: passwordController,
                  formKey: formKey,
                  label: 'Password',
                  prefixIcon: Icons.lock,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'The password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: .infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      providerObject.loginDataProvider(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(providerObject.authModel!.message),
                        ),
                      );
                      if (providerObject.authModel!.status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategoryScreen(),
                          ),
                        );
                      }
                    },
                    child: Text('Sign Up'),
                  ),
                ),
                Center(
                  child: Row(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Already have account',
                        style: TextStyle(color: Colors.black),
                      ),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Placeholder(),
                            ),
                          );
                        },
                        child: Text(
                          'log In',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
