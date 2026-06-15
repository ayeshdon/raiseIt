import 'package:flutter/material.dart';
import 'package:raiseit/core/themes/app_colors.dart';
import 'package:raiseit/core/themes/app_text_theme.dart';

extension ThemeX on BuildContext {
  TextTheme get textTheme => AppTextTheme.of(colorScheme);
  ColorScheme get colorScheme =>
      Theme.of(this).brightness == Brightness.dark
          ? AppColors.darkColorScheme
          : AppColors.lightColorScheme;

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  CustomColors get customColors =>
      Theme.of(this).brightness == Brightness.dark
          ? AppColors.customDark
          : AppColors.customLight;
}