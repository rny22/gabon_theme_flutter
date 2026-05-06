import 'package:flutter/material.dart';

import '../components/molecules/gabon_card.dart';
import '../components/molecules/gabon_section_title.dart';

class GabonEmptyView extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const GabonEmptyView({
    super.key,
    this.title = 'Aucune donnée',
    this.subtitle = 'Il n’y a rien à afficher pour le moment.',
    this.icon = Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GabonCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 12),
            GabonSectionTitle(
              title: title,
              subtitle: subtitle,
            ),
          ],
        ),
      ),
    );
  }
}