import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:meteo_mc2/main_csv.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Hourly list contains expected temperature (CSV flavor)', (
    tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();

    // On cherche "18.5°C" (doit exister d'après forecast.csv)
    final expected = find.text('18.5°C');

    // La liste fait 72 items : on scrolle par étapes raisonnables.
    var found = expected.evaluate().isNotEmpty;
    for (int i = 0; i < 12 && !found; i++) {
      await tester.fling(
        find.byType(Scrollable).first,
        const Offset(0, -500),
        1000,
      );
      await tester.pumpAndSettle();
      found = expected.evaluate().isNotEmpty;
    }

    expect(found, true, reason: 'Expected "18.5°C" not found in hourly list.');
  });
}
