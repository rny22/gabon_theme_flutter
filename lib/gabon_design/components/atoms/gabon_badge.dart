import 'package:flutter/material.dart';
import '../../foundation/tokens/spacing.dart';

class GabonBadge extends StatelessWidget {
  final String label;
  final Color color;

  const GabonBadge({
    super.key,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GabonSpacing.s8,
        vertical: GabonSpacing.s4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}