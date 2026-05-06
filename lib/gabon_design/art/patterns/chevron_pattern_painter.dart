import 'package:flutter/material.dart';

import '../../foundation/tokens/colors.dart';

/// Motif géométrique léger inspiré des chevrons / tressages.
///
/// Il doit rester discret.
/// Le but n’est pas de saturer l’UI.
class ChevronPatternPainter extends CustomPainter {
  final double opacity;

  const ChevronPatternPainter({
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = GabonColors.gold.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    const spacing = 38.0;

    for (double y = -size.height; y < size.height; y += spacing) {
      for (double x = -size.width; x < size.width; x += spacing) {
        final path = Path()
          ..moveTo(x, y + 18)
          ..lineTo(x + 18, y)
          ..lineTo(x + 36, y + 18);

        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant ChevronPatternPainter oldDelegate) {
    return oldDelegate.opacity != opacity;
  }
}