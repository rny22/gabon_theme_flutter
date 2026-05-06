import 'package:flutter/material.dart';

/// Illustration commune aux ecrans d'authentification (masque Gabon).
class GabonAuthIllustration extends StatelessWidget {
  const GabonAuthIllustration({
    super.key,
    this.height = 160,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/login_mask.png',
      height: height,
      fit: BoxFit.contain,
      semanticLabel: 'Illustration masque inspire de l art gabonais',
    );
  }
}
