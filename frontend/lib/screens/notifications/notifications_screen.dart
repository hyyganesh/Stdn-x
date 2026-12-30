import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CampusAppShell(
      title: 'Notifications',
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Academic & campus notifications — wired in Phase 12.'),
        ),
      ),
    );
  }
}
