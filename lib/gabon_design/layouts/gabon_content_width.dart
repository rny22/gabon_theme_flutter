import 'package:flutter/widgets.dart';

import '../foundation/tokens/breakpoints.dart';
import '../foundation/tokens/spacing.dart';

/// Contrainte de largeur officielle.
///
/// Objectif :
/// - éviter les pages trop larges sur web
/// - garder une lecture confortable
/// - standardiser les largeurs dans toute l’app
class GabonContentWidth extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final EdgeInsetsGeometry padding;

  const GabonContentWidth({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding = const EdgeInsets.symmetric(
      horizontal: GabonSpacing.s24,
    ),
  });

  double _defaultMaxWidth(double width) {
    if (width >= GabonBreakpoints.wide) return 1320;
    if (width >= GabonBreakpoints.desktop) return 1140;
    if (width >= GabonBreakpoints.tablet) return 960;
    return width;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Padding(
        padding: padding,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: maxWidth ?? _defaultMaxWidth(screenWidth),
          ),
          child: child,
        ),
      ),
    );
  }
}