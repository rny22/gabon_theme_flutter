import 'package:flutter/material.dart';

import '../components/organisms/gabon_side_rail.dart';

/// Shell latéral.
///
/// Structure simple : sidebar + contenu.
class GabonSidebarShell extends StatelessWidget {
  final Widget child;
  final int selectedIndex;
  final ValueChanged<int>? onNavigationSelected;

  const GabonSidebarShell({
    super.key,
    required this.child,
    this.selectedIndex = 0,
    this.onNavigationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GabonSideRail(
          selectedIndex: selectedIndex,
          onItemSelected: onNavigationSelected,
        ),
        Expanded(child: child),
      ],
    );
  }
}