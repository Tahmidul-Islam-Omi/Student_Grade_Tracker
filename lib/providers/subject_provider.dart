import 'package:flutter/foundation.dart';

import '../models/subject.dart';

/// Holds the subjects and the summary values derived from them.
class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = <Subject>[];

  /// Read-only view so callers can't bypass [notifyListeners].
  List<Subject> get subjects => List.unmodifiable(_subjects);

  /// Passing subjects only (uses `.where()`).
  List<Subject> get passingSubjects =>
      _subjects.where((subject) => subject.isPassing).toList();

  int get totalSubjects => _subjects.length;

  /// Average mark, or 0 when there are no subjects.
  double get averageMark {
    if (_subjects.isEmpty) return 0;
    final total = _subjects.fold<int>(0, (sum, subject) => sum + subject.mark);
    return total / _subjects.length;
  }

  /// Overall grade derived from [averageMark].
  String get overallGrade {
    if (_subjects.isEmpty) return '-';
    final average = averageMark;
    if (average >= 80) return 'A';
    if (average >= 65) return 'B';
    if (average >= 50) return 'C';
    return 'F';
  }

  void addSubject(Subject subject) {
    _subjects.add(subject);
    notifyListeners();
  }

  void removeSubject(Subject subject) {
    _subjects.remove(subject);
    notifyListeners();
  }
}
