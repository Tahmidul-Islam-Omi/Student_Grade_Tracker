import 'package:flutter/material.dart';

/// Screen 3 — live summary of totals, average mark and overall grade.
///
/// Placeholder; the live summary is implemented in a later step.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Summary', style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
