import 'package:flutter/widgets.dart';

import '../foundation/tokens/spacing.dart';

/// Bloc vertical standard.
///
/// Permet de structurer une page sans répéter des Padding/SizedBox.
class GabonSection extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double spacingTop;
  final double spacingBottom;

  const GabonSection({
    super.key,
    required this.child,
    this.padding,
    this.spacingTop = 0,
    this.spacingBottom = GabonSpacing.s24,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: spacingTop,
        bottom: spacingBottom,
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );
  }
}