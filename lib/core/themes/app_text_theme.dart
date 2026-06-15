import 'package:flutter/material.dart';
import 'package:raiseit/core/themes/app_text_styles.dart';

class AppTextTheme {
  AppTextTheme._();

  /// Pass colorScheme to wire text colors automatically.
  /// Usage: AppTextTheme.of(context.colorScheme)
  static TextTheme of(ColorScheme colorScheme) => TextTheme(
        headlineLarge: AppTextStyles.heading1,
        headlineMedium: AppTextStyles.heading2,
        headlineSmall: AppTextStyles.heading2,
        titleLarge: AppTextStyles.heading2,
        titleMedium: AppTextStyles.body1,
        titleSmall: AppTextStyles.body2,
        bodyLarge: AppTextStyles.body1,
        bodyMedium: AppTextStyles.body2,
        labelLarge: AppTextStyles.button,
        labelMedium: AppTextStyles.body2,
      );
}
