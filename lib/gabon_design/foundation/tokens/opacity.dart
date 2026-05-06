/// Opacités standardisées du design system.
///
/// Objectif :
/// garder des transparences cohérentes et éviter
/// les valeurs aléatoires du type 0.07, 0.13, 0.41 partout.
abstract final class GabonOpacity {
  static const none = 0.0;

  static const subtle = 0.04;
  static const soft = 0.08;
  static const borderSoft = 0.10;
  static const borderMedium = 0.16;
  static const disabled = 0.45;
  static const overlay = 0.60;

  static const patternSoft = 0.05;
  static const patternVisible = 0.08;
}