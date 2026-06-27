import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/navigation_provider.dart';
import '../providers/theme_provider.dart';
import 'add_subject_screen.dart';
import 'subject_list_screen.dart';
import 'summary_screen.dart';

/// Bundles a tab's title, navigation icons and the screen it shows.
class _TabItem {
  const _TabItem({
    required this.title,
    required this.icon,
    required this.activeIcon,
    required this.screen,
  });

  final String title;
  final IconData icon;
  final IconData activeIcon;
  final Widget screen;
}

/// The app shell: hosts the three screens, the bottom navigation bar and the
/// theme toggle. The selected tab lives in a [NavigationProvider] so no
/// `setState` is needed here.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_TabItem> _tabs = [
    _TabItem(
      title: 'Add Subject',
      icon: Icons.add_circle_outline,
      activeIcon: Icons.add_circle,
      screen: AddSubjectScreen(),
    ),
    _TabItem(
      title: 'Subjects',
      icon: Icons.list_alt_outlined,
      activeIcon: Icons.list_alt,
      screen: SubjectListScreen(),
    ),
    _TabItem(
      title: 'Summary',
      icon: Icons.insights_outlined,
      activeIcon: Icons.insights,
      screen: SummaryScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NavigationProvider(),
      child: const _HomeScaffold(tabs: _tabs),
    );
  }
}

/// Separated so it sits *below* the [NavigationProvider] and can watch it.
class _HomeScaffold extends StatelessWidget {
  const _HomeScaffold({required this.tabs});

  final List<_TabItem> tabs;

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.watch<NavigationProvider>().currentIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(tabs[currentIndex].title),
        actions: const [_ThemeToggleButton()],
      ),
      body: IndexedStack(
        index: currentIndex,
        children: [for (final tab in tabs) tab.screen],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: context.read<NavigationProvider>().selectTab,
        items: [
          for (final tab in tabs)
            BottomNavigationBarItem(
              icon: Icon(tab.icon),
              activeIcon: Icon(tab.activeIcon),
              label: tab.title,
            ),
        ],
      ),
    );
  }
}

/// AppBar action that flips between light and dark themes.
class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;

    return IconButton(
      tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      onPressed: context.read<ThemeProvider>().toggleTheme,
    );
  }
}
