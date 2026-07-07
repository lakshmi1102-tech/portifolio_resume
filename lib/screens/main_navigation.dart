import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/top_app_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/responsive_layout.dart';
import 'home_screen.dart';
import 'skills_screen.dart';
import 'experience_screen.dart';
import 'projects_screen.dart';

class MainNavigation extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const MainNavigation({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // Keys for scrolling on Desktop
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();

  final ScrollController _scrollController = ScrollController();

  void _scrollToSection(int index) {
    setState(() {
      _currentIndex = index;
    });

    GlobalKey targetKey;
    switch (index) {
      case 0:
        targetKey = _homeKey;
        break;
      case 1:
        targetKey = _experienceKey;
        break;
      case 2:
        targetKey = _skillsKey;
        break;
      case 3:
        targetKey = _projectsKey;
        break;
      default:
        return;
    }

    final context = targetKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = isDark 
        ? AppColors.darkBackground 
        : AppColors.background;

    // Screens list for mobile tabs
    final List<Widget> mobileScreens = [
      const HomeScreen(),
      const ExperienceScreen(),
      const SkillsScreen(),
      const ProjectsScreen(),
    ];

    if (isDesktop) {
      return Scaffold(
        backgroundColor: bgColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(64.0),
          child: _buildDesktopHeader(),
        ),
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // Home Screen (Identity + Bento Cards)
              Container(key: _homeKey, child: const HomeScreen()),
              _buildSectionDivider(),

              // Core Competencies / Skills
              Container(key: _skillsKey, child: const SkillsScreen()),
              _buildSectionDivider(),

              // Work Experience
              Container(key: _experienceKey, child: const ExperienceScreen()),
              _buildSectionDivider(),

              // Projects
              Container(key: _projectsKey, child: const ProjectsScreen()),
              
              // Footer
              _buildFooter(context),
            ],
          ),
        ),
      );
    } else {
      // Mobile & Tablet Tab Layout
      return Scaffold(
        backgroundColor: bgColor,
        appBar: TopAppBar(
          isDarkMode: widget.isDarkMode,
          onThemeToggle: widget.onThemeToggle,
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: mobileScreens,
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      );
    }
  }

  Widget _buildDesktopHeader() {
    return TopAppBar(
      isDarkMode: widget.isDarkMode,
      onThemeToggle: widget.onThemeToggle,
      onMenuPressed: null, // No sidebar drawer needed for desktop scroll
      onNavItemPressed: _scrollToSection,
      currentIndex: _currentIndex,
    );
  }

  Widget _buildSectionDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 40.0),
      height: 1.0,
      width: 120.0,
      color: AppColors.outlineVariant.withValues(alpha: 0.5),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final year = DateTime.now().year;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48.0),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkOutlineVariant : AppColors.outlineVariant,
            width: 1.0,
          ),
        ),
      ),
      child: Center(
        child: Column(
          children: [
            Text(
              'Konanki Lakshmi Tirupathamma',
              style: AppTypography.headlineMedium.copyWith(
                fontSize: 18.0,
                color: isDark ? Colors.white : AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              '© $year • Built with Flutter & Stitch Design System',
              style: AppTypography.labelMono.copyWith(
                color: isDark ? AppColors.darkOutline : AppColors.outline,
                fontSize: 12.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
