import 'package:flutter/material.dart';

import '../../foundation/tokens/colors.dart';
import '../../foundation/tokens/radius.dart';
import '../../foundation/tokens/spacing.dart';

abstract final class GabonToast {
  static void success(BuildContext context, String message) {
    _show(
      context: context,
      message: message,
      tone: GabonColors.success,
      icon: Icons.check_circle_outline,
    );
  }

  static void error(BuildContext context, String message) {
    _show(
      context: context,
      message: message,
      tone: GabonColors.error,
      icon: Icons.error_outline,
    );
  }

  static void info(BuildContext context, String message) {
    _show(
      context: context,
      message: message,
      tone: GabonColors.info,
      icon: Icons.info_outline,
    );
  }

  static void _show({
    required BuildContext context,
    required String message,
    required Color tone,
    required IconData icon,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: GabonColors.white,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: GabonRadius.br(GabonRadius.r16),
        ),
        content: Row(
          children: [
            Icon(icon, color: tone),
            const SizedBox(width: GabonSpacing.s12),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: GabonColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}