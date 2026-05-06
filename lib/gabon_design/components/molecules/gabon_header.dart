import 'package:flutter/material.dart';
import '../../foundation/tokens/spacing.dart';

class GabonHeader extends StatelessWidget {
  final String title;
  final Widget? action;

  const GabonHeader({
    super.key,
    required this.title,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: GabonSpacing.s16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: textTheme.headlineMedium,
          ),
          if (action != null) action!,
        ],
      ),
    );
  }
}