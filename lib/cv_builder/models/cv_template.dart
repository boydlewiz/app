import 'package:flutter/material.dart';

/// CV template definition for the gallery and editor.
class CvTemplate {
  const CvTemplate({
    required this.id,
    required this.name,
    required this.description,
    this.previewColor,
    this.layout = CvTemplateLayout.clean,
  });

  final String id;
  final String name;
  final String description;
  final Color? previewColor;
  final CvTemplateLayout layout;
}

enum CvTemplateLayout { clean, modern, classic, minimal }

List<CvTemplate> get defaultCvTemplates => [
      const CvTemplate(
        id: 'clean_pro',
        name: 'Clean Professional',
        description: 'Simple ATS-optimized design',
        previewColor: Color(0xFF2563EB),
        layout: CvTemplateLayout.clean,
      ),
      const CvTemplate(
        id: 'modern_minimal',
        name: 'Modern Minimal',
        description: 'Clean lines, maximum impact',
        previewColor: Color(0xFF1F2937),
        layout: CvTemplateLayout.modern,
      ),
      const CvTemplate(
        id: 'classic_serif',
        name: 'Classic Serif',
        description: 'Traditional and authoritative',
        previewColor: Color(0xFF374151),
        layout: CvTemplateLayout.classic,
      ),
      const CvTemplate(
        id: 'tech_bold',
        name: 'Tech Bold',
        description: 'Built for tech roles',
        previewColor: Color(0xFF16A34A),
        layout: CvTemplateLayout.modern,
      ),
      const CvTemplate(
        id: 'minimal_line',
        name: 'Minimalist Line',
        description: 'Less is more',
        previewColor: Color(0xFF6B7280),
        layout: CvTemplateLayout.minimal,
      ),
      const CvTemplate(
        id: 'executive',
        name: 'Executive Blue',
        description: 'Leadership-focused layout',
        previewColor: Color(0xFF1D4ED8),
        layout: CvTemplateLayout.classic,
      ),
    ];
