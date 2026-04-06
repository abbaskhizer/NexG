import 'package:get/get.dart';

class MyApplicationsController extends GetxController {
  final selectedFilter = 'All'.obs;

  final filters = ['All', 'Pending', 'Interview', 'Accepted', 'Rejected'];

  final applications = [
    {
      "title": "Senior UI Designer",
      "company": "Tokopedia",
      "time": "Applied 3 days ago",
      "status": "Interview",
    },
    {
      "title": "Product Designer",
      "company": "Gojek",
      "time": "Applied 1 week ago",
      "status": "Pending",
    },
    {
      "title": "UX Researcher",
      "company": "Shopee",
      "time": "Applied 1 week ago",
      "status": "Accepted",
    },
    {
      "title": "UI/UX Designer",
      "company": "Bukalapak",
      "time": "Applied 2 weeks ago",
      "status": "Rejected",
    },
    {
      "title": "Design Lead",
      "company": "Traveloka",
      "time": "Applied 2 weeks ago",
      "status": "Pending",
    },
    {
      "title": "Visual Designer",
      "company": "Dana",
      "time": "Applied 3 weeks ago",
      "status": "Interview",
    },
  ].obs;

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  List<Map<String, String>> get filteredList {
    if (selectedFilter.value == 'All') return applications;
    return applications
        .where((e) => e['status'] == selectedFilter.value)
        .toList();
  }
}
