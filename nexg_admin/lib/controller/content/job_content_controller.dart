import 'package:get/get.dart';
import 'package:nexg_admin/model/job_modal.dart';
import 'package:nexg_admin/screens/content/job_content.dart';

class JobsController extends GetxController {
  final selectedFilter = 'All'.obs;

  final jobs = <JobModel>[
    JobModel(
      title: 'Software Engineer',
      location: 'Selangor',
      matches: 47,
      level: 'High',
      postedAgo: '1 day ago',
    ),
    JobModel(
      title: 'Civil Engineer',
      location: 'KL',
      matches: 23,
      level: 'High',
      postedAgo: '1 day ago',
    ),
    JobModel(
      title: 'Staff Nurse',
      location: 'Melaka',
      matches: 31,
      level: 'Medium',
      postedAgo: '3 days ago',
    ),
    JobModel(
      title: 'Welder — SKM L3',
      location: 'Perai',
      matches: 12,
      level: 'Medium',
      postedAgo: '5 days ago',
    ),
    JobModel(
      title: 'Kitchen Assistant',
      location: 'Kluang',
      matches: 56,
      level: 'Low',
      postedAgo: '4 days ago',
    ),
  ].obs;

  List<JobModel> get filteredJobs {
    if (selectedFilter.value == 'All') return jobs;
    return jobs.where((e) => e.level == selectedFilter.value).toList();
  }

  void changeFilter(String value) {
    selectedFilter.value = value;
  }
}
