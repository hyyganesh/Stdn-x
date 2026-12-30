import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'glass_card.dart';

/// Liquid Glass attendance card with animated circular percentage ring.
class GlassAttendanceCard extends StatelessWidget {
  const GlassAttendanceCard({
    super.key,
    required this.percentage,
    required this.statusLabel,
    this.subtitle = 'Demo attendance overview',
    this.onTap,
  });

  /// Value between 0.0 and 1.0 (e.g. 0.84 for 84%).
  final double percentage;
  final String statusLabel;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final clamped = percentage.clamp(0.0, 1.0);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final ringColor = clamped >= 0.75
        ? const Color(0xFF16A34A)
        : const Color(0xFFD97706);

    return GlassCard(
      onTap: onTap,
      child: Row(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: reduceMotion ? clamped : 0.0, end: clamped),
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return SizedBox(
                width: 76,
                height: 76,
                child: CustomPaint(
                  painter: _AttendanceRingPainter(
                    progress: value,
                    color: ringColor,
                    trackColor: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.1),
                  ),
                  child: Center(
                    child: Text(
                      '${(value * 100).round()}%',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Attendance Standing',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  statusLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: ringColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AttendanceRingPainter extends CustomPainter {
  const _AttendanceRingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  final double progress;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - 8) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 7
      ..style = PaintingStyle.stroke;

    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _AttendanceRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
