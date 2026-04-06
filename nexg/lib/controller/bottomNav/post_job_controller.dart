import 'package:get/get.dart';
import 'package:nexg/screens/postJobStep/job_post_seccessfull_screen.dart';

class PostJobStepController extends GetxController {
  var currentStep = 0.obs;

  final List<String> stepTitles = const [
    'Details',
    'Requirements',
    'Location',
    'Review',
  ];

  void nextStep() {
    if (currentStep.value < stepTitles.length - 1) {
      currentStep.value++;
    } else {
      Get.to(() => const PostJobSuccessScreen());
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }

  void goToStep(int index) {
    if (index >= 0 && index < stepTitles.length) {
      currentStep.value = index;
    }
  }
}
