import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_ticket/screens/dashboard_home.dart';
import 'package:movie_ticket/screens/offer_screen.dart';
import 'package:movie_ticket/screens/profile_screen.dart';
import 'package:movie_ticket/screens/search_screen.dart';
import 'package:movie_ticket/services/nav_provider.dart';
import 'package:movie_ticket/widgets/custom_bottom_nav_bar.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navIndexProvider);

    final List<Widget> screens = const [
      DashboardHome(),
      SearchScreen(),
      OfferScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
