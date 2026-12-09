import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/glass_nav_dock.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../home_widgets/presentation/pages/home_widgets_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../../../smart_scenes/presentation/pages/scenes_page.dart';

/// The four main tabs under the floating glass dock. Pages scroll beneath
/// the dock (the scaffold extends its body), and each keeps its state when
/// another tab is shown.
class MainNavBar extends StatefulWidget {
  const MainNavBar({super.key});

  static final index = ValueNotifier<int>(0);

  @override
  State<MainNavBar> createState() => _MainNavBarState();
}

class _MainNavBarState extends State<MainNavBar> {
  // Scenes and widgets need Home Assistant: with Smart Life alone the tabs
  // explain that instead.
  static const _pages = [
    DashboardPage(),
    ScenesPage(),
    HomeWidgetsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final destinations = [
      GlassNavDestination(icon: Icons.home_rounded, label: t.nav.home),
      GlassNavDestination(
        icon: Icons.auto_awesome_rounded,
        label: t.nav.scenes,
      ),
      GlassNavDestination(icon: Icons.widgets_rounded, label: t.nav.widgets),
      GlassNavDestination(icon: Icons.tune_rounded, label: t.nav.settings),
    ];
    return ValueListenableBuilder<int>(
      valueListenable: MainNavBar.index,
      builder: (context, index, _) => Scaffold(
        extendBody: true,
        body: IndexedStack(index: index, children: _pages),
        bottomNavigationBar: SafeArea(
          // On iOS the dock's own margin clears the home indicator; on
          // Android it floats above the gesture bar.
          bottom: defaultTargetPlatform == TargetPlatform.android,
          child: GlassNavDock(
            selectedIndex: index,
            destinations: destinations,
            onSelected: (i) {
              if (i == index) return;
              HapticFeedback.selectionClick();
              MainNavBar.index.value = i;
            },
          ),
        ),
      ),
    );
  }
}
