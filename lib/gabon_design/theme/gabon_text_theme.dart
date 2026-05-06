import 'package:flutter/material.dart';

import '../foundation/tokens/colors.dart';
import '../foundation/tokens/typography.dart';

/// Hiérarchie typographique officielle du design system.
///
/// Ce fichier convertit les valeurs de foundation/typography.dart
/// en vrais TextStyle Flutter.
abstract final class GabonTextTheme {
  static TextTheme build(Brightness brightness) {
    final primaryTextColor =
        brightness == Brightness.dark ? GabonColors.ivory : GabonColors.ink;

    final secondaryTextColor = primaryTextColor.withValues(alpha: 0.75);

    return TextTheme(
      /// Très grand titre de page / hero.
      headlineLarge: TextStyle(
        fontFamily: GabonTypography.headingFontFamily,
        fontSize: GabonTypography.h1,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: primaryTextColor,
      ),

      /// Titre de section important.
      headlineMedium: TextStyle(
        fontFamily: GabonTypography.headingFontFamily,
        fontSize: GabonTypography.h2,
        fontWeight: FontWeight.w800,
        color: primaryTextColor,
      ),

      /// Titre de card / module.
      titleLarge: TextStyle(
        fontFamily: GabonTypography.headingFontFamily,
        fontSize: GabonTypography.h3,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),

      /// Sous-titre ou titre secondaire.
      titleMedium: TextStyle(
        fontFamily: GabonTypography.headingFontFamily,
        fontSize: GabonTypography.h4,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),

      /// Texte principal.
      bodyLarge: TextStyle(
        fontFamily: GabonTypography.bodyFontFamily,
        fontSize: GabonTypography.bodyLg,
        fontWeight: FontWeight.w500,
        color: primaryTextColor,
      ),

      /// Texte secondaire / explicatif.
      bodyMedium: TextStyle(
        fontFamily: GabonTypography.bodyFontFamily,
        fontSize: GabonTypography.bodyMd,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: secondaryTextColor,
      ),

      /// Petit texte.
      bodySmall: TextStyle(
        fontFamily: GabonTypography.bodyFontFamily,
        fontSize: GabonTypography.bodySm,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
      ),

      /// Labels de boutons / badges.
      labelLarge: TextStyle(
        fontFamily: GabonTypography.bodyFontFamily,
        fontSize: GabonTypography.labelLg,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),

      /// Label petit.
      labelMedium: TextStyle(
        fontFamily: GabonTypography.bodyFontFamily,
        fontSize: GabonTypography.labelMd,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
    );
  }
}