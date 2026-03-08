import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_ticket/services/nav_provider.dart';

class CustomBottomNavBar extends ConsumerWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navIndexProvider);
    final isSmallScreen = MediaQuery.of(context).size.width < 360;

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        ref.read(navIndexProvider.notifier).state = index;
        // If we are not on the main dashboard screen, pop back to it.
        // We assume DashboardScreen is the root after login.
        if (!Navigator.canPop(context)) return;
        Navigator.of(context).popUntil((route) => route.isFirst);
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: const Color(0xFF003366),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      iconSize: isSmallScreen ? 20 : 24,
      selectedFontSize: isSmallScreen ? 10 : 12,
      unselectedFontSize: isSmallScreen ? 9 : 11,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Offers'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
