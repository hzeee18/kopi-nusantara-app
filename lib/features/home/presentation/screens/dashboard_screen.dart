import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/home_providers.dart';
import '../controllers/home_state.dart';
import '../widgets/dashboard_tab_bar.dart';
import '../widgets/coffee_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeControllerProvider);
    final homeController = ref.read(homeControllerProvider.notifier);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'What would you like\nto drink today?',
                    style: AppTextStyles.displaySmall.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const DashboardTabBar(),
              const SizedBox(height: 20),
            ],
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(top: 12),
            color: Theme.of(context).colorScheme.primary,
            child: Builder(
              builder:
                  (context) => switch (homeState) {
                    HomeLoading() => const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.secondary,
                      ),
                    ),
                    HomeError() => Center(
                      child: Text(homeState.message),
                    ),
                    _ =>
                      homeController.filteredCoffees.isEmpty
                          ? const Center(child: Text('No coffee found'))
                          : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: homeController.filteredCoffees.length,
                            itemBuilder: (context, index) {
                              final coffee =
                                  homeController.filteredCoffees[index];
                              return CoffeeCard(
                                coffee: coffee,
                                onTap: () {},

                              );
                            },
                          ),
                  },
            ),
          ),
        ),
      ],
    );
  }
}
