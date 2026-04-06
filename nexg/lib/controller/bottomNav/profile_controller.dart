import 'package:get/get.dart';
import 'package:nexg/screens/applicantSelection/my_job_screen.dart';
import 'package:nexg/screens/profile/my_application_screen.dart';
import 'package:nexg/screens/profile/profile_detail_screen.dart';
import 'package:nexg/screens/profile/saved_job_screen.dart';

class ProfileController extends GetxController {
  void onMyProfileTap() {
    Get.to(ProfileDetailsScreen());
  }

  void onApplicationsTap() {
    Get.to(MyApplicationsScreen());
  }

  void onSavedJobsTap() {
    Get.to(SavedJobsScreen());
  }

  void onLanguageTap() {}

  void onHelpTap() {}

  void onLogoutTap() {}

  void onMyJobsTap() {
    Get.to(MyJobsScreen());
  }
}
