import 'package:flutter/material.dart';

import '../foundation/tokens/motion.dart';

class GabonFadeIn extends StatefulWidget {
  final Widget child;

  const GabonFadeIn({
    super.key,
    required this.child,
  });

  @override
  State<GabonFadeIn> createState() => _GabonFadeInState();
}

class _GabonFadeInState extends State<GabonFadeIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: GabonMotion.slow,
    );
    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: widget.child,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}