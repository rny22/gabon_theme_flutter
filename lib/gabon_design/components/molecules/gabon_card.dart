import 'package:flutter/material.dart';
import '../../foundation/tokens/spacing.dart';
import '../../foundation/tokens/radius.dart';

class GabonCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  const GabonCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(GabonSpacing.s16),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Card(
      child: Padding(
        padding: padding,
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        borderRadius: BorderRadius.circular(GabonRadius.r24),
        onTap: onTap,
        child: card,
      );
    }

    return card;
  }
}