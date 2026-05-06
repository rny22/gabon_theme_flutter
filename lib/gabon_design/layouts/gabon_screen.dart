import 'package:flutter/material.dart';

import '../foundation/tokens/spacing.dart';
import 'gabon_content_width.dart';
import 'gabon_page_shell.dart';

/// Écran standard haut niveau.
///
/// Ce composant sert à produire rapidement une page propre.
class GabonScreen extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final bool withBackground;
  final bool constrainContent;
  final EdgeInsetsGeometry padding;

  const GabonScreen({
    super.key,
    required this.child,
    this.appBar,
    this.withBackground = true,
    this.constrainContent = true,
    this.padding = const EdgeInsets.all(GabonSpacing.s24),
  });

  @override
  Widget build(BuildContext context) {
    Widget content = Padding(
      padding: padding,
      child: child,
    );

    if (constrainContent) {
      content = GabonContentWidth(child: content);
    }

    return GabonPageShell(
      appBar: appBar,
      withBackground: withBackground,
      body: SafeArea(
        child: content,
      ),
    );
  }
}