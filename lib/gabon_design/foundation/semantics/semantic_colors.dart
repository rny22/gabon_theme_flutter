import '../tokens/colors.dart';

/// Couleurs sémantiques.
///
/// Ici on ne parle plus de pigment brut,
/// mais de rôle UI.
abstract final class GabonSemanticColors {
  // Texte
  static const textPrimary = GabonColors.ink;
  static const textInverse = GabonColors.ivory;
  static const textMuted = GabonColors.earth;

  // Surfaces
  static const surfaceBase = GabonColors.ivory;
  static const surfaceCard = GabonColors.white;
  static const surfaceBrand = GabonColors.forest;

  // Actions / états
  static const primary = GabonColors.forest;
  static const accent = GabonColors.gold;
  static const success = GabonColors.success;
  static const warning = GabonColors.warning;
  static const error = GabonColors.error;
  static const info = GabonColors.info;
}