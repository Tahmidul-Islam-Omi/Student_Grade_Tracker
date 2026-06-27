import 'package:flutter/material.dart';

/// Controls whether the app is in light or dark mode.
///
/// The [MaterialApp] reads [themeMode]; the AppBar toggle calls [toggleTheme].
/// State lives here so no widget needs `setState`.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  /// The current theme mode used by the [MaterialApp].
  ThemeMode get themeMode => _themeMode;

  /// Whether dark mode is currently active.
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Switches between light and dark mode and notifies listeners.
  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
