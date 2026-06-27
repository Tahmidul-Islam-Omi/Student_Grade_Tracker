import 'package:flutter/material.dart';

/// Screen 2 — list of subjects with swipe-to-delete.
///
/// Placeholder; the `ListView.builder` + `Dismissible` list is implemented in a
/// later step.
class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Subject List', style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
