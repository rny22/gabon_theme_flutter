import 'package:flutter/material.dart';

import '../foundation/tokens/colors.dart';
import 'gabon_component_themes.dart';
import 'gabon_text_theme.dart';
import 'gabon_theme_extensions.dart';

/// Construction du thème clair.
///
/// Il s’appuie entièrement sur foundation/.
abstract final class GabonLightTheme {
  static ThemeData build() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.light,
        seedColor: GabonColors.forest,
        primary: GabonColors.forest,
        secondary: GabonColors.gold,
        surface: GabonColors.white,
        onSurface: GabonColors.ink,
      ),
      textTheme: GabonTextTheme.build(Brightness.light),
    );

    return base.copyWith(
      scaffoldBackgroundColor: GabonColors.ivory,
      canvasColor: GabonColors.ivory,
      appBarTheme: GabonComponentThemes.appBarTheme(Brightness.light),
      inputDecorationTheme:
          GabonComponentThemes.inputDecorationTheme(Brightness.light),
      filledButtonTheme:
          GabonComponentThemes.filledButtonTheme(Brightness.light),
      outlinedButtonTheme:
          GabonComponentThemes.outlinedButtonTheme(Brightness.light),
      textButtonTheme: GabonComponentThemes.textButtonTheme(Brightness.light),
      iconButtonTheme: GabonComponentThemes.iconButtonTheme(Brightness.light),
      dividerTheme: GabonComponentThemes.dividerTheme(Brightness.light),
      chipTheme: GabonComponentThemes.chipTheme(Brightness.light),
      snackBarTheme: GabonComponentThemes.snackBarTheme(Brightness.light),
      bottomSheetTheme:
          GabonComponentThemes.bottomSheetTheme(Brightness.light),
      extensions: [
        GabonArtTheme.light(),
        GabonSurfaceTheme.light(),
      ],
    );
  }
}