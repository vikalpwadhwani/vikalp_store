import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_theme.dart';
import '../core/constants/app_constants.dart';

class FooterSection extends StatelessWidget {
  final Function(int)? onNavigate;

  const FooterSection({super.key, this.onNavigate});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 40,
      ),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        border: Border(
          top: BorderSide(
            color: AppTheme.accentCyan.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: isMobile ? _buildMobileFooter(context) : _buildDesktopFooter(context),
    );
  }

  Widget _buildDesktopFooter(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Brand Section
            Expanded(
              flex: 2,
              child: _buildBrandSection(),
            ),
            const SizedBox(width: 40),

            // Quick Links
            Expanded(
              flex: 1,
              child: _buildQuickLinks(context),
            ),
            const SizedBox(width: 40),

            // Connect
            Expanded(
              flex: 1,
              child: _buildConnectSection(),
            ),
          ],
        ),
        const SizedBox(height: 40),
        _buildDivider(),
        const SizedBox(height: 24),
        _buildBottomBar(),
      ],
    );
  }

  Widget _buildMobileFooter(BuildContext context) {
    return Column(
      children: [
        _buildBrandSection(),
        const SizedBox(height: 32),
        _buildQuickLinks(context),
        const SizedBox(height: 32),
        _buildConnectSection(),
        const SizedBox(height: 32),
        _buildDivider(),
        const SizedBox(height: 24),
        _buildBottomBarMobile(),
      ],
    );
  }

  Widget _buildBrandSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logo & Name
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.store,
                color: AppTheme.primaryDark,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              AppConstants.storeName,
              style: AppTheme.headingSmall,
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Description
        Text(
          "Crafting beautiful Flutter apps with 4+ years of experience. "
              "25+ apps deployed on App Store and Play Store.",
          style: AppTheme.bodySmall.copyWith(
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),

        // Contact Info
        _buildContactInfo(),
      ],
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => _launchUrl("mailto:${AppConstants.email}"),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.mail_outline,
                  color: AppTheme.accentCyan,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  AppConstants.email,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.lightGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Phone
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => _launchUrl("tel:${AppConstants.phone}"),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.phone_outlined,
                  color: AppTheme.accentCyan,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  AppConstants.phone,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.lightGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickLinks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Quick Links",
          style: AppTheme.headingSmall.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 20),
        _buildQuickLinkItem("Home", 0, context),
        _buildQuickLinkItem("About", 1, context),
        _buildQuickLinkItem("Apps", 2, context),
        _buildQuickLinkItem("Contact", 3, context),
      ],
    );
  }

  Widget _buildQuickLinkItem(String name, int index, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            if (onNavigate != null) {
              onNavigate!(index);
            }
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.arrow_forward_ios,
                color: AppTheme.accentCyan,
                size: 12,
              ),
              const SizedBox(width: 8),
              Text(
                name,
                style: AppTheme.bodyMedium.copyWith(
                  color: AppTheme.lightGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConnectSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Connect",
          style: AppTheme.headingSmall.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 20),

        // Social Icons
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildSocialIcon(Icons.code, AppConstants.githubUrl),
            _buildSocialIcon(Icons.work_outline, AppConstants.linkedinUrl),
            _buildSocialIcon(Icons.alternate_email, AppConstants.twitterUrl),
            _buildSocialIcon(Icons.camera_alt_outlined, AppConstants.instagramUrl),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.primaryDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.accentCyan.withOpacity(0.2),
            ),
          ),
          child: Icon(
            icon,
            color: AppTheme.accentCyan,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppTheme.accentCyan.withOpacity(0.3),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Copyright
        Text(
          "© ${DateTime.now().year} ${AppConstants.storeName}. All rights reserved.",
          style: AppTheme.bodySmall,
        ),

        // Made with Flutter
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Made with ",
              style: AppTheme.bodySmall,
            ),
            const Icon(
              Icons.favorite,
              color: Colors.red,
              size: 16,
            ),
            Text(
              " using ",
              style: AppTheme.bodySmall,
            ),
            const FlutterLogo(size: 16),
            Text(
              " Flutter",
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.accentCyan,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomBarMobile() {
    return Column(
      children: [
        // Made with Flutter
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Made with ",
              style: AppTheme.bodySmall,
            ),
            const Icon(
              Icons.favorite,
              color: Colors.red,
              size: 16,
            ),
            Text(
              " using ",
              style: AppTheme.bodySmall,
            ),
            const FlutterLogo(size: 16),
            Text(
              " Flutter",
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.accentCyan,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Copyright
        Text(
          "© ${DateTime.now().year} ${AppConstants.storeName}. All rights reserved.",
          style: AppTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}