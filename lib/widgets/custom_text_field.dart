import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String label;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final bool obscured;
  final String? Function(String?) validator;
  const CustomTextField({
    super.key,
    required this.controller,
    required this.formKey,
    required this.label,
    this.obscured = false,
    required this.prefixIcon,
    this.suffixIcon,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscured,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(suffixIcon),
        hintText: label,
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
