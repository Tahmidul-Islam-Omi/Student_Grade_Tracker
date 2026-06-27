import 'package:flutter/material.dart';

import '../models/subject.dart';

/// A single card showing a subject's name, mark and a colored grade badge.
class SubjectTile extends StatelessWidget {
  const SubjectTile({super.key, required this.subject});

  final Subject subject;

  /// Maps a grade to a meaningful color drawn from the active [ColorScheme].
  Color _gradeColor(ColorScheme scheme) {
    switch (subject.grade) {
      case 'A':
        return scheme.tertiary;
      case 'B':
        return scheme.primary;
      case 'C':
        return scheme.secondary;
      default:
        return scheme.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradeColor = _gradeColor(theme.colorScheme);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _GradeBadge(grade: subject.grade, color: gradeColor),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject.name,
                    style: theme.textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Mark: ${subject.mark}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.swipe_left_outlined,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }
}

/// Circular badge displaying the grade letter on a tinted background.
class _GradeBadge extends StatelessWidget {
  const _GradeBadge({required this.grade, required this.color});

  final String grade;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
      child: Text(
        grade,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
      ),
    );
  }
}
