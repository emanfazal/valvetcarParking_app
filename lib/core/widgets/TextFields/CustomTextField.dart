import 'package:flutter/material.dart';

import '../../AppTheme/text_styles.dart';
import '../../utils/Helpers/responsive_helpers.dart';


class CustomTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool obscure;
  final Widget? suffixIcon;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.obscure = false,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,  // Default to text, can be overridden for phone number input
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType, // Set the keyboard type (phone number or text)
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hint,
          hintStyle: AppTextStyles.hintTextStyle,
          contentPadding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.getResponsiveWidth(context, 20), // Adjust horizontal padding based on screen size
            vertical: ResponsiveHelper.getResponsiveHeight(context, 18), // Adjust vertical padding
          ),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
