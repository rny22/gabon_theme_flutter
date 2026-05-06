import 'package:flutter/widgets.dart';

import '../tokens/breakpoints.dart';

/// Helpers responsive simples.
///
/// Ils évitent de répéter MediaQuery et LayoutBuilder partout.
abstract final class GabonResponsiveHelpers {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < GabonBreakpoints.mobile;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= GabonBreakpoints.mobile &&
        width < GabonBreakpoints.desktop;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= GabonBreakpoints.desktop;
  }

  static double contentMaxWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= GabonBreakpoints.wide) return 1320;
    if (width >= GabonBreakpoints.desktop) return 1140;
    if (width >= GabonBreakpoints.tablet) return 960;
    return width;
  }
}