import 'package:flutter/material.dart';

class NewSessionButton extends StatelessWidget {
  final bool isDisabled;

  const NewSessionButton({super.key, required this.isDisabled});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? 0.45 : 1.0,
      child: SizedBox(
        width: double.infinity,
        child: TextButton(
          onPressed: isDisabled ? null : () {},
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFFF5F3FF),
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            isDisabled ? '+ New session (active ongoing)' : '+ New session',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Color(0xFF6C5CE7),
            ),
          ),
        ),
      ),
    );
  }
}