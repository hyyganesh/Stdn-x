import 'package:go_router/go_router.dart';

import '../../screens/admin/admin_dashboard_screen.dart';
import '../../screens/attendance/attendance_screen.dart';
import '../../screens/authentication/login_screen.dart';
import '../../screens/faculty/faculty_dashboard_screen.dart';
import '../../screens/notifications/notifications_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/question_bank/question_bank_screen.dart';
import '../../screens/results/results_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/student/student_dashboard_screen.dart';
import '../../screens/syllabus/syllabus_screen.dart';
import '../../screens/timetable/timetable_screen.dart';

/// Central GoRouter configuration for SDTn-X Student & Campus Portal.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    GoRoute(path: '/student', builder: (_, __) => const StudentDashboardScreen()),
    GoRoute(path: '/faculty', builder: (_, __) => const FacultyDashboardScreen()),
    GoRoute(path: '/admin', builder: (_, __) => const AdminDashboardScreen()),
    GoRoute(path: '/principal', builder: (_, __) => const AdminDashboardScreen()),
    GoRoute(path: '/chairman', builder: (_, __) => const AdminDashboardScreen()),
    GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
    GoRoute(path: '/attendance', builder: (_, __) => const AttendanceScreen()),
    GoRoute(path: '/question-bank', builder: (_, __) => const QuestionBankScreen()),
    GoRoute(path: '/syllabus', builder: (_, __) => const SyllabusScreen()),
    GoRoute(path: '/results', builder: (_, __) => const ResultsScreen()),
    GoRoute(path: '/timetable', builder: (_, __) => const TimetableScreen()),
    GoRoute(path: '/notifications', builder: (_, __) => const NotificationsScreen()),
  ],
);
