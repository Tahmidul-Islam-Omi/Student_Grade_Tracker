import 'package:flutter/foundation.dart';

/// Tracks which tab of the [BottomNavigationBar] is currently selected.
///
/// Holding the index here keeps the home shell stateless and avoids `setState`.
class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;

  /// The index of the currently selected tab.
  int get currentIndex => _currentIndex;

  /// Selects a new tab and notifies listeners when it actually changes.
  void selectTab(int index) {
    if (index == _currentIndex) return;
    _currentIndex = index;
    notifyListeners();
  }
}
