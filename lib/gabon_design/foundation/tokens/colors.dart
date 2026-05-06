import 'package:flutter/material.dart';

/// Palette brute officielle du design system.
///
/// Ici, on déclare les couleurs "matière première".
/// On ne parle pas encore d’usage sémantique.
/// Exemple : forest est une couleur de marque,
/// pas encore "success" ou "surface".
abstract final class GabonColors {
  // Palette identité
  static const forest = Color(0xFF0B3D2E);
  static const leaf = Color(0xFF2E6B4F);
  static const gold = Color(0xFFC9A227);
  static const earth = Color(0xFF6B3F2A);
  static const ivory = Color(0xFFF4F0E6);
  static const ink = Color(0xFF101312);

  // Palette neutre
  static const white = Colors.white;
  static const black = Colors.black;
  static const transparent = Colors.transparent;

  // Palette système de base
  static const success = Color(0xFF2E7D32);
  static const warning = Color(0xFFF9A825);
  static const error = Color(0xFFC62828);
  static const info = Color(0xFF1565C0);
}