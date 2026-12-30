import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sdtnx_app/screens/authentication/login_screen.dart';
import 'package:sdtnx_app/widgets/glass_attendance_card.dart';
import 'package:sdtnx_app/widgets/glass_navigation_bar.dart';

void main() {
  testWidgets('LoginScreen renders demo quick-fill chips and sign in button',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: LoginScreen()),
      ),
    );

    expect(find.text('Campus Portal Sign In'), findsOneWidget);
    expect(find.text('STUDENT'), findsOneWidget);
    expect(find.text('PRINCIPAL'), findsOneWidget);
    expect(find.text('CHAIRMAN'), findsOneWidget);
    expect(find.text('Sign In as STUDENT'), findsOneWidget);
  });

  testWidgets('GlassAttendanceCard displays percentage and status',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: GlassAttendanceCard(
            percentage: 0.86,
            statusLabel: 'On Track',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('86%'), findsOneWidget);
    expect(find.text('On Track'), findsOneWidget);
  });

  testWidgets('GlassNavigationBar renders 5 destinations',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: GlassNavigationBar(
            currentIndex: 0,
            onSelected: (_) {},
            destinations: const [
              GlassNavDestination(label: 'Home', icon: Icons.home, route: '/'),
              GlassNavDestination(
                  label: 'Academics', icon: Icons.book, route: '/syllabus'),
              GlassNavDestination(
                  label: 'Attendance', icon: Icons.check, route: '/attendance'),
              GlassNavDestination(
                  label: 'Alerts', icon: Icons.notifications, route: '/alerts'),
              GlassNavDestination(
                  label: 'Profile', icon: Icons.person, route: '/profile'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Academics'), findsOneWidget);
    expect(find.text('Attendance'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
