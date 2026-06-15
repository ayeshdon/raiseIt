import 'package:flutter/material.dart';
import 'package:raiseit/core/extension/them_extension.dart';

class AppLabel extends StatelessWidget {
  final String label;
  final Color? color;

  const AppLabel({super.key, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: color ?? context.customColors.lightText,
          letterSpacing: 0.7,
        ),
      ),
    );
  }
}
