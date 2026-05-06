import 'package:flutter/widgets.dart';

import '../foundation/tokens/breakpoints.dart';
import '../foundation/tokens/spacing.dart';

/// Grille responsive simple.
///
/// Très utile pour :
/// - KPI cards
/// - dashboards
/// - listes de modules
class GabonGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final int? mobileColumns;
  final int? tabletColumns;
  final int? desktopColumns;
  final double childAspectRatio;

  const GabonGrid({
    super.key,
    required this.children,
    this.spacing = GabonSpacing.s16,
    this.mobileColumns,
    this.tabletColumns,
    this.desktopColumns,
    this.childAspectRatio = 1.3,
  });

  int _columnsForWidth(double width) {
    if (width >= GabonBreakpoints.desktop) return desktopColumns ?? 4;
    if (width >= GabonBreakpoints.tablet) return tabletColumns ?? 2;
    return mobileColumns ?? 1;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = _columnsForWidth(width);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: children.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemBuilder: (context, index) => children[index],
    );
  }
}