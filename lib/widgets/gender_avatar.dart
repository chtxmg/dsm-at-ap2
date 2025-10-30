import 'package:flutter/material.dart';

class GenderAvatar extends StatelessWidget {
  final String label;
  final bool selected;
  final IconData icon;
  final VoidCallback onTap;

  const GenderAvatar({
    super.key,
    required this.label,
    required this.selected,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor:
                selected ? cs.primary : cs.surfaceContainerHighest,
            child:
                Icon(icon, size: 36, color: selected ? cs.onPrimary : cs.onSurface),
          ),
          const SizedBox(height: 8),
          Opacity(
            opacity: selected ? 1 : 0.5,
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}