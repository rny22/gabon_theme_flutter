import 'package:flutter/material.dart';

import '../gabon_design/gabon.dart';
import 'gabon_auth_illustration.dart';
import 'gabon_password_changed_success_page.dart';

class GabonForgotPasswordPage extends StatelessWidget {
  const GabonForgotPasswordPage({super.key});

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
                          title: 'Mot de passe oublie',
                          subtitle:
                              'Indiquez votre e-mail. Vous recevrez un lien '
                              'pour reinitialiser votre mot de passe.',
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
                                hintText: 'Adresse e-mail',
                                
                              ),
                              const SizedBox(height: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  GabonPrimaryButton(
                                    label: 'Envoyer le lien',
                                    
                                    onPressed: () {
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const GabonPasswordChangedSuccessPage(),
                                        ),
                                      );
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
