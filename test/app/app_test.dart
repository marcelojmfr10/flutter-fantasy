import 'package:flutter_fantasy/app/composition/core.providers.dart';
import 'package:flutter_fantasy/app/presentation/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  testWidgets('sin sesión arranca en inicio y va al login', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          apiUrlProvider.overrideWithValue('https://test/'),
          sessionStorageProvider.overrideWithValue(InMemorySessionStorage()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Password'), findsOneWidget);
  });
}
