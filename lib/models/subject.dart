/// Represents a single subject with its name and the mark scored in it.
///
/// The mark is stored in a private [_mark] field and exposed read-only through
/// the [mark] getter, so a subject's score cannot be mutated after creation.
class Subject {
  // Keep `mark` as the public constructor parameter (not `this._mark`) so the
  // private field stays an implementation detail and isn't leaked to callers.
  // ignore: prefer_initializing_formals
  Subject({required this.name, required int mark}) : _mark = mark;

  /// The subject's name (e.g. "Mathematics").
  final String name;

  /// The mark scored in this subject, kept private so it is immutable.
  final int _mark;

  /// Read-only access to the mark.
  int get mark => _mark;

  /// The letter grade derived from the mark:
  /// A (>= 80), B (>= 65), C (>= 50), otherwise F.
  String get grade {
    if (_mark >= 80) return 'A';
    if (_mark >= 65) return 'B';
    if (_mark >= 50) return 'C';
    return 'F';
  }

  /// Whether this subject is a passing one (grade is not F).
  bool get isPassing => _mark >= 50;
}
