import 'package:flutter/material.dart';

import '../components/organisms/gabon_side_rail.dart';
import '../components/organisms/gabon_topbar.dart';
import '../foundation/tokens/breakpoints.dart';
import '../foundation/tokens/spacing.dart';
import 'gabon_content_width.dart';
import 'gabon_page_shell.dart';

/// Layout premium pour dashboard / admin / feed.
///
/// C’est un des layouts les plus importants de la librairie.
class GabonDashboardLayout extends StatelessWidget {
  final Widget child;
  final int selectedIndex;
  final ValueChanged<int>? onNavigationSelected;
  final bool withBackground;
  final bool showSearch;
  final Widget? rightPanel;

  const GabonDashboardLayout({
    super.key,
    required this.child,
    this.selectedIndex = 0,
    this.onNavigationSelected,
    this.withBackground = true,
    this.showSearch = true,
    this.rightPanel,
  });

  @override
  Widget build(BuildContext context) {
    return GabonPageShell(
      withBackground: withBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= GabonBreakpoints.desktop;
            final isTablet = constraints.maxWidth >= GabonBreakpoints.tablet;

            return Row(
              children: [
                if (isTablet)
                  GabonSideRail(
                    selectedIndex: selectedIndex,
                    onItemSelected: onNavigationSelected,
                  ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(GabonSpacing.s24),
                    child: Column(
                      children: [
                        GabonTopBar(
                          showSearch: showSearch,
                        ),
                        const SizedBox(height: GabonSpacing.s20),
                        Expanded(
                          child: GabonContentWidth(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 7,
                                  child: child,
                                ),
                                if (isDesktop && rightPanel != null) ...[
                                  const SizedBox(width: GabonSpacing.s24),
                                  Expanded(
                                    flex: 3,
                                    child: rightPanel!,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}