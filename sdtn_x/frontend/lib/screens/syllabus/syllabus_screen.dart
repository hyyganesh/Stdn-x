import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';

class SyllabusScreen extends StatelessWidget {
  const SyllabusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CampusAppShell(
      title: 'Digital Syllabus',
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Branch & semester-wise syllabus module — wired in Phase 8.'),
        ),
      ),
    );
  }
}
