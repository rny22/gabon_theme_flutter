import 'package:flutter/material.dart';

/// Échelle d'arrondis officielle.
///
/// Elle donne le ton de l’interface :
/// - petits radius = plus technique
/// - grands radius = plus doux / premium
abstract final class GabonRadius {
  static const r0 = 0.0;
  static const r4 = 4.0;
  static const r8 = 8.0;
  static const r12 = 12.0;
  static const r16 = 16.0;
  static const r20 = 20.0;
  static const r24 = 24.0;
  static const r32 = 32.0;
  static const pill = 999.0;

  static BorderRadius br(double value) => BorderRadius.circular(value);
}