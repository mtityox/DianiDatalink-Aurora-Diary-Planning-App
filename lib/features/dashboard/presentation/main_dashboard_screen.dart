import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class MainDashboardScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainDashboardScreen({
    super.key,
    required this.navigationShell,
  });

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: AppColors.surfaceDark.withOpacity(0.1),
                width: 0.5,
              ),
            ),
          ),
          child: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _onTap,
            backgroundColor: AppColors.surfaceDark,
            elevation: 0,
            indicatorColor: AppColors.accentIndigo.withOpacity(0.1),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.book_outlined, color: AppColors.textSecondaryDark),
                selectedIcon: Icon(Icons.book_rounded, color: AppColors.accentIndigo),
                label: 'Diary',
              ),
              NavigationDestination(
                icon: Icon(Icons.check_circle_outline, color: AppColors.textSecondaryDark),
                selectedIcon: Icon(Icons.check_circle, color: AppColors.accentIndigo),
                label: 'Tasks',
              ),
              NavigationDestination(
                icon: Icon(Icons.label_outline, color: AppColors.textSecondaryDark),
                selectedIcon: Icon(Icons.label, color: AppColors.accentIndigo),
                label: 'Categories',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
