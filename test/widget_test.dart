

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:week15_navigation_forms/main.dart';

void main() {
  testWidgets('Validates empty inputs and navigates only on valid submission',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Week15NavigationFormsApp());

    expect(find.text('Registration Form'), findsOneWidget);
    expect(find.text('Submission Confirmed!'), findsNothing);

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(
      find.text('Full Name is required. Please enter your name.'),
      findsOneWidget,
    );
    expect(
      find.text('Email Address is required. Please enter your email.'),
      findsOneWidget,
    );
    expect(find.text('Submission Confirmed!'), findsNothing);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Juan Dela Cruz',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'juan.delacruz@ntc.edu.ph',
    );

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Submission Confirmed!'), findsOneWidget);
    expect(find.text('Juan Dela Cruz'), findsOneWidget);
    expect(find.text('juan.delacruz@ntc.edu.ph'), findsOneWidget);

    await tester.tap(find.text('Back to Form'));
    await tester.pumpAndSettle();
    expect(find.text('Registration Form'), findsOneWidget);
  });
}