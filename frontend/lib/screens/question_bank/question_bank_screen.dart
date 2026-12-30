import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';

class QuestionBankScreen extends StatelessWidget {
  const QuestionBankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CampusAppShell(
      title: 'Previous Year Question Bank',
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Question paper PDF library — wired in Phase 7.'),
        ),
      ),
    );
  }
}
