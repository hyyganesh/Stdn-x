import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Soft blue-and-white ambient gradient background with subtle decorative orbs.
class LiquidBackground extends StatelessWidget {
  const LiquidBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [
                      Color(0xFF070D19),
                      Color(0xFF0C182D),
                      Color(0xFF091326),
                    ]
                  : const [
                      Color(0xFFF6F9FF),
                      Color(0xFFEEF4FC),
                      Color(0xFFFFFFFF),
                    ],
            ),
          ),
        ),
        Positioned(
          top: -90,
          right: -60,
          child: _AmbientOrb(
            size: 260,
            color: (isDark ? AppTheme.accentBlue : AppTheme.skyGlow)
                .withValues(alpha: isDark ? 0.16 : 0.22),
          ),
        ),
        Positioned(
          bottom: -110,
          left: -70,
          child: _AmbientOrb(
            size: 280,
            color: (isDark ? AppTheme.navySecondary : AppTheme.accentBlue)
                .withValues(alpha: isDark ? 0.18 : 0.12),
          ),
        ),
        child,
      ],
    );
  }
}

class _AmbientOrb extends StatelessWidget {
  const _AmbientOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}
