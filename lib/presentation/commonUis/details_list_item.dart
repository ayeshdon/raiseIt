import 'package:flutter/material.dart';

class DetailsListItem extends StatelessWidget {
  final String title;
  final String description;

  const DetailsListItem({super.key,  required this.title, required this.description});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFF0EEFF)),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111111),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFFBBBBBB),
                  ),
                ),
              ],
            ),
            const Text(
              '›',
              style: TextStyle(fontSize: 18, color: Color(0xFFDDDDDD)),
            ),
          ],
        ),
      ),
    );
  }
}