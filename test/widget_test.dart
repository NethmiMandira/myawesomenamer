// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:my_awesome_namer/main.dart';

void main() {
  testWidgets('Can like a pair and see it in favorites', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Generator page shows the main actions.
    expect(find.text('Like'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Add current word pair to favorites.
    await tester.tap(find.text('Like'));
    await tester.pumpAndSettle();

    // Open Favorites page and verify one item exists.
    await tester.tap(find.text('Favorites').first);
    await tester.pumpAndSettle();

    expect(find.textContaining('You have 1 favorites:'), findsOneWidget);
  });
}
