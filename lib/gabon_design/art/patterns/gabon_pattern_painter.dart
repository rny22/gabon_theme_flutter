import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:gabon_theme_flutter/gabon_design/art/patterns/gabon_art_variants.dart';




abstract class SacredGeometry {
  // ---------------------------------------------------------------------------
  // ENTRY POINT
  // ---------------------------------------------------------------------------

  static void drawVariant({
    required Canvas canvas,
    required Size size,
    required Paint paint,
    required GabonArtVariant variant,
  }) {
    switch (variant) {
      case GabonArtVariant.forestTemple:
        drawForestTemple(canvas, size, paint);
        break;

      case GabonArtVariant.nileCosmic:
        drawNileCosmic(canvas, size, paint);
        break;

      case GabonArtVariant.solarPharaoh:
        drawSolarPharaoh(canvas, size, paint);
        break;

      case GabonArtVariant.pyramidMatrix:
        drawPyramidMatrix(canvas, size, paint);
        break;

      case GabonArtVariant.ankhResonance:
        drawAnkhResonance(canvas, size, paint);
        break;

      case GabonArtVariant.lotusAxis:
        drawLotusAxis(canvas, size, paint);
        break;

      case GabonArtVariant.oracleConstellation:
        drawOracleConstellation(canvas, size, paint);
        break;
    }
  }

  // ---------------------------------------------------------------------------
  // CLASSIC FOUNDATIONS
  // ---------------------------------------------------------------------------

  static void drawGrid(Canvas canvas, Size size, Paint paint,
      {double step = 80}) {
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  static void drawCircles(Canvas canvas, Size size, Paint paint,
      {double radius = 100}) {
    for (double x = 0; x <= size.width; x += radius * 2) {
      for (double y = 0; y <= size.height; y += radius * 2) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  static void drawTriangles(Canvas canvas, Size size, Paint paint,
      {double step = 120}) {
    for (double x = 0; x <= size.width; x += step) {
      for (double y = 0; y <= size.height; y += step) {
        final path = Path()
          ..moveTo(x, y)
          ..lineTo(x + step / 2, y + step)
          ..lineTo(x - step / 2, y + step)
          ..close();

        canvas.drawPath(path, paint);
      }
    }
  }

  // ---------------------------------------------------------------------------
  // HIGH-LEVEL VARIANTS
  // ---------------------------------------------------------------------------

  /// Variante 1 :
  /// temple végétal + symétrie + axes sacrés
  static void drawForestTemple(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);

    drawGrid(canvas, size, paint..strokeWidth = 0.7, step: 72);
    drawDiamondLattice(canvas, size, paint..strokeWidth = 0.8, spacing: 96);
    drawTempleAxis(canvas, size, paint..strokeWidth = 1.2);

    drawRadiantSun(
      canvas,
      center,
      56,
      paint..strokeWidth = 1.4,
      rays: 16,
    );

    drawLotus(
      canvas,
      center.translate(0, 110),
      58,
      paint..strokeWidth = 1.3,
      petals: 8,
    );
  }

  /// Variante 2 :
  /// cercle cosmique + orbites + structure céleste
  static void drawNileCosmic(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);

    drawConcentricCircles(
      canvas,
      center,
      paint..strokeWidth = 1.0,
      count: 6,
      gap: 34,
    );

    drawOrbitalDots(
      canvas,
      center,
      paint..strokeWidth = 1.0,
      orbitCount: 4,
      dotsPerOrbit: 12,
      gap: 46,
    );

    drawCrossAxis(canvas, size, paint..strokeWidth = 0.9);
    drawStarPolygon(
      canvas,
      center,
      120,
      60,
      8,
      paint..strokeWidth = 1.2,
    );
  }

  /// Variante 3 :
  /// disque solaire, rayons, hiérarchie sacrée
  static void drawSolarPharaoh(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height * 0.36);

    drawRadiantSun(
      canvas,
      center,
      72,
      paint..strokeWidth = 1.6,
      rays: 24,
    );

    drawConcentricCircles(
      canvas,
      center,
      paint..strokeWidth = 1.0,
      count: 4,
      gap: 24,
    );

    drawSteppedPyramids(
      canvas,
      size,
      paint..strokeWidth = 1.3,
      baseY: size.height * 0.78,
      pyramidWidth: 180,
      pyramidHeight: 140,
      count: 3,
      spacing: 80,
    );
  }

