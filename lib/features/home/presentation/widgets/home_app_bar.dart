import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kopi_nusantara/core/theme/theme_barrel.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/ui/inputs/app_search_field.dart';
import '../../../login/presentation/controllers/login_providers.dart';
import '../controllers/home_providers.dart';

class HomeAppBar extends ConsumerStatefulWidget {
  final VoidCallback onDrawerTap;
  final VoidCallback onNotificationTap;

  const HomeAppBar({
    super.key,
    required this.onDrawerTap,
    required this.onNotificationTap,
  });

  @override
  ConsumerState<HomeAppBar> createState() => _HeaderWidgetState();
}

class _HeaderWidgetState extends ConsumerState<HomeAppBar> {
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onMenuSelected(String value) {
    switch (value) {
      case 'profile':
        break;
      case 'settings':
        break;
      case 'help':
        break;
      case 'logout':
        ref.read(authControllerProvider.notifier).logout();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
          ),
          child: SafeArea(
            bottom: false,
            child: Row(
              children: [
                // Search field
                Expanded(
                  child: AppSearchField(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    hintText: 'Good day, Selenay',
                    hintStyle:
                        Theme.of(context).textTheme.bodyLarge,
                    onChanged: (value) {
                      ref.read(searchQueryProvider.notifier).state = value;
                      ref
                          .read(homeControllerProvider.notifier)
                          .searchCoffees(value);
                    },
                    onClear: () {
                      ref.read(searchQueryProvider.notifier).state = '';
                      ref
                          .read(homeControllerProvider.notifier)
                          .searchCoffees('');
                    },
                  ),
                ),
                const SizedBox(width: 12),

                // Notification
                SizedBox(
                  width: 45,
                  height: 45,
                  child: IconButton(
                    onPressed: widget.onNotificationTap,
                    icon: Icon(
                      Icons.notifications,
                      color: AppColors.primary,
                      size: 24,
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ),

                // Menu
                PopupMenuButton<String>(
                  onSelected: _onMenuSelected,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color: Theme.of(context).colorScheme.surface,
                  offset: const Offset(0, 50),
                  itemBuilder:
                      (context) => [
                        PopupMenuItem(
                          value: 'profile',
                          child: Row(
                            children: [
                              const CircleAvatar(radius: 16),
                              const SizedBox(width: 12),
                              Text(
                                'Profile',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(),
                        PopupMenuItem(
                          value: 'settings',
                          child: Row(
                            children: [
                              Icon(
                                Icons.settings_outlined,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Settings',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(),
                        PopupMenuItem(
                          value: 'help',
                          child: Row(
                            children: [
                              Icon(
                                Icons.help_outline,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Help',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(),
                        PopupMenuItem(
                          value: 'logout',
                          child: Row(
                            children: [
                              Icon(Icons.logout, color: Theme.of(context).colorScheme.primary),
                              const SizedBox(width: 12),
                              Text(
                                'Logout',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                  child: SizedBox(
                    width: 45,
                    height: 45,
                    child: Icon(Icons.menu, color: Theme.of(context).colorScheme.primary, size: 24),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
