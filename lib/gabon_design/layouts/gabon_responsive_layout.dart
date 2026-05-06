import 'package:flutter/widgets.dart';

import '../foundation/tokens/breakpoints.dart';

/// Routeur responsive de layout.
///
/// Permet de définir un rendu différent selon la largeur.
class GabonResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const GabonResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= GabonBreakpoints.desktop) {
      return desktop ?? tablet ?? mobile;
    }

    if (width >= GabonBreakpoints.tablet) {
      return tablet ?? mobile;
    }

    return mobile;
  }
}