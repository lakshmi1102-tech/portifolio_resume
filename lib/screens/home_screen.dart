import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/bento_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/entrance_fader.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      // Handle error quietly
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isTablet = ResponsiveLayout.isTablet(context);

    // Hero tag chip style
    final tagBg = isDark
        ? AppColors.tertiaryContainer.withValues(alpha: 0.3)
        : AppColors.tertiaryContainer.withValues(alpha: 0.1);
    final tagTextColor = isDark
        ? AppColors.inversePrimary
        : AppColors.tertiaryContainer;

    // Body content
    return SingleChildScrollView(
      physics: isDesktop ? const NeverScrollableScrollPhysics() : const ClampingScrollPhysics(),
      primary: false,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48.0 : 20.0,
        vertical: 32.0,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1280.0), // max-w-container-max
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Section
              EntranceFader(
                delay: const Duration(milliseconds: 100),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                            decoration: BoxDecoration(
                              color: tagBg,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            child: Text(
                              'PORTFOLIO',
                              style: AppTypography.sectionTitle.copyWith(
                                color: tagTextColor,
                                fontSize: 12.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12.0),
                          Text(
                            'Konanki Lakshmi Tirupathamma',
                            style: (isDesktop ? AppTypography.displayLarge : AppTypography.displayLargeMobile).copyWith(
                              color: isDark ? AppColors.inversePrimary : AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            'Flutter Intern',
                            style: AppTypography.headlineMedium.copyWith(
                              color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isDesktop) ...[
                      const SizedBox(width: 48.0),
                      // Floating avatar card with glow outline
                      EntranceFader(
                        delay: const Duration(milliseconds: 250),
                        slideOffset: -20.0,
                        child: Container(
                          width: 160.0,
                          height: 160.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark ? AppColors.inversePrimary : AppColors.primary,
                              width: 3.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.15),
                                blurRadius: 24.0,
                                spreadRadius: 8.0,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/avatar.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 48.0), // gap-section-gap

              // Bento Grid Section
              if (isDesktop || isTablet)
                // Grid layout for Desktop and Tablet
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column (Summary Card - 2/3 width)
                    Expanded(
                      flex: 2,
                      child: EntranceFader(
                        delay: const Duration(milliseconds: 300),
                        child: BentoCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'SUMMARY',
                                style: AppTypography.sectionTitle.copyWith(
                                  color: isDark ? AppColors.darkOutline : AppColors.secondary,
                                ),
                              ),
                              const SizedBox(height: 20.0),
                              Text(
                                'Enthusiastic and detail-oriented flutter intern with a strong foundation in mobile app development and a passion for creating seamless user experiences. Eager to contribute to innovative projects and collaborate with dynamic team. proficient in dart familiar with flutter framework, i am committed to learning and growing in a fast-paced environment. Excited to bring my skills and fresh perspective to your team and drive impactful solutions.',
                                style: AppTypography.bodyLarge.copyWith(
                                  color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 24.0), // gap-gutter
                    // Right Column (Quick Actions & Location - 1/3 width)
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          EntranceFader(
                            delay: const Duration(milliseconds: 400),
                            child: _buildQuickActionsCard(context),
                          ),
                          const SizedBox(height: 24.0),
                          EntranceFader(
                            delay: const Duration(milliseconds: 500),
                            child: _buildLocationCard(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                // Single column layout for Mobile
                Column(
                  children: [
                    EntranceFader(
                      delay: const Duration(milliseconds: 300),
                      child: BentoCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SUMMARY',
                              style: AppTypography.sectionTitle.copyWith(
                                color: isDark ? AppColors.darkOutline : AppColors.secondary,
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            Text(
                              'Enthusiastic and detail-oriented flutter intern with a strong foundation in mobile app development and a passion for creating seamless user experiences. Eager to contribute to innovative projects and collaborate with dynamic team. proficient in dart familiar with flutter framework, i am committed to learning and growing in a fast-paced environment. Excited to bring my skills and fresh perspective to your team and drive impactful solutions.',
                              style: AppTypography.bodyMedium.copyWith(
                                color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    EntranceFader(
                      delay: const Duration(milliseconds: 400),
                      child: _buildQuickActionsCard(context),
                    ),
                    const SizedBox(height: 20.0),
                    EntranceFader(
                      delay: const Duration(milliseconds: 500),
                      child: _buildLocationCard(context),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionsCard(BuildContext context) {
    return BentoCard(
      backgroundColor: AppColors.primaryContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AVAILABLE FOR INTERNSHIPS',
            style: AppTypography.labelMono.copyWith(
              color: AppColors.onPrimaryContainer.withValues(alpha: 0.8),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20.0),
          _buildActionLink(
            icon: Icons.mail_outline_rounded,
            label: 'Email Me',
            onTap: () => _launchURL('mailto:konankilakshmi0211@gmail.com'),
          ),
          const SizedBox(height: 12.0),
          _buildActionLink(
            icon: Icons.link_rounded,
            label: 'LinkedIn',
            onTap: () => _launchURL('https://www.linkedin.com/in/konanki-lakshmi-a4015528b'),
          ),
          const SizedBox(height: 12.0),
          _buildActionLink(
            icon: Icons.terminal_rounded,
            label: 'GitHub',
            onTap: () => _launchURL('https://github.com/lakshmi1102-tech'),
          ),
        ],
      ),
    );
  }

  Widget _buildActionLink({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.onPrimary,
              size: 20.0,
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Text(
                label,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onPrimary,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final cardBg = isDark
        ? AppColors.darkSurfaceContainer
        : AppColors.surfaceContainer;

    return BentoCard(
      backgroundColor: cardBg,
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LOCATION',
                  style: AppTypography.labelMono.copyWith(
                    color: isDark ? AppColors.darkOutline : AppColors.outline,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Hyderabad, IN',
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12.0),
          const Icon(
            Icons.location_on_rounded,
            color: AppColors.primary,
            size: 24.0,
          ),
        ],
      ),
    );
  }
}
