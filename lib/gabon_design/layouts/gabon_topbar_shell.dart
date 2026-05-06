import 'package:flutter/material.dart';

import '../components/organisms/gabon_topbar.dart';
import '../foundation/tokens/spacing.dart';

/// Shell avec topbar + contenu.
///
/// Très utile pour les pages simples ou intermédiaires.
class GabonTopbarShell extends StatelessWidget {
  final Widget child;
  final String title;
  final bool showSearch;

  const GabonTopbarShell({
    super.key,
    required this.child,
    this.title = 'Gabon Design',
    this.showSearch = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GabonTopBar(
          title: title,
          showSearch: showSearch,
        ),
        const SizedBox(height: GabonSpacing.s20),
        Expanded(child: child),
      ],
    );
  }
}