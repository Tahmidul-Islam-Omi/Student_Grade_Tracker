# Student Grade Tracker

A Flutter app for tracking subjects and their grades. Add subjects with marks,
see each subject's letter grade, and view a live result summary — all with a
light/dark theme toggle.

## Features

- **Add Subject** — a validated form (name required, mark must be 0–100).
- **Subject List** — every subject in a scrollable list showing its name, mark
  and grade. Swipe a row to delete it.
- **Summary** — total subjects, average mark and overall grade, updated live as
  subjects are added or removed.
- **Light / dark theme** — toggle from the AppBar; both themes are fully custom.
- **Bottom navigation** — switch between the three screens.

## Grading scale

| Mark    | Grade |
|---------|-------|
| 80–100  | A     |
| 65–79   | B     |
| 50–64   | C     |
| 0–49    | F     |

## Architecture

State is managed entirely with [`provider`](https://pub.dev/packages/provider)
(`ChangeNotifier`); there is no `setState` anywhere in the app.

```
lib/
├── models/        Subject (name + private mark, grade getter)
├── providers/     SubjectProvider, ThemeProvider, NavigationProvider
├── screens/       HomeScreen + Add / List / Summary screens
├── theme/         Custom light & dark themes, grade color helper
├── widgets/       Reusable SubjectTile
└── main.dart      App entry, providers and MaterialApp setup
```

## Getting started

Requires the [Flutter SDK](https://docs.flutter.dev/get-started/install)
(Dart 3.12+).

```bash
# 1. Install dependencies
flutter pub get

# 2. Run on a connected device or emulator
flutter run
```

## Run checks

```bash
flutter analyze
```
