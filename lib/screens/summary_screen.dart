import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';
import '../theme/grade_colors.dart';

/// Screen 3 — live totals, average mark and overall grade.
///
/// Watches [SubjectProvider], so it rebuilds whenever subjects change.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SubjectProvider>();

    if (provider.totalSubjects == 0) {
      return const _EmptyState();
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        _OverallGradeCard(grade: provider.overallGrade),
        const SizedBox(height: 16),
        _StatCard(
          icon: Icons.menu_book_outlined,
          label: 'Total subjects',
          value: '${provider.totalSubjects}',
        ),
        const SizedBox(height: 12),
        _StatCard(
          icon: Icons.calculate_outlined,
          label: 'Average mark',
          value: provider.averageMark.toStringAsFixed(1),
        ),
        const SizedBox(height: 12),
        _StatCard(
          icon: Icons.check_circle_outline,
          label: 'Passing subjects',
          value: '${provider.passingSubjects.length} / ${provider.totalSubjects}',
        ),
      ],
    );
  }
}

/// Hero card highlighting the overall grade in its grade color.
class _OverallGradeCard extends StatelessWidget {
  const _OverallGradeCard({required this.grade});

  final String grade;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = gradeColor(grade, theme.colorScheme);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.28),
            color.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Text('Overall Grade', style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Text(
            grade,
            style: theme.textTheme.displaySmall?.copyWith(
              color: color,
              fontSize: 72,
            ),
          ),
        ],
      ),
    );
  }
}

/// A row card showing one summary statistic.
class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
          Text(value, style: theme.textTheme.headlineMedium),
        ],
      ),
    );
  }
}

/// Shown when there are no subjects yet.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.insights_outlined,
              size: 72,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text('Nothing to summarize', style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              'Add some subjects to see your results here.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
