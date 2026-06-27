/// A subject with a name and the mark scored in it.
class Subject {
  // `mark` stays the public constructor param so the private field isn't leaked.
  // ignore: prefer_initializing_formals
  Subject({required this.name, required int mark}) : _mark = mark;

  final String name;
  final int _mark;

  /// Read-only access to the private mark.
  int get mark => _mark;

  /// Letter grade: A (>=80), B (>=65), C (>=50), else F.
  String get grade {
    if (_mark >= 80) return 'A';
    if (_mark >= 65) return 'B';
    if (_mark >= 50) return 'C';
    return 'F';
  }

  /// True when the grade is not F.
  bool get isPassing => _mark >= 50;
}
