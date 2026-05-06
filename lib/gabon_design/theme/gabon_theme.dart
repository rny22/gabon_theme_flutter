import 'package:flutter/material.dart';

import 'gabon_dark_theme.dart';
import 'gabon_light_theme.dart';

/// Point d’entrée officiel du thème.
///
/// C’est ce fichier que l’application doit consommer :
///
/// MaterialApp(
///   theme: GabonTheme.light(),
///   darkTheme: GabonTheme.dark(),
/// )
abstract final class GabonTheme {
  static ThemeData light() => GabonLightTheme.build();

  static ThemeData dark() => GabonDarkTheme.build();
}