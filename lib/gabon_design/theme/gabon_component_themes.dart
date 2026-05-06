import 'package:flutter/material.dart';

import '../foundation/tokens/borders.dart';
import '../foundation/tokens/colors.dart';
import '../foundation/tokens/opacity.dart';
import '../foundation/tokens/radius.dart';
import '../foundation/tokens/spacing.dart';
import '../foundation/tokens/shadows.dart';

/// Centralisation des thèmes de composants Material.
///
/// Ici, on évite que chaque thème (light/dark)
/// redéclare 40 fois les mêmes styles.
abstract final class GabonComponentThemes {
  static AppBarTheme appBarTheme(Brightness brightness) {
    final foreground =
        brightness == Brightness.dark ? GabonColors.ivory : GabonColors.ink;

    return AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      foregroundColor: foreground,
      centerTitle: false,
    );
  }

  static CardTheme cardTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    return CardTheme(
      color: isDark ? const Color(0xFF173D32) : GabonColors.white,
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: GabonRadius.br(GabonRadius.r24),
        side: GabonBorders.forestSoft(),
      ),
      margin: EdgeInsets.zero,
    );
  }

  static InputDecorationTheme inputDecorationTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final fillColor = isDark ? const Color(0xFF173D32) : GabonColors.white;

    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GabonSpacing.s16,
        vertical: GabonSpacing.s12,
      ),
      border: OutlineInputBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
        borderSide: BorderSide(
          color: GabonColors.forest.withOpacity(0.12),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
        borderSide: const BorderSide(
          color: GabonColors.gold,
          width: 1.6,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
        borderSide: const BorderSide(
          color: GabonColors.error,
          width: 1.2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
        borderSide: const BorderSide(
          color: GabonColors.error,
          width: 1.6,
        ),
      ),
      hintStyle: TextStyle(
        color: GabonColors.ink.withOpacity(0.45),
      ),
    );
  }

  static FilledButtonThemeData filledButtonTheme(Brightness brightness) {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: GabonColors.forest,
        foregroundColor: GabonColors.ivory,
        disabledBackgroundColor:
            GabonColors.forest.withOpacity(GabonOpacity.disabled),
        disabledForegroundColor:
            GabonColors.ivory.withOpacity(GabonOpacity.disabled),
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: GabonSpacing.s16,
          vertical: GabonSpacing.s12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: GabonRadius.br(GabonRadius.r16),
        ),
      ),
    );
  }

  static OutlinedButtonThemeData outlinedButtonTheme(Brightness brightness) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: GabonColors.forest,
        side: BorderSide(
          color: GabonColors.forest.withOpacity(0.14),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: GabonSpacing.s16,
          vertical: GabonSpacing.s12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: GabonRadius.br(GabonRadius.r16),
        ),
      ),
    );
  }

  static TextButtonThemeData textButtonTheme(Brightness brightness) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: GabonColors.forest,
        padding: const EdgeInsets.symmetric(
          horizontal: GabonSpacing.s12,
          vertical: GabonSpacing.s8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: GabonRadius.br(GabonRadius.r12),
        ),
      ),
    );
  }

  static IconButtonThemeData iconButtonTheme(Brightness brightness) {
    final foreground =
        brightness == Brightness.dark ? GabonColors.ivory : GabonColors.ink;

    return IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: foreground,
        padding: const EdgeInsets.all(GabonSpacing.s8),
        shape: RoundedRectangleBorder(
          borderRadius: GabonRadius.br(GabonRadius.r12),
        ),
      ),
    );
  }

  static DividerThemeData dividerTheme(Brightness brightness) {
    return DividerThemeData(
      color: GabonColors.forest.withOpacity(GabonOpacity.borderSoft),
      thickness: 1,
      space: 1,
    );
  }

  static ChipThemeData chipTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background =
        isDark ? const Color(0xFF173D32) : GabonColors.forest.withOpacity(0.06);

    return ChipThemeData(
      backgroundColor: background,
      disabledColor: background.withOpacity(GabonOpacity.disabled),
      selectedColor: GabonColors.forest.withOpacity(0.14),
      secondarySelectedColor: GabonColors.gold.withOpacity(0.18),
      padding: const EdgeInsets.symmetric(
        horizontal: GabonSpacing.s8,
        vertical: GabonSpacing.s4,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
        side: GabonBorders.soft(GabonColors.forest),
      ),
      labelStyle: TextStyle(
        color: isDark ? GabonColors.ivory : GabonColors.ink,
        fontWeight: FontWeight.w600,
      ),
      secondaryLabelStyle: TextStyle(
        color: isDark ? GabonColors.ivory : GabonColors.ink,
        fontWeight: FontWeight.w600,
      ),
      brightness: brightness,
    );
  }

  static SnackBarThemeData snackBarTheme(Brightness brightness) {
    return SnackBarThemeData(
      backgroundColor: GabonColors.white,
      contentTextStyle: const TextStyle(
        color: GabonColors.ink,
        fontWeight: FontWeight.w600,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: GabonRadius.br(GabonRadius.r16),
      ),
      elevation: 0,
    );
  }

  static DialogTheme dialogTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    return DialogTheme(
      backgroundColor: isDark ? const Color(0xFF173D32) : GabonColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: GabonRadius.br(GabonRadius.r24),
      ),
    );
  }

  static BottomSheetThemeData bottomSheetTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    return BottomSheetThemeData(
      backgroundColor: isDark ? const Color(0xFF173D32) : GabonColors.white,
      modalBackgroundColor:
          isDark ? const Color(0xFF173D32) : GabonColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(GabonRadius.r24),
          topRight: Radius.circular(GabonRadius.r24),
        ),
      ),
      modalElevation: 0,
    );
  }

  static List<BoxShadow> overlayShadow() => GabonShadows.medium;
}