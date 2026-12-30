import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_controls.dart';
import '../../widgets/glass_profile_card.dart';
import '../../widgets/stat_card.dart';

class FacultyDashboardScreen extends ConsumerWidget {
  const FacultyDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return CampusAppShell(
      title: 'Faculty Portal',
      floatingActionButton: GlassFloatingActionButton(
        tooltip: 'Mark Attendance',
        icon: Icons.how_to_reg_rounded,
        onPressed: () => context.go('/attendance'),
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
                GlassProfileCard(
                  fullName: user?.fullName ?? 'Demo Faculty',
                  collegeId: user?.collegeId ?? 'DEMO-FAC01',
                  subtitle: 'Department of CSE • Assistant Professor (Demo)',
                  onTap: () => context.go('/profile'),
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900 ? 3 : 2;
                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.5,
                      children: [
                        StatCard(
                          title: 'Assigned Subjects',
                          value: '3',
                          subtitle: 'Demo semester load',
                          icon: Icons.book_rounded,
                          onTap: () => context.go('/syllabus'),
                        ),
                        StatCard(
                          title: 'Attendance',
                          value: 'Mark',
                          subtitle: 'Daily class register',
                          icon: Icons.how_to_reg_rounded,
                          onTap: () => context.go('/attendance'),
                        ),
                        StatCard(
                          title: 'Schedule',
                          value: 'View',
                          subtitle: 'Weekly timetable',
                          icon: Icons.calendar_today_rounded,
                          onTap: () => context.go('/timetable'),
                        ),
                      ],
                    );
                  },
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
