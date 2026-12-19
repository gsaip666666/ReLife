import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../state/app_scope.dart';
import '../connections/connections_screen.dart';
import '../create_listing/create_listing_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../discover/discover_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const _screens = [
    DashboardScreen(),
    DiscoverScreen(),
    CreateListingScreen(),
    ConnectionsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final incomingCount = state.pendingIncomingCount;

    return Scaffold(
      body: IndexedStack(
        index: state.currentTabIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          selectedIndex: state.currentTabIndex,
          onDestinationSelected: state.setTabIndex,
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.primarySoft,
          elevation: 0,
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined, color: AppColors.inkSecondary),
              selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.search_rounded, color: AppColors.inkSecondary),
              selectedIcon:
                  Icon(Icons.search_rounded, color: AppColors.primary),
              label: 'Discover',
            ),
            const NavigationDestination(
              icon: Icon(Icons.add_box_outlined, color: AppColors.inkSecondary),
              selectedIcon:
                  Icon(Icons.add_box_rounded, color: AppColors.primary),
              label: 'Post',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: incomingCount > 0,
                backgroundColor: AppColors.primary,
                label: Text('$incomingCount'),
                child: const Icon(
                  Icons.people_outline_rounded,
                  color: AppColors.inkSecondary,
                ),
              ),
              selectedIcon: Badge(
                isLabelVisible: incomingCount > 0,
                backgroundColor: AppColors.primary,
                label: Text('$incomingCount'),
                child: const Icon(
                  Icons.people_rounded,
                  color: AppColors.primary,
                ),
              ),
              label: 'Connect',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded,
                  color: AppColors.inkSecondary),
              selectedIcon:
                  Icon(Icons.person_rounded, color: AppColors.primary),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
