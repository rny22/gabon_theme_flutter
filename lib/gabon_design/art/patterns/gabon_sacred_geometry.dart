import 'package:flutter/material.dart';

abstract class SacredGeometry {
  static void drawGrid(Canvas canvas, Size size, Paint paint) {
    const step = 80.0;

    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  static void drawCircles(Canvas canvas, Size size, Paint paint) {
    const radius = 100.0;

    for (double x = 0; x < size.width; x += radius * 2) {
      for (double y = 0; y < size.height; y += radius * 2) {
        canvas.drawCircle(
          Offset(x, y),
          radius,
          paint,
        );
      }
    }
  }

  static void drawTriangles(Canvas canvas, Size size, Paint paint) {
    const step = 120.0;

    for (double x = 0; x < size.width; x += step) {
      for (double y = 0; y < size.height; y += step) {
        final path = Path();

        path.moveTo(x, y);
        path.lineTo(x + step / 2, y + step);
        path.lineTo(x - step / 2, y + step);
        path.close();

        canvas.drawPath(path, paint);
      }
    }
  }
}