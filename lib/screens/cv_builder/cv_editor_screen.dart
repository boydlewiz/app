import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/app_colors.dart';
import '../../cv_builder/models/cv_data.dart';
import '../../cv_builder/models/cv_template.dart';

/// CV Editor with live preview, section editing, design options, and export.
class CvEditorScreen extends StatefulWidget {
  const CvEditorScreen({
    super.key,
    required this.template,
    required this.cvData,
  });

  final CvTemplate template;
  final CvData cvData;

  @override
  State<CvEditorScreen> createState() => _CvEditorScreenState();
}

class _CvEditorScreenState extends State<CvEditorScreen> {
  late CvData _cvData;
  String? _editingSectionId;
  final Map<String, TextEditingController> _controllers = {};
  static const List<Color> _accentColors = [
    Color(0xFF2563EB),
    Color(0xFF1D4ED8),
    Color(0xFF16A34A),
    Color(0xFFEA580C),
    Color(0xFF6B7280),
    Color(0xFF374151),
  ];
  static const List<String> _fontOptions = ['default', 'serif', 'modern'];

  @override
  void initState() {
    super.initState();
    _cvData = widget.cvData;
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _getController(String id, String initial) {
    _controllers[id] ??= TextEditingController(text: initial);
    return _controllers[id]!;
  }

  void _updateCv(CvData newData) {
    setState(() => _cvData = newData);
  }

  Color get _accent => _cvData.accentColor ?? AppColors.primary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final useColumn = constraints.maxWidth < 700;
                  if (useColumn) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildSectionTitle('Content'),
                          _buildSectionList(),
                          const SizedBox(height: 20),
                          _buildSectionTitle('Design'),
                          _buildDesignOptions(),
                          const SizedBox(height: 20),
                          _buildSectionTitle('Layout'),
                          _buildLayoutTools(),
                          const SizedBox(height: 24),
                          const Text(
                            'Preview',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textSecondary,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 500,
                            child: _buildLivePreview(),
                          ),
                          const SizedBox(height: 80),
                        ],
                      ),
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 4,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionTitle('Content'),
                              _buildSectionList(),
                              const SizedBox(height: 20),
                              _buildSectionTitle('Design'),
                              _buildDesignOptions(),
                              const SizedBox(height: 20),
                              _buildSectionTitle('Layout'),
                              _buildLayoutTools(),
                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        color: AppColors.textSecondary.withValues(alpha: 0.2),
                      ),
                      Expanded(
                        flex: 6,
                        child: Container(
                          color: AppColors.textSecondary.withValues(alpha: 0.06),
                          padding: const EdgeInsets.all(24),
                          alignment: Alignment.center,
                          child: _buildLivePreview(),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            _buildExportBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary),
          ),
          const Expanded(
            child: Text(
              'Edit CV',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSectionList() {
    final sections = <MapEntry<String, Widget>>[];
    if (_cvData.visibleSections['header'] ?? true) {
      sections.add(MapEntry('header', _buildEditableSection('header', 'Header', () {
        final h = _cvData.header ?? CvHeader();
        return '${h.fullName} · ${h.jobTitle}';
      }, (v) {
        final parts = v.split(' · ');
        _updateCv(_cvData.copyWith(
          header: CvHeader(
            fullName: parts.isNotEmpty ? parts[0] : '',
            jobTitle: parts.length > 1 ? parts[1] : '',
            email: _cvData.header?.email ?? '',
            phone: _cvData.header?.phone ?? '',
            location: _cvData.header?.location ?? '',
            linkedIn: _cvData.header?.linkedIn ?? '',
          ),
        ));
      })));
    }
    if (_cvData.visibleSections['profileSummary'] ?? true) {
      sections.add(MapEntry('profileSummary', _buildEditableSection(
          'profileSummary', 'Profile summary', () => _cvData.profileSummary ?? '', (v) {
        _updateCv(_cvData.copyWith(profileSummary: v));
      })));
    }
    if (_cvData.visibleSections['workExperience'] ?? true) {
      sections.add(MapEntry('workExperience', _buildSectionCard('Work experience',
          '${_cvData.workExperience.length} entries', Icons.work_outline)));
    }
    if (_cvData.visibleSections['education'] ?? true) {
      sections.add(MapEntry('education', _buildSectionCard(
          'Education', '${_cvData.education.length} entries', Icons.school_outlined)));
    }
    if (_cvData.visibleSections['skills'] ?? true) {
      sections.add(MapEntry('skills', _buildEditableSection(
          'skills', 'Skills', () => _cvData.skills.join(', '), (v) {
        _updateCv(_cvData.copyWith(
            skills: v.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList()));
      })));
    }
    if (_cvData.visibleSections['certifications'] ?? true) {
      sections.add(MapEntry('certifications', _buildSectionCard(
          'Certifications', '${_cvData.certifications.length} entries', Icons.card_membership_outlined)));
    }
    if (_cvData.visibleSections['projects'] ?? true) {
      sections.add(MapEntry('projects', _buildSectionCard(
          'Projects', '${_cvData.projects.length} entries', Icons.folder_outlined)));
    }

    return Column(
      children: sections
          .map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: e.value,
              ))
          .toList(),
    );
  }

  Widget _buildEditableSection(
      String id, String label, String Function() getValue, void Function(String) onSave) {
    final isEditing = _editingSectionId == id;
    final controller = _getController(id, getValue());
    if (!isEditing && controller.text != getValue()) {
      controller.text = getValue();
      controller.selection = TextSelection.collapsed(offset: controller.text.length);
    }
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(10),
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      child: InkWell(
        onTap: () => setState(() => _editingSectionId = id),
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: isEditing
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: controller,
                      maxLines: label == 'Profile summary' ? 4 : 2,
                      decoration: InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.all(10),
                      ),
                      onSubmitted: (v) {
                        onSave(v);
                        setState(() => _editingSectionId = null);
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => setState(() => _editingSectionId = null),
                          child: Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            onSave(controller.text);
                            setState(() => _editingSectionId = null);
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Text(
                        getValue().isEmpty ? label : getValue(),
                        style: TextStyle(
                          fontSize: 13,
                          color: getValue().isEmpty
                              ? AppColors.textSecondary
                              : AppColors.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.edit_outlined, size: 18, color: AppColors.textSecondary),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, String subtitle, IconData icon) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(10),
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(icon, size: 22, color: _accent),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  Widget _buildDesignOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Accent color', style: TextStyle(fontSize: 13, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _accentColors.map((c) {
            final selected = _accent.value == c.value;
            return GestureDetector(
              onTap: () => _updateCv(_cvData.copyWith(accentColor: c)),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.textPrimary : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        const Text('Font style', style: TextStyle(fontSize: 13, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        Row(
          children: _fontOptions.map((f) {
            final selected = _cvData.fontFamily == f;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Material(
                color: selected ? _accent : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: () => _updateCv(_cvData.copyWith(fontFamily: f)),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      f == 'default' ? 'Default' : (f == 'serif' ? 'Serif' : 'Modern'),
                      style: TextStyle(
                        fontSize: 12,
                        color: selected ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        const Text('Section spacing', style: TextStyle(fontSize: 13, color: AppColors.textPrimary)),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: Slider(
                value: _cvData.sectionSpacing.clamp(8.0, 32.0),
                min: 8,
                max: 32,
                activeColor: _accent,
                onChanged: (v) => _updateCv(_cvData.copyWith(sectionSpacing: v)),
              ),
            ),
            Text('${_cvData.sectionSpacing.round()}',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
        const SizedBox(height: 8),
        const Text('Section visibility', style: TextStyle(fontSize: 13, color: AppColors.textPrimary)),
        const SizedBox(height: 6),
        ..._cvData.visibleSections.entries.map((e) {
          return CheckboxListTile(
            value: e.value,
            onChanged: (v) {
              final next = Map<String, bool>.from(_cvData.visibleSections);
              next[e.key] = v ?? false;
              _updateCv(_cvData.copyWith(visibleSections: next));
            },
            title: Text(
              _sectionLabel(e.key),
              style: const TextStyle(fontSize: 13),
            ),
            activeColor: _accent,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            dense: true,
          );
        }),
      ],
    );
  }

  String _sectionLabel(String key) {
    const labels = {
      'header': 'Header',
      'profileSummary': 'Profile summary',
      'workExperience': 'Work experience',
      'education': 'Education',
      'skills': 'Skills',
      'certifications': 'Certifications',
      'projects': 'Projects',
    };
    return labels[key] ?? key;
  }

  Widget _buildLayoutTools() {
    return Column(
      children: [
        _buildLayoutButton(Icons.add_circle_outline, 'Add section', () {}),
        const SizedBox(height: 6),
        _buildLayoutButton(Icons.copy_outlined, 'Duplicate section', () {}),
        const SizedBox(height: 6),
        _buildLayoutButton(Icons.drag_indicator, 'Reorder sections', () {}),
      ],
    );
  }

  Widget _buildLayoutButton(IconData icon, String label, VoidCallback onTap) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(icon, size: 20, color: _accent),
              const SizedBox(width: 10),
              Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLivePreview() {
    return RepaintBoundary(
      key: _previewKey,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 560),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: _buildPreviewContent(),
        ),
      ),
    );
  }

  final GlobalKey _previewKey = GlobalKey();

  Widget _buildPreviewContent() {
    final accent = _accent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_cvData.visibleSections['header'] ?? true) ...[
          _previewSectionHeading('', accent, isHeader: true),
          if (_cvData.header != null) ...[
            Text(
              _cvData.header!.fullName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              _cvData.header!.jobTitle,
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            Text(
              '${_cvData.header!.email} · ${_cvData.header!.phone}',
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
            Text(
              '${_cvData.header!.location} · ${_cvData.header!.linkedIn}',
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
          ],
          SizedBox(height: _cvData.sectionSpacing),
        ],
        if (_cvData.visibleSections['profileSummary'] ?? true) ...[
          _previewSectionHeading('PROFILE', accent),
          Text(
            _cvData.profileSummary ?? '',
            style: const TextStyle(fontSize: 12, height: 1.4, color: AppColors.textPrimary),
          ),
          SizedBox(height: _cvData.sectionSpacing),
        ],
        if (_cvData.visibleSections['workExperience'] ?? true) ...[
          _previewSectionHeading('EXPERIENCE', accent),
          ..._cvData.workExperience.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.role, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    Text('${e.company} · ${e.location} · ${e.startDate}-${e.endDate}',
                        style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                    const SizedBox(height: 4),
                    Text(e.description, style: const TextStyle(fontSize: 12, height: 1.35)),
                  ],
                ),
              )),
          SizedBox(height: _cvData.sectionSpacing),
        ],
        if (_cvData.visibleSections['education'] ?? true) ...[
          _previewSectionHeading('EDUCATION', accent),
          ..._cvData.education.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.degree, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text('${e.institution} · ${e.year}', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ],
                ),
              )),
          SizedBox(height: _cvData.sectionSpacing),
        ],
        if (_cvData.visibleSections['skills'] ?? true) ...[
          _previewSectionHeading('SKILLS', accent),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _cvData.skills
                .map((s) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(s, style: TextStyle(fontSize: 11, color: accent)),
                    ))
                .toList(),
          ),
          SizedBox(height: _cvData.sectionSpacing),
        ],
        if (_cvData.visibleSections['certifications'] ?? true) ...[
          _previewSectionHeading('CERTIFICATIONS', accent),
          ..._cvData.certifications.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('${e.name} · ${e.issuer} (${e.date})',
                    style: const TextStyle(fontSize: 12)),
              )),
        ],
      ],
    );
  }

  Widget _previewSectionHeading(String text, Color accent, {bool isHeader = false}) {
    if (isHeader) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: accent,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildExportBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          _exportButton(context, 'PDF', Icons.picture_as_pdf_outlined, _exportPdf),
          const SizedBox(width: 10),
          _exportButton(context, 'Word', Icons.description_outlined, _exportDocx),
          const SizedBox(width: 10),
          _exportButton(context, 'PNG', Icons.image_outlined, _exportPng),
        ],
      ),
    );
  }

  Widget _exportButton(
      BuildContext context, String label, IconData icon, Future<void> Function() onTap) {
    return Expanded(
      child: Material(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () async {
            await onTap();
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _exportPdf() async {
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (context) {
          final widgets = <pw.Widget>[];
          if (_cvData.header != null) {
            widgets.add(pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(_cvData.header!.fullName,
                      style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
                  pw.Text(_cvData.header!.jobTitle, style: const pw.TextStyle(fontSize: 14)),
                  pw.SizedBox(height: 6),
                  pw.Text(
                      '${_cvData.header!.email} · ${_cvData.header!.phone} · ${_cvData.header!.location}'),
                ],
              ),
            ));
          }
          if ((_cvData.profileSummary ?? '').isNotEmpty) {
            widgets.add(pw.Paragraph(text: _cvData.profileSummary!));
          }
          for (final e in _cvData.workExperience) {
            widgets.add(pw.Paragraph(
                text: '${e.role} at ${e.company} (${e.startDate}-${e.endDate})\n${e.description}'));
          }
          for (final e in _cvData.education) {
            widgets.add(pw.Paragraph(text: '${e.degree} - ${e.institution} (${e.year})'));
          }
          widgets.add(pw.Paragraph(text: 'Skills: ${_cvData.skills.join(", ")}'));
          return widgets;
        },
      ),
    );
    await Printing.layoutPdf(onLayout: (_) async => doc.save());
  }

  Future<void> _exportDocx() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Word export: Add docx package for .docx generation'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _exportPng() async {
    try {
      final object = _previewKey.currentContext?.findRenderObject();
      final boundary = object is RenderRepaintBoundary ? object : null;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/cv_preview.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'My CV',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
