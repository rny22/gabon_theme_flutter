import 'package:flutter/material.dart';

import '../gabon_design/gabon.dart';

class GabonDashboardPage extends StatefulWidget {
  const GabonDashboardPage({super.key});

  @override
  State<GabonDashboardPage> createState() => _GabonDashboardPageState();
}

class _GabonDashboardPageState extends State<GabonDashboardPage> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return GabonDashboardLayout(
      selectedIndex: _selectedNavIndex,
      onNavigationSelected: (index) {
        setState(() => _selectedNavIndex = index);
      },
      showSearch: true,
      rightPanel: GabonCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Apercu',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'Resume de votre activite et notifications recentes.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const GabonSectionTitle(
                  title: 'Tableau de bord',
                  subtitle:
                      'Vous etes connecte. Bienvenue dans votre espace.',
                ),
                const SizedBox(height: 16),
                GabonPrimaryButton(
                  label: 'Deconnexion',
                
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 520;
                if (wide) {
                  return Row(
                    children: const [
                      Expanded(
                        child: GabonStatChip(
                          label: 'Projets actifs',
                          value: '12',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: GabonStatChip(
                          label: 'Messages',
                          value: '5',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: GabonStatChip(
                          label: 'Taches',
                          value: '8',
                        ),
                      ),
                    ],
                  );
                }
                return Column(
                  children: const [
                    GabonStatChip(label: 'Projets actifs', value: '12'),
                    SizedBox(height: 12),
                    GabonStatChip(label: 'Messages', value: '5'),
                    SizedBox(height: 12),
                    GabonStatChip(label: 'Taches', value: '8'),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Activite recente',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            const GabonFeedCard(
              author: 'Equipe Gabon Design',
              content:
                  'Mise a jour du theme et des composants disponibles dans votre espace.',
              location: 'Libreville',
            ),
            const SizedBox(height: 12),
            const GabonFeedCard(
              author: 'Vous',
              content: 'Connexion reussie — acces au tableau de bord.',
            ),
          ],
        ),
      ),
    );
  }
}
