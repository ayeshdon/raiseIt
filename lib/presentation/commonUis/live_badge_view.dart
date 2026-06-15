import 'package:flutter/cupertino.dart';
import 'package:raiseit/core/extension/them_extension.dart';

class LiveBadge extends StatelessWidget {
  final Color? backgroundColor;
  final Color? dotColor;
  final Color? textColor;
  final String label;

  const LiveBadge({
    super.key,
    this.backgroundColor,
    this.dotColor,
    this.textColor,
    this.label = 'Live now',
  });

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? context.colorScheme.secondaryContainer;
    final dot = dotColor ?? context.colorScheme.secondary;
    final fg = textColor ?? context.colorScheme.onSecondaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: dot, // Color(0xFF1D9E75),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: fg, //Color(0xFF0F6E56),
            ),
          ),
        ],
      ),
    );
  }
}
