import 'package:flutter/material.dart';
import '../../foundation/tokens/spacing.dart';

class GabonStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const GabonStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(GabonSpacing.s16),
        child: Row(
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: GabonSpacing.s16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.bodyMedium),
                const SizedBox(height: 4),
                Text(value, style: textTheme.titleLarge),
              ],
            ),
          ],
        ),
      ),
    );
  }
}