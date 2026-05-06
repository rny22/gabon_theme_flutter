import 'package:flutter/material.dart';

/// Helpers simples de contraste.
///
/// Pour la V1, on garde juste une utilité de lecture.
abstract final class GabonA11yContrast {
  static Brightness estimate(Color color) {
    return ThemeData.estimateBrightnessForColor(color);
  }

  static bool isDark(Color color) {
    return estimate(color) == Brightness.dark;
  }
}