// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:taskflow_pro/main.dart';
import 'package:taskflow_pro/screens/auth/signup_screen.dart';
import 'package:taskflow_pro/services/storage_service.dart';

void main() {
  testWidgets('shows the premium task launch experience', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('TaskFlow'), findsOneWidget);
    expect(find.text('Plan smarter. Finish faster.'), findsOneWidget);
  });

  testWidgets('signup redirects to login without auto-login', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MaterialApp(home: SignupScreen()));

    await tester.enterText(find.byType(TextFormField).at(0), 'Munazza');
    await tester.enterText(find.byType(TextFormField).at(1), 'munazza@example.com');
    await tester.enterText(find.byType(TextFormField).at(2), 'password123');
    await tester.enterText(find.byType(TextFormField).at(3), 'password123');
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(await StorageService.instance.isLoggedIn(), isFalse);
  });
}
