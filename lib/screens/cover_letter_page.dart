import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import 'basic_information_page.dart';

class CoverLetterPage extends StatefulWidget {
  const CoverLetterPage({super.key});

  @override
  State<CoverLetterPage> createState() => _CoverLetterPageState();
}

class _CoverLetterPageState extends State<CoverLetterPage> {
  String? _selectedProfession;

  static const List<_ProfessionOption> _professions = [
    _ProfessionOption(
      id: 'it_tech',
      title: 'IT & Tech',
      description: 'Developers, engineers & tech roles',
      icon: Icons.code,
    ),
    _ProfessionOption(
      id: 'marketing',
      title: 'Marketing',
      description: 'Digital marketing & brand roles',
      icon: Icons.campaign_outlined,
    ),
    _ProfessionOption(
      id: 'sales',
      title: 'Sales',
      description: 'Sales & business development',
      icon: Icons.trending_up,
    ),
    _ProfessionOption(
      id: 'healthcare',
      title: 'Healthcare',
      description: 'Medical & healthcare professionals',
      icon: Icons.medical_services_outlined,
    ),
    _ProfessionOption(
      id: 'finance',
      title: 'Finance',
      description: 'Finance & accounting roles',
      icon: Icons.calculate_outlined,
    ),
    _ProfessionOption(
      id: 'education',
      title: 'Education',
      description: 'Teaching & education roles',
      icon: Icons.school_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  Icon(
                    Icons.work_outline,
                    size: 80,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "What's Your Profession?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Get pre-filled content tailored to your field',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 28),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.92,
                    children: _professions
                        .map((p) => _buildProfessionCard(p))
                        .toList(),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          _buildContinueButton(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top,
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
                color: AppColors.primaryLight.withValues(alpha: 0.5),
                shape: BoxShape.circle,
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
              'Cover Letter',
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

  Widget _buildProfessionCard(_ProfessionOption option) {
    final isSelected = _selectedProfession == option.id;
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(14),
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedProfession = option.id;
          });
        },
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textSecondary.withValues(alpha: 0.2),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  option.icon,
                  color: AppColors.primary,
                  size: 26,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                option.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (option.description.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  option.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    final isEnabled = _selectedProfession != null;
    final profession = isEnabled
        ? _professions.firstWhere((p) => p.id == _selectedProfession)
        : null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
      ),
      child: Material(
        color: isEnabled ? AppColors.primary : AppColors.buttonDisabled,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: isEnabled
              ? () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => BasicInformationPage(
                        professionId: profession!.id,
                        professionTitle: profession.title,
                      ),
                    ),
                  );
                }
              : null,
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
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfessionOption {
  final String id;
  final String title;
  final String description;
  final IconData icon;

  const _ProfessionOption({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}
