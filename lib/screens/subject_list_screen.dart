import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';
import '../widgets/subject_tile.dart';

/// Screen 2 — lists every subject in a [ListView.builder]. Each row can be
/// swiped away to delete it via a [Dismissible].
class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = context.watch<SubjectProvider>().subjects;

    if (subjects.isEmpty) {
      return const _EmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];
        return Dismissible(
          // Identity key: each Subject instance is unique, so even subjects
          // with the same name/mark dismiss independently.
          key: ObjectKey(subject),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            context.read<SubjectProvider>().removeSubject(subject);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('Removed "${subject.name}"')),
              );
          },
          background: const _DismissBackground(),
          child: SubjectTile(subject: subject),
        );
      },
    );
  }
}

/// Red swipe-to-delete background shown behind a row while dismissing.
class _DismissBackground extends StatelessWidget {
  const _DismissBackground();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: scheme.error,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Icon(Icons.delete_outline, color: scheme.onError),
    );
  }
}

/// Friendly placeholder shown when there are no subjects yet.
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
              Icons.inbox_outlined,
              size: 72,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text('No subjects yet', style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              'Add a subject from the first tab to see it here.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
