class JobApplicant {
  final String title;
  final String location;
  final String workType;
  final String salary;
  final String status;
  final int applicants;
  final int views;
  final String postedAgo;
  final bool isClosed;

  JobApplicant({
    required this.title,
    required this.location,
    required this.workType,
    required this.salary,
    required this.status,
    required this.applicants,
    required this.views,
    required this.postedAgo,
    this.isClosed = false,
  });
}
