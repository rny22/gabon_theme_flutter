import 'package:flutter/material.dart';

import '../../foundation/tokens/colors.dart';
import '../../foundation/tokens/radius.dart';

class GabonSideRail extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onItemSelected;

  const GabonSideRail({
    super.key,
    this.selectedIndex = 0,
    this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_outlined,
      Icons.dashboard_outlined,
      Icons.group_outlined,
      Icons.settings_outlined,
    ];

    return Container(
      width: 90,
      decoration: BoxDecoration(
        color: GabonColors.white.withOpacity(0.65),
        border: Border(
          right: BorderSide(
            color: GabonColors.forest.withOpacity(0.08),
          ),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),
          for (var i = 0; i < icons.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: InkWell(
                borderRadius: GabonRadius.br(GabonRadius.r16),
                onTap: onItemSelected == null ? null : () => onItemSelected!(i),
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: selectedIndex == i
                        ? GabonColors.forest
                        : GabonColors.transparent,
                    borderRadius: GabonRadius.br(GabonRadius.r16),
                  ),
                  child: Icon(
                    icons[i],
                    color: selectedIndex == i
                        ? GabonColors.ivory
                        : GabonColors.ink.withValues(alpha: 0.70),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}