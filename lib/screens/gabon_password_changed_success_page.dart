import 'package:flutter/material.dart';

import '../gabon_design/gabon.dart';
import 'gabon_auth_illustration.dart';

class GabonPasswordChangedSuccessPage extends StatelessWidget {
  const GabonPasswordChangedSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GabonScreen(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const GabonSection(
                      spacingBottom: 16,
                      child: GabonSectionTitle(
                        title: 'Bravo !',
                        subtitle: 'Votre mot de passe a bien été mis à jour.',
                      ),
                    ),
                    GabonSection(
                      spacingBottom: 0,
                      child: GabonCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const GabonAuthIllustration(height: 120),
                            const SizedBox(height: 12),
                            Icon(
                              Icons.check_circle_outline,
                              size: 72,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Félicitations !',
                              style: Theme.of(context).textTheme.titleLarge,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Votre mot de passe a été modifié avec succès.',
                              style: Theme.of(context).textTheme.bodyLarge,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            GabonPrimaryButton(
                              label: 'Retour a la connexion',
                              
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.06),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
