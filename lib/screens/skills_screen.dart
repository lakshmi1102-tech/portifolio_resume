import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/bento_card.dart';
import '../widgets/skill_chip.dart';
import '../widgets/responsive_layout.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = ResponsiveLayout.isDesktop(context);

    // List of skill names for chips
    final highlightSkills = ['Flutter', 'Dart', 'JavaScript', 'ReactJS', 'MySQL'];
    final secondarySkills = ['Git', 'VSCode', 'REST APIs', 'Firebase', 'State Management'];

    // Detailed skills with proficiency value (0.0 to 1.0)
    final proficiencies = [
      {'name': 'Flutter Framework', 'value': 0.90, 'category': 'Mobile'},
      {'name': 'Dart Language', 'value': 0.85, 'category': 'Mobile'},
      {'name': 'JavaScript (ES6+)', 'value': 0.70, 'category': 'Web'},
      {'name': 'ReactJS', 'value': 0.65, 'category': 'Web'},
      {'name': 'MySQL & Databases', 'value': 0.75, 'category': 'Data'},
      {'name': 'Git & Version Control', 'value': 0.80, 'category': 'Tools'},
      {'name': 'VS Code & Development Tools', 'value': 0.90, 'category': 'Tools'},
    ];

    return SingleChildScrollView(
      physics: isDesktop ? const NeverScrollableScrollPhysics() : const ClampingScrollPhysics(),
      primary: false,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48.0 : 20.0,
        vertical: 32.0,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1280.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Header
              Text(
                'CORE COMPETENCIES',
                style: AppTypography.sectionTitle.copyWith(
                  color: isDark ? AppColors.darkOutline : AppColors.secondary,
                ),
              ),
              const SizedBox(height: 24.0),

              // Chips Overview Bento Card
              BentoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Skill Cloud',
                      style: AppTypography.headlineMedium.copyWith(
                        color: isDark ? Colors.white : AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    Wrap(
                      spacing: 12.0,
                      runSpacing: 12.0,
                      children: [
                        ...highlightSkills.map((s) => SkillChip(label: s, isHighlight: true)),
                        ...secondarySkills.map((s) => SkillChip(label: s, isHighlight: false)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),

              // Detailed Proficiencies Section
              Text(
                'PROFICIENCY METRICS',
                style: AppTypography.sectionTitle.copyWith(
                  color: isDark ? AppColors.darkOutline : AppColors.secondary,
                ),
              ),
              const SizedBox(height: 16.0),

              // Grid list of progress bars
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: BentoCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: proficiencies
                                  .take((proficiencies.length / 2).ceil())
                                  .map((p) => _buildProficiencyRow(context, p['name'] as String, p['value'] as double))
                                  .toList(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 24.0),
                        Expanded(
                          child: BentoCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: proficiencies
                                  .skip((proficiencies.length / 2).ceil())
                                  .map((p) => _buildProficiencyRow(context, p['name'] as String, p['value'] as double))
                                  .toList(),
                            ),
                          ),
                        ),
                      ],
                    )
                  : BentoCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: proficiencies
                            .map((p) => _buildProficiencyRow(context, p['name'] as String, p['value'] as double))
                            .toList(),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProficiencyRow(BuildContext context, String name, double value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final trackColor = isDark 
        ? AppColors.darkSurfaceContainerHighest 
        : AppColors.surfaceContainer;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: AppTypography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.onSurface,
                ),
              ),
              Text(
                '${(value * 100).toInt()}%',
                style: AppTypography.labelMono.copyWith(
                  color: isDark ? AppColors.inversePrimary : AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          ClipRRect(
            borderRadius: BorderRadius.circular(999.0), // rounded caps
            child: LinearProgressIndicator(
              value: value,
              minHeight: 4.0, // 4px thickness as required in DESIGN.md
              backgroundColor: trackColor,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
