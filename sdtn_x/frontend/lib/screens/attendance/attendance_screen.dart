import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CampusAppShell(
      title: 'Attendance Management',
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Daily & subject-wise attendance module — wired in Phase 6.'),
        ),
      ),
    );
  }
}
