import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/erp_login_screen.dart';

void main() {
  runApp(const SdtnXCampusErpApp());
}

class SdtnXCampusErpApp extends StatelessWidget {
  const SdtnXCampusErpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SDTn-X Campus ERP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A2540)),
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: const ErpLoginScreen(),
    );
  }
}
