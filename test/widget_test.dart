import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valkryia/screens/welcome/welcome_screen.dart';
import 'package:valkryia/theme/app_theme.dart';

void main() {
  testWidgets('Welcome screen renders brand copy', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const WelcomeScreen(),
      ),
    );
    expect(find.text('Your body speaks in patterns.'), findsOneWidget);
    expect(find.text('Start your journey'), findsOneWidget);
  });
}
