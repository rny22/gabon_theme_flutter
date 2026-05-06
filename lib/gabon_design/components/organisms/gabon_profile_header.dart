import 'package:flutter/material.dart';

import '../../foundation/tokens/spacing.dart';
import '../atoms/gabon_avatar.dart';
import '../atoms/gabon_badge.dart';
import '../molecules/gabon_card.dart';

class GabonProfileHeader extends StatelessWidget {
  final String name;
  final String subtitle;

  const GabonProfileHeader({
    super.key,
    required this.name,
    required this.subtitle,
  });

  String _buildInitials(String value) {
    final parts = value.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'GD';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GabonCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GabonAvatar(
            initials: _buildInitials(name),
            size: 56,
          ),
          const SizedBox(width: GabonSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: GabonSpacing.s8),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: GabonSpacing.s12),
                Wrap(
                  spacing: GabonSpacing.s12,
                  runSpacing: GabonSpacing.s8,
                  children: [
                    GabonBadge(
                      label: 'Gabon • Forêt • Or',
                      color: scheme.primary,
                    ),
                    GabonBadge(
                      label: 'Premium',
                      color: scheme.secondary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: GabonSpacing.s12),
          FilledButton.icon(
            onPressed: null,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Modifier'),
          ),
        ],
      ),
    );
  }
}