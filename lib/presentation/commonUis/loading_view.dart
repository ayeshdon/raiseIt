import 'package:flutter/material.dart';
import 'package:raiseit/core/extension/them_extension.dart';
import 'package:raiseit/core/utils/context_l10n.dart';

class LoadingView extends StatelessWidget {
  final String? message;

  const LoadingView({this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: context.colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            message ?? context.l10n.loading,
            style: context.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}