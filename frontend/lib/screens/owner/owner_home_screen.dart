import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../profile_screen.dart';
import 'owner_dashboard_screen.dart';
import 'owner_spaces_screen.dart';
import 'owner_bookings_screen.dart';

/// Owner/Host home screen with optimized 3-tab navigation
/// Clean management without clutter: Dashboard | Manage | Earnings
class OwnerHomeScreen extends StatefulWidget {
  final int initialIndex;
  const OwnerHomeScreen({super.key, this.initialIndex = 0});

  @override
  State<OwnerHomeScreen> createState() => _OwnerHomeScreenState();
}

class _OwnerHomeScreenState extends State<OwnerHomeScreen> {
  late int _currentIndex;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _screens = [
      const OwnerDashboardScreen(),    // Tab 1: Dashboard (today's revenue, occupancy, alerts)
      const OwnerSpacesScreen(),       // Tab 2: Manage (locations, pricing, hours)
      const OwnerBookingsScreen(),     // Tab 3: Earnings (payout history, withdrawals)
      ProfileScreen(),                 // Tab 4: Profile (role switch button) - not const
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFFEA580C),
          unselectedItemColor: AppColors.textSecondary,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: [
            // Tab 1: Dashboard - Today's revenue, live occupancy, alerts
            BottomNavigationBarItem(
              icon: const Icon(Icons.dashboard_outlined),
              activeIcon: const Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            // Tab 2: Manage - Manage parking locations, pricing, hours, attendants
            BottomNavigationBarItem(
              icon: const Icon(Icons.settings_outlined),
              activeIcon: const Icon(Icons.settings),
              label: 'Manage',
            ),
            // Tab 3: Earnings - Payout history, withdrawals, financial reports
            BottomNavigationBarItem(
              icon: const Icon(Icons.wallet_outlined),
              activeIcon: const Icon(Icons.wallet),
              label: 'Earnings',
            ),
            // Tab 4: Profile - Role switching & account settings
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              activeIcon: const Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
