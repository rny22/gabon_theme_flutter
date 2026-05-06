import 'package:flutter/material.dart';
import 'package:gabon_theme_flutter/gabon_design/art/patterns/gabon_art_variants.dart';
import 'package:gabon_theme_flutter/gabon_design/theme/gabon_theme_extensions.dart';

import '../patterns/gabon_pattern_painter.dart';
class GabonBackground extends StatelessWidget {
  final Widget child;
  final GabonArtVariant variant;

  const GabonBackground({
    super.key,
    required this.child,
    this.variant = GabonArtVariant.forestTemple,
  });

  @override
  Widget build(BuildContext context) {
    final art = Theme.of(context).extension<GabonArtTheme>();

    if (art == null) {
      return child;
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                art.gradientStart,
                art.gradientMid,
                art.gradientEnd,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        CustomPaint(
          painter: GabonPatternPainter(
            color: art.ornamentColor,
            opacity: art.patternOpacity,
            variant: variant,
          ),
          child: const SizedBox.expand(),
        ),

        child,
      ],
    );
  }
}