import 'package:flutter/material.dart';

/// Screen 1 — form to add a new subject with its mark.
///
/// Placeholder; the validated form is implemented in a later step.
class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Add Subject', style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
