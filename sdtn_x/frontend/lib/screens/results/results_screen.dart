import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CampusAppShell(
      title: 'Results Portal',
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('SGPA, CGPA & semester results module — wired in Phase 9.'),
        ),
      ),
    );
  }
}
