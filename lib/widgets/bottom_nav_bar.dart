import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final navBg = isDark
        ? AppColors.darkSurfaceContainerLowest
        : AppColors.surface;

    final outlineColor = isDark
        ? AppColors.darkOutlineVariant
        : AppColors.outlineVariant;

    final paddingBottom = MediaQuery.paddingOf(context).bottom;

    return Container(
      height: 80.0 + paddingBottom,
      padding: EdgeInsets.only(bottom: paddingBottom, left: 8.0, right: 8.0),
      decoration: BoxDecoration(
        color: navBg,
        border: Border(
          top: BorderSide(
            color: outlineColor,
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            offset: const Offset(0, -2),
            blurRadius: 10.0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            index: 0,
            icon: Icons.home_rounded,
            label: 'Home',
            context: context,
          ),
          _buildNavItem(
            index: 1,
            icon: Icons.history_edu_rounded,
            label: 'Experience',
            context: context,
          ),
          _buildNavItem(
            index: 2,
            icon: Icons.terminal_rounded,
            label: 'Skills',
            context: context,
          ),
          _buildNavItem(
            index: 3,
            icon: Icons.code_rounded,
            label: 'Projects',
            context: context,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required BuildContext context,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isActive = currentIndex == index;

    final activeBg = isDark ? AppColors.primaryContainer : AppColors.primaryContainer;
    final activeTextColor = isDark ? AppColors.onPrimaryContainer : AppColors.onPrimary;
    final inactiveTextColor = isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                decoration: BoxDecoration(
                  color: isActive ? activeBg : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      color: isActive ? activeTextColor : inactiveTextColor,
                      size: 24.0,
                    ),
                    if (isActive) ...[
                      const SizedBox(width: 8.0),
                      Text(
                        label,
                        style: AppTypography.labelMono.copyWith(
                          color: activeTextColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ]
                  ],
                ),
              ),
              if (!isActive) ...[
                const SizedBox(height: 4.0),
                Text(
                  label,
                  style: AppTypography.labelMono.copyWith(
                    color: inactiveTextColor,
                    fontSize: 11.0,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
