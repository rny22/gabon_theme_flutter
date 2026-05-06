import 'package:flutter/material.dart';

/// Helpers de contraste.
///
/// Utiles pour savoir si un fond est sombre ou clair
/// afin d’adapter le texte / icône.
abstract final class GabonContrastHelpers {
  static Brightness estimate(Color color) {
    return ThemeData.estimateBrightnessForColor(color);
  }

  static bool isDark(Color color) {
    return estimate(color) == Brightness.dark;
  }

  static bool isLight(Color color) {
    return estimate(color) == Brightness.light;
  }
}