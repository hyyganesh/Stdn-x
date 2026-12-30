import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sdtnx_campus_erp/screens/erp_login_screen.dart';

void main() {
  testWidgets('ErpLoginScreen renders role dropdown and demo chips',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ErpLoginScreen()));
    expect(find.text('SDTn-X Campus ERP'), findsOneWidget);
    expect(find.text('PRINCIPAL'), findsOneWidget);
    expect(find.text('CHAIRMAN'), findsOneWidget);
  });
}
