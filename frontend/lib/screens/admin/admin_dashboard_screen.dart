import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_profile_card.dart';
import '../../widgets/stat_card.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return CampusAppShell(
      title: 'Administration Dashboard',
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
                  fullName: user?.fullName ?? 'Campus Administrator',
                  collegeId: user?.collegeId ?? 'ADMIN-01',
                  subtitle: 'SDTn-X Governance & RBAC Console',
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900 ? 4 : 2;
                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.45,
                      children: const [
                        StatCard(
                          title: 'Pending Approvals',
                          value: '—',
                          subtitle: 'Student & faculty accounts',
                          icon: Icons.verified_user_rounded,
                        ),
                        StatCard(
                          title: 'Departments',
                          value: '—',
                          subtitle: 'Branches & semesters',
                          icon: Icons.apartment_rounded,
                        ),
                        StatCard(
                          title: 'Results Status',
                          value: 'Draft',
                          subtitle: 'Controlled publication',
                          icon: Icons.publish_rounded,
                        ),
                        StatCard(
                          title: 'Audit Logs',
                          value: 'Active',
                          subtitle: 'All sensitive actions',
                          icon: Icons.security_rounded,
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
