import 'package:flutter/material.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_notification_panel.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CampusAppShell(
      title: 'Notifications',
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate(const [
                GlassNotificationPanel(
                  items: [
                    NotificationPreviewItem(
                      title: 'Mid-Term Exam Timetable Released (Demo)',
                      category: 'Examinations',
                      timeAgo: '2h ago',
                      isUnread: true,
                    ),
                    NotificationPreviewItem(
                      title: 'Semester IV Attendance Summary Updated',
                      category: 'Attendance',
                      timeAgo: '1d ago',
                      isUnread: true,
                    ),
                    NotificationPreviewItem(
                      title: 'Campus Tech Symposium Registration Open',
                      category: 'Events',
                      timeAgo: '3d ago',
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
