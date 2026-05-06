import 'package:flutter/material.dart';

import '../components/molecules/gabon_card.dart';
import '../components/molecules/gabon_section_title.dart';

class GabonErrorView extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onRetry;

  const GabonErrorView({
    super.key,
    this.title = 'Une erreur est survenue',
    this.subtitle = 'Veuillez réessayer.',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GabonCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            GabonSectionTitle(
              title: title,
              subtitle: subtitle,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onRetry,
                child: const Text('Réessayer'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}