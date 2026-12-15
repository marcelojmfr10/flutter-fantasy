import 'package:flutter/material.dart';
import 'package:flutter_fantasy/app/composition/predictions.providers.dart';
import 'package:flutter_fantasy/predictions/presentation/pages/match_predictions_page.dart';
import 'package:flutter_fantasy/predictions/presentation/pages/prediction_edit_page.dart';
import 'package:flutter_fantasy/shared/presentation/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

/// En las pruebas, un desbordamiento de layout hace fallar el test.
void main() {
  final match = buildMatch(date: DateTime.utc(2099));
  final repository = InMemoryPredictionRepository([buildPrediction(match)]);

  Future<void> pumpAt360(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [predictionRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: page,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('ver pronósticos cabe en 360 dp', (tester) async {
    await pumpAt360(tester, const MatchPredictionsPage(groupId: 2, matchId: 1));

    expect(find.textContaining('Nombre Muy Largo'), findsOneWidget);
  });

  testWidgets('editar pronóstico guarda y cabe en 360 dp', (tester) async {
    await pumpAt360(tester, const PredictionEditPage(predictionId: 7));

    await tester.enterText(find.byType(TextFormField).at(0), '3');
    await tester.enterText(find.byType(TextFormField).at(1), '0');
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();

    expect(repository.saved!.goalsLocal, 3);
  });
}
