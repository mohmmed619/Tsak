// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:not/main.dart';

// void main() {
//   testWidgets('adding a task closes the dialog without controller errors', (
//     tester,
//   ) async {
//     await tester.pumpWidget(const MyApp());
// //
//     await tester.tap(find.byType(FloatingActionButton));
//     await tester.pumpAndSettle();

//     await tester.enterText(find.byType(TextField), 'New task');
//     await tester.tap(find.text('إضافة'));
//     await tester.pumpAndSettle();

//     expect(find.text('New task'), findsOneWidget);
//     expect(tester.takeException(), isNull);
//   });
// }
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:not/main.dart';

void main() {
  testWidgets('adding a task closes the dialog without controller errors', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'New task');
    await tester.tap(find.text('إضافة'));
    await tester.pumpAndSettle();

    expect(find.text('New task'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
