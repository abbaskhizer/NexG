import 'package:get/get.dart';
import 'package:nexg/Modal/job_modal.dart';

class BrowseController extends GetxController {
  final selectedView = 'List View'.obs;
  final selectedFilter = 'All'.obs;
  final selectedSort = 'Nearest First'.obs;
  final currentBottomIndex = 1.obs;

  final filters = ['All', 'Full Time', 'Part Time', 'Internship'];
  final sortOptions = ['Nearest First', 'Latest', 'Highest Pay'];

  final jobs = <JobModel>[
    JobModel(
      title: 'Event Crew Needed',
      company: 'KL Events Sdn Bhd',
      location: 'Bukit Bintang, KL',
      distance: '1.2 km',
      salary: 'RM150/day',
      tag: 'Daily Pay',
      badge: 'Near You',
      timeAgo: '2h ago',
    ),
    JobModel(
      title: 'Curtain Installation',
      company: 'HomeFix Pro',
      location: 'Bangsar, KL',
      distance: '3.1 km',
      salary: 'RM200/job',
      tag: 'Part Time',
      badge: '',
      timeAgo: '4h ago',
    ),
    JobModel(
      title: 'Delivery Runner',
      company: 'SwiftGo MY',
      location: 'KLCC, KL',
      distance: '2.5 km',
      salary: 'RM80/day',
      tag: 'Freelance',
      badge: 'Near You',
      timeAgo: '1h ago',
    ),
  ].obs;

  void changeView(String value) {
    selectedView.value = value;
  }

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  void changeBottomTab(int index) {
    currentBottomIndex.value = index;
  }

  void changeSort(String value) {
    selectedSort.value = value;
  }
}
