// Importe les widgets Material de Flutter.
import 'package:flutter/material.dart';
// Importe les composants et le thème Gabon.
import '../gabon_design/gabon.dart';
// Importe la page de connexion.
import 'gabon_login_page.dart';

// Définit une vraie page d'accueil en utilisant les composants Gabon.
class GabonHomePage extends StatelessWidget {
  // Constructeur constant de la page d'accueil.
  const GabonHomePage({super.key});
  // Indique que cette méthode redéfinit la méthode build.
  @override
  // Construit l'interface principale de la page.
  Widget build(BuildContext context) {
    // Retourne l'écran standard Gabon (shell, fond, zone sûre, largeur de contenu).
    return GabonScreen(
      // Déclare la colonne principale qui contient tout le contenu.
      child: Column(
        // Aligne les éléments sur la gauche.
        crossAxisAlignment: CrossAxisAlignment.start,
        // Liste des widgets affichés verticalement.
        children: [
          // Section de titre de la page d'accueil.
          const GabonSection(
            // Widget de titre et sous-titre.
            child: GabonSectionTitle(
              // Texte du titre principal.
              title: 'Gabon Design Demo',
              // Texte du sous-titre explicatif.
              subtitle: 'Bienvenue dans votre première page stylée.',
              // Fin du widget GabonSectionTitle.
            ),
            // Fin de la section de titre.
          ),
          // Section contenant une carte d'introduction.
          const GabonSection(
            // Carte visuelle avec texte descriptif.
            child: GabonCard(
              // Texte descriptif affiché dans la carte.
              child: Text(
                // Première partie du message.
                'Cette page utilise le design system Gabon: '
                // Deuxième partie du message.
                'fond artistique, typographie et composants réutilisables.',
                // Fin du widget Text.
              ),
              // Fin de la carte GabonCard.
            ),
            // Fin de la section de carte.
          ),
          // Ajoute un espace flexible pour pousser les actions vers le bas.
          const Spacer(),
          // Section contenant le bouton principal.
          GabonSection(
            // Supprime l'espace en bas de cette dernière section.
            spacingBottom: 0,
            // Aligne le bouton à gauche.
            child: Align(
              // Positionne l'enfant au centre-gauche.
              alignment: Alignment.center,
              // Bouton principal d'entrée vers la connexion.
              child: GabonPrimaryButton(
                // Libellé du bouton.
                label: 'Commencer',
                // Icône affichée dans le bouton.

                // Action exécutée au clic.
                onPressed: () {
                  // Ouvre la page de connexion.
                  Navigator.of(context).push(
                    // Crée une route Material vers la page cible.
                    MaterialPageRoute<void>(
                      // Construit la page de destination.
                      builder: (_) => const GabonLoginPage(),
                      // Fin de la route Material.
                    ),
                    // Fin de l'appel push.
                  );
                  // Fin du callback onPressed.
                },
                // Fin du bouton principal.
              ),
              // Fin de l'alignement.
            ),
            // Fin de la section d'action.
          ),
          // Fin de la liste des enfants de la colonne.
        ],
        // Fin de la colonne.
      ),
      // Fin de GabonScreen.
    );
    // Fin de la méthode build.
  }

  // Fin de la classe GabonHomePage.
}
