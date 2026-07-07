import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class TopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onMenuPressed;
  final VoidCallback? onThemeToggle;
  final bool isDarkMode;
  final ValueChanged<int>? onNavItemPressed;
  final int? currentIndex;

  const TopAppBar({
    super.key,
    this.onMenuPressed,
    this.onThemeToggle,
    required this.isDarkMode,
    this.onNavItemPressed,
    this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final bgColor = isDark 
        ? AppColors.darkBackground.withValues(alpha: 0.8)
        : AppColors.background.withValues(alpha: 0.8);
        
    final outlineColor = isDark
        ? AppColors.darkOutlineVariant
        : AppColors.outlineVariant;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
        child: Container(
          height: preferredSize.height + MediaQuery.paddingOf(context).top,
          padding: EdgeInsets.only(
            top: MediaQuery.paddingOf(context).top,
            left: 20.0,
            right: 20.0,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            border: Border(
              bottom: BorderSide(
                color: outlineColor,
                width: 1.0,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left Group: Menu and Title
              Row(
                children: [
                  if (onMenuPressed != null) ...[
                    IconButton(
                      icon: Icon(
                        Icons.menu,
                        color: isDark ? Colors.white : AppColors.primary,
                      ),
                      onPressed: onMenuPressed,
                    ),
                    const SizedBox(width: 8.0),
                  ],
                  Text(
                    'Flutter Developer',
                    style: AppTypography.headlineMedium.copyWith(
                      color: isDark ? Colors.white : AppColors.onSurface,
                      fontSize: 20.0,
                    ),
                  ),
                ],
              ),

              // Middle Group: Desktop Navigation
              if (onNavItemPressed != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildHeaderTab(context, 0, 'Home'),
                    const SizedBox(width: 12.0),
                    _buildHeaderTab(context, 1, 'Experience'),
                    const SizedBox(width: 12.0),
                    _buildHeaderTab(context, 2, 'Skills'),
                    const SizedBox(width: 12.0),
                    _buildHeaderTab(context, 3, 'Projects'),
                  ],
                ),
              
              // Right Group: Theme Switcher & Avatar
              Row(
                children: [
                  if (onThemeToggle != null) ...[
                    IconButton(
                      icon: Icon(
                        isDarkMode ? Icons.light_mode : Icons.dark_mode,
                        color: isDark ? AppColors.inversePrimary : AppColors.primary,
                      ),
                      onPressed: onThemeToggle,
                    ),
                    const SizedBox(width: 12.0),
                  ],
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: outlineColor,
                        width: 1.0,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/avatar.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppColors.primaryContainer,
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 20.0,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderTab(BuildContext context, int index, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isActive = currentIndex == index;
    final activeColor = isDark ? AppColors.inversePrimary : AppColors.primary;
    final inactiveColor = isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant;

    return TextButton(
      onPressed: () => onNavItemPressed!(index),
      style: TextButton.styleFrom(
        foregroundColor: isActive ? activeColor : inactiveColor,
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      ),
      child: Text(
        label,
        style: AppTypography.labelMono.copyWith(
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64.0); // 16 in tailwind is 64px
}
