import 'package:flutter/material.dart';

import '../gabon_design/gabon.dart';
import 'gabon_auth_illustration.dart';

class GabonSignUpPage extends StatelessWidget {
  const GabonSignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: GabonScreen(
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
                          title: 'Creation de compte',
                          subtitle:
                              'Remplissez le formulaire pour creer votre compte.',
                        ),
                      ),
                      GabonSection(
                        spacingBottom: 0,
                        child: GabonCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const GabonAuthIllustration(),
                              const SizedBox(height: 16),
                              const GabonTextField(
                                hintText: 'Nom complet',
                                
                              ),
                              const SizedBox(height: 12),
                              const GabonTextField(
                                hintText: 'Adresse e-mail',
                                
                              ),
                              const SizedBox(height: 12),
                              const GabonTextField(
                                hintText: 'Mot de passe',
                                
                                obscureText: true,
                              ),
                              const SizedBox(height: 12),
                              const GabonTextField(
                                hintText: 'Confirmer le mot de passe',
                                
                                obscureText: true,
                              ),
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text(
                                  'Deja un compte ? Se connecter',
                                ),
                              ),
                              const SizedBox(height: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  GabonPrimaryButton(
                                    label: 'Creer mon compte',
                                    
                                    onPressed: () {
                                      GabonToast.success(
                                        context,
                                        'Compte cree (demo).',
                                      );
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  GabonOutlineButton(
                                    label: 'Retour',
                                    
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                  ),
                                ],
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
      ),
    );
  }
}
