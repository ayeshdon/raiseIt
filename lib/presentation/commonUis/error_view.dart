import 'package:flutter/material.dart';
import 'package:raiseit/core/extension/them_extension.dart';
import 'package:raiseit/core/utils/context_l10n.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onTap;

  const ErrorView({required this.message, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: context.colorScheme.error, size: 40),
          const SizedBox(height: 10),
          Text(message,
              style: TextStyle(
                  color: context.colorScheme.onSurfaceVariant, fontSize: 13)),
          const SizedBox(height: 14),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colorScheme.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => onTap,
            child: Text(
              context.l10n.retry,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Colors.white),
            ),
          )
        ],
      ),
    );
  }
}
