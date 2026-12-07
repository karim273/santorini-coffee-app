import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:santorini_coffee_app/main.dart';
import 'package:santorini_coffee_app/screens/menu_screen.dart';

void main() {
  testWidgets(
      'Santorini Coffee App renders all tabs, customizes drink, and confirms bag order',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SantoriniApp());

    // Home screen loads with brand heading and View Menu CTA
    expect(find.text('Welcome to Santorini Coffee'), findsOneWidget);
    expect(find.text('View Menu'), findsOneWidget);

    // Switch to Menu tab
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(MenuScreen),
        matching: find.widgetWithText(ChoiceChip, 'CLASSIC VERSION'),
      ),
      findsOneWidget,
    );
    expect(find.text('ESPRESSO'), findsOneWidget);

    // Tap ESPRESSO to navigate to ProductDetailScreen
    await tester.tap(find.text('ESPRESSO'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.text('Select Cup Size'), findsOneWidget);
    expect(find.text('Customize Add-Ons'), findsOneWidget);

    // Select Medium (+1.5 TND -> 4.5 TND) and Add to Bag
    await tester.tap(find.text('Medium'));
    await tester.pumpAndSettle();
    final Finder addToBagBtn = find.textContaining('Add to Bag');
    await tester.scrollUntilVisible(addToBagBtn, 200);
    await tester.tap(addToBagBtn);
    await tester.pumpAndSettle();
    expect(find.byType(Badge), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    // Open Order Bag and confirm order
    await tester.tap(find.byTooltip('Open Order Bag'));
    await tester.pumpAndSettle();
    expect(find.text('Your Order Bag'), findsOneWidget);
    expect(find.text('ESPRESSO'), findsOneWidget);
    await tester.tap(find.text('Confirm Order'));
    await tester.pumpAndSettle();
    expect(find.text('Order confirmed for Counter Pickup!'), findsOneWidget);

    // Visit Gallery, About, and Contact tabs
    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();
    expect(find.text('Our Coffee Gallery'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('About Santorini Coffee'), findsOneWidget);

    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();
    expect(find.text('Contact Us'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Find Us'), 300);
    expect(find.text('Find Us'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Open in Maps'), 300);
    expect(find.text('Open in Maps'), findsOneWidget);
  });
}
