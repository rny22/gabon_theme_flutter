import 'package:flutter/material.dart';

import '../../foundation/tokens/colors.dart';
import '../../foundation/tokens/radius.dart';
import '../../foundation/tokens/spacing.dart';

class GabonStatChip extends StatelessWidget {
  final String label;
  final String value;

  const GabonStatChip({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GabonSpacing.s12),
      decoration: BoxDecoration(
        color: GabonColors.forest.withValues(alpha: 0.06),
        borderRadius: GabonRadius.br(GabonRadius.r16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: GabonSpacing.s4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}