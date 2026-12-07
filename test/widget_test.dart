import 'package:flutter_test/flutter_test.dart';

import 'package:not/main.dart';

void main() {
  testWidgets('Splash screen shows Task Manager', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Task Manager'), findsOneWidget);
  });
}
