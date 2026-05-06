import 'package:flutter/material.dart';

/// Timings et courbes d’animation.
///
/// Les animations doivent être sobres et cohérentes.
/// Ce fichier évite que chaque composant choisisse
/// sa durée au hasard.
abstract final class GabonMotion {
  static const instant = Duration(milliseconds: 0);
  static const fast = Duration(milliseconds: 120);
  static const normal = Duration(milliseconds: 180);
  static const medium = Duration(milliseconds: 260);
  static const slow = Duration(milliseconds: 400);

  static const enterCurve = Curves.easeOut;
  static const exitCurve = Curves.easeIn;
  static const standardCurve = Curves.easeInOut;
}