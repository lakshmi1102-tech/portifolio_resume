import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/bento_card.dart';
import '../widgets/responsive_layout.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isTablet = ResponsiveLayout.isTablet(context);

    final projects = [
      {
        'title': 'Taskly - Bento Task Manager',
        'desc': 'A sleek task management application featuring offline sync, custom reminders, and a dashboard following Bento design principles.',
        'stack': ['Flutter', 'Dart', 'Hive DB', 'Provider'],
        'git': 'https://github.com',
        'demo': 'https://github.com',
      },
      {
        'title': 'FinTrack - AI Expense Tracker',
        'desc': 'An AI-powered budgeting tool that categorizes expenses, exports monthly statements, and generates smart saving tips using Google Gemini.',
        'stack': ['Flutter', 'Firebase', 'Gemini API', 'Fl Chart'],
        'git': 'https://github.com',
        'demo': 'https://github.com',
      },
      {
        'title': 'Stitch Portfolio Builder',
        'desc': 'A web client constructed in Flutter Web that parses DESIGN.md systems and generates production-ready layouts for developers.',
        'stack': ['Flutter Web', 'Dart', 'Tailwind', 'HTML5'],
        'git': 'https://github.com',
        'demo': 'https://github.com',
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
                'FEATURED PROJECTS',
                style: AppTypography.sectionTitle.copyWith(
                  color: isDark ? AppColors.darkOutline : AppColors.secondary,
                ),
              ),
              const SizedBox(height: 24.0),

              // Responsive layout grid
              if (isDesktop)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 24.0,
                    mainAxisSpacing: 24.0,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: projects.length,
                  itemBuilder: (context, index) => _buildProjectCard(context, projects[index]),
                )
              else if (isTablet)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20.0,
                    mainAxisSpacing: 20.0,
                    childAspectRatio: 1.3,
                  ),
                  itemCount: projects.length,
                  itemBuilder: (context, index) => _buildProjectCard(context, projects[index]),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: projects.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: _buildProjectCard(context, projects[index]),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectCard(BuildContext context, Map<String, dynamic> proj) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final activeBg = AppColors.primary;
    final textOnActive = Colors.white;

    final stack = proj['stack'] as List<String>;

    return BentoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Title
              Text(
                proj['title'] as String,
                style: AppTypography.headlineMedium.copyWith(
                  color: isDark ? Colors.white : AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 12.0),
              
              // Project Description
              Text(
                proj['desc'] as String,
                style: AppTypography.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.onSurfaceVariant,
                  height: 1.5,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          const SizedBox(height: 16.0),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tech stack tags
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: stack.map((tech) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: isDark 
                          ? AppColors.darkSurfaceContainerLow 
                          : AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: isDark ? AppColors.darkOutlineVariant : AppColors.outlineVariant,
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      tech,
                      style: AppTypography.labelMono.copyWith(
                        fontSize: 11.0,
                        color: isDark ? AppColors.darkOnSurface : AppColors.secondary,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20.0),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _launchURL(proj['git'] as String),
                      icon: const Icon(Icons.code_rounded, size: 18.0),
                      label: const Text('Source Code'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? AppColors.darkSurfaceContainerHighest : Colors.white,
                        foregroundColor: isDark ? Colors.white : AppColors.onSurface,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          side: BorderSide(
                            color: isDark ? AppColors.darkOutlineVariant : AppColors.outlineVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _launchURL(proj['demo'] as String),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18.0),
                      label: const Text('Live Demo'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: activeBg,
                        foregroundColor: textOnActive,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
