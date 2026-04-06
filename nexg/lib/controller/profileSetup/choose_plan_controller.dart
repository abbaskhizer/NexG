import 'package:get/get.dart';
import 'package:nexg/screens/profileSetup/profile_step_screen.dart';

class PlanController extends GetxController {
  final features = <String>[
    'Upgrade to local district or whole country coverage',
    'Post & edit posters, information or ads for local district or nationwide',
    'Posts approved by system admin for quality control',
    'Receive eligible users that meet your requirements',
    'In-app chat to reply & communicate with end users',
  ].obs;

  void onStartTrial() {
    Get.to(ProfileSetupScreen());
  }

  void onSkip() {
    Get.back();
  }
}
