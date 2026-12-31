import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('KosFinder Mini search, empty state, and favorite toggle work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    // 1. 6 data kos terlihat
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Teratai'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(6));

    // 2. Cari "mel"
    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pumpAndSettle();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);

    // 3. Cari "MEL" (case-insensitive)
    await tester.enterText(find.byType(TextField), 'MEL');
    await tester.pumpAndSettle();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);

    // 4. Cari "xyz" -> Kos tidak ditemukan
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);

    // 5. Reset pencarian lalu klik favorit 2x (on -> off)
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();

    final firstFavButton = find.byType(IconButton).first;
    await tester.tap(firstFavButton);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(firstFavButton);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsNothing);
  });
}
