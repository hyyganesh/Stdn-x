import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_attendance_card.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_controls.dart';
import '../../widgets/glass_notification_panel.dart';
import '../../widgets/glass_profile_card.dart';
import '../../widgets/stat_card.dart';

class StudentDashboardScreen extends ConsumerWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return CampusAppShell(
      title: 'SDTn-X Campus',
      floatingActionButton: GlassFloatingActionButton(
        tooltip: 'Quick QR ID',
        icon: Icons.qr_code_2_rounded,
        onPressed: () => context.go('/profile'),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Floating welcome & glass profile widget
                GlassProfileCard(
                  fullName: user?.fullName ?? 'Demo Student',
                  collegeId: user?.collegeId ?? 'DEMO-24SDT1001',
                  subtitle: 'B.Tech CSE • Semester IV (Demo Data)',
                  onTap: () => context.go('/profile'),
                ),
                const SizedBox(height: 14),

                // Attendance percentage ring
                GlassAttendanceCard(
                  percentage: 0.86,
                  statusLabel: 'On Track (Above 75% Requirement)',
                  subtitle: 'Demo attendance summary • Tap for details',
                  onTap: () => context.go('/attendance'),
                ),
                const SizedBox(height: 14),

                // Upcoming exam + academic KPIs
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 700 ? 3 : 2;
                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.45,
                      children: [
                        StatCard(
                          title: 'Current CGPA',
                          value: '8.74',
                          subtitle: 'Demo academic record',
                          icon: Icons.grade_rounded,
                          onTap: () => context.go('/results'),
                        ),
                        StatCard(
                          title: 'Next Exam',
                          value: 'DBMS',
                          subtitle: 'Sample schedule',
                          icon: Icons.event_note_rounded,
                          onTap: () => context.go('/timetable'),
                        ),
                        StatCard(
                          title: 'Question Bank',
                          value: 'PDFs',
                          subtitle: 'Browse past papers',
                          icon: Icons.library_books_rounded,
                          onTap: () => context.go('/question-bank'),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 14),

                // Floating academic shortcuts
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Academic Shortcuts',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          ActionChip(
                            avatar: const Icon(Icons.fact_check_outlined, size: 18),
                            label: const Text('Attendance'),
                            onPressed: () => context.go('/attendance'),
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.menu_book_outlined, size: 18),
                            label: const Text('Syllabus'),
                            onPressed: () => context.go('/syllabus'),
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.library_books_outlined, size: 18),
                            label: const Text('Question Bank'),
                            onPressed: () => context.go('/question-bank'),
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.analytics_outlined, size: 18),
                            label: const Text('Results'),
                            onPressed: () => context.go('/results'),
                          ),
                          ActionChip(
                            avatar: const Icon(Icons.calendar_month_outlined, size: 18),
                            label: const Text('Timetable'),
                            onPressed: () => context.go('/timetable'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Glass notification panel
                GlassNotificationPanel(
                  onViewAll: () => context.go('/notifications'),
                  items: const [
                    NotificationPreviewItem(
                      title: 'Mid-Term Exam Schedule Published (Demo)',
                      category: 'Examinations',
                      timeAgo: '2h ago',
                      isUnread: true,
                    ),
                    NotificationPreviewItem(
                      title: 'Operating Systems Unit-3 Notes Uploaded',
                      category: 'Academics',
                      timeAgo: '1d ago',
                      isUnread: false,
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
