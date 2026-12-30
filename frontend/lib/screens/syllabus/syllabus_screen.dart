import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_card.dart';

class SyllabusScreen extends StatelessWidget {
  const SyllabusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const subjects = [
      (
        'CS401 • Operating Systems',
        '4.0 Credits',
        'Unit 1: Process Management • Unit 2: CPU Scheduling • Unit 3: Memory & Paging'
      ),
      (
        'CS402 • Database Management Systems',
        '4.0 Credits',
        'Unit 1: ER Model • Unit 2: Relational Algebra & SQL • Unit 3: Normalization & Transactions'
      ),
    ];

    const faculty = [
      ('Dr. Demo Faculty', 'Assistant Professor • CSE', 'faculty.demo@sdtnx.com'),
      ('Prof. A. Kumar', 'Associate Professor • CSE', 'akumar.demo@sdtnx.com'),
    ];

    return CampusAppShell(
      title: 'Academics & Syllabus',
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  'Digital Syllabus (Demo)',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                for (final (title, credits, units) in subjects) ...[
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            Chip(label: Text(credits)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(units, style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 10),
                Text(
                  'Faculty Directory (Demo)',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                for (final (name, role, email) in faculty) ...[
                  GlassCard(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(child: Text(name[0])),
                      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text('$role\n$email'),
                      isThreeLine: true,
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
