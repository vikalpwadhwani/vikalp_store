import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/constants/app_constants.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/apps_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  // Section Keys for navigation
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _appsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 50 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 50 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToSection(int index) {
    switch (index) {
      case 0:
        _scrollToSection(_heroKey);
        break;
      case 1:
        _scrollToSection(_aboutKey);
        break;
      case 2:
        _scrollToSection(_appsKey);
        break;
      case 3:
        _scrollToSection(_contactKey);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(isMobile),
      drawer: isMobile ? _buildDrawer() : null,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Hero Section
            // Hero Section
            Container(
              key: _heroKey,
              child: HeroSection(
                onExploreApps: () => _scrollToSection(_appsKey),
                onContactMe: () => _scrollToSection(_contactKey),
              ),
            ),

            // About Section
            Container(
              key: _aboutKey,
              child: const AboutSection(),
            ),

            // Apps Section
            Container(
              key: _appsKey,
              child: const AppsSection(),
            ),

            // Contact Section
            Container(
              key: _contactKey,
              child: const ContactSection(),
            ),

            // Footer Section
            FooterSection(
              onNavigate: _navigateToSection,
            ),
          ],
        ),
      ),
      floatingActionButton: _buildScrollToTopButton(),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isMobile) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: _isScrolled
              ? AppTheme.primaryDark.withOpacity(0.95)
              : Colors.transparent,
          boxShadow: _isScrolled
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ]
              : null,
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          toolbarHeight: 70,
          leadingWidth: isMobile ? 56 : 200,
          leading: isMobile
              ? Builder(
            builder: (context) => IconButton(
              icon: const Icon(
                Icons.menu,
                color: AppTheme.white,
              ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          )
              : _buildLogo(),
          title: isMobile ? _buildLogoMobile() : null,
          centerTitle: isMobile,
          actions: isMobile ? null : _buildNavItems(),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Padding(
      padding: const EdgeInsets.only(left: 24),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => _scrollToSection(_heroKey),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.store,
                  color: AppTheme.primaryDark,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                AppConstants.storeName,
                style: AppTheme.headingSmall.copyWith(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoMobile() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.store,
            color: AppTheme.primaryDark,
            size: 16,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          AppConstants.storeName,
          style: AppTheme.headingSmall.copyWith(fontSize: 18),
        ),
      ],
    );
  }

  List<Widget> _buildNavItems() {
    final navData = [
      {"name": "Home", "key": _heroKey},
      {"name": "About", "key": _aboutKey},
      {"name": "Apps", "key": _appsKey},
      {"name": "Contact", "key": _contactKey},
    ];

    return [
      ...navData.map((item) {
        return _buildNavItem(
          item["name"] as String,
          item["key"] as GlobalKey,
        );
      }).toList(),
      const SizedBox(width: 16),
      _buildHireButton(),
      const SizedBox(width: 24),
    ];
  }

  Widget _buildNavItem(String name, GlobalKey key) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _scrollToSection(key),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            name,
            style: AppTheme.bodyMedium.copyWith(
              color: AppTheme.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHireButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _scrollToSection(_contactKey),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accentCyan.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            "Hire Me",
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.primaryDark,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    final navData = [
      {"name": "Home", "key": _heroKey, "icon": Icons.home_outlined},
      {"name": "About", "key": _aboutKey, "icon": Icons.person_outline},
      {"name": "Apps", "key": _appsKey, "icon": Icons.apps},
      {"name": "Contact", "key": _contactKey, "icon": Icons.mail_outline},
    ];

    return Drawer(
      backgroundColor: AppTheme.secondaryDark,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),

            // Logo
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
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

            // Tagline
            Text(
              AppConstants.tagline,
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.accentCyan,
              ),
            ),
            const SizedBox(height: 32),

            // Divider
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              height: 1,
              color: AppTheme.accentCyan.withOpacity(0.1),
            ),
            const SizedBox(height: 24),

            // Nav Items
            ...navData.map((item) {
              return _buildDrawerItem(
                item["name"] as String,
                item["key"] as GlobalKey,
                item["icon"] as IconData,
              );
            }).toList(),

            const Spacer(),

            // Hire Me Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  _scrollToSection(_contactKey);
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "Hire Me",
                      style: AppTheme.buttonText,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(String name, GlobalKey key, IconData icon) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppTheme.accentCyan,
      ),
      title: Text(
        name,
        style: AppTheme.bodyMedium.copyWith(color: AppTheme.white),
      ),
      onTap: () {
        Navigator.pop(context);
        _scrollToSection(key);
      },
    );
  }

  Widget? _buildScrollToTopButton() {
    if (!_isScrolled) return null;

    return FloatingActionButton(
      mini: true,
      backgroundColor: AppTheme.accentCyan,
      onPressed: () {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      },
      child: const Icon(
        Icons.arrow_upward,
        color: AppTheme.primaryDark,
      ),
    );
  }
}