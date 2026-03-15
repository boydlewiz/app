/// Data collected across the cover letter flow (steps 1–3) for AI generation.
class CoverLetterRequest {
  CoverLetterRequest({
    this.profession = '',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.jobTitle = '',
    this.companyName = '',
    this.hiringManagerName,
    this.jobDescription = '',
    this.profileSummary,
    this.keySkills,
    this.workExperience,
    this.achievements,
  });

  final String profession;
  final String fullName;
  final String email;
  final String phone;
  final String jobTitle;
  final String companyName;
  final String? hiringManagerName;
  final String jobDescription;
  final String? profileSummary;
  final String? keySkills;
  final String? workExperience;
  final String? achievements;

  CoverLetterRequest copyWith({
    String? profession,
    String? fullName,
    String? email,
    String? phone,
    String? jobTitle,
    String? companyName,
    String? hiringManagerName,
    String? jobDescription,
    String? profileSummary,
    String? keySkills,
    String? workExperience,
    String? achievements,
  }) {
    return CoverLetterRequest(
      profession: profession ?? this.profession,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      jobTitle: jobTitle ?? this.jobTitle,
      companyName: companyName ?? this.companyName,
      hiringManagerName: hiringManagerName ?? this.hiringManagerName,
      jobDescription: jobDescription ?? this.jobDescription,
      profileSummary: profileSummary ?? this.profileSummary,
      keySkills: keySkills ?? this.keySkills,
      workExperience: workExperience ?? this.workExperience,
      achievements: achievements ?? this.achievements,
    );
  }
}
