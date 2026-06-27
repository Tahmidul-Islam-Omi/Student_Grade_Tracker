import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/subject.dart';
import '../providers/subject_provider.dart';

/// Screen 1 — a validated form for adding a new subject with its mark.
///
/// This is a [StatefulWidget] only so the [TextEditingController]s and the
/// [GlobalKey] can be created once and disposed properly. No `setState` is
/// used; the new subject is pushed into the [SubjectProvider], which drives the
/// rest of the UI.
class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({super.key});

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _markController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _markController.dispose();
    super.dispose();
  }

  /// Validates that the name is not empty.
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a subject name';
    }
    return null;
  }

  /// Validates that the mark is a whole number between 0 and 100.
  String? _validateMark(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a mark';
    }
    final mark = int.tryParse(value.trim());
    if (mark == null) {
      return 'Mark must be a whole number';
    }
    if (mark < 0 || mark > 100) {
      return 'Mark must be between 0 and 100';
    }
    return null;
  }

  /// Validates the form and, if valid, adds the subject and resets the fields.
  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final subject = Subject(
      name: _nameController.text.trim(),
      mark: int.parse(_markController.text.trim()),
    );
    context.read<SubjectProvider>().addSubject(subject);

    _formKey.currentState!.reset();
    _nameController.clear();
    _markController.clear();
    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Added "${subject.name}"')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(theme: theme),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Subject name',
                hintText: 'e.g. Mathematics',
                prefixIcon: Icon(Icons.menu_book_outlined),
              ),
              validator: _validateName,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _markController,
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Mark',
                hintText: '0 - 100',
                prefixIcon: Icon(Icons.percent_outlined),
              ),
              validator: _validateMark,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.add),
              label: const Text('Add Subject'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Decorative heading at the top of the form.
class _Header extends StatelessWidget {
  const _Header({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(
            Icons.school_outlined,
            size: 40,
            color: theme.colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'New Subject',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Enter a name and a mark to track its grade.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer
                        .withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
