import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/home_providers.dart';
import '../../../../core/ui/navigation/app_bottom_navigation.dart';
import '../widgets/home_app_bar.dart';
import 'dashboard_screen.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';

class HomeShellScreen extends ConsumerWidget {
  const HomeShellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTabIndex = ref.watch(navControllerProvider);

    final screens = [
      const DashboardScreen(),
      const CartScreen(),
      const FavoritesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: Column(
        children: [
          HomeAppBar(
            onDrawerTap: () {
              Scaffold.of(context).openDrawer();
            },
            onNotificationTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Notifications')));
            },
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              behavior: HitTestBehavior.translucent,
              child: screens[activeTabIndex],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppNavigationBar(
        activeIndex: ref.watch(navControllerProvider),
        onTabChanged: ref.read(navControllerProvider.notifier).changeTab,
        icons: const [
          Icons.home_outlined,
          Icons.shopping_cart_outlined,
          Icons.favorite_outline,
          Icons.person_outline,
        ],
      ),
    );
  }
}
