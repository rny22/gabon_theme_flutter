import 'package:flutter/material.dart';

import '../foundation/tokens/colors.dart';
import '../foundation/tokens/opacity.dart';

/// Extension dédiée à l'identité artistique.
///
/// ThemeData ne sait pas stocker nativement des propriétés
/// comme une opacité de motif, des gradients custom,
/// ou une surface décorative spéciale.
/// ThemeExtension permet de garder cela centralisé et typé.
@immutable
class GabonArtTheme extends ThemeExtension<GabonArtTheme> {
  final Color gradientStart;
  final Color gradientMid;
  final Color gradientEnd;
  final double patternOpacity;
  final Color ornamentColor;

  const GabonArtTheme({
    required this.gradientStart,
    required this.gradientMid,
    required this.gradientEnd,
    required this.patternOpacity,
    required this.ornamentColor,
  });

  factory GabonArtTheme.light() {
    return const GabonArtTheme(
      gradientStart: GabonColors.ivory,
      gradientMid: Color(0x112E6B4F),
      gradientEnd: Color(0x10C9A227),
      patternOpacity: GabonOpacity.patternSoft,
      ornamentColor: GabonColors.gold,
    );
  }

  factory GabonArtTheme.dark() {
    return const GabonArtTheme(
      gradientStart: GabonColors.ink,
      gradientMid: Color(0x222E6B4F),
      gradientEnd: Color(0x18C9A227),
      patternOpacity: GabonOpacity.soft,
      ornamentColor: GabonColors.gold,
    );
  }

  @override
  GabonArtTheme copyWith({
    Color? gradientStart,
    Color? gradientMid,
    Color? gradientEnd,
    double? patternOpacity,
    Color? ornamentColor,
  }) {
    return GabonArtTheme(
      gradientStart: gradientStart ?? this.gradientStart,
      gradientMid: gradientMid ?? this.gradientMid,
      gradientEnd: gradientEnd ?? this.gradientEnd,
      patternOpacity: patternOpacity ?? this.patternOpacity,
      ornamentColor: ornamentColor ?? this.ornamentColor,
    );
  }

  @override
  GabonArtTheme lerp(ThemeExtension<GabonArtTheme>? other, double t) {
    if (other is! GabonArtTheme) return this;

    return GabonArtTheme(
      gradientStart: Color.lerp(gradientStart, other.gradientStart, t)!,
      gradientMid: Color.lerp(gradientMid, other.gradientMid, t)!,
      gradientEnd: Color.lerp(gradientEnd, other.gradientEnd, t)!,
      patternOpacity:
          patternOpacity + ((other.patternOpacity - patternOpacity) * t),
      ornamentColor: Color.lerp(ornamentColor, other.ornamentColor, t)!,
    );
  }
}

/// Extension dédiée aux surfaces custom.
///
/// Très utile plus tard pour des cards premium, panneaux,
/// overlays ou layouts spéciaux.
@immutable
class GabonSurfaceTheme extends ThemeExtension<GabonSurfaceTheme> {
  final Color elevatedSurface;
  final Color mutedSurface;
  final Color inverseSurface;

  const GabonSurfaceTheme({
    required this.elevatedSurface,
    required this.mutedSurface,
    required this.inverseSurface,
  });

  factory GabonSurfaceTheme.light() {
    return const GabonSurfaceTheme(
      elevatedSurface: GabonColors.white,
      mutedSurface: Color(0xFFF7F4EC),
      inverseSurface: GabonColors.forest,
    );
  }

  factory GabonSurfaceTheme.dark() {
    return const GabonSurfaceTheme(
      elevatedSurface: Color(0xFF173D32),
      mutedSurface: Color(0xFF132821),
      inverseSurface: GabonColors.ivory,
    );
  }

  @override
  GabonSurfaceTheme copyWith({
    Color? elevatedSurface,
    Color? mutedSurface,
    Color? inverseSurface,
  }) {
    return GabonSurfaceTheme(
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      mutedSurface: mutedSurface ?? this.mutedSurface,
      inverseSurface: inverseSurface ?? this.inverseSurface,
    );
  }

  @override
  GabonSurfaceTheme lerp(
    ThemeExtension<GabonSurfaceTheme>? other,
    double t,
  ) {
    if (other is! GabonSurfaceTheme) return this;

    return GabonSurfaceTheme(
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      mutedSurface: Color.lerp(mutedSurface, other.mutedSurface, t)!,
      inverseSurface: Color.lerp(inverseSurface, other.inverseSurface, t)!,
    );
  }
}