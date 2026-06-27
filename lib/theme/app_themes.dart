import 'package:flutter/material.dart';

/// Defines the app's custom light and dark themes.
///
/// Both themes are built from explicit [ColorScheme]s rather than the default
/// `ThemeData.light()` / `ThemeData.dark()` factories, so every color the UI
/// uses originates here and is read back via `Theme.of(context)`.
class AppThemes {
  const AppThemes._();

  /// Custom light color palette.
  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF3F51B5),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF009688),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFD32F2F),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFF7F8FC),
    onSurface: Color(0xFF1A1B23),
  );

  /// Custom dark color palette.
  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF9FA8DA),
    onPrimary: Color(0xFF1A1B23),
    secondary: Color(0xFF4DB6AC),
    onSecondary: Color(0xFF11201E),
    error: Color(0xFFEF9A9A),
    onError: Color(0xFF1A1B23),
    surface: Color(0xFF15161D),
    onSurface: Color(0xFFE6E7EE),
  );

  /// The custom light theme.
  static ThemeData get light => _buildTheme(_lightColorScheme);

  /// The custom dark theme.
  static ThemeData get dark => _buildTheme(_darkColorScheme);

  /// Builds a [ThemeData] from a [ColorScheme] so the light and dark themes
  /// share the same component styling and only differ in their palette.
  static ThemeData _buildTheme(ColorScheme scheme) {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 2,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 1,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: scheme.surface,
        selectedItemColor: scheme.primary,
        unselectedItemColor: scheme.onSurface.withValues(alpha: 0.6),
      ),
    );
  }
}
