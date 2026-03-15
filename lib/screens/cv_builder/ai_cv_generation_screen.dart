import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../cv_builder/models/cv_data.dart';
import '../../cv_builder/models/cv_template.dart';
import '../../services/ai_service.dart';
import 'cv_editor_screen.dart';

/// AI CV Generation: prompt + optional fields → Generate CV → Editor.
class AiCvGenerationScreen extends StatefulWidget {
  const AiCvGenerationScreen({super.key, required this.template});

  final CvTemplate template;

  @override
  State<AiCvGenerationScreen> createState() => _AiCvGenerationScreenState();
}

class _AiCvGenerationScreenState extends State<AiCvGenerationScreen> {
  final _promptController = TextEditingController();
  final _experienceController = TextEditingController();
  final _jobTitleController = TextEditingController();
  final _skillsController = TextEditingController();
  final _countryController = TextEditingController();

  bool _isGenerating = false;

  @override
  void dispose() {
    _promptController.dispose();
    _experienceController.dispose();
    _jobTitleController.dispose();
    _skillsController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  bool get _canGenerate => _promptController.text.trim().isNotEmpty;

  Future<void> _generateCv() async {
    if (!_canGenerate || _isGenerating) return;
    setState(() => _isGenerating = true);

    final prompt = _promptController.text.trim();
    final jobTitle = _jobTitleController.text.trim();
    final skillsText = _skillsController.text.trim();
    final skills = skillsText.isEmpty
        ? <String>[]
        : skillsText.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
    final accentColor = widget.template.previewColor ?? const Color(0xFF2563EB);

    try {
      CvData cvData = await AiService.instance.generateCv(
        prompt: prompt,
        accentColor: accentColor,
        experienceLevel: _experienceController.text.trim().isEmpty
            ? null
            : _experienceController.text.trim(),
        jobTitle: jobTitle.isEmpty ? null : jobTitle,
        skills: skills.isEmpty ? null : skills,
        countryRegion: _countryController.text.trim().isEmpty
            ? null
            : _countryController.text.trim(),
      );
      if (!mounted) return;
      setState(() => _isGenerating = false);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CvEditorScreen(
            template: widget.template,
            cvData: cvData,
          ),
        ),
      );
    } on AiException catch (e) {
      if (!mounted) return;
      setState(() => _isGenerating = false);
      final isKeyMissing = e.message.toLowerCase().contains('api key not set');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isKeyMissing
                ? 'API key not set. Stop the app, run again (or use: flutter run --dart-define=OPENROUTER_API_KEY=your_key). Using a draft CV from your text.'
                : e.message,
          ),
          backgroundColor: Colors.orange.shade800,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 5),
        ),
      );
      // Fallback: build a draft CV from the prompt so user can still edit
      final fallback = _buildFallbackCvData(
        prompt: prompt,
        jobTitle: jobTitle.isEmpty ? 'Professional' : jobTitle,
        skills: skills,
        accentColor: accentColor,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CvEditorScreen(
            template: widget.template,
            cvData: fallback,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isGenerating = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('AI unavailable: $e. Opening a draft CV from your text.'),
          backgroundColor: Colors.orange.shade800,
          behavior: SnackBarBehavior.floating,
        ),
      );
      final fallback = _buildFallbackCvData(
        prompt: prompt,
        jobTitle: jobTitle.isEmpty ? 'Professional' : jobTitle,
        skills: skills,
        accentColor: accentColor,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CvEditorScreen(
            template: widget.template,
            cvData: fallback,
          ),
        ),
      );
    }
  }

  CvData _buildFallbackCvData({
    required String prompt,
    required String jobTitle,
    required List<String> skills,
    required Color accentColor,
  }) {
    return CvData(
      accentColor: accentColor,
      header: CvHeader(
        fullName: 'Your Name',
        jobTitle: jobTitle,
        email: 'your.email@example.com',
        phone: '+1 (555) 000-0000',
        location: _countryController.text.trim().isEmpty ? 'City, Country' : _countryController.text.trim(),
        linkedIn: 'linkedin.com/in/yourprofile',
      ),
      profileSummary: prompt.length > 500 ? '${prompt.substring(0, 500)}...' : prompt,
      workExperience: [
        CvWorkExperience(
          role: jobTitle,
          company: 'Company Name',
          location: 'City, Country',
          startDate: 'Jan 2022',
          endDate: 'Present',
          description: 'Describe your key achievements and responsibilities here.',
        ),
      ],
      education: [
        CvEducation(
          degree: 'Degree in Field',
          institution: 'University Name',
          location: 'City',
          year: '2020',
        ),
      ],
      skills: skills.isEmpty ? ['Skill 1', 'Skill 2', 'Skill 3'] : skills,
      certifications: [
        CvCertification(name: 'Relevant Certification', issuer: 'Issuer', date: '2023'),
      ],
      projects: [],
    );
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
                    _buildTitle(),
                    const SizedBox(height: 20),
                    _buildPromptField(),
                    const SizedBox(height: 20),
                    _buildOptionalSection(),
                    const SizedBox(height: 100),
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
              'Generate with AI',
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

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Generate Your CV with AI',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Describe your experience and we\'ll structure it into a professional CV.',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildPromptField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Describe yourself',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _promptController,
          maxLines: 5,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText:
                'Example: Create a professional CV for a social media manager with 3 years experience in marketing, content creation, and analytics.',
            hintStyle: TextStyle(
              color: AppColors.textSecondary.withValues(alpha: 0.7),
              fontSize: 13,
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
          ),
        ),
      ],
    );
  }

  Widget _buildOptionalSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Additional details (optional)',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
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
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildOptionalField(
          controller: _experienceController,
          hint: 'Experience level (e.g. Mid-level, Senior)',
          icon: Icons.trending_up,
        ),
        const SizedBox(height: 12),
        _buildOptionalField(
          controller: _jobTitleController,
          hint: 'Job title',
          icon: Icons.work_outline,
        ),
        const SizedBox(height: 12),
        _buildOptionalField(
          controller: _skillsController,
          hint: 'Skills (comma-separated)',
          icon: Icons.build_outlined,
        ),
        const SizedBox(height: 12),
        _buildOptionalField(
          controller: _countryController,
          hint: 'Country / Region',
          icon: Icons.location_on_outlined,
        ),
      ],
    );
  }

  Widget _buildOptionalField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildGenerateButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(color: AppColors.scaffoldBackground),
      child: Material(
        color: _canGenerate && !_isGenerating
            ? AppColors.primary
            : AppColors.buttonDisabled,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: _isGenerating ? null : _generateCv,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isGenerating)
                  const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                else ...[
                  const Text(
                    'Generate CV',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.auto_awesome,
                    color: Colors.white.withValues(alpha: 0.9),
                    size: 20,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
