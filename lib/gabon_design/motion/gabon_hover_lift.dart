import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart';

import '../foundation/tokens/motion.dart';

class GabonHoverLift extends StatefulWidget {
  final Widget child;

  const GabonHoverLift({
    super.key,
    required this.child,
  });

  @override
  State<GabonHoverLift> createState() => _GabonHoverLiftState();
}

class _GabonHoverLiftState extends State<GabonHoverLift> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: GabonMotion.normal,
        curve: GabonMotion.standardCurve,
        transform: _hovering
            ? (Matrix4.identity()..translateByVector3(Vector3(0.0, -4.0, 0.0)))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}