import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:surname_mobprog/main.dart';

void main() {
  testWidgets('starts on the feed and switches between tabs', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
    expect(find.text('Steve Rogers'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();
    expect(find.text('Post: Weekend market').first, findsOneWidget);

    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();
    expect(find.text('Steve Rogers'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('profile supports following, posts, about and photos', (
    tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(BottomNavigationBar), matching: find.byIcon(Icons.person)));
    await tester.pumpAndSettle();
    expect(find.text('blehh'), findsOneWidget);
    expect(find.image(const AssetImage('assets/images/blehh.png')), findsOneWidget);
    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();
    expect(find.text('19093 followers · 96 following'), findsOneWidget);
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('About me'), findsOneWidget);
    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
