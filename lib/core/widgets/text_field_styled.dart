import 'package:contact/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TextFieldStyled extends StatelessWidget {
  const TextFieldStyled({
    super.key,
    required this.hint,
    required this.controller,
    this.validator,
  });
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColors.gold,
      decoration: InputDecoration(
        fillColor: AppColors.darkBlue,
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.lihtBlue, fontSize: 16),
        contentPadding: EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 1, color: AppColors.gold),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 1, color: AppColors.gold),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 1, color: AppColors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(width: 1, color: AppColors.red),
        ),
      ),
      style: TextStyle(
        color: AppColors.lihtBlue,
        fontSize: 16,
        fontWeight: .normal,
      ),
      controller: controller,
      validator: validator,
    );
  }
}
