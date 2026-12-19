import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Displays compatibility verdict (`exact_match`, `potentially_compatible`,
/// `not_compatible`) and percentage ONLY when actually computed by the backend
/// matching algorithm. Never renders hardcoded or random percentages.
class MatchBadge extends StatelessWidget {
  const MatchBadge({
    super.key,
    required this.verdict,
    this.score,
    this.compact = false,
  });

  final String verdict;
  final int? score;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, IconData icon, String label) = switch (verdict) {
      'exact_match' => (
          AppColors.primary,
          Colors.white,
          Icons.verified_rounded,
          score != null ? '$score% match' : 'Exact Match',
        ),
      'potentially_compatible' => (
          AppColors.potentialMatchSoft,
          AppColors.potentialMatch,
          Icons.info_outline_rounded,
          score != null ? '$score% compatible' : 'Potentially Compatible',
        ),
      'not_compatible' => (
          AppColors.incompatibleSoft,
          AppColors.incompatible,
          Icons.warning_amber_rounded,
          'Not Compatible',
        ),
      _ => (
          AppColors.primarySoft,
          AppColors.primaryDark,
          Icons.memory_rounded,
          verdict,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 5 : 6,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 13 : 14, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: compact ? 11.5 : 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
