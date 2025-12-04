import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/constants/app_constants.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.secondaryDark,
      ),
      child: Column(
        children: [
          isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
          // const SizedBox(height: 80),
          // _buildExperienceSection(isMobile),
          // const SizedBox(height: 60),
          // _buildEducationSection(isMobile),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: _buildProfileCard(),
        ),
        const SizedBox(width: 60),
        Expanded(
          flex: 1,
          child: _buildAboutContent(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildProfileCard(),
        const SizedBox(height: 40),
        _buildAboutContent(),
      ],
    );
  }

  Widget _buildProfileCard() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()
          ..translate(0.0, _isHovered ? -10.0 : 0.0),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: AppTheme.cardGradient,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isHovered
                  ? AppTheme.accentCyan.withOpacity(0.5)
                  : AppTheme.accentCyan.withOpacity(0.1),
              width: 2,
            ),
            boxShadow: _isHovered
                ? AppTheme.glowShadow
                : [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              // Profile Image
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTheme.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.accentCyan.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: AppTheme.primaryDark,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Name
              Text(
                AppConstants.name,
                style: AppTheme.headingSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // Title
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.accentCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppConstants.role,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.accentCyan,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Experience Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.success.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  "${AppConstants.experience} Years Experience",
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Location
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 16,
                    color: AppTheme.grey,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    AppConstants.location,
                    style: AppTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Social Icons
              _buildSocialIcons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(Icons.code, AppConstants.githubUrl),
        const SizedBox(width: 16),
        _buildSocialIcon(Icons.work_outline, AppConstants.linkedinUrl),
        const SizedBox(width: 16),
        _buildSocialIcon(Icons.alternate_email, AppConstants.twitterUrl),
        const SizedBox(width: 16),
        _buildSocialIcon(Icons.mail_outline, "mailto:${AppConstants.email}"),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppTheme.primaryDark,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppTheme.accentCyan.withOpacity(0.3),
          ),
        ),
        child: Icon(
          icon,
          size: 20,
          color: AppTheme.accentCyan,
        ),
      ),
    );
  }

  Widget _buildAboutContent() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Section Title - FIXED WITH WRAP
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.accentCyan,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              AppConstants.aboutTitle,
              style: AppTheme.headingMedium.copyWith(
                fontSize: isMobile ? 24 : 36,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Description
        Text(
          AppConstants.aboutDescription,
          style: AppTheme.bodyLarge.copyWith(
            height: 1.8,
            fontSize: isMobile ? 14 : 18,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 40),

        // Skills
        _buildSkillsSection(isMobile),
      ],
    );
  }

  Widget _buildSkillsSection(bool isMobile) {
    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          "Skills & Expertise",
          style: AppTheme.headingSmall.copyWith(fontSize: 20),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: AppConstants.skills.map((skill) {
            return _buildSkillChip(skill);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSkillChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.primaryDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.accentCyan.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppTheme.accentCyan,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            skill,
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceSection(bool isMobile) {
    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Section Title
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.accentCyan,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Professional Experience",
              style: AppTheme.headingMedium.copyWith(
                fontSize: isMobile ? 24 : 32,
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Experience Cards
        ...AppConstants.experience_list.map((exp) {
          return _buildExperienceCard(
            exp["role"]!,
            exp["company"]!,
            exp["duration"]!,
            exp["description"]!,
            isMobile,
          );
        }).toList(),
      ],
    );
  }

  Widget _buildExperienceCard(
      String role,
      String company,
      String duration,
      String description,
      bool isMobile,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primaryDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.accentCyan.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Role & Duration Row
          Wrap(
            spacing: 16,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                role,
                style: AppTheme.headingSmall.copyWith(
                  fontSize: isMobile ? 18 : 20,
                  color: AppTheme.accentCyan,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.accentCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  duration,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.accentCyan,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Company
          Row(
            children: [
              const Icon(
                Icons.business,
                size: 16,
                color: AppTheme.grey,
              ),
              const SizedBox(width: 8),
              Text(
                company,
                style: AppTheme.bodyMedium.copyWith(
                  color: AppTheme.lightGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            description,
            style: AppTheme.bodySmall.copyWith(
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationSection(bool isMobile) {
    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Section Title
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.accentCyan,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Education",
              style: AppTheme.headingMedium.copyWith(
                fontSize: isMobile ? 24 : 32,
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Education Cards Row
        Wrap(
          spacing: 24,
          runSpacing: 24,
          children: AppConstants.education.map((edu) {
            return _buildEducationCard(
              edu["degree"]!,
              edu["university"]!,
              edu["duration"]!,
              isMobile,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEducationCard(
      String degree,
      String university,
      String duration,
      bool isMobile,
      ) {
    return Container(
      width: isMobile ? double.infinity : 350,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primaryDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.accentCyan.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Degree Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentCyan.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.school,
              color: AppTheme.accentCyan,
              size: 24,
            ),
          ),
          const SizedBox(height: 16),

          // Degree
          Text(
            degree,
            style: AppTheme.headingSmall.copyWith(
              fontSize: 18,
              color: AppTheme.white,
            ),
          ),
          const SizedBox(height: 8),

          // University
          Text(
            university,
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.lightGrey,
            ),
          ),
          const SizedBox(height: 12),

          // Duration
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppTheme.accentCyan.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              duration,
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.accentCyan,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}