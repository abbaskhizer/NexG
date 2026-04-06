import 'package:get/get.dart';
import 'package:nexg/screens/profileSetup/profile_success_screen.dart';

class ProfileStepController extends GetxController {
  var currentStep = 0.obs;

  final List<String> stepTitles = const [
    'Personal',
    'Education',
    'Certifications',
    'Skills',
  ];

  void nextStep() {
    if (currentStep.value < 3) {
      currentStep.value++;
    } else {
      Get.to(() => SuccessScreen());
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }
}
