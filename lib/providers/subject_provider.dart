import 'package:flutter/foundation.dart';

import '../models/subject.dart';

/// Holds the list of subjects and exposes the summary values derived from them.
///
/// All mutations notify listeners so the UI rebuilds without any `setState`.
class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = <Subject>[];

  /// Unmodifiable view of the subjects so callers can't mutate the list
  /// directly and bypass [notifyListeners].
  List<Subject> get subjects => List.unmodifiable(_subjects);

  /// Only the subjects the student is passing (grade is not F).
  /// Uses `.where()` to satisfy the collection-filtering requirement.
  List<Subject> get passingSubjects =>
      _subjects.where((subject) => subject.isPassing).toList();

  /// Total number of subjects added.
  int get totalSubjects => _subjects.length;

  /// Average of all marks, or 0 when there are no subjects.
  double get averageMark {
    if (_subjects.isEmpty) return 0;
    final total = _subjects.fold<int>(0, (sum, s) => sum + s.mark);
    return total / _subjects.length;
  }

  /// Overall letter grade derived from the [averageMark].
  String get overallGrade {
    if (_subjects.isEmpty) return '-';
    final average = averageMark;
    if (average >= 80) return 'A';
    if (average >= 65) return 'B';
    if (average >= 50) return 'C';
    return 'F';
  }

  /// Adds a new subject and notifies listeners.
  void addSubject(Subject subject) {
    _subjects.add(subject);
    notifyListeners();
  }

  /// Removes the given subject and notifies listeners.
  void removeSubject(Subject subject) {
    _subjects.remove(subject);
    notifyListeners();
  }
}
