import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/stat_card.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const marks = [
      ('CS401 • Operating Systems', 28, 61, 'A+'),
      ('CS402 • Database Management Systems', 27, 58, 'A'),
      ('CS403 • Computer Networks', 25, 55, 'A'),
    ];

    return CampusAppShell(
      title: 'Results Portal',
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: const [
                    Expanded(
                      child: StatCard(
                        title: 'Current SGPA',
                        value: '8.85',
                        subtitle: 'Semester IV (Demo)',
                        icon: Icons.analytics_rounded,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        title: 'Cumulative CGPA',
                        value: '8.74',
                        subtitle: 'Published by Admin',
                        icon: Icons.workspace_premium_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                for (final (sub, internal, external, grade) in marks) ...[
                  GlassCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sub,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                'Internal: $internal/30 • External: $external/70 • Total: ${internal + external}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          child: Text(
                            grade,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
