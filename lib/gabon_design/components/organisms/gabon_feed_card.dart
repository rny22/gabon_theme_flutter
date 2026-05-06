import 'package:flutter/material.dart';

import '../../foundation/tokens/spacing.dart';
import '../atoms/gabon_avatar.dart';
import '../molecules/gabon_card.dart';

class GabonFeedCard extends StatelessWidget {
  final String author;
  final String content;
  final String? location;

  const GabonFeedCard({
    super.key,
    required this.author,
    required this.content,
    this.location,
  });

  String _buildInitials(String value) {
    final parts = value.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'GD';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return GabonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GabonAvatar(
                initials: _buildInitials(author),
              ),
              const SizedBox(width: GabonSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (location != null)
                      Text(
                        location!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_horiz),
              ),
            ],
          ),
          const SizedBox(height: GabonSpacing.s12),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: GabonSpacing.s16),
          Wrap(
            spacing: GabonSpacing.s12,
            runSpacing: GabonSpacing.s12,
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border),
                label: const Text('Aimer'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.mode_comment_outlined),
                label: const Text('Commenter'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share_outlined),
                label: const Text('Partager'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}