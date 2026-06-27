import 'package:flutter/material.dart';

/// Maps a letter grade to a color from the active [ColorScheme].
Color gradeColor(String grade, ColorScheme scheme) {
  switch (grade) {
    case 'A':
      return scheme.tertiary;
    case 'B':
      return scheme.primary;
    case 'C':
      return scheme.secondary;
    default:
      return scheme.error;
  }
}
