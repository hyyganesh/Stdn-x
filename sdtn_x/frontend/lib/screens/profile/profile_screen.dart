import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/campus_app_shell.dart';
import '../../widgets/glass_attendance_card.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_controls.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final fullName = user?.fullName ?? 'Demo Student';
    final collegeId = user?.collegeId ?? 'DEMO-24SDT1001';
    final email = user?.email ?? 'demo.student@sdtnx.edu';
    final role = (user?.role ?? 'student').toUpperCase();

    return CampusAppShell(
      title: 'Smart Profile',
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Floating Digital Student ID Card
                GlassCard(
                  borderRadius: 26,
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Hero(
                            tag: 'profile-avatar',
                            child: Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [
                                    AppTheme.navyPrimary,
                                    AppTheme.accentBlue,
                                  ],
                                ),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2.5,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                fullName.substring(0, 1).toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 28,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  fullName,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '$role • $collegeId',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                Text(
                                  email,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Department & Branch',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                'CSE • Semester IV (Demo)',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'CGPA',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                '8.74 / 10.0',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: SizedBox(
                              width: 78,
                              height: 78,
                              child: CustomPaint(
                                painter: _QrMatrixPainter(seed: collegeId),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GlassButton(
                        label: 'Show Digital ID Card',
                        icon: Icons.badge_rounded,
                        onPressed: () {
                          showDialog<void>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('SDTn-X Digital ID'),
                              content: Text(
                                'Holder: $fullName\nID: $collegeId\nVerified Campus QR Token Active.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  child: const Text('Close'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Animated attendance indicator
                const GlassAttendanceCard(
                  percentage: 0.86,
                  statusLabel: 'Good Standing • 86% Overall',
                  subtitle: 'Demo attendance indicator',
                ),
                const SizedBox(height: 14),

                // Skills & Achievements
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Skills & Achievements (Demo)',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      const Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(label: Text('Flutter & Dart')),
                          Chip(label: Text('Python FastAPI')),
                          Chip(label: Text('PostgreSQL')),
                          Chip(label: Text('Campus Hackathon Finalist')),
                        ],
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

/// Deterministic geometric QR-style matrix painter for the student's digital ID.
class _QrMatrixPainter extends CustomPainter {
  const _QrMatrixPainter({required this.seed});
  final String seed;

  @override
  void paint(Canvas canvas, Size size) {
    const grid = 9;
    final cell = size.width / grid;
    final paint = Paint()..color = AppTheme.navyPrimary;
    final hash = seed.codeUnits.fold<int>(0, (acc, c) => acc * 31 + c);

    for (var r = 0; r < grid; r++) {
      for (var c = 0; c < grid; c++) {
        final isCorner =
            (r < 3 && c < 3) || (r < 3 && c >= grid - 3) || (r >= grid - 3 && c < 3);
        final bit = ((hash >> ((r * grid + c) % 24)) & 1) == 1;
        if (isCorner || bit) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell + 0.5, r * cell + 0.5, cell - 1, cell - 1),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrMatrixPainter oldDelegate) =>
      oldDelegate.seed != seed;
}
