import 'package:flutter/material.dart';

import '../foundation/tokens/colors.dart';
import 'gabon_component_themes.dart';
import 'gabon_text_theme.dart';
import 'gabon_theme_extensions.dart';

/// Construction du thème sombre.
///
/// Il reste fidèle à l'identité Gabon Design :
/// sombre, végétal, noble, lisible.
abstract final class GabonDarkTheme {
  static ThemeData build() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: GabonColors.forest,
        primary: GabonColors.leaf,
        secondary: GabonColors.gold,
        surface: const Color(0xFF173D32),
        onSurface: GabonColors.ivory,
      ),
      textTheme: GabonTextTheme.build(Brightness.dark),
    );

    return base.copyWith(
      scaffoldBackgroundColor: GabonColors.ink,
      canvasColor: GabonColors.ink,
      appBarTheme: GabonComponentThemes.appBarTheme(Brightness.dark),
      inputDecorationTheme:
          GabonComponentThemes.inputDecorationTheme(Brightness.dark),
      filledButtonTheme:
          GabonComponentThemes.filledButtonTheme(Brightness.dark),
      outlinedButtonTheme:
          GabonComponentThemes.outlinedButtonTheme(Brightness.dark),
      textButtonTheme: GabonComponentThemes.textButtonTheme(Brightness.dark),
      iconButtonTheme: GabonComponentThemes.iconButtonTheme(Brightness.dark),
      dividerTheme: GabonComponentThemes.dividerTheme(Brightness.dark),
      chipTheme: GabonComponentThemes.chipTheme(Brightness.dark),
      snackBarTheme: GabonComponentThemes.snackBarTheme(Brightness.dark),
      bottomSheetTheme:
          GabonComponentThemes.bottomSheetTheme(Brightness.dark),
      extensions: [
        GabonArtTheme.dark(),
        GabonSurfaceTheme.dark(),
      ],
    );
  }
}