// lib/core/presentation/base_screen.dart
import 'package:flutter/material.dart';

abstract class BaseScreen extends StatelessWidget {
  const BaseScreen({super.key});

  Widget buildScreen(
    BuildContext context,
    ColorScheme colorScheme,
    TextTheme textTheme,
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return buildScreen(context, colorScheme, textTheme);
  }
}