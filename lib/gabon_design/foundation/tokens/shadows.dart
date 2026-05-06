import 'package:flutter/material.dart';

import 'colors.dart';

/// Ombres officielles.
///
/// Très utiles pour les cards, overlays, modales.
/// On reste subtil : UI premium ≠ ombres violentes.
abstract final class GabonShadows {
  static List<BoxShadow> soft = [
    BoxShadow(
      color: GabonColors.black.withValues(alpha: .06),
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> medium = [
    BoxShadow(
      color: GabonColors.black.withValues(alpha: .10),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];
}