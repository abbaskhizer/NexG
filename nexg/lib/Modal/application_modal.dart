class ApplicantModel {
  final String initials;
  final String name;
  final String role;
  final String experience;
  final String appliedAgo;
  final String? badge;

  ApplicantModel({
    required this.initials,
    required this.name,
    required this.role,
    required this.experience,
    required this.appliedAgo,
    this.badge,
  });
}
