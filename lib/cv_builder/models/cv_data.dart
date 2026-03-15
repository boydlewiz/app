import 'package:flutter/material.dart';

/// Structured CV content for editor and export.
class CvData {
  CvData({
    this.header,
    this.profileSummary,
    this.workExperience = const [],
    this.education = const [],
    this.skills = const [],
    this.certifications = const [],
    this.projects = const [],
    this.accentColor,
    this.fontFamily = 'default',
    this.sectionSpacing = 16.0,
    this.visibleSections = const {
      'header': true,
      'profileSummary': true,
      'workExperience': true,
      'education': true,
      'skills': true,
      'certifications': true,
      'projects': true,
    },
  });

  final CvHeader? header;
  final String? profileSummary;
  final List<CvWorkExperience> workExperience;
  final List<CvEducation> education;
  final List<String> skills;
  final List<CvCertification> certifications;
  final List<CvProject> projects;
  final Color? accentColor;
  final String fontFamily;
  final double sectionSpacing;
  final Map<String, bool> visibleSections;

  CvData copyWith({
    CvHeader? header,
    String? profileSummary,
    List<CvWorkExperience>? workExperience,
    List<CvEducation>? education,
    List<String>? skills,
    List<CvCertification>? certifications,
    List<CvProject>? projects,
    Color? accentColor,
    String? fontFamily,
    double? sectionSpacing,
    Map<String, bool>? visibleSections,
  }) {
    return CvData(
      header: header ?? this.header,
      profileSummary: profileSummary ?? this.profileSummary,
      workExperience: workExperience ?? this.workExperience,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      certifications: certifications ?? this.certifications,
      projects: projects ?? this.projects,
      accentColor: accentColor ?? this.accentColor,
      fontFamily: fontFamily ?? this.fontFamily,
      sectionSpacing: sectionSpacing ?? this.sectionSpacing,
      visibleSections: visibleSections ?? Map.from(this.visibleSections),
    );
  }
}

class CvHeader {
  CvHeader({
    this.fullName = '',
    this.jobTitle = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.linkedIn = '',
  });

  final String fullName;
  final String jobTitle;
  final String email;
  final String phone;
  final String location;
  final String linkedIn;

  CvHeader copyWith({
    String? fullName,
    String? jobTitle,
    String? email,
    String? phone,
    String? location,
    String? linkedIn,
  }) {
    return CvHeader(
      fullName: fullName ?? this.fullName,
      jobTitle: jobTitle ?? this.jobTitle,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      linkedIn: linkedIn ?? this.linkedIn,
    );
  }
}

class CvWorkExperience {
  CvWorkExperience({
    this.role = '',
    this.company = '',
    this.location = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
  });

  final String role;
  final String company;
  final String location;
  final String startDate;
  final String endDate;
  final String description;

  CvWorkExperience copyWith({
    String? role,
    String? company,
    String? location,
    String? startDate,
    String? endDate,
    String? description,
  }) {
    return CvWorkExperience(
      role: role ?? this.role,
      company: company ?? this.company,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
    );
  }
}

class CvEducation {
  CvEducation({
    this.degree = '',
    this.institution = '',
    this.location = '',
    this.year = '',
  });

  final String degree;
  final String institution;
  final String location;
  final String year;

  CvEducation copyWith({
    String? degree,
    String? institution,
    String? location,
    String? year,
  }) {
    return CvEducation(
      degree: degree ?? this.degree,
      institution: institution ?? this.institution,
      location: location ?? this.location,
      year: year ?? this.year,
    );
  }
}

class CvCertification {
  CvCertification({this.name = '', this.issuer = '', this.date = ''});

  final String name;
  final String issuer;
  final String date;

  CvCertification copyWith({String? name, String? issuer, String? date}) {
    return CvCertification(
      name: name ?? this.name,
      issuer: issuer ?? this.issuer,
      date: date ?? this.date,
    );
  }
}

class CvProject {
  CvProject({
    this.title = '',
    this.description = '',
    this.link = '',
  });

  final String title;
  final String description;
  final String link;

  CvProject copyWith({
    String? title,
    String? description,
    String? link,
  }) {
    return CvProject(
      title: title ?? this.title,
      description: description ?? this.description,
      link: link ?? this.link,
    );
  }
}
