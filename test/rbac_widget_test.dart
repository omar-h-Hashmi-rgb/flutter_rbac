import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_rbac/rbac/smart_screen.dart';
import 'package:flutter_rbac/rbac/ui_components.dart';
import 'package:flutter_rbac/rbac/app_theme.dart';

void main() {
  testWidgets('SmartScreen dynamically reflows out restricted widgets on role change', (WidgetTester tester) async {
    // Pump the app with Riverpod implicitly providing state
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const SmartScreen(),
        ),
      ),
    );

    // Initial default state is Guest. Tap 'Admin' to switch roles.
    await tester.tap(find.text('Admin'));
    
    // pumpAndSettle waits for the 500ms API delay (AuthService) AND appearance animations.
    await tester.pumpAndSettle();

    // Verify Admin-only widget appears in the tree
    expect(find.byType(RevenueChartCard), findsOneWidget);

    // Tap to switch to standard user
    await tester.tap(find.text('Standard'));
    
    // Wait for the AuthService delay and smooth disappearance animations
    await tester.pumpAndSettle();

    // Verify the Admin-only widget is instantly removed from the widget tree!
    expect(find.byType(RevenueChartCard), findsNothing);
  });
}
