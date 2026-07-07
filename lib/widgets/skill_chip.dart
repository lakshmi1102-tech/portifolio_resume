import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class SkillChip extends StatefulWidget {
  final String label;
  final bool isHighlight;

  const SkillChip({
    super.key,
    required this.label,
    this.isHighlight = true,
  });

  @override
  State<SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<SkillChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color defaultBg;
    Color defaultTextColor;
    Color borderColor;

    if (widget.isHighlight) {
      defaultBg = isDark
          ? AppColors.primary.withValues(alpha: 0.2)
          : AppColors.primary.withValues(alpha: 0.1);
      defaultTextColor = isDark ? AppColors.inversePrimary : AppColors.primary;
      borderColor = isDark
          ? AppColors.primary.withValues(alpha: 0.3)
          : AppColors.primary.withValues(alpha: 0.2);
    } else {
      defaultBg = isDark
          ? AppColors.darkSurfaceContainerHighest
          : AppColors.secondaryContainer;
      defaultTextColor = isDark
          ? AppColors.darkOnSurface
          : AppColors.onSecondaryContainer;
      borderColor = isDark
          ? AppColors.darkOutlineVariant
          : AppColors.outlineVariant;
    }

    final activeBg = AppColors.primary;
    final activeTextColor = Colors.white;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: _isHovered ? activeBg : defaultBg,
          borderRadius: BorderRadius.circular(9999.0), // full pill shape
          border: Border.all(
            color: _isHovered ? activeBg : borderColor,
            width: 1.0,
          ),
        ),
        child: Text(
          widget.label.toUpperCase(),
          style: AppTypography.labelMono.copyWith(
            color: _isHovered ? activeTextColor : defaultTextColor,
          ),
        ),
      ),
    );
  }
}
