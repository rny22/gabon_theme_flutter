import 'package:flutter/material.dart';

import '../foundation/tokens/motion.dart';

class GabonScalePress extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const GabonScalePress({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  State<GabonScalePress> createState() => _GabonScalePressState();
}

class _GabonScalePressState extends State<GabonScalePress> {
  double _scale = 1;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.96),
      onTapUp: (_) {
        setState(() => _scale = 1);
        widget.onTap?.call();
      },
      onTapCancel: () => setState(() => _scale = 1),
      child: AnimatedScale(
        scale: _scale,
        duration: GabonMotion.fast,
        curve: GabonMotion.standardCurve,
        child: widget.child,
      ),
    );
  }
}