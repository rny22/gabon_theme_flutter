import 'package:flutter/widgets.dart';

/// Helpers "reduced motion".
abstract final class GabonA11yMotion {
  static bool disableAnimations(BuildContext context) {
    return MediaQuery.maybeOf(context)?.disableAnimations ?? false;
  }
}