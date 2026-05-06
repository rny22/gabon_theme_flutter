import 'package:flutter/material.dart';

import '../../foundation/tokens/spacing.dart';
import '../atoms/gabon_avatar.dart';
import '../atoms/gabon_badge.dart';

class GabonTopBar extends StatelessWidget {
  final String title;
  final bool showSearch;

  const GabonTopBar({
    super.key,
    this.title = 'Gabon Design',
    this.showSearch = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final searchField = TextField(
      decoration: const InputDecoration(
        hintText: 'Rechercher',
        prefixIcon: Icon(Icons.search),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        final useStackedLayout = maxW < 520;

        if (useStackedLayout) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: GabonBadge(
                      label: title,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: GabonSpacing.s12),
                  const GabonAvatar(initials: 'LS'),
                ],
              ),
              if (showSearch) ...[
                const SizedBox(height: GabonSpacing.s12),
                searchField,
              ],
            ],
          );
        }

        return Row(
          children: [
            GabonBadge(
              label: title,
              color: scheme.primary,
            ),
            const SizedBox(width: GabonSpacing.s12),
            if (showSearch)
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 280),
                    child: searchField,
                  ),
                ),
              )
            else
              const Spacer(),
            const SizedBox(width: GabonSpacing.s16),
            const GabonAvatar(initials: 'LS'),
          ],
        );
      },
    );
  }
}