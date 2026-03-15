import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class TemplatesPage extends StatefulWidget {
  const TemplatesPage({super.key});

  @override
  State<TemplatesPage> createState() => _TemplatesPageState();
}

class _TemplatesPageState extends State<TemplatesPage> {
  static const int _totalTemplates = 12;
  int _currentIndex = 0;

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
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    _buildResumePreviewCard(),
                    const SizedBox(height: 20),
                    _buildCarouselNav(),
                    const SizedBox(height: 12),
                    _buildTemplateInfo(),
                    const SizedBox(height: 16),
                    _buildCustomizationBanner(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            _buildContinueButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      color: AppColors.buttonDisabled.withValues(alpha: 0.3),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary),
          ),
          const Expanded(
            child: Text(
              'Templates',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(
            width: 48,
            child: Text(
              '${_currentIndex + 1}/$_totalTemplates',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResumePreviewCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 480),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'John Smith',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Senior Software Engineer',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'john.smith@email.com · +1 (555) 123-4567',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              Text(
                'San Francisco, CA · linkedin.com/in/johnsmith',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              _sectionHeading('PROFESSIONAL SUMMARY'),
              const SizedBox(height: 6),
              Text(
                'Experienced software engineer with 5+ years developing scalable applications. Skilled in leading cross-functional teams and delivering projects using modern technologies including React, Node.js, and AWS cloud services.',
                style: TextStyle(fontSize: 12, color: AppColors.textPrimary, height: 1.4),
              ),
              const SizedBox(height: 14),
              _sectionHeading('PROFESSIONAL EXPERIENCE'),
              const SizedBox(height: 6),
              const Text(
                'Senior Software Engineer',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
              Text(
                'Tech Solutions Inc · San Francisco, CA · Jan 2022-Present',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 4),
              Text(
                '• Built microservices and CI/CD pipelines\n• Led team of 4 engineers; mentored junior developers',
                style: TextStyle(fontSize: 11, color: AppColors.textPrimary, height: 1.35),
              ),
              const SizedBox(height: 10),
              const Text(
                'Software Engineer',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
              Text(
                'StartupCorp · Remote · Jun 2020-Dec 2021',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 4),
              Text(
                '• Developed responsive web apps with React & Node.js\n• Collaborated with design team; optimized DB queries',
                style: TextStyle(fontSize: 11, color: AppColors.textPrimary, height: 1.35),
              ),
              const SizedBox(height: 14),
              _sectionHeading('EDUCATION'),
              const SizedBox(height: 6),
              const Text(
                'Bachelor of Science in Computer Science',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
              ),
              Text(
                'University of California, Berkeley · 2024',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 14),
              _sectionHeading('SKILLS'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  'JavaScript', 'React', 'Node.js', 'Python', 'AWS', 'MongoDB', 'Docker', 'Git',
                ].map((s) => _skillChip(s)).toList(),
              ),
              const SizedBox(height: 14),
              _sectionHeading('CERTIFICATIONS'),
              const SizedBox(height: 6),
              const Text(
                'AWS Certified Solutions Architect',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
              ),
              Text(
                'Amazon Web Services · Sep 2023',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _skillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildCarouselNav() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: _currentIndex > 0
              ? () {
                  setState(() => _currentIndex--);
                }
              : null,
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: _currentIndex > 0 ? AppColors.textPrimary : AppColors.textSecondary.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(width: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(_totalTemplates, (i) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == _currentIndex ? AppColors.primary : AppColors.textSecondary.withValues(alpha: 0.3),
                ),
              ),
            );
          }),
        ),
        const SizedBox(width: 16),
        IconButton(
          onPressed: _currentIndex < _totalTemplates - 1
              ? () {
                  setState(() => _currentIndex++);
                }
              : null,
          icon: Icon(
            Icons.arrow_forward_ios,
            size: 20,
            color: _currentIndex < _totalTemplates - 1 ? AppColors.textPrimary : AppColors.textSecondary.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }

  Widget _buildTemplateInfo() {
    final names = [
      'Clean Professional',
      'Modern Minimal',
      'Executive Blue',
      'Creative Flow',
      'Classic Serif',
      'Tech Bold',
      'Minimalist Line',
      'Corporate Gray',
      'Fresh Start',
      'Clean Professional',
      'Structured Pro',
      'Simple ATS',
    ];
    final descriptions = [
      'Simple ATS-optimized design',
      'Clean lines, maximum impact',
      'Traditional and authoritative',
      'Stand out with style',
      'Timeless and readable',
      'Built for tech roles',
      'Less is more',
      'Professional and polished',
      'Light and approachable',
      'Simple ATS-optimized design',
      'Clear sections, easy to scan',
      'Built to pass ATS',
    ];
    final name = names[_currentIndex.clamp(0, names.length - 1)];
    final description = descriptions[_currentIndex.clamp(0, descriptions.length - 1)];

    return Column(
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star_rounded, size: 20, color: AppColors.proBadge),
            const SizedBox(width: 4),
            const Text('4.9', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const SizedBox(width: 16),
            Icon(Icons.download_rounded, size: 20, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text('2K+', style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomizationBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.customizationBanner,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.palette_outlined, size: 20, color: AppColors.primary.withValues(alpha: 0.8)),
          const SizedBox(width: 10),
          Text(
            'Colors & fonts are fully customizable',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
      ),
      child: Material(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: () {
            // TODO: Navigate to resume editor
          },
          borderRadius: BorderRadius.circular(14),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Continue with This Template',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward, color: Colors.white, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
