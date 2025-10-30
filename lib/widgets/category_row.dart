import 'package:flutter/material.dart';

class CategoryRow extends StatelessWidget {
  final String title;
  final String subtitle;

  const CategoryRow(this.title, this.subtitle, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            subtitle,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}