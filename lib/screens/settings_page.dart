import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSection('ACCOUNT & SUBSCRIPTION', [
                      _SettingsItem(
                        icon: Icons.person_outline,
                        title: 'Subscription Status',
                        subtitle: 'Free Plan',
                        showArrow: true,
                        showDot: true,
                      ),
                      _SettingsItem(
                        icon: Icons.restore,
                        title: 'Restore Purchases',
                        subtitle: 'Restore previous purchases made with this Apple ID',
                        showArrow: true,
                      ),
                    ]),
                    const SizedBox(height: 24),
                    _buildSection('PRIVACY & LEGAL', [
                      _SettingsItem(
                        icon: Icons.shield_outlined,
                        title: 'Privacy Policy',
                        subtitle: 'How we protect and use your data',
                        showArrow: true,
                      ),
                      _SettingsItem(
                        icon: Icons.description_outlined,
                        title: 'Terms of Service',
                        subtitle: 'Terms and conditions of use',
                        showArrow: true,
                      ),
                      _SettingsItem(
                        icon: Icons.info_outline,
                        title: 'Licenses',
                        subtitle: 'Third-party software licenses',
                        showArrow: true,
                      ),
                    ]),
                    const SizedBox(height: 24),
                    _buildSection('SUPPORT & FEEDBACK', [
                      _SettingsItem(
                        icon: Icons.mail_outline,
                        title: 'Contact Support',
                        subtitle: 'Get help via email',
                        showArrow: true,
                      ),
                      _SettingsItem(
                        icon: Icons.star_border_rounded,
                        title: 'Rate This App',
                        subtitle: 'Share your experience on the App Store',
                        showArrow: true,
                      ),
                      _SettingsItem(
                        icon: Icons.help_outline_rounded,
                        title: 'Help & FAQ',
                        subtitle: 'Common questions and answers',
                        showArrow: true,
                      ),
                    ]),
                    const SizedBox(height: 24),
                    _buildSection('APP INFORMATION', [
                      _SettingsItem(
                        icon: Icons.phone_android_outlined,
                        title: 'App Version',
                        subtitle: 'Version 3.0.0 (Build 3)',
                        showArrow: false,
                      ),
                      _SettingsItem(
                        icon: Icons.info_outline,
                        title: 'About',
                        subtitle: 'AI-powered resume and cover letter builder',
                        showArrow: true,
                      ),
                    ]),
                    const SizedBox(height: 32),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 8,
        bottom: 16,
        left: 8,
        right: 20,
      ),
      decoration: const BoxDecoration(
        color: AppColors.primary,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const Expanded(
            child: Text(
              'Settings',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildSection(String heading, List<_SettingsItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            heading,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              for (int i = 0; i < items.length; i++) ...[
                _buildSettingRow(items[i]),
                if (i < items.length - 1)
                  Divider(
                    height: 1,
                    indent: 56,
                    color: AppColors.textSecondary.withValues(alpha: 0.15),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingRow(_SettingsItem item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.showArrow ? () {} : null,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (item.showDot) ...[
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.textSecondary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
              ],
              if (item.showArrow)
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.textSecondary.withValues(alpha: 0.7),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Column(
        children: [
          Text(
            'Intelligent CV - Resume Now',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '© 2025 Intelligent CV',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool showArrow;
  final bool showDot;

  _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.showArrow = true,
    this.showDot = false,
  });
}
