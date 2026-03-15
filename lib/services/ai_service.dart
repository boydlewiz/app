import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../core/api_config.dart';
import '../cv_builder/models/cv_data.dart';

/// OpenRouter (OpenAI-compatible) API service for CV and cover letter generation.
class AiService {
  AiService._();
  static final AiService instance = AiService._();

  static const _baseUrl = 'https://openrouter.ai/api/v1';
  static const _model = 'openai/gpt-4o-mini'; // fast and capable

  String get _key => openRouterApiKey;

  Future<String> chat(String userMessage, {String? systemMessage}) async {
    if (_key.isEmpty) {
      throw AiException('API key not set. Add OPENROUTER_API_KEY (e.g. via --dart-define).');
    }
    final body = {
      'model': _model,
      'messages': [
        if (systemMessage != null && systemMessage.isNotEmpty)
          {'role': 'system', 'content': systemMessage},
        {'role': 'user', 'content': userMessage},
      ],
      'max_tokens': 2048,
    };
    final res = await http.post(
      Uri.parse('$_baseUrl/chat/completions'),
      headers: {
        'Authorization': 'Bearer $_key',
        'Content-Type': 'application/json',
        'HTTP-Referer': 'https://flutter-application-1',
      },
      body: jsonEncode(body),
    );
    if (res.statusCode != 200) {
      String errMsg = res.body;
      try {
        final err = jsonDecode(res.body);
        if (err is Map) {
          errMsg = err['error']?['message'] ?? err['error']?['code'] ?? res.body;
        }
      } catch (_) {}
      throw AiException('API error (${res.statusCode}): $errMsg');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final choices = data['choices'] as List?;
    if (choices == null || choices.isEmpty) {
      throw AiException('No response from AI. Try again.');
    }
    final content = (choices.first as Map)['message']?['content'] as String?;
    return content?.trim() ?? '';
  }

  /// Generate structured CV content from a free-form prompt and optional fields.
  Future<CvData> generateCv({
    required String prompt,
    required Color accentColor,
    String? experienceLevel,
    String? jobTitle,
    List<String>? skills,
    String? countryRegion,
  }) async {
    final job = jobTitle?.trim().isEmpty ?? true ? 'Professional' : jobTitle!.trim();
    final skillsList = skills ?? [];
    final skillsStr = skillsList.isEmpty ? '' : 'Skills to include: ${skillsList.join(", ")}.';
    final sys = '''You are a professional CV writer. Generate a structured CV in JSON only, no markdown or extra text.
Return a single JSON object with this exact structure (use empty strings or empty arrays if unknown):
{
  "fullName": "string",
  "jobTitle": "string",
  "email": "string",
  "phone": "string",
  "location": "string",
  "linkedIn": "string",
  "profileSummary": "string (2-4 sentences)",
  "workExperience": [{"role":"","company":"","location":"","startDate":"","endDate":"","description":""}],
  "education": [{"degree":"","institution":"","location":"","year":""}],
  "skills": ["string"],
  "certifications": [{"name":"","issuer":"","date":""}],
  "projects": [{"title":"","description":"","link":""}]
}
Generate realistic, professional content based on the user's description. At least one work experience and one education entry.''' ;

    final user = '''Create a CV for this description: $prompt
$skillsStr
${experienceLevel != null && experienceLevel.isNotEmpty ? "Experience level: $experienceLevel." : ""}
${countryRegion != null && countryRegion.isNotEmpty ? "Country/Region: $countryRegion." : ""}
Preferred job title if not inferred: $job.
Return only the JSON object, no other text.''';

    String content;
    try {
      content = await chat(user, systemMessage: sys);
    } catch (e) {
      if (e is AiException) rethrow;
      throw AiException('Network or API error: $e');
    }

    if (content.isEmpty) throw AiException('AI returned empty response. Try again.');

    // Parse JSON: strip markdown code blocks and extract first {...}
    String raw = content.trim();
    if (raw.startsWith('```')) {
      raw = raw.replaceFirst(RegExp(r'^```\w*\n'), '').replaceFirst(RegExp(r'\n```\s*$'), '');
    }
    // Some models add text before/after JSON
    final jsonMatch = RegExp(r'\{[\s\S]*\}').firstMatch(raw);
    if (jsonMatch != null) raw = jsonMatch.group(0)!;

    Map<String, dynamic> map;
    try {
      map = jsonDecode(raw) as Map<String, dynamic>;
    } catch (e) {
      throw AiException('Could not parse AI response. Try a shorter prompt.');
    }

    return _mapToCvData(map, accentColor);
  }

  CvData _mapToCvData(Map<String, dynamic> map, Color accentColor) {
    String str(dynamic v) => (v ?? '').toString().trim();
    List<String> strList(dynamic v) {
      if (v == null) return [];
      if (v is List) return v.map((e) => str(e)).where((s) => s.isNotEmpty).toList();
      return [];
    }

    final header = CvHeader(
      fullName: str(map['fullName']),
      jobTitle: str(map['jobTitle']),
      email: str(map['email']),
      phone: str(map['phone']),
      location: str(map['location']),
      linkedIn: str(map['linkedIn']),
    );

    final work = (map['workExperience'] as List?)?.map((e) {
      final m = e as Map<String, dynamic>;
      return CvWorkExperience(
        role: str(m['role']),
        company: str(m['company']),
        location: str(m['location']),
        startDate: str(m['startDate']),
        endDate: str(m['endDate']),
        description: str(m['description']),
      );
    }).toList() ?? <CvWorkExperience>[];

    final education = (map['education'] as List?)?.map((e) {
      final m = e as Map<String, dynamic>;
      return CvEducation(
        degree: str(m['degree']),
        institution: str(m['institution']),
        location: str(m['location']),
        year: str(m['year']),
      );
    }).toList() ?? <CvEducation>[];

    final certs = (map['certifications'] as List?)?.map((e) {
      final m = e as Map<String, dynamic>;
      return CvCertification(
        name: str(m['name']),
        issuer: str(m['issuer']),
        date: str(m['date']),
      );
    }).toList() ?? <CvCertification>[];

    final projects = (map['projects'] as List?)?.map((e) {
      final m = e as Map<String, dynamic>;
      return CvProject(
        title: str(m['title']),
        description: str(m['description']),
        link: str(m['link']),
      );
    }).toList() ?? <CvProject>[];

    return CvData(
      accentColor: accentColor,
      header: header,
      profileSummary: str(map['profileSummary']),
      workExperience: work,
      education: education,
      skills: strList(map['skills']),
      certifications: certs,
      projects: projects,
    );
  }

  /// Generate a cover letter from profession, basic info, background, and motivation.
  Future<String> generateCoverLetter({
    required String profession,
    required String fullName,
    required String email,
    required String phone,
    required String jobTitle,
    required String companyName,
    String? hiringManagerName,
    required String jobDescription,
    String? profileSummary,
    String? keySkills,
    String? workExperience,
    String? achievements,
    required String whyInterested,
    required String whatAttracts,
    required String uniqueValue,
    String tone = 'Professional',
  }) async {
    final sys = '''You are a professional cover letter writer. Write a single, compelling cover letter (3–5 short paragraphs) that:
- Uses a $tone tone.
- Addresses the company and role specifically.
- Weaves in the candidate's motivation and unique value.
- Stays under 400 words and is ready to paste into an email or form.''' ;

    final user = '''Profession/industry: $profession
Candidate: $fullName, $email, $phone
Target role: $jobTitle at $companyName${hiringManagerName != null && hiringManagerName.isNotEmpty ? ". Hiring manager: $hiringManagerName" : ""}

Job description (excerpt):
$jobDescription

Candidate summary: ${profileSummary ?? "Not provided"}
Key skills: ${keySkills ?? "Not provided"}
Relevant experience: ${workExperience ?? "Not provided"}
Key achievements: ${achievements ?? "Not provided"}

Why interested in this role: $whyInterested
What attracts them to the company: $whatAttracts
Unique value they bring: $uniqueValue

Write the cover letter only, no subject line or headings.''';

    return chat(user, systemMessage: sys);
  }

  /// ATS-style feedback: compare resume text to job description and return improvement tips.
  Future<String> getAtsFeedback({
    required String resumeText,
    required String jobDescription,
  }) async {
    final sys = '''You are an ATS (Applicant Tracking System) and hiring expert. Given a resume and a job description, provide:
1. A short "match score" explanation (e.g. High/Medium/Low fit and why).
2. 3–5 concrete, actionable tips to improve the resume for this specific role (keywords, sections, formatting).
Keep the response under 300 words and use clear bullet points where helpful.''';

    final user = '''Job description:
$jobDescription

Resume text:
$resumeText''';

    return chat(user, systemMessage: sys);
  }
}

class AiException implements Exception {
  AiException(this.message);
  final String message;
  @override
  String toString() => message;
}
