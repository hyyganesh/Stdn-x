import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_card.dart';

class QuestionBankScreen extends StatefulWidget {
  const QuestionBankScreen({super.key});

  @override
  State<QuestionBankScreen> createState() => _QuestionBankScreenState();
}

class _QuestionBankScreenState extends State<QuestionBankScreen> {
  String _query = '';

  static const _papers = [
    ('CS401 • Operating Systems', 'Semester', '2025', 'R22'),
    ('CS402 • Database Management Systems', 'Mid-1', '2025', 'R22'),
    ('CS403 • Computer Networks', 'Semester', '2024', 'R22'),
    ('CS404 • Software Engineering', 'Supplementary', '2024', 'R22'),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _papers
        .where((p) => p.$1.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return CampusAppShell(
      title: 'Question Bank',
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search subject or code (e.g. CS401)...',
                      prefixIcon: Icon(Icons.search_rounded),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                const SizedBox(height: 14),
                for (final (title, type, year, reg) in filtered) ...[
                  GlassCard(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Demo PDF preview: $title ($year)')),
                      );
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.picture_as_pdf_rounded, size: 32),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                '$type • $year • Regulation $reg (Demo)',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.download_rounded),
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
