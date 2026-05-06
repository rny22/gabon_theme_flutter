import 'package:flutter/material.dart';

import '../../foundation/tokens/colors.dart';

/// Variante de motif inspirée du tressage.
/// Plus douce que le chevron, utile pour futures variantes.
class BraidPatternPainter extends CustomPainter {
  final double opacity;

  const BraidPatternPainter({
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = GabonColors.earth.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const spacing = 44.0;

    for (double y = 0; y < size.height + spacing; y += spacing) {
      for (double x = -spacing; x < size.width + spacing; x += spacing) {
        final path = Path()
          ..moveTo(x, y)
          ..quadraticBezierTo(x + 12, y - 10, x + 22, y)
          ..quadraticBezierTo(x + 32, y + 10, x + 44, y);

        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant BraidPatternPainter oldDelegate) {
    return oldDelegate.opacity != opacity;
  }
}