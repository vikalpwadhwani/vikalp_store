import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_theme.dart';
import '../core/constants/app_constants.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _launchEmail() async {
    final String subject = "Project Inquiry from ${_nameController.text}";
    final String body = _messageController.text;
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: AppConstants.email,
      query: 'subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}',
    );

    if (!await launchUrl(emailUri)) {
      throw Exception('Could not launch email');
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _launchEmail();

      // Clear controllers after sending
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Opening email client...'),
          backgroundColor: AppTheme.accentCyan,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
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
        vertical: isMobile ? 60 : 100,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.secondaryDark,
      ),
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: _buildContactInfo(),
        ),
        const SizedBox(width: 60),
        Expanded(
          flex: 1,
          child: _buildContactForm(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildContactInfo(),
        const SizedBox(height: 50),
        _buildContactForm(),
      ],
    );
  }

  Widget _buildContactInfo() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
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
                Icons.rocket_launch,
                size: 16,
                color: AppTheme.accentCyan,
              ),
              const SizedBox(width: 8),
              Text(
                "Let's Work Together",
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.accentCyan,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Title
        Text(
          AppConstants.contactTitle,
          style: isMobile
              ? AppTheme.headingMedium.copyWith(fontSize: 28)
              : AppTheme.headingMedium,
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 12),

        // Subtitle
        Text(
          AppConstants.contactSubtitle,
          style: AppTheme.bodyLarge.copyWith(
            fontSize: isMobile ? 14 : 18,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 40),

        // Contact Cards
        _buildContactCard(
          Icons.email_outlined,
          "Email",
          AppConstants.email,
          "mailto:${AppConstants.email}",
        ),
        const SizedBox(height: 16),
        _buildContactCard(
          Icons.phone_outlined,
          "Phone",
          AppConstants.phone,
          "tel:${AppConstants.phone}",
        ),
        const SizedBox(height: 16),
        _buildContactCard(
          Icons.location_on_outlined,
          "Location",
          AppConstants.location,
          "",
        ),
        const SizedBox(height: 40),

        // Social Links
        Text(
          "Connect with me",
          style: AppTheme.headingSmall.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 16),
        _buildSocialLinks(),
      ],
    );
  }

  Widget _buildContactCard(
      IconData icon, String title, String value, String url) {
    return MouseRegion(
      cursor: url.isNotEmpty ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: url.isNotEmpty
            ? () async {
          final Uri uri = Uri.parse(url);
          if (!await launchUrl(uri)) {
            throw Exception('Could not launch $url');
          }
        }
            : null,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.primaryDark,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppTheme.accentCyan.withOpacity(0.1),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.accentCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: AppTheme.accentCyan,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: AppTheme.bodyMedium.copyWith(
                      color: AppTheme.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinks() {
    final socials = [
      {"icon": Icons.code, "url": AppConstants.githubUrl, "name": "GitHub"},
      {"icon": Icons.work_outline, "url": AppConstants.linkedinUrl, "name": "LinkedIn"},
      {"icon": Icons.alternate_email, "url": AppConstants.twitterUrl, "name": "Twitter"},
      {"icon": Icons.camera_alt_outlined, "url": AppConstants.instagramUrl, "name": "Instagram"},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: socials.map((social) {
        return _buildSocialButton(
          social["icon"] as IconData,
          social["url"] as String,
          social["name"] as String,
        );
      }).toList(),
    );
  }

  Widget _buildSocialButton(IconData icon, String url, String name) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final Uri uri = Uri.parse(url);
          if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
            throw Exception('Could not launch $url');
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.cardDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.accentCyan.withOpacity(0.2),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: AppTheme.accentCyan,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                name,
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactForm() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.primaryDark,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppTheme.accentCyan.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Send a Message",
              style: AppTheme.headingSmall,
            ),
            const SizedBox(height: 8),
            Text(
              "Fill out the form below and I'll get back to you soon!",
              style: AppTheme.bodySmall,
            ),
            const SizedBox(height: 32),

            // Name Field
            _buildTextField(
              controller: _nameController,
              label: "Your Name",
              hint: "John Doe",
              icon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Email Field
            _buildTextField(
              controller: _emailController,
              label: "Your Email",
              hint: "john@example.com",
              icon: Icons.email_outlined,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!value.contains('@')) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Message Field
            _buildTextField(
              controller: _messageController,
              label: "Your Message",
              hint: "Tell me about your project...",
              icon: Icons.message_outlined,
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your message';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),

            // Submit Button
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.bodySmall.copyWith(
            color: AppTheme.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          style: AppTheme.bodyMedium.copyWith(color: AppTheme.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTheme.bodyMedium.copyWith(
              color: AppTheme.grey.withOpacity(0.5),
            ),
            prefixIcon: maxLines == 1
                ? Icon(
              icon,
              color: AppTheme.accentCyan,
              size: 20,
            )
                : null,
            filled: true,
            fillColor: AppTheme.secondaryDark,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppTheme.accentCyan.withOpacity(0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppTheme.accentCyan,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.red,
              ),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _submitForm,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: AppTheme.glowShadow,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.send,
                color: AppTheme.primaryDark,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                AppConstants.sendMessage,
                style: AppTheme.buttonText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}