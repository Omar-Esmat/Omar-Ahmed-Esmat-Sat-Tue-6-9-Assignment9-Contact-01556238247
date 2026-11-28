import 'package:contact/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ElevatedButtonStyled extends StatelessWidget {
  const ElevatedButtonStyled({
    super.key,
    required this.onTap,
    required this.text,
  });
  final void Function()? onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.darkBlue,
        overlayColor: AppColors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        padding: EdgeInsets.all(16),
      ),
      child: Center(
        child: Text(text, style: TextStyle(fontSize: 20, fontWeight: .normal)),
      ),
    );
  }
}
