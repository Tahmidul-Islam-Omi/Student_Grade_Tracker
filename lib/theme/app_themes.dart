import 'package:flutter/material.dart';

/// Defines the app's custom light and dark themes.
///
/// Both themes are built from explicit [ColorScheme]s rather than the default
/// `ThemeData.light()` / `ThemeData.dark()` factories, so every color the UI
/// uses originates here and is read back via `Theme.of(context)`.
///
/// The identity is deliberately bold: an electric-violet primary paired with a
/// warm coral accent over deep "ink" surfaces, so the app does not look like a
/// stock Flutter project.
class AppThemes {
  const AppThemes._();

  /// Custom light color palette.
  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF5B2EFF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE6DEFF),
    onPrimaryContainer: Color(0xFF1B0072),
    secondary: Color(0xFFFF5C7A),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFFD9E0),
    onSecondaryContainer: Color(0xFF5A0017),
    tertiary: Color(0xFF00B8A9),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFB8FFF6),
    onTertiaryContainer: Color(0xFF00382F),
    error: Color(0xFFD32F2F),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFF6F4FF),
    onSurface: Color(0xFF161221),
    surfaceContainerHighest: Color(0xFFEAE5FB),
    outline: Color(0xFFC9C2E0),
  );

  /// Custom dark color palette.
  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFB9A4FF),
    onPrimary: Color(0xFF23005C),
    primaryContainer: Color(0xFF3B1E9A),
    onPrimaryContainer: Color(0xFFE6DEFF),
    secondary: Color(0xFFFF8DA1),
    onSecondary: Color(0xFF5A0017),
    secondaryContainer: Color(0xFF8C2540),
    onSecondaryContainer: Color(0xFFFFD9E0),
    tertiary: Color(0xFF4EE0D0),
    onTertiary: Color(0xFF00382F),
    tertiaryContainer: Color(0xFF005048),
    onTertiaryContainer: Color(0xFFB8FFF6),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    surface: Color(0xFF0E0B1A),
    onSurface: Color(0xFFE9E4F5),
    surfaceContainerHighest: Color(0xFF1C1730),
    outline: Color(0xFF494261),
  );

  /// The custom light theme.
  static ThemeData get light => _buildTheme(_lightColorScheme);

  /// The custom dark theme.
  static ThemeData get dark => _buildTheme(_darkColorScheme);

  /// Builds a [ThemeData] from a [ColorScheme] so the light and dark themes
  /// share the same component styling and only differ in their palette.
  static ThemeData _buildTheme(ColorScheme scheme) {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: scheme.outline),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: _buildTextTheme(scheme.onSurface),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 24,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerHighest,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: scheme.outline.withValues(alpha: 0.4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 18),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.secondary,
        foregroundColor: scheme.onSecondary,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: scheme.surface,
        selectedItemColor: scheme.primary,
        unselectedItemColor: scheme.onSurface.withValues(alpha: 0.5),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }

  /// Expressive type scale shared by both themes, tinted with the surface
  /// foreground color so text contrast follows the active palette.
  static TextTheme _buildTextTheme(Color onSurface) {
    return TextTheme(
      displaySmall: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        letterSpacing: -1,
        color: onSurface,
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: onSurface,
      ),
      titleLarge: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: onSurface),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: onSurface.withValues(alpha: 0.75),
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        color: onSurface,
      ),
    );
  }
}
