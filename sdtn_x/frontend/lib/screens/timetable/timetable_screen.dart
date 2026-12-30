import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CampusAppShell(
      title: 'Timetable & Academic Calendar',
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Daily & weekly timetable module — wired in Phase 11.'),
        ),
      ),
    );
  }
}
