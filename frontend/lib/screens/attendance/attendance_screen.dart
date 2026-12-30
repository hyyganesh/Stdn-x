import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_attendance_card.dart';
import '../../widgets/glass_card.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const subjects = [
      ('Operating Systems', 'CS401', 26, 29, 0.90),
      ('Database Management Systems', 'CS402', 24, 28, 0.86),
      ('Computer Networks', 'CS403', 21, 26, 0.81),
      ('Software Engineering', 'CS404', 18, 25, 0.72),
    ];

    return CampusAppShell(
      title: 'Attendance Tracker',
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const GlassAttendanceCard(
                  percentage: 0.86,
                  statusLabel: '86% Overall • Eligible for Exams',
                  subtitle: 'Demo attendance data • Updated daily by faculty',
                ),
                const SizedBox(height: 14),
                Text(
                  'Subject-Wise Breakdown (Demo)',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                for (final (name, code, attended, total, pct) in subjects) ...[
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '$code • $name',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            Text(
                              '${(pct * 100).round()}%',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: pct >= 0.75
                                    ? const Color(0xFF16A34A)
                                    : const Color(0xFFD97706),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: pct,
                          minHeight: 7,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$attended / $total classes attended'
                          '${pct < 0.75 ? ' • Shortage Warning (<75%)' : ''}',
                          style: Theme.of(context).textTheme.bodySmall,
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
