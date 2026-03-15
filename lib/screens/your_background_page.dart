import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/cover_letter_request.dart';
import 'motivation_style_page.dart';

/// Step 2 of 3 in the cover letter flow (after Basic Information).
class YourBackgroundPage extends StatefulWidget {
  const YourBackgroundPage({
    super.key,
    this.professionTitle = 'IT & Tech',
    this.request,
  });

  final String professionTitle;
  final CoverLetterRequest? request;

  @override
  State<YourBackgroundPage> createState() => _YourBackgroundPageState();
}

class _YourBackgroundPageState extends State<YourBackgroundPage> {
  static const int _summaryMax = 500;
  static const int _skillsMax = 300;
  static const int _experienceMax = 800;
  static const int _achievementsMax = 500;

  final _summaryController = TextEditingController();
  final _skillsController = TextEditingController();
  final _experienceController = TextEditingController();
  final _achievementsController = TextEditingController();

  @override
  void dispose() {
    _summaryController.dispose();
    _skillsController.dispose();
    _experienceController.dispose();
    _achievementsController.dispose();
    super.dispose();
  }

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    _buildIntro(),
                    const SizedBox(height: 20),
                    _buildProTip(),
                    const SizedBox(height: 20),
                    _buildTemplateButton(),
                    const SizedBox(height: 24),
                    _buildOptionalField(
                      label: 'Brief professional summary',
                      controller: _summaryController,
                      maxLength: _summaryMax,
                      hint: 'Brief professional summary',
                      icon: Icons.person_outline,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 20),
                    _buildOptionalField(
                      label: 'Key skills (comma-separated)',
                      controller: _skillsController,
                      maxLength: _skillsMax,
                      hint: 'Key skills (comma-separated)',
                      icon: Icons.build_outlined,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 20),
                    _buildOptionalField(
                      label: 'Most relevant work experience',
                      controller: _experienceController,
                      maxLength: _experienceMax,
                      hint: 'Most relevant work experience',
                      icon: Icons.work_outline,
                      maxLines: 5,
                    ),
                    const SizedBox(height: 20),
                    _buildOptionalField(
                      label: 'Key achievements with metrics',
                      controller: _achievementsController,
                      maxLength: _achievementsMax,
                      hint: 'Key achievements with metrics',
                      icon: Icons.emoji_events_outlined,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 120),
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
      width: double.infinity,
      padding: const EdgeInsets.only(top: 8, bottom: 16, left: 8, right: 20),
      decoration: const BoxDecoration(color: AppColors.primary),
      child: Column(
        children: [
          Row(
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
                  'Your Background',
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
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Step 2 of 3',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.95),
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 12),
              ...List.generate(3, (i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i <= 1
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.4),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIntro() {
    return Column(
      children: [
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.star_rounded,
              size: 44,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            "Tell us about your experience",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProTip() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.proTipYellow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.trending_up_rounded,
            color: AppColors.textPrimary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pro Tip',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Quantify your achievements with numbers (e.g., 'increased sales by 30%'). Specific metrics make your experience more compelling and memorable.",
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textPrimary.withValues(alpha: 0.85),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // TODO: Fill with profession template
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.auto_awesome,
                color: AppColors.primary,
                size: 22,
              ),
              const SizedBox(width: 10),
              Text(
                'Fill with ${widget.professionTitle} template',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionalField({
    required String label,
    required TextEditingController controller,
    required int maxLength,
    required String hint,
    required IconData icon,
    required int maxLines,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Optional',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (_, value, __) {
                return Text(
                  '${value.text.length}/$maxLength',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          maxLength: maxLength,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColors.textSecondary.withValues(alpha: 0.7),
            ),
            prefixIcon: Icon(
              icon,
              color: AppColors.primary,
              size: 22,
            ),
            filled: true,
            fillColor: AppColors.cardBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.textSecondary.withValues(alpha: 0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.textSecondary.withValues(alpha: 0.3),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.all(16),
            counterText: '',
          ),
        ),
      ],
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(color: AppColors.scaffoldBackground),
      child: Material(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: () {
            final req = widget.request?.copyWith(
              profileSummary: _summaryController.text.trim().isEmpty
                  ? null
                  : _summaryController.text.trim(),
              keySkills: _skillsController.text.trim().isEmpty
                  ? null
                  : _skillsController.text.trim(),
              workExperience: _experienceController.text.trim().isEmpty
                  ? null
                  : _experienceController.text.trim(),
              achievements: _achievementsController.text.trim().isEmpty
                  ? null
                  : _achievementsController.text.trim(),
            ) ?? CoverLetterRequest(profession: widget.professionTitle);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => MotivationStylePage(
                  professionTitle: widget.professionTitle,
                  request: req,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(14),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Continue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
