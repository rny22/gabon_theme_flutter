import 'package:flutter/material.dart';

import '../art/backgrounds/gabon_background.dart';

/// Shell de page générique.
///
/// Gère :
/// - fond Gabon
/// - Scaffold
/// - transparence nécessaire au painter
class GabonPageShell extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final bool withBackground;

  const GabonPageShell({
    super.key,
    this.appBar,
    required this.body,
    this.withBackground = true,
  });

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      backgroundColor: withBackground ? Colors.transparent : null,
      appBar: appBar,
      body: body,
    );

    if (!withBackground) return scaffold;

    return GabonBackground(
      child: scaffold,
    );
  }
}