import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_colors.dart';
import '../models/cover_letter_request.dart';
import '../services/ai_service.dart';

/// Step 3 of 3 in the cover letter flow – Motivation & Style.
class MotivationStylePage extends StatefulWidget {
  const MotivationStylePage({
    super.key,
    this.professionTitle = 'IT & Tech',
    this.request,
  });

  final String professionTitle;
  final CoverLetterRequest? request;

  @override
  State<MotivationStylePage> createState() => _MotivationStylePageState();
}

class _MotivationStylePageState extends State<MotivationStylePage> {
  static const int _fieldMaxLength = 400;

  final _interestedController = TextEditingController();
  final _attractsController = TextEditingController();
  final _uniqueValueController = TextEditingController();

  String _selectedTone = 'Professional';
  static const List<String> _tones = ['Professional', 'Enthusiastic', 'Confident', 'Friendly'];
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    void listener() => setState(() {});
    _interestedController.addListener(listener);
    _attractsController.addListener(listener);
    _uniqueValueController.addListener(listener);
  }

  @override
  void dispose() {
    _interestedController.dispose();
    _attractsController.dispose();
    _uniqueValueController.dispose();
    super.dispose();
  }

  bool get _isFormValid =>
      _interestedController.text.trim().isNotEmpty &&
      _attractsController.text.trim().isNotEmpty &&
      _uniqueValueController.text.trim().isNotEmpty;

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
                    _buildRequiredField(
                      label: 'Why are you interested in this role?',
                      controller: _interestedController,
                      hint: 'Why are you interested in this role?',
                      icon: Icons.favorite_border_rounded,
                    ),
                    const SizedBox(height: 20),
                    _buildRequiredField(
                      label: 'What attracts you to this company?',
                      controller: _attractsController,
                      hint: 'What attracts you to this company?',
                      icon: Icons.business_center_outlined,
                    ),
                    const SizedBox(height: 20),
                    _buildRequiredField(
                      label: 'What unique value can you bring?',
                      controller: _uniqueValueController,
                      hint: 'What unique value can you bring?',
                      icon: Icons.star_border_rounded,
                    ),
                    const SizedBox(height: 24),
                    _buildToneSection(),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
            _buildGenerateButton(context),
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
                  'Motivation & Style',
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
                'Step 3 of 3',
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
                    color: Colors.white,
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
              Icons.favorite_border_rounded,
              size: 44,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            "Why you're perfect for this role",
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
            Icons.favorite_border_rounded,
            color: AppColors.upgradeOrange.withValues(alpha: 0.9),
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
                  "Research the company's mission and recent news. Mentioning specific projects or values shows genuine interest and cultural fit.",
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
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, color: AppColors.primary, size: 22),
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

  Widget _buildRequiredField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Text(
                  ' *',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (_, value, __) {
                return Text(
                  '${value.text.length}/$_fieldMaxLength',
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
          maxLines: 4,
          maxLength: _fieldMaxLength,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColors.textSecondary.withValues(alpha: 0.7),
            ),
            prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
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

  Widget _buildToneSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Cover Letter Tone',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildToneChip(_tones[0])),
            const SizedBox(width: 10),
            Expanded(child: _buildToneChip(_tones[1])),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildToneChip(_tones[2])),
            const SizedBox(width: 10),
            Expanded(child: _buildToneChip(_tones[3])),
          ],
        ),
      ],
    );
  }

  Widget _buildToneChip(String tone) {
    final isSelected = _selectedTone == tone;
    return Material(
      color: isSelected ? AppColors.primary : AppColors.cardBackground,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: () => setState(() => _selectedTone = tone),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textSecondary.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              tone,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _generateCoverLetter() async {
    if (!_isFormValid || _isGenerating) return;
    final req = widget.request;
    if (req == null) return;
    setState(() => _isGenerating = true);
    try {
      final text = await AiService.instance.generateCoverLetter(
        profession: req.profession,
        fullName: req.fullName,
        email: req.email,
        phone: req.phone,
        jobTitle: req.jobTitle,
        companyName: req.companyName,
        hiringManagerName: req.hiringManagerName,
        jobDescription: req.jobDescription,
        profileSummary: req.profileSummary,
        keySkills: req.keySkills,
        workExperience: req.workExperience,
        achievements: req.achievements,
        whyInterested: _interestedController.text.trim(),
        whatAttracts: _attractsController.text.trim(),
        uniqueValue: _uniqueValueController.text.trim(),
        tone: _selectedTone,
      );
      if (!mounted) return;
      setState(() => _isGenerating = false);
      await _showGeneratedLetter(context, text);
    } on AiException catch (e) {
      if (!mounted) return;
      setState(() => _isGenerating = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isGenerating = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _showGeneratedLetter(BuildContext context, String text) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Your Cover Letter'),
        content: SingleChildScrollView(
          child: SelectableText(text),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: text));
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Copied to clipboard'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Copy'),
          ),
        ],
      ),
    );
  }

  Widget _buildGenerateButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(color: AppColors.scaffoldBackground),
      child: Material(
        color: _isFormValid && !_isGenerating ? AppColors.primary : AppColors.buttonDisabled,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: _isFormValid && !_isGenerating ? _generateCoverLetter : null,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: _isGenerating
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Generating...',
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ],
                  )
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Generate Cover Letter',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                      Icon(Icons.auto_awesome, color: Colors.white, size: 16),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
