// Importe les widgets Material de Flutter.
import 'package:flutter/material.dart';
// Importe le thème/design personnalisé Gabon.
import 'gabon_design/gabon.dart';
// Importe la page d'accueil séparée.
import 'screens/gabon_home_page.dart';

// Point d'entrée principal de l'application.
void main() {
  // Lance l'application avec le widget racine.
  runApp(const GabonDemoApp());
}

// Définit l'application principale comme widget immuable.
class GabonDemoApp extends StatelessWidget {
  // Constructeur constant du widget principal.
  const GabonDemoApp({super.key});

  // Indique que cette méthode redéfinit une méthode de la classe parente.
  @override
  // Construit l'interface de ce widget.
  Widget build(BuildContext context) {
    // Retourne une application basée sur Material Design.
    return MaterialApp(

      // Définit le titre de l'application.
      title: 'Gabon Design Demo',

      // Cache le bandeau "DEBUG" en mode développement.
      debugShowCheckedModeBanner: false,

      // Applique le thème clair personnalisé Gabon.
      theme: GabonTheme.light(),

      // Suit le mode clair/sombre du système.
      themeMode: ThemeMode.system,

      // Définit la page affichée au démarrage pour éviter un écran vide/noir.
      home: const GabonHomePage(),

    );
  }
}

