import 'package:flutter/material.dart';

import '../tokens/radius.dart';
import '../tokens/spacing.dart';

/// Helpers de layout/design réutilisables.
abstract final class GabonDesignHelpers {
  static const pagePadding = EdgeInsets.all(GabonSpacing.s24);

  static const cardPadding = EdgeInsets.all(GabonSpacing.s16);

  static EdgeInsets sectionPadding({
    double horizontal = GabonSpacing.s24,
    double vertical = GabonSpacing.s16,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal,
      vertical: vertical,
    );
  }

  static BorderRadius defaultCardRadius() {
    return GabonRadius.br(GabonRadius.r24);
  }
}