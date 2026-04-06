import 'package:get/get.dart';
import 'package:nexg/Modal/job_applicant.dart';

class MyJobsController extends GetxController {
  final selectedTab = 0.obs; // 0 = Posted, 1 = Drafts

  final jobs = <JobApplicant>[
    JobApplicant(
      title: 'Senior UI Designer',
      location: 'Jakarta',
      workType: 'Full-time',
      salary: 'Rp 25-35M/mo',
      status: 'Active',
      applicants: 24,
      views: 156,
      postedAgo: '3 days ago',
    ),
    JobApplicant(
      title: 'Product Designer',
      location: 'Bandung',
      workType: 'Remote',
      salary: 'Rp 20-28M/mo',
      status: 'Active',
      applicants: 18,
      views: 203,
      postedAgo: '1 week ago',
    ),
    JobApplicant(
      title: 'Junior Visual Designer',
      location: 'Surabaya',
      workType: 'Full-time',
      salary: 'Rp 10-15M/mo',
      status: 'Closed',
      applicants: 47,
      views: 412,
      postedAgo: '1 month ago',
      isClosed: true,
    ),
  ].obs;

  void changeTab(int index) {
    selectedTab.value = index;
  }

  int get activeCount => jobs.where((e) => !e.isClosed).length;
  int get closedCount => jobs.where((e) => e.isClosed).length;

  List<JobApplicant> get postedJobs => jobs;
  List<JobApplicant> get draftJobs => [];
}
