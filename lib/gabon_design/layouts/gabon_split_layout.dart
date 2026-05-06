import 'package:flutter/material.dart';

import '../foundation/tokens/breakpoints.dart';
import '../foundation/tokens/spacing.dart';

/// Layout 2 zones.
///
/// Idéal pour :
/// - auth
/// - master/detail
/// - profils
/// - pages marketing
class GabonSplitLayout extends StatelessWidget {
  final Widget primary;
  final Widget secondary;
  final double spacing;
  final int primaryFlex;
  final int secondaryFlex;
  final bool collapseOnMobile;

  const GabonSplitLayout({
    super.key,
    required this.primary,
    required this.secondary,
    this.spacing = GabonSpacing.s24,
    this.primaryFlex = 1,
    this.secondaryFlex = 1,
    this.collapseOnMobile = true,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < GabonBreakpoints.tablet;

    if (isMobile && collapseOnMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          primary,
          SizedBox(height: spacing),
          secondary,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: primaryFlex, child: primary),
        SizedBox(width: spacing),
        Expanded(flex: secondaryFlex, child: secondary),
      ],
    );
  }
}