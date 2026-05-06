import 'package:flutter/material.dart';

import 'colors.dart';
import 'opacity.dart';

/// Helpers de bordures.
///
/// On standardise les bordures discrètes.
/// Très utile pour cards, chips, side rails, inputs custom.
abstract final class GabonBorders {
  static BorderSide soft(Color color) => BorderSide(
        color: color.withValues(alpha: GabonOpacity.borderSoft),
        width: 1,
      );

  static BorderSide medium(Color color) => BorderSide(
        color: color.withValues(alpha: GabonOpacity.borderMedium),
        width: 1,
      );

  static BorderSide forestSoft() => soft(GabonColors.forest);
}