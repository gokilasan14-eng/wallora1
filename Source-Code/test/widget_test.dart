import 'package:flutter_test/flutter_test.dart';

import 'package:wallora/app.dart';

void main() {
  testWidgets('Wallora app shell renders navigation', (tester) async {
    await tester.pumpWidget(const WalloraApp());

    expect(find.text('Wallora'), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Walls'), findsWidgets);
    expect(find.text('Activities'), findsWidgets);
    expect(find.text('Profile'), findsOneWidget);
  });
}
