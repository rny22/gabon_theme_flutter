import 'package:flutter/material.dart';

import '../gabon_design/gabon.dart';
import 'gabon_auth_illustration.dart';
import 'gabon_dashboard_page.dart';
import 'gabon_forgot_password_page.dart';
import 'gabon_sign_up_page.dart';

class GabonLoginPage extends StatelessWidget {
  const GabonLoginPage({super.key});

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
                          title: 'Connexion',
                          subtitle: 'Accedez a votre espace en toute securite.',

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
                              Text(
                                'Bienvenue',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Connectez-vous pour continuer.',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 20),
                              const GabonTextField(
                                hintText: 'Adresse e-mail',
                                
                              ),
                              const SizedBox(height: 12),
                              const GabonTextField(
                                hintText: 'Mot de passe',
                                
                                obscureText: true,
                              ),
                              const SizedBox(height: 4),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const GabonSignUpPage(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Pas encore de compte ? Creer un compte',
                                ),
                              ),
                              const SizedBox(height: 4),
                              Align(
                                alignment: Alignment.center,
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) =>
                                            const GabonForgotPasswordPage(),
                                      ),
                                    );
                                  },
                                  child: const Text('Mot de passe oublie ?'),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  GabonPrimaryButton(
                                    label: 'Se connecter',
                                    onPressed: () {
                                      GabonToast.success(
                                        context,
                                        'Connexion reussie.',
                                      );
                                      Navigator.of(context)
                                          .pushReplacement(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const GabonDashboardPage(),
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  GabonOutlineButton(
                                    label: 'Retour',
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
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
