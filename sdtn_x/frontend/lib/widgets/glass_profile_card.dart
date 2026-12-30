import 'package:flutter/material.dart';

import 'glass_card.dart';

/// Floating Liquid Glass student/faculty profile summary card.
class GlassProfileCard extends StatelessWidget {
  const GlassProfileCard({
    super.key,
    required this.fullName,
    required this.collegeId,
    required this.subtitle,
    this.avatarHeroTag = 'profile-avatar',
    this.onTap,
  });

  final String fullName;
  final String collegeId;
  final String subtitle;
  final String avatarHeroTag;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final initial =
        fullName.trim().isNotEmpty ? fullName.trim()[0].toUpperCase() : 'S';

    return GlassCard(
      onTap: onTap,
      child: Row(
        children: [
          Hero(
            tag: avatarHeroTag,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [primary, primary.withValues(alpha: 0.7)],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.8),
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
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
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  'ID: $collegeId',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: primary,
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
          if (onTap != null)
            Icon(
              Icons.chevron_right_rounded,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.5),
            ),
        ],
      ),
    );
  }
}
