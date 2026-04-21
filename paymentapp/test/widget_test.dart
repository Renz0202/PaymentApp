import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:paymentapp/main.dart';

void main() {
  testWidgets('shows product details and updates quantity', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PaymentApp());

    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Wireless Headphones'), findsOneWidget);
    expect(find.text('₱79.99'), findsOneWidget);
    expect(find.text('Total: ₱79.99'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('Total: ₱159.98'), findsOneWidget);
  });
}
