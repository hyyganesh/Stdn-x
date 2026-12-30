import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_constants.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import 'glass_navigation_bar.dart';
import 'liquid_background.dart';

/// Responsive Liquid Glass shell:
/// - Mobile/Narrow: iPhone-style floating GlassNavigationBar (Home, Academics, Attendance, Notifications, Profile)
/// - Web/Wide: Translucent glass sidebar + full navigation
class CampusAppShell extends ConsumerWidget {
  const CampusAppShell({
    super.key,
    required this.title,
    required this.body,
    this.floatingActionButton,
  });

  final String title;
  final Widget body;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final role = auth.user?.role ?? 'student';
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final currentPath = GoRouterState.of(context).uri.path;

    final bottomDestinations = <GlassNavDestination>[
      GlassNavDestination(
        label: 'Home',
        icon: Icons.home_rounded,
        route: '/$role',
      ),
      const GlassNavDestination(
        label: 'Academics',
        icon: Icons.menu_book_rounded,
        route: '/syllabus',
      ),
      const GlassNavDestination(
        label: 'Attendance',
        icon: Icons.fact_check_rounded,
        route: '/attendance',
      ),
      const GlassNavDestination(
        label: 'Alerts',
        icon: Icons.notifications_rounded,
        route: '/notifications',
      ),
      const GlassNavDestination(
        label: 'Profile',
        icon: Icons.person_rounded,
        route: '/profile',
      ),
    ];

    int activeBottomIndex = bottomDestinations.indexWhere(
      (d) => currentPath == d.route,
    );
    if (activeBottomIndex < 0) activeBottomIndex = 0;

    final drawerItems = <GlassNavDestination>[
      GlassNavDestination(
        label: 'Dashboard',
        icon: Icons.dashboard_rounded,
        route: '/$role',
      ),
      const GlassNavDestination(
        label: 'Attendance',
        icon: Icons.fact_check_rounded,
        route: '/attendance',
      ),
      const GlassNavDestination(
        label: 'Question Bank',
        icon: Icons.library_books_rounded,
        route: '/question-bank',
      ),
      const GlassNavDestination(
        label: 'Syllabus',
        icon: Icons.menu_book_rounded,
        route: '/syllabus',
      ),
      const GlassNavDestination(
        label: 'Results',
        icon: Icons.analytics_rounded,
        route: '/results',
      ),
      const GlassNavDestination(
        label: 'Timetable',
        icon: Icons.calendar_month_rounded,
        route: '/timetable',
      ),
      const GlassNavDestination(
        label: 'Notifications',
        icon: Icons.notifications_rounded,
        route: '/notifications',
      ),
      const GlassNavDestination(
        label: 'Profile',
        icon: Icons.person_rounded,
        route: '/profile',
      ),
      const GlassNavDestination(
        label: 'Settings',
        icon: Icons.settings_rounded,
        route: '/settings',
      ),
    ];

    Widget buildSidebar() {
      return ListView(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.appName,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                Text(
                  AppConstants.fullName,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const Divider(),
          for (final item in drawerItems)
            ListTile(
              selected: currentPath == item.route,
              leading: Icon(item.icon),
              title: Text(item.label),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              onTap: () {
                if (!isWide) Navigator.of(context).pop();
                context.go(item.route);
              },
            ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: const Text('Sign Out'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onTap: () {
              ref.read(authProvider.notifier).logout();
              context.go('/login');
            },
          ),
        ],
      );
    }

    return LiquidBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        appBar: AppBar(
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          actions: [
            IconButton(
              tooltip: 'Notifications',
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () => context.go('/notifications'),
            ),
            IconButton(
              tooltip: isDark ? 'Light Mode' : 'Dark Mode',
              icon: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              ),
              onPressed: () {
                ref.read(themeModeProvider.notifier).state =
                    isDark ? ThemeMode.light : ThemeMode.dark;
              },
            ),
          ],
        ),
        drawer: isWide ? null : Drawer(child: buildSidebar()),
        floatingActionButton: floatingActionButton,
        bottomNavigationBar: isWide
            ? null
            : GlassNavigationBar(
                destinations: bottomDestinations,
                currentIndex: activeBottomIndex,
                onSelected: (idx) => context.go(bottomDestinations[idx].route),
              ),
        body: Row(
          children: [
            if (isWide)
              Container(
                width: 248,
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .surface
                      .withValues(alpha: 0.65),
                  border: Border(
                    right: BorderSide(
                      color: Colors.white.withValues(alpha: isDark ? 0.1 : 0.7),
                    ),
                  ),
                ),
                child: buildSidebar(),
              ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
