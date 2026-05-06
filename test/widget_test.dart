import 'package:flutter_test/flutter_test.dart';

import 'package:gabon_theme_flutter/main.dart';

void main() {
  testWidgets('Affiche la page d accueil Gabon', (WidgetTester tester) async {
    // Construit l'application.
    await tester.pumpWidget(const GabonDemoApp());

    // Vérifie les éléments clés visibles sur la page.
    expect(find.text('Gabon Design Demo'), findsOneWidget);
    expect(find.text('Commencer'), findsOneWidget);
  });

  testWidgets('Le bouton Commencer ouvre la page de connexion', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GabonDemoApp());

    await tester.tap(find.text('Commencer'));
    await tester.pumpAndSettle();

    expect(find.text('Connexion'), findsOneWidget);
  });
}
