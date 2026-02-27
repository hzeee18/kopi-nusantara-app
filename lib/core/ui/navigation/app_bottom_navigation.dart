import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class AppNavigationBar extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTabChanged;
  final List<IconData> icons;

  const AppNavigationBar({
    super.key,
    required this.activeIndex,
    required this.onTabChanged,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  icons.length,
                  (index) => _buildNavItem(
                    icon: icons[index],
                    isActive: activeIndex == index,
                    onTap: () => onTabChanged(index),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 3,
            width: 40,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : Colors.transparent,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(3),
                bottomRight: Radius.circular(3),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Icon(icon, color: AppColors.primary, size: 26),
        ],
      ),
    );
  }
}