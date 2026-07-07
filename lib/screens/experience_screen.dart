import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/bento_card.dart';
import '../widgets/responsive_layout.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = ResponsiveLayout.isDesktop(context);

    final experiences = [
      {
        'role': 'Flutter Intern',
        'company': 'QUANTUM WORKS PVT LTD',
        'period': '04/2026 — PRESENT',
        'details': [
          'Developed mobile applications using Flutter, enhancing user engagement.',
          'Built responsive and fluid user interfaces matching high-fidelity UI/UX design specs.',
          'Collaborated with senior developers to integrate REST APIs and state management solutions.',
          'Conducted troubleshooting, profiling, and bug fixing to improve app responsiveness.',
        ]
      },
      {
        'role': 'Mobile App Developer (Academic Projects)',
        'company': 'University Showcase',
        'period': '2022 — 2024',
        'details': [
          'Designed and developed multiple hobby Flutter apps, learning Dart basics.',
          'Implemented SQL databases locally and connected apps to Firebase systems.',
          'Acquired working knowledge of Git workflow, branches, and version control structures.',
        ]
      }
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
              Text(
                'WORK EXPERIENCE',
                style: AppTypography.sectionTitle.copyWith(
                  color: isDark ? AppColors.darkOutline : AppColors.secondary,
                ),
              ),
              const SizedBox(height: 24.0),

              // Timeline layout
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: experiences.length,
                itemBuilder: (context, index) {
                  final exp = experiences[index];
                  return _buildTimelineItem(
                    context: context,
                    role: exp['role'] as String,
                    company: exp['company'] as String,
                    period: exp['period'] as String,
                    details: exp['details'] as List<String>,
                    isLast: index == experiences.length - 1,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem({
    required BuildContext context,
    required String role,
    required String company,
    required String period,
    required List<String> details,
    required bool isLast,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = ResponsiveLayout.isMobile(context);

    final dotColor = AppColors.primary;
    final lineColor = isDark ? AppColors.darkOutlineVariant : AppColors.outlineVariant;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left side: Dot and Line
          Column(
            children: [
              Container(
                width: 16.0,
                height: 16.0,
                margin: const EdgeInsets.only(top: 24.0),
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 3.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 6.0,
                      spreadRadius: 1.0,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.0,
                    color: lineColor,
                  ),
                )
              else
                const Expanded(child: SizedBox(height: 24.0)),
            ],
          ),
          const SizedBox(width: 20.0),

          // Right side: Bento Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: BentoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Row
                    isMobile
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                period,
                                style: AppTypography.labelMono.copyWith(
                                  color: isDark ? AppColors.darkOutline : AppColors.outline,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                role,
                                style: AppTypography.headlineMedium,
                              ),
                              const SizedBox(height: 2.0),
                              Text(
                                company.toUpperCase(),
                                style: AppTypography.labelMedium.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      role,
                                      style: AppTypography.headlineMedium,
                                    ),
                                    const SizedBox(height: 4.0),
                                    Text(
                                      company.toUpperCase(),
                                      style: AppTypography.labelMedium.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                period,
                                style: AppTypography.labelMono.copyWith(
                                  color: isDark ? AppColors.darkOutline : AppColors.outline,
                                ),
                              ),
                            ],
                          ),
                    const SizedBox(height: 16.0),

                    // Details Bullets
                    ...details.map(
                      (detail) => Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: AppColors.primary,
                              size: 18.0,
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                detail,
                                style: AppTypography.bodyMedium.copyWith(
                                  color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