  /// Variante 4 :
  /// pyramides + trames + symétrie structurelle
  static void drawPyramidMatrix(Canvas canvas, Size size, Paint paint) {
    drawGrid(canvas, size, paint..strokeWidth = 0.55, step: 64);
    drawTriangles(canvas, size, paint..strokeWidth = 0.9, step: 140);
    drawDiamondLattice(canvas, size, paint..strokeWidth = 0.9, spacing: 120);

    drawSteppedPyramids(
      canvas,
      size,
      paint..strokeWidth = 1.4,
      baseY: size.height * 0.82,
      pyramidWidth: 220,
      pyramidHeight: 170,
      count: 2,
      spacing: 120,
    );
  }

  /// Variante 5 :
  /// ankh centrale + résonance vibratoire
  static void drawAnkhResonance(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);

    drawConcentricCircles(
      canvas,
      center,
      paint..strokeWidth = 0.9,
      count: 5,
      gap: 30,
    );

    drawAnkh(
      canvas,
      center,
      180,
      paint..strokeWidth = 1.8,
    );

    drawResonanceLines(
      canvas,
      center,
      size,
      paint..strokeWidth = 0.8,
      count: 10,
      spacing: 22,
    );
  }

  /// Variante 6 :
  /// lotus, élévation, axe vertical sacré
  static void drawLotusAxis(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);

    drawTempleAxis(canvas, size, paint..strokeWidth = 1.0);
    drawLotus(
      canvas,
      center,
      78,
      paint..strokeWidth = 1.5,
      petals: 12,
    );

    drawConcentricCircles(
      canvas,
      center,
      paint..strokeWidth = 0.8,
      count: 3,
      gap: 42,
    );

    drawVerticalEnergyNodes(
      canvas,
      size,
      paint..strokeWidth = 1.1,
      nodeRadius: 8,
      nodeCount: 7,
    );
  }

  /// Variante 7 :
  /// constellation, oracle, lecture symbolique du ciel
  static void drawOracleConstellation(Canvas canvas, Size size, Paint paint) {
    final points = _buildConstellationPoints(size);

    drawCrossAxis(canvas, size, paint..strokeWidth = 0.75);
    drawConstellationNetwork(canvas, points, paint..strokeWidth = 1.0);
    drawSacredNodes(canvas, points, paint..strokeWidth = 1.0, radius: 4);
    drawStarPolygon(
      canvas,
      Offset(size.width / 2, size.height / 2),
      132,
      64,
      12,
      paint..strokeWidth = 1.1,
    );
  }

  // ---------------------------------------------------------------------------
  // SACRED MOTIFS
  // ---------------------------------------------------------------------------

  static void drawTempleAxis(Canvas canvas, Size size, Paint paint) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    canvas.drawLine(
      Offset(centerX, 0),
      Offset(centerX, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(0, centerY),
      Offset(size.width, centerY),
      paint,
    );

    canvas.drawLine(
      Offset(centerX - 120, 0),
      Offset(centerX - 120, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(centerX + 120, 0),
      Offset(centerX + 120, size.height),
      paint,
    );
  }

  static void drawCrossAxis(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      paint,
    );
  }

  static void drawConcentricCircles(
    Canvas canvas,
    Offset center,
    Paint paint, {
    required int count,
    required double gap,
  }) {
    for (int i = 1; i <= count; i++) {
      canvas.drawCircle(center, i * gap, paint);
    }
  }

  static void drawRadiantSun(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint, {
    int rays = 16,
  }) {
    canvas.drawCircle(center, radius, paint);

    for (int i = 0; i < rays; i++) {
      final angle = (2 * math.pi / rays) * i;
      final inner = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
      final outer = Offset(
        center.dx + math.cos(angle) * (radius + 42),
        center.dy + math.sin(angle) * (radius + 42),
      );

      canvas.drawLine(inner, outer, paint);
    }
  }

  static void drawStarPolygon(
    Canvas canvas,
    Offset center,
    double outerRadius,
    double innerRadius,
    int points,
    Paint paint,
  ) {
    final path = Path();

    for (int i = 0; i < points * 2; i++) {
      final isOuter = i.isEven;
      final radius = isOuter ? outerRadius : innerRadius;
      final angle = (-math.pi / 2) + (math.pi / points) * i;

      final point = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  static void drawDiamondLattice(
    Canvas canvas,
    Size size,
    Paint paint, {
    double spacing = 100,
  }) {
    for (double x = 0; x <= size.width + spacing; x += spacing) {
      for (double y = 0; y <= size.height + spacing; y += spacing) {
        final path = Path()
          ..moveTo(x, y - spacing / 2)
          ..lineTo(x + spacing / 2, y)
          ..lineTo(x, y + spacing / 2)
          ..lineTo(x - spacing / 2, y)
          ..close();

        canvas.drawPath(path, paint);
      }
    }
  }

  static void drawAnkh(
    Canvas canvas,
    Offset center,
    double height,
    Paint paint,
  ) {
    final loopRadius = height * 0.18;
    final crossY = center.dy + height * 0.02;
    final armHalf = height * 0.18;
    final stemTop = crossY;
    final stemBottom = center.dy + height * 0.42;

    // Boucle supérieure
    final loopRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy - height * 0.22),
      width: loopRadius * 1.6,
      height: loopRadius * 2.1,
    );
    canvas.drawOval(loopRect, paint);

    // Barre horizontale
    canvas.drawLine(
      Offset(center.dx - armHalf, crossY),
      Offset(center.dx + armHalf, crossY),
      paint,
    );

    // Tige verticale
    canvas.drawLine(
      Offset(center.dx, stemTop),
      Offset(center.dx, stemBottom),
      paint,
    );
  }

  static void drawLotus(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint, {
    int petals = 8,
  }) {
    for (int i = 0; i < petals; i++) {
      final angle = (2 * math.pi / petals) * i - math.pi / 2;

      final petalCenter = Offset(
        center.dx + math.cos(angle) * radius * 0.6,
        center.dy + math.sin(angle) * radius * 0.6,
      );

      final petalRect = Rect.fromCenter(
        center: petalCenter,
        width: radius * 0.7,
        height: radius * 1.35,
      );

      canvas.save();
      canvas.translate(petalCenter.dx, petalCenter.dy);
      canvas.rotate(angle);
      canvas.translate(-petalCenter.dx, -petalCenter.dy);
      canvas.drawOval(petalRect, paint);
      canvas.restore();
    }

    canvas.drawCircle(center, radius * 0.28, paint);
  }

  static void drawOrbitalDots(
    Canvas canvas,
    Offset center,
    Paint paint, {
    required int orbitCount,
    required int dotsPerOrbit,
    required double gap,
  }) {
    for (int orbit = 1; orbit <= orbitCount; orbit++) {
      final radius = orbit * gap;

      for (int i = 0; i < dotsPerOrbit; i++) {
        final angle = (2 * math.pi / dotsPerOrbit) * i;
        final point = Offset(
          center.dx + math.cos(angle) * radius,
          center.dy + math.sin(angle) * radius,
        );

        canvas.drawCircle(point, 2.5, paint);
      }
    }
  }

  static void drawSteppedPyramids(
    Canvas canvas,
    Size size,
    Paint paint, {
    required double baseY,
    required double pyramidWidth,
    required double pyramidHeight,
    required int count,
    required double spacing,
  }) {
    final totalWidth = count * pyramidWidth + (count - 1) * spacing;
    double startX = (size.width - totalWidth) / 2;

    for (int i = 0; i < count; i++) {
      final centerX = startX + pyramidWidth / 2;

      drawSteppedPyramid(
        canvas,
        Offset(centerX, baseY),
        pyramidWidth,
        pyramidHeight,
        paint,
      );

      startX += pyramidWidth + spacing;
    }
  }

  static void drawSteppedPyramid(
    Canvas canvas,
    Offset baseCenter,
    double width,
    double height,
    Paint paint,
  ) {
    final levels = 5;
    final levelHeight = height / levels;

    for (int i = 0; i < levels; i++) {
      final progress = i / levels;
      final currentWidth = width * (1 - progress * 0.75);

      final left = baseCenter.dx - currentWidth / 2;
      final right = baseCenter.dx + currentWidth / 2;
      final top = baseCenter.dy - height + (i * levelHeight);
      final bottom = top + levelHeight;

      final rect = Rect.fromLTRB(left, top, right, bottom);
      canvas.drawRect(rect, paint);
    }

    final outerPath = Path()
      ..moveTo(baseCenter.dx, baseCenter.dy - height)
      ..lineTo(baseCenter.dx + width / 2, baseCenter.dy)
      ..lineTo(baseCenter.dx - width / 2, baseCenter.dy)
      ..close();

    canvas.drawPath(outerPath, paint);
  }

  static void drawResonanceLines(
    Canvas canvas,
    Offset center,
    Size size,
    Paint paint, {
    required int count,
    required double spacing,
  }) {
    for (int i = 1; i <= count; i++) {
      final dx = i * spacing;
      canvas.drawLine(
        Offset(center.dx - dx, 0),
        Offset(center.dx - dx, size.height),
        paint,
      );
      canvas.drawLine(
        Offset(center.dx + dx, 0),
        Offset(center.dx + dx, size.height),
        paint,
      );
    }
  }

  static void drawVerticalEnergyNodes(
    Canvas canvas,
    Size size,
    Paint paint, {
    required int nodeCount,
    required double nodeRadius,
  }) {
    final centerX = size.width / 2;
    final top = size.height * 0.14;
    final bottom = size.height * 0.86;
    final spacing = (bottom - top) / (nodeCount - 1);

    canvas.drawLine(
      Offset(centerX, top),
      Offset(centerX, bottom),
      paint,
    );

    for (int i = 0; i < nodeCount; i++) {
      final y = top + (i * spacing);
      canvas.drawCircle(Offset(centerX, y), nodeRadius, paint);
    }
  }

  static void drawConstellationNetwork(
    Canvas canvas,
    List<Offset> points,
    Paint paint,
  ) {
    for (int i = 0; i < points.length; i++) {
      final current = points[i];

      for (int j = i + 1; j < points.length; j++) {
        final other = points[j];
        final distance = (current - other).distance;

        if (distance < 170) {
          canvas.drawLine(current, other, paint);
        }
      }
    }
  }

  static void drawSacredNodes(
    Canvas canvas,
    List<Offset> points,
    Paint paint, {
    double radius = 4,
  }) {
    for (final point in points) {
      canvas.drawCircle(point, radius, paint);
      canvas.drawCircle(point, radius * 2.3, paint);
    }
  }

  // ---------------------------------------------------------------------------
  // INTERNAL HELPERS
  // ---------------------------------------------------------------------------

  static List<Offset> _buildConstellationPoints(Size size) {
    return [
      Offset(size.width * 0.18, size.height * 0.22),
      Offset(size.width * 0.32, size.height * 0.16),
      Offset(size.width * 0.46, size.height * 0.24),
      Offset(size.width * 0.62, size.height * 0.18),
      Offset(size.width * 0.78, size.height * 0.30),
      Offset(size.width * 0.70, size.height * 0.48),
      Offset(size.width * 0.52, size.height * 0.52),
      Offset(size.width * 0.34, size.height * 0.44),
      Offset(size.width * 0.22, size.height * 0.60),
      Offset(size.width * 0.44, size.height * 0.74),
      Offset(size.width * 0.66, size.height * 0.68),
      Offset(size.width * 0.82, size.height * 0.56),
    ];
  }
}


class GabonPatternPainter extends CustomPainter {
  final Color color;
  final double opacity;
  final GabonArtVariant variant;

  const GabonPatternPainter({
    required this.color,
    required this.opacity,
    required this.variant,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..isAntiAlias = true;

    SacredGeometry.drawVariant(
      canvas: canvas,
      size: size,
      paint: paint,
      variant: variant,
    );
  }

  @override
  bool shouldRepaint(covariant GabonPatternPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.opacity != opacity ||
        oldDelegate.variant != variant;
  }
}