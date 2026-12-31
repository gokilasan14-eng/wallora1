import 'package:flutter_test/flutter_test.dart';

import 'package:wallora/app.dart';

void main() {
  testWidgets('Splash navigates to welcome screen', (tester) async {
    await tester.pumpWidget(const WalloraApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Wallora'), findsOneWidget);
    expect(find.text('Connect  •  Create  •  Collaborate'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 3000));
    await tester.pumpAndSettle();

    expect(find.text('Bring your community\nwalls to life.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });
}
