import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/views/menu_screen.dart';

Future<void> pumpAppAndLoad(WidgetTester tester) async {
  await tester.pumpWidget(const SouthseaCinemaApp());
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 500)),
  );
  await tester.pump();
}

void main() {
  group('App smoke tests', () {
    testWidgets('App displays MenuScreen as home', (WidgetTester tester) async {
      await pumpAppAndLoad(tester);
      expect(find.byType(MenuScreen), findsOneWidget);
      expect(find.text('Now Showing'), findsOneWidget);
    });

    testWidgets('Displays movie cards with names and prices',
        (WidgetTester tester) async {
      await pumpAppAndLoad(tester);
      expect(find.text('Deadpool vs wolverine'), findsOneWidget);
      expect(find.text('Ali G, who iz i'), findsOneWidget);
      expect(find.text('£5.00'), findsWidgets);
      expect(find.text('Book'), findsWidgets);
    });
  });
}