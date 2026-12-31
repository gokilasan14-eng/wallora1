import 'package:flutter_test/flutter_test.dart';

import 'package:wallora/app.dart';

void main() {
  testWidgets('Splash screen shows Wallora branding and navigates', (tester) async {
    await tester.pumpWidget(const WalloraApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Wallora'), findsOneWidget);
    expect(find.text('Connect  •  Create  •  Collaborate'), findsOneWidget);
    expect(find.text('Loading your creative space...'), findsOneWidget);

    // Let the splash timer complete and transition to the main shell.
    await tester.pump(const Duration(milliseconds: 3000));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Walls'), findsWidgets);
    expect(find.text('Activities'), findsWidgets);
    expect(find.text('Profile'), findsOneWidget);
  });
}
