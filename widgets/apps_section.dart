import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../core/theme/app_theme.dart';
import '../core/constants/app_constants.dart';
import '../models/app_model.dart';
import '../data/apps_data.dart';
import 'app_card.dart';

class AppsSection extends StatefulWidget {
  const AppsSection({super.key});

  @override
  State<AppsSection> createState() => _AppsSectionState();
}

class _AppsSectionState extends State<AppsSection> {
  String _selectedCategory = AppCategories.all;
  List<AppModel> _filteredApps = [];

  @override
  void initState() {
    super.initState();
    _filteredApps = AppsData.allApps;
  }

  void _filterByCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _filteredApps = AppsData.getAppsByCategory(category);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final isTablet = screenWidth >= 768 && screenWidth < 1024;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.primaryDark,
      ),
      child: Column(
        children: [
          // Section Header
          _buildSectionHeader(isMobile),
          const SizedBox(height: 40),

          // Category Filter
          _buildCategoryFilter(isMobile),
          const SizedBox(height: 50),

          // Apps Grid
          _buildAppsGrid(isMobile, isTablet),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(bool isMobile) {
    return Column(
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.accentCyan.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: AppTheme.accentCyan.withOpacity(0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.apps,
                size: 16,
                color: AppTheme.accentCyan,
              ),
              const SizedBox(width: 8),
              Text(
                "My Creations",
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.accentCyan,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Title
        Text(
          AppConstants.allAppsTitle,
          style: isMobile
              ? AppTheme.headingMedium.copyWith(fontSize: 32)
              : AppTheme.headingMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),

        // Subtitle
        Text(
          "Explore apps crafted with Flutter & passion",
          style: AppTheme.bodyLarge.copyWith(
            fontSize: isMobile ? 14 : 18,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildCategoryFilter(bool isMobile) {
    final categories = AppCategories.getAllCategories();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: categories.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _filterByCategory(category),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: isSelected ? AppTheme.primaryGradient : null,
                    color: isSelected ? null : AppTheme.secondaryDark,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : AppTheme.accentCyan.withOpacity(0.2),
                    ),
                    boxShadow: isSelected
                        ? [
                      BoxShadow(
                        color: AppTheme.accentCyan.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ]
                        : null,
                  ),
                  child: Text(
                    category,
                    style: AppTheme.bodySmall.copyWith(
                      color: isSelected ? AppTheme.primaryDark : AppTheme.white,
                      fontWeight:
                      isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAppsGrid(bool isMobile, bool isTablet) {
    int crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
    double childAspectRatio = isMobile ? 1.1 : 0.85;

    if (_filteredApps.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            Icon(
              Icons.apps_outage,
              size: 80,
              color: AppTheme.grey.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              "No apps in this category yet",
              style: AppTheme.bodyLarge.copyWith(
                color: AppTheme.grey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Check back soon!",
              style: AppTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return AnimationLimiter(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: childAspectRatio,
        ),
        itemCount: _filteredApps.length,
        itemBuilder: (context, index) {
          return AnimationConfiguration.staggeredGrid(
            position: index,
            duration: const Duration(milliseconds: 500),
            columnCount: crossAxisCount,
            child: ScaleAnimation(
              child: FadeInAnimation(
                child: AppCard(app: _filteredApps[index]),
              ),
            ),
          );
        },
      ),
    );
  }
}