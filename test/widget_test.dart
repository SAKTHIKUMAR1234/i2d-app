import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:i2d_app/app.dart';

void main() {
  testWidgets('login screen shows fields and sign in button', (tester) async {
    await tester.pumpWidget(const I2DApp());

    expect(find.text('I2D'), findsOneWidget);
    expect(find.byKey(const Key('org-field')), findsOneWidget);
    expect(find.byKey(const Key('username-field')), findsOneWidget);
    expect(find.byKey(const Key('password-field')), findsOneWidget);
    expect(find.byKey(const Key('sign-in-button')), findsOneWidget);
  });

  testWidgets('tapping sign in shows not connected message', (tester) async {
    await tester.pumpWidget(const I2DApp());

    await tester.tap(find.byKey(const Key('sign-in-button')));
    await tester.pump();

    expect(find.text('Not connected yet'), findsOneWidget);
  });
}
