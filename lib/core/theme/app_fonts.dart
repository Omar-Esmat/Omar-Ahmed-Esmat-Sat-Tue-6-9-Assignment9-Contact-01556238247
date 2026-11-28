import 'package:contact/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

TextStyle goldBold20({Color? color, double? size, FontWeight? weight}) {
  return TextStyle(
    fontFamily: "Inter",
    color: color ?? AppColors.gold,
    fontWeight: weight ?? .bold,
    fontSize: size ?? 20,
  );
}

TextStyle goldBold16({Color? color, double? size, FontWeight? weight}) {
  return TextStyle(
    fontFamily: "Inter",
    color: color ?? AppColors.gold,
    fontWeight: weight ?? .bold,
    fontSize: size ?? 16,
  );
}

TextStyle goldMedium10({Color? color, double? size, FontWeight? weight}) {
  return TextStyle(
    fontFamily: "Inter",
    color: color ?? AppColors.gold,
    fontWeight: weight ?? FontWeight(400),
    fontSize: size ?? 10,
  );
}

TextStyle blueMedium14({Color? color, double? size, FontWeight? weight}) {
  return TextStyle(
    fontFamily: "Inter",
    color: color ?? AppColors.darkBlue,
    fontWeight: weight ?? FontWeight(400),
    fontSize: size ?? 14,
  );
}
