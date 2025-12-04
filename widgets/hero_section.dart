import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../core/theme/app_theme.dart';
import '../core/constants/app_constants.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback? onExploreApps;
  final VoidCallback? onContactMe;

  const HeroSection({
    super.key,
    this.onExploreApps,
    this.onContactMe,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOut),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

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
      decoration: BoxDecoration(
        color: AppTheme.primaryDark,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryDark,
            AppTheme.secondaryDark.withOpacity(0.8),
          ],
        ),
      ),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 1,
          child: _buildHeroContent(),
        ),
        const SizedBox(width: 40),
        Expanded(
          flex: 1,
          child: _buildHeroImage(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildHeroContent(),
        const SizedBox(height: 40),
        _buildHeroImage(),
      ],
    );
  }

  Widget _buildHeroContent() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Welcome Badge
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
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "Welcome to",
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.accentCyan,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Store Name
        Text(
          AppConstants.storeName,
          style: isMobile
              ? AppTheme.headingMedium.copyWith(fontSize: 42)
              : AppTheme.headingLarge,
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 16),

        // Animated Tagline
        SizedBox(
          height: 40,
          child: AnimatedTextKit(
            repeatForever: true,
            animatedTexts: [
              TypewriterAnimatedText(
                AppConstants.tagline,
                textStyle: AppTheme.accentText.copyWith(
                  fontSize: isMobile ? 18 : 22,
                ),
                speed: const Duration(milliseconds: 100),
              ),
              TypewriterAnimatedText(
                "Building Apps That Matter",
                textStyle: AppTheme.accentText.copyWith(
                  fontSize: isMobile ? 18 : 22,
                ),
                speed: const Duration(milliseconds: 100),
              ),
              TypewriterAnimatedText(
                "Flutter Expert & App Creator",
                textStyle: AppTheme.accentText.copyWith(
                  fontSize: isMobile ? 18 : 22,
                ),
                speed: const Duration(milliseconds: 100),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Description
        Text(
          "Explore premium apps crafted with passion and precision.\nEvery app tells a story of innovation.",
          style: AppTheme.bodyLarge.copyWith(
            height: 1.6,
            fontSize: isMobile ? 14 : 18,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 40),

        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _buildPrimaryButton("Explore Apps", Icons.apps, widget.onExploreApps),
            _buildSecondaryButton("Contact Me", Icons.mail_outline, widget.onContactMe),
          ],
        ),
        const SizedBox(height: 50),

        // Stats
        _buildStats(isMobile),
      ],
    );
  }

  Widget _buildPrimaryButton(String text, IconData icon, VoidCallback? onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(30),
            boxShadow: AppTheme.glowShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppTheme.primaryDark, size: 20),
              const SizedBox(width: 10),
              Text(text, style: AppTheme.buttonText),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String text, IconData icon, VoidCallback? onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppTheme.accentCyan, width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppTheme.accentCyan, size: 20),
              const SizedBox(width: 10),
              Text(
                text,
                style: AppTheme.buttonText.copyWith(color: AppTheme.accentCyan),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStats(bool isMobile) {
    return Row(
      mainAxisAlignment:
      isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        _buildStatItem(AppConstants.appsBuilt, "Apps Built"),
        _buildStatDivider(),
        _buildStatItem(AppConstants.downloads, "Downloads"),
        _buildStatDivider(),
        _buildStatItem(AppConstants.happyUsers, "Happy Users"),
      ],
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.headingSmall.copyWith(
            color: AppTheme.accentCyan,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      height: 40,
      width: 1,
      color: AppTheme.grey.withOpacity(0.3),
    );
  }

  Widget _buildHeroImage() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onExploreApps,
        child: Container(
          height: 400,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: AppTheme.glowShadow,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Glow Effect Background
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.accentCyan.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              // Phone Mockup
              Container(
                width: 220,
                height: 380,
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: AppTheme.accentCyan.withOpacity(0.3),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.accentCyan.withOpacity(0.2),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.store,
                      size: 60,
                      color: AppTheme.accentCyan,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppConstants.storeName,
                      style: AppTheme.headingSmall.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.accentCyan.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppTheme.accentCyan.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.touch_app,
                            color: AppTheme.accentCyan,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Tap to Explore",
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.accentCyan,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}